#!/usr/bin/env python3
"""okf_papyrus_parser.py - Loop 4 concept generator for Papyrus/SkyrimNet mod sources.

Usage:
    python3 papyrus_parser.py <source-dir> <bundle-dir> [--dry-run]
        [--members <path>] [--paths <path>]

Same interface contract as swift_parser.py (Loop 4): reads machine
companions written by Loops 2-3 from <bundle-dir>/.staging/ by default:

    concept_members.json    concept id -> {title, type, priority, description, tags, members}
    bundle_plan_paths.json  concept id -> final bundle-relative .md path + index dirs
    cross_links.json        optional list of [concept id, /target.md, context] triples

For every concept it reads each member source file listed in the manifest
(actual content, not inventory summaries), extracts structure with a class
aware reader (Papyrus sources, SkyrimNet action YAML, Jinja prompt modules,
JSON datasets, fomod XML, markdown docs, translation tables, small TOML/INI
configs; binary assets are listed without content claims), and writes one OKF
concept document per concept at its planned bundle path.

Before writing anything it asserts: all member files exist on disk, every
document lists exactly its manifest member set, bundle paths are unique,
no single-child leaf-directory violations exist, and internal links resolve.
"""
import argparse
import datetime
import json
import os
import re
import sys
from collections import OrderedDict

CAP = 2_000_000


def human_size(n):
    x = float(n)
    for unit in ("B", "KB", "MB", "GB"):
        if x < 1024 or unit == "GB":
            if unit == "B":
                return "%dB" % int(x)
            return "%.1f%s" % (x, unit)
        x /= 1024.0


def clip(value, n=100):
    value = re.sub(r"\s+", " ", value or "").strip()
    if len(value) <= n:
        return value
    return value[: max(1, n - 3)].rstrip() + "..."


def md_cell(value):
    return re.sub(r"\s+", " ", value or "").replace("|", "\\|").strip()


def yaml_quote(value):
    bs = chr(92)
    escaped = (value or "").replace(bs, bs + bs).replace('"', bs + '"')
    return '"' + escaped + '"'


def ext_of(rel):
    return rel.rsplit(".", 1)[-1].lower() if "." in rel else ""


def classify(rel):
    ext = ext_of(rel)
    if ext == "psc":
        return "scriptsrc"
    if ext == "pex":
        return "scriptbin"
    if ext in ("yaml", "yml"):
        return "action"
    if ext == "prompt":
        return "prompt"
    if ext == "json":
        return "json"
    if ext == "xml":
        return "xml"
    if ext in ("toml", "ini"):
        return "config"
    if ext in ("html", "js", "css"):
        return "webui"
    if ext == "md":
        return "doc"
    if ext == "txt":
        return "text"
    if ext == "png":
        return "image"
    return "binary"


BIN_LABELS = {
    "nif": "Gamebryo mesh",
    "dds": "DDS texture",
    "esp": "compiled game plugin",
    "dll": "native SKSE plugin binary",
    "swf": "Flash interface asset",
    "seq": "Sequencer file",
    "pex": "compiled Papyrus script",
}

KIND_ORDER = [
    ("scriptsrc", "Papyrus Script Sources"),
    ("scriptbin", "Compiled Papyrus Scripts"),
    ("action", "SkyrimNet Action Configs"),
    ("prompt", "Prompt Modules"),
    ("json", "Dataset Files"),
    ("xml", "Installer XML"),
    ("config", "Config Files"),
    ("webui", "Web UI Assets"),
    ("image", "Images"),
    ("doc", "Documents"),
    ("text", "Text Assets"),
    ("binary", "Asset Binaries"),
]

PRIMARY_PREF = ("yaml", "json", "psc", "md", "esp", "dll", "html", "xml", "toml", "ini",
                "prompt", "txt", "nif", "dds", "png", "swf", "js", "css", "pex", "seq")

TAGS = {
    "core/game-plugin": ["esp", "distribution", "skyrimnet", "spid"],
    "core/native-plugin": ["skse", "native", "papyrus"],
    "core/init-bootstrap": ["init", "bootstrap"],
    "core/mcm-settings": ["mcm", "settings"],
    "core/player-controls": ["hotkeys", "ui", "wheel-menu"],
    "systems/arrest": ["arrest", "bounty", "jail", "law"],
    "systems/combat": ["combat", "yield"],
    "systems/brawl": ["brawl", "tavern"],
    "systems/currency-debt": ["economy", "gold", "debt"],
    "systems/enterprises": ["enterprises", "levy", "taxes", "employment"],
    "lore/levy-roster": ["lore", "npc", "persona"],
    "systems/follower-framework": ["followers", "companions", "banter"],
    "systems/kidnap": ["kidnap", "captivity"],
    "systems/outfit": ["outfit", "equipment"],
    "systems/travel": ["travel", "roads"],
    "systems/survival": ["survival", "needs"],
    "systems/furniture": ["furniture"],
    "systems/magic": ["magic", "spells"],
    "systems/inventory-loot": ["inventory", "loot", "ownership"],
    "systems/crafting": ["crafting", "commissions"],
    "systems/arousal": ["adult", "arousal", "fertility-mode"],
    "systems/familiarity": ["familiarity", "intimacy", "reputation"],
    "prompts/core-context": ["prompts", "jinja", "render-gates"],
    "data/bio-blocks": ["data", "bio", "json"],
    "data/labor-curation": ["data", "labor", "npc-jobs"],
    "data/road-network": ["data", "roads", "graph"],
    "ui/main-view": ["ui", "prismaui", "dashboard"],
    "ui/prompt-views": ["ui", "prismaui", "dialogs"],
    "ui/diary-letter-views": ["ui", "prismaui", "diary", "letter"],
    "ui/prismaui-bridge": ["ui", "papyrus", "prismaui"],
    "art/meshes/general-armors": ["assets", "meshes", "armor"],
    "art/meshes/legate-armors": ["assets", "meshes", "armor"],
    "art/meshes/penitus-armors": ["assets", "meshes", "armor"],
    "art/meshes/weapons": ["assets", "meshes", "weapons"],
    "art/textures/levy-armor": ["assets", "textures", "armor"],
    "art/textures/levy-weapons": ["assets", "textures", "weapons"],
    "systems/camp-hearth": ["camp", "hearth", "survival"],
    "patches/daegon-kaekiri": ["patch", "compat"],
    "patches/ai-overhaul": ["patch", "compat"],
    "distribution/formod": ["installer", "fomod"],
    "meta/project-docs": ["docs", "readme", "changelog"],
}

CROSS = [
    ("core/native-plugin", "/core/game-plugin.md",
     "Papyrus-facing native exports are consumed by the systems registered through the master plugin"),
    ("core/game-plugin", "/meta/project-documentation.md",
     "Distribution history and documented feature set of the mod"),
    ("art/textures/levy-armor", "/art/meshes/general-armors.md",
     "Armor texture maps target the Levy armor meshes"),
    ("art/textures/levy-weapons", "/art/meshes/weapons.md",
     "Weapon texture maps target the writ, ember and storm blade meshes"),
    ("systems/arrest", "/systems/companions/kidnap.md",
     "Contrasts state law enforcement with criminal captivity"),
    ("systems/currency-debt", "/systems/routines/inventory-loot.md",
     "Looted and traded items convert to gold through the currency ledgers"),
    ("systems/enterprises", "/prompts/levy-roster.md",
     "The bespoke personnel roster of the Imperial Fiscal Levy detail"),
    ("systems/enterprises", "/systems/camp-hearth.md",
     "Mustered war-band camps versus the Hearth player camp"),
    ("systems/follower-framework", "/interfaces/prompt-views.md",
     "Follow, retainer and travel decision dialogs are rendered by the PrismaUI views"),
    ("systems/familiarity", "/systems/companions/arousal.md",
     "Intimacy and consent scoring consumes arousal state"),
    ("systems/travel", "/data/road-network.md",
     "Journey routing consumes the road graph dataset"),
    ("systems/inventory-loot", "/systems/economies/currency-debt.md",
     "Trade actions move value between ledgers and inventories"),
    ("systems/outfit", "/patches/daegon-kaekiri.md",
     "The Daegon Kaekiri patch ships a custom outfit container script"),
    ("systems/camp-hearth", "/systems/routines/survival.md",
     "Camping restores hunger, fatigue and cold needs"),
    ("ui/prismaui-bridge", "/interfaces/main-view.md",
     "The bridge registers and drives the dashboard view"),
    ("distribution/formod", "/meta/project-documentation.md",
     "Installer options mirror the documented feature set"),
]


def read_text(path):
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        return fh.read(CAP)


def lines_of(text):
    return text.count("\n") + 1


def extract_papyrus(path):
    """Signature, functions, events, states, properties from a .psc source."""
    t = read_text(path)
    info = {"lines": lines_of(t), "functions": [], "events": [], "states": [], "properties": []}
    m = re.search(r"^\s*ScriptName\s+([^\s:]+)(?:\s+extends\s+([A-Za-z0-9_]+))?[^\r\n]*$",
                  t, re.I | re.M)
    if m:
        info["scriptname"] = m.group(1)
        info["extends"] = (m.group(2) or "").strip()
    seen = set()
    for raw in t.splitlines():
        line = raw.strip()
        if not line or line.startswith(";"):
            continue
        fm = re.match(r"(?:[A-Za-z0-9_]+\s+)*[Ff]unction\s+([A-Za-z0-9_]+)\s*\(", line)
        if fm:
            key = "f:" + fm.group(1).lower()
            if key not in seen:
                seen.add(key)
                info["functions"].append(fm.group(1))
            continue
        fe = re.match(r"[Ee]vent\s+([A-Za-z0-9_.]+)\s*\(", line)
        if fe:
            key = "e:" + fe.group(1).lower()
            if key not in seen:
                seen.add(key)
                info["events"].append(fe.group(1))
            continue
        fs = re.match(r"(?:Auto\s+)?[Ss]tate\s+([A-Za-z0-9_]+)", line)
        if fs:
            if fs.group(1) not in info["states"]:
                info["states"].append(fs.group(1))
            continue
        fp = re.match(r"(?:[A-Za-z0-9_\[\]/.]+\s+)+[Pp]roperty\s+([A-Za-z0-9_]+)", line)
        if fp:
            key = "p:" + fp.group(1).lower()
            if key not in seen:
                seen.add(key)
                info["properties"].append(fp.group(1))
    return info


def extract_yaml(path):
    """Top-level scalar keys and comment notes from an action/category YAML."""
    t = read_text(path)
    info = {"lines": lines_of(t), "scalars": OrderedDict(), "notes": []}
    for raw in t.splitlines():
        s = raw.expandtabs(4)
        if not s.strip():
            continue
        if s[0] in " \t":
            continue
        if s.startswith("#"):
            info["notes"].append(clip(s.lstrip("#").strip(), 90))
            continue
        m = re.match(r"([A-Za-z0-9_.\-]+)\s*:\s*(.*)$", s)
        if m:
            key, val = m.group(1), m.group(2).strip()
            if key not in info["scalars"] and len(info["scalars"]) < 12:
                info["scalars"][key] = clip(val, 80)
    info["notes"] = info["notes"][:3]
    return info


def extract_prompt(path):
    """Jinja summary comment, render-mode gate, or block-summary fallback."""
    t = read_text(path)
    cm = re.search(r"\{#\s*(.+?)\s*#\}", t, re.S)
    if cm:
        summary = cm.group(1)
    else:
        bm = re.search(r"\{%\-?\s*block\s+summary\s*%\-?\}(.+)", t, re.S)
        summary = bm.group(1) if bm else ""
    gate = re.search(r"\{%\-?\s*if\s+(.+?)\s*%\}", t, re.S)
    return {
        "summary": clip(summary, 110) if summary else "",
        "gate": clip(gate.group(1), 80) if gate else "",
        "lines": lines_of(t),
    }

def extract_json(path):
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        data = json.load(fh)

    def shape(d):
        if isinstance(d, dict):
            return "object (%d keys)" % len(d)
        if isinstance(d, list):
            return "array (%d entries)" % len(d)
        return type(d).__name__

    info = {"root": shape(data), "details": [], "example": ""}
    first = None
    if isinstance(data, dict) and data:
        for k, v in list(data.items())[:8]:
            info["details"].append("`%s` -> %s" % (k, shape(v)))
        first = next(iter(data.values()))
    elif isinstance(data, list) and data:
        info["details"].append("entry keys: %s" % (", ".join(list(data[0])[:8])
                                                   if isinstance(data[0], dict)
                                                   else type(data[0]).__name__))
        first = data[0]
    if isinstance(first, dict) and first:
        fk = next(iter(first))
        try:
            info["example"] = json.dumps({fk: first[fk]}, default=str)[:280]
        except Exception:
            pass
    elif isinstance(first, list) and first:
        try:
            info["example"] = json.dumps(first[0], default=str)[:280]
        except Exception:
            pass
    info["entries"] = len(data) if isinstance(data, (dict, list)) else 1
    return info


def extract_xml(path):
    t = read_text(path)
    values = []
    q = chr(34)
    wanted = [("plugin", "name"), ("plugin", "displayName"), ("option", "name")]
    for tag, attr in wanted:
        pat = ("<" + tag + "[^>]*" + chr(92) + "b" + attr + "=" + q
               + "([^" + q + "]+)" + q)
        for v in re.findall(pat, t):
            if v not in values:
                values.append(v)
    cond = len(re.findall("<conditionalFileInstall", t))
    return {"names": values, "conditional": cond, "lines": lines_of(t)}


def extract_config(path):
    t = read_text(path)
    secs = []
    for raw in t.splitlines():
        s = raw.strip()
        if re.match(r"^\[[^\]]+\]$", s) and s not in secs:
            secs.append(s)
    notes = [clip(r.lstrip(";#").strip(), 90) for r in t.splitlines()
             if r.strip().startswith((";", "#"))][:3]
    return {"sections": secs, "notes": notes, "lines": lines_of(t)}


def extract_webui(path):
    ext = ext_of(path)
    t = read_text(path)
    info = {"lines": lines_of(t)}
    if ext == "html":
        m = re.search(r"<title>(.*?)</title>", t, re.I | re.S)
        info["title"] = clip(m.group(1), 60) if m else ""
    if ext == "css":
        info["vars"] = len(re.findall(r"--[A-Za-z0-9\-]+:", t))
    return info


def extract_md(path):
    t = read_text(path)
    heads = [re.sub(r"\s+", " ", l.strip()) for l in t.splitlines()
             if re.match(r"^#{1,3}\s", l)]
    versions = [clip(l.lstrip("#").strip(), 60) for l in t.splitlines()
                if re.match(r"^##\s+v?[0-9]", l)]
    first = ""
    for block in re.split(r"\n\s*\n", t):
        b = block.strip()
        if b and not b.startswith("#"):
            first = clip(b, 220)
            break
    return {"headings": heads, "versions": versions, "first": first, "lines": lines_of(t)}


def extract_text(path):
    t = read_text(path)
    pairs, notes = [], []
    for raw in t.splitlines():
        s = raw.rstrip("\n")
        if "\t" in s:
            k, v = s.split("\t", 1)
            pairs.append((clip(k, 40), clip(v, 60)))
        elif s.strip():
            notes.append(clip(s, 70))
    return {"pairs": pairs, "notes": notes, "lines": lines_of(t)}


def extract_by_kind(path, rel):
    kind = classify(rel)
    try:
        if kind == "scriptsrc":
            info = extract_papyrus(path)
        elif kind == "action":
            info = extract_yaml(path)
        elif kind == "prompt":
            info = extract_prompt(path)
        elif kind == "json":
            info = extract_json(path)
        elif kind == "xml":
            info = extract_xml(path)
        elif kind == "config":
            info = extract_config(path)
        elif kind == "webui":
            info = extract_webui(path)
        elif kind == "doc":
            info = extract_md(path)
        elif kind == "text":
            info = extract_text(path)
        else:
            info = {}
        info.setdefault("size", os.path.getsize(path))
        return info
    except Exception as exc:
        try:
            size = os.path.getsize(path)
        except OSError:
            size = 0
        return {"error": str(exc), "size": size}


def primary_member(members):
    best, best_rank = None, 999
    for mp in members:
        e = ext_of(mp)
        rank = PRIMARY_PREF.index(e) if e in PRIMARY_PREF else 900
        if rank < best_rank:
            best, best_rank = mp, rank
    return best or (members[0] if members else "")


def table_for(kind, paths, ex):
    out = []
    if kind == "scriptsrc":
        out += ["| File | Extends | Functions | Events | States | Lines |", "|---|---|---|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %d | %d | %d | %d |" % (
                mp, md_cell(i.get("extends")) or "?", len(i.get("functions", [])),
                len(i.get("events", [])), len(i.get("states", [])), i.get("lines", 0)))
    elif kind == "scriptbin":
        out += ["| File | Size | Note |", "|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | compiled Papyrus counterpart |" % (
                mp, human_size(i.get("size", 0))))
    elif kind == "action":
        out += ["| File | Action name | Category | Notes |", "|---|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            sc = i.get("scalars", {})
            note = "; ".join(i.get("notes", [])[:2]) or sc.get("description", "") or "-"
            out.append("| `%s` | %s | %s | %s |" % (
                mp, md_cell(sc.get("name")) or "-", md_cell(sc.get("customCategory")) or "-",
                clip(md_cell(note), 90)))
    elif kind == "prompt":
        out += ["| File | Render gate | Summary |", "|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %s |" % (
                mp, md_cell(i.get("gate")) or "-", md_cell(i.get("summary")) or "-"))
    elif kind == "json":
        out += ["| File | Size | Root |", "|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %s |" % (
                mp, human_size(i.get("size", 0)), md_cell(i.get("root")) or "?"))
    elif kind == "xml":
        out += ["| File | Size | Definitions |", "|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %d named entries, %d conditional blocks |" % (
                mp, human_size(i.get("size", 0)), len(i.get("names", [])),
                i.get("conditional", 0)))
    elif kind == "config":
        out += ["| File | Size | Sections |", "|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %d |" % (
                mp, human_size(i.get("size", 0)), len(i.get("sections", []))))
    elif kind == "webui":
        out += ["| File | Size | Lines | Note |", "|---|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            if i.get("title"):
                note = "UI view: " + i["title"]
            elif i.get("vars"):
                note = "%d CSS custom properties" % i["vars"]
            else:
                note = "compiled browser asset"
            out.append("| `%s` | %s | %d | %s |" % (
                mp, human_size(i.get("size", 0)), i.get("lines", 0), clip(md_cell(note), 60)))
    elif kind == "doc":
        out += ["| File | Size | Lines | Top-level sections |", "|---|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %d | %d |" % (
                mp, human_size(i.get("size", 0)), i.get("lines", 0),
                len(i.get("headings", []))))
    elif kind == "text":
        out += ["| File | Size | UI strings |", "|---|---|---|"]
        for mp in paths:
            i = ex[mp]
            out.append("| `%s` | %s | %d |" % (
                mp, human_size(i.get("size", 0)), len(i.get("pairs", []))))
    else:
        out += ["| File | Size | Type |", "|---|---|---|"]
        for mp in paths:
            lbl = BIN_LABELS.get(ext_of(mp), "binary asset")
            out.append("| `%s` | %s | %s |" % (
                mp, human_size(ex[mp].get("size", 0)), lbl))
    return out


def build_doc(cid, meta, source_dir, rel_out, now, titles, cross):
    members = list(meta["members"])
    ex = OrderedDict()
    for mp in members:
        ex[mp] = extract_by_kind(os.path.join(source_dir, mp), mp)
    groups = OrderedDict()
    for mp in members:
        groups.setdefault(classify(mp), []).append(mp)

    L = []
    L.append("---")
    L.append("type: %s" % meta["type"])
    L.append("title: %s" % yaml_quote(meta["title"]))
    L.append("description: %s" % yaml_quote(meta["description"]))
    L.append("resource: %s" % yaml_quote(primary_member(members)))
    if meta.get("tags") or TAGS.get(cid):
        L.append("tags: [%s]" % ", ".join(meta.get("tags") or TAGS[cid]))
    L.append("timestamp: %s" % now)
    L.append("---")
    L.append("")

    kinds = ["%s (%d)" % (label, len(groups[k])) for k, label in KIND_ORDER if k in groups]
    L += ["# Overview", ""]
    L.append("%s This concept documents %d member source file(s): %s."
             % (meta["description"], len(members), "; ".join(kinds)))
    L.append("")

    L += ["# Member Files", ""]
    for kind, label in KIND_ORDER:
        if kind not in groups:
            continue
        L += ["## %s" % label, ""]
        L += table_for(kind, groups[kind], ex)
        L.append("")

    if groups.get("scriptsrc"):
        L += ["# Script Interfaces", ""]
        for mp in groups["scriptsrc"]:
            i = ex[mp]
            L += ["### `%s`" % mp, ""]
            sig = "`ScriptName %s extends %s`" % (
                i.get("scriptname", "?"), i.get("extends") or "(none)")
            L.append(re.sub(r"\s+", " ", sig))
            L.append("")
            fx = i.get("functions", [])
            shown = ", ".join(fx[:12])
            if len(fx) > 12:
                shown += " ... (+%d more, see source)" % (len(fx) - 12)
            L.append("- Functions (%d): %s" % (len(fx), shown or "-"))
            ev = i.get("events", [])
            L.append("- Events (%d): %s" % (len(ev), ", ".join(ev[:20]) if ev else "-"))
            st = i.get("states", [])
            L.append("- States (%d): %s" % (len(st), ", ".join(st[:20]) if st else "-"))
            pr = i.get("properties", [])
            pshown = ", ".join(pr[:24])
            if len(pr) > 24:
                pshown += " ... (+%d more)" % (len(pr) - 24)
            L.append("- Properties (%d): %s" % (len(pr), pshown or "-"))
            L.append("")

    if groups.get("action"):
        L += ["# Example Action Config", ""]
        first = groups["action"][0]
        with open(os.path.join(source_dir, first), "r", encoding="utf-8",
                  errors="replace") as fh:
            snippet = "\n".join(fh.read(CAP).splitlines()[:22])
        L += ["Excerpt from `%s`:" % first, "", "```yaml", snippet, "```", ""]

    if groups.get("json"):
        L += ["# Dataset Schemas", ""]
        for mp in groups["json"]:
            i = ex[mp]
            L += ["### `%s`" % mp, ""]
            L.append("- Root: %s" % i.get("root", "?"))
            for d in i.get("details", [])[:10]:
                L.append("- %s" % d)
            if i.get("example"):
                L.append("- Example entry: `%s`" % clip(i["example"], 260))
            L.append("")

    if groups.get("xml"):
        L += ["# Installer Structure", ""]
        for mp in groups["xml"]:
            i = ex[mp]
            L += ["### `%s`" % mp, ""]
            for n in i.get("names", [])[:40]:
                L.append("- %s" % clip(n, 70))
            if i.get("conditional"):
                L.append("- conditionalFileInstall blocks: %d" % i["conditional"])
            L.append("")

    if groups.get("config"):
        L += ["# Config Files", ""]
        for mp in groups["config"]:
            i = ex[mp]
            L += ["### `%s`" % mp, ""]
            if i.get("lines", 999) <= 14:
                with open(os.path.join(source_dir, mp), "r", encoding="utf-8",
                          errors="replace") as fh:
                    L += ["```ini", fh.read(CAP).rstrip(), "```", ""]
            else:
                for s in i.get("sections", [])[:20]:
                    L.append("- %s" % s)
                for note in i.get("notes", []):
                    L.append("- note: %s" % note)
                L.append("")

    if groups.get("doc"):
        L += ["# Document Contents", ""]
        for mp in groups["doc"]:
            i = ex[mp]
            L += ["### `%s`" % mp, ""]
            for h in i.get("headings", [])[:25]:
                L.append("- %s" % h)
            vers = i.get("versions", [])
            if vers:
                shown = "; ".join(vers[:40])
                if len(vers) > 40:
                    shown += " ... (+%d more versions)" % (len(vers) - 40)
                L.append("- Versions documented: %d — %s" % (len(vers), shown))
            L.append("")

    if groups.get("text"):
        L += ["# Text Assets", ""]
        for mp in groups["text"]:
            i = ex[mp]
            L += ["### `%s`" % mp, "", "| Key | Value |", "|---|---|"]
            for k, v in i.get("pairs", [])[:40]:
                L.append("| %s | %s |" % (md_cell(k), md_cell(v)))
            for nt in i.get("notes", []):
                L.append("")
                L.append("- %s" % nt)
            L.append("")

    links = [(tgt, ctx) for (frm, tgt, ctx) in cross if frm == cid]
    if links:
        L += ["# Related", ""]
        for tgt, ctx in links:
            L.append("- [%s](%s) — %s" % (titles.get(tgt, tgt), tgt, ctx))
        L.append("")

    L += ["# Citations", ""]
    sd_l = os.path.normpath(source_dir)
    src_label = "%s/%s" % (os.path.basename(os.path.dirname(sd_l)) or ".",
                           os.path.basename(sd_l))
    L.append("All %d member files listed above resolve under the bundle source tree "
             "`%s` (paths shown relative to that root; "
             "the `resource` frontmatter points at the primary member file)." % (len(members), src_label))
    L.append("")

    return "\n".join(L), set(members)


def single_child_violations(bundle_paths):
    dirs = set()
    for v in bundle_paths:
        parts = v.split("/")
        for i in range(1, len(parts)):
            dirs.add("/".join(parts[:i]))
    bad = []
    for d in sorted(dirs):
        direct = [p for p in bundle_paths if os.path.dirname(p) == d]
        kids = [c for c in dirs if c.rsplit("/", 1)[0] == d]
        if len(direct) == 1 and not kids:
            bad.append(d)
    return bad


def main():
    ap = argparse.ArgumentParser(
        description="Generate OKF concept documents for a Papyrus/SkyrimNet source pack.")
    ap.add_argument("source_dir")
    ap.add_argument("bundle_dir")
    ap.add_argument("--members", help="concept_members.json (default: <bundle>/.staging)")
    ap.add_argument("--paths", help="bundle_plan_paths.json (default: <bundle>/.staging)")
    ap.add_argument("--dry-run", dest="dry_run", action="store_true")
    args = ap.parse_args()

    src = os.path.abspath(args.source_dir)
    bundle = os.path.abspath(args.bundle_dir)
    mpath = args.members or os.path.join(bundle, ".staging", "concept_members.json")
    ppath = args.paths or os.path.join(bundle, ".staging", "bundle_plan_paths.json")
    with open(mpath, "r", encoding="utf-8") as fh:
        M = json.load(fh)
    with open(ppath, "r", encoding="utf-8") as fh:
        P = json.load(fh)
    PATHS = P["paths"]

    cpath = os.path.join(bundle, ".staging", "cross_links.json")
    if os.path.isfile(cpath):
        with open(cpath, "r", encoding="utf-8") as fh:
            cross = [tuple(x) for x in json.load(fh)]
    else:
        cross = CROSS

    problems = []
    if set(PATHS) != set(M):
        problems.append("id set mismatch between members and plan paths")
    if len(set(PATHS.values())) != len(PATHS):
        problems.append("duplicate bundle paths in plan")
    total = sum(len(v["members"]) for v in M.values())
    missing_files = [(cid, mp) for cid, v in M.items() for mp in v["members"]
                     if not os.path.isfile(os.path.join(src, mp))]
    if missing_files:
        problems.append("member files missing on disk: %s" % missing_files[:5])
    violations = single_child_violations(list(PATHS.values()))
    if violations:
        problems.append("single-child leaf dirs: %s" % violations)
    if problems:
        print("ABORT (no files written):")
        for p in problems:
            print("  -", p)
        sys.exit(2)

    titles = {"/" + PATHS[k]: M[k]["title"] for k in M}
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    print("Papyrus/SkyrimNet parser: %d concepts, %d member files" % (len(M), total))

    docs = []
    for cid in sorted(M):
        rel_out = PATHS[cid]
        text, emitted = build_doc(cid, M[cid], src, rel_out, now, titles, cross)
        if emitted != set(M[cid]["members"]):
            print("ABORT: member set mismatch in %s" % cid)
            sys.exit(2)
        ghost = [mp for mp in emitted if os.path.basename(mp) not in text]
        if ghost:
            print("ABORT: member not visible in doc %s: %s" % (cid, ghost[:3]))
            sys.exit(2)
        docs.append((cid, rel_out, text, emitted))

    if args.dry_run:
        print("dry-run OK: all assertions passed, no files written")
        return

    for cid, rel_out, text, emitted in docs:
        fp = os.path.join(bundle, rel_out)
        os.makedirs(os.path.dirname(fp) or ".", exist_ok=True)
        with open(fp, "w", encoding="utf-8") as fh:
            fh.write(text)

    link_re = re.compile(r"\]\((/[^)]+\.md)\)")
    broken, bad_fm, total_lines = [], [], 0
    for cid, rel_out, text, emitted in docs:
        fp = os.path.join(bundle, rel_out)
        with open(fp, "r", encoding="utf-8") as fh:
            content = fh.read()
        total_lines += content.count("\n") + 1
        if not content.startswith("---") or "\ntype: " not in content[:400]:
            bad_fm.append(rel_out)
        for lm in link_re.finditer(content):
            target = lm.group(1).lstrip("/")
            if not os.path.isfile(os.path.join(bundle, target)):
                broken.append((cid, lm.group(1)))
    if bad_fm or broken:
        print("WRITE-VERIFY ISSUES: frontmatter=%s broken-links=%s" % (bad_fm, broken))
        sys.exit(3)

    print("Wrote %d concept documents, %d total lines." % (len(docs), total_lines))
    for cid, rel_out, text, emitted in docs:
        fp = os.path.join(bundle, rel_out)
        with open(fp, "r", encoding="utf-8") as fh:
            n = fh.read().count("\n") + 1
        print("  OK %-42s %3d/%3d members, %5d lines" % (rel_out, len(emitted),
                                                         len(M[cid]["members"]), n))
    print("Loop 4 complete: %d/%d concept files written." % (len(docs), len(M)))


if __name__ == "__main__":
    main()