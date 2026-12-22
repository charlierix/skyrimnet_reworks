#!/usr/bin/env python3
# attach_partyfavors_script.py - insert the quest script PartyFavors_Followers (zero properties)
# into quest PartyFavors_QST of PartyFavors.esp, byte level, exactly the way CK serializes a
# property-less attach in SE: VMAD version 5, objectFormat 2, 1-byte script flags,
# zero properties, no object section. Template source: AgencyEngine.esp, quest
# AgencyEngineMCMQuest. Framing: 2-byte subrecord sizes, 24-byte record and group
# headers, group size includes its own header. Usage:
#   python attach_partyfavors_script.py <in.esp> <out.esp>
import struct
import sys

TARGET = b'PartyFavors_QST'
SNAME = b'PartyFavors_Followers'
VMAD_VER = 5
VMAD_FMT = 2
FLAGS = 0


def u16(d, o):
    return struct.unpack_from('<H', d, o)[0]


def u32(d, o):
    return struct.unpack_from('<I', d, o)[0]


def read_subs(d, lo, hi):
    out = []
    p = lo
    while p < hi:
        sig = d[p:p+4]
        sz = u16(d, p+4)
        if p + 6 + sz > hi:
            raise SystemExit('ERROR: broken subrecord at ' + str(p))
        out.append((sig, p, sz, d[p+6:p+6+sz]))
        p += 6 + sz
    if p != hi:
        raise SystemExit('ERROR: subrecord chain does not close')
    return out


def find_quest(d):
    hdr = d.find(b'HEDR')
    if hdr < 0:
        raise SystemExit('ERROR: not a TES5 plugin (no HEDR)')
    g0 = hdr + u32(d, 4)
    gsize = u32(d, g0 + 4)
    if d[g0:g0+4] != b'GRUP' or d[g0+8:g0+12] != b'QUST' or g0 + gsize != len(d):
        raise SystemExit('ERROR: unexpected plugin layout')
    rec = g0 + 24
    if d[rec:rec+4] != b'QUST':
        raise SystemExit('ERROR: no quest record in the group')
    rsize = u32(d, rec + 4)
    body = read_subs(d, rec + 24, rec + 24 + rsize)
    edids = [s for s in body if s[0] == b'EDID']
    if len(edids) != 1 or edids[0][3] != TARGET + bytes(1):
        raise SystemExit('ERROR: quest EDID is not PartyFavors_QST')
    if [s for s in body if s[0] == b'VMAD']:
        raise SystemExit('ERROR: PartyFavors_QST already has a script attached')
    return edids[0], rec, g0, rsize


def build_vmad():
    p = struct.pack('<HHH', VMAD_VER, VMAD_FMT, 1)
    p += struct.pack('<H', len(SNAME)) + SNAME
    p += struct.pack('<B', FLAGS)
    p += struct.pack('<H', 0)
    return b'VMAD' + struct.pack('<H', len(p)) + p


def main(argv):
    if len(argv) != 3:
        print('usage: attach_partyfavors_script.py <in.esp> <out.esp>')
        return 2
    d = open(argv[1], 'rb').read()
    edid, rec, g0, rsize = find_quest(d)
    at = edid[1] + 6 + edid[2]
    sub = build_vmad()
    out = bytearray(d)
    out[at:at] = sub
    struct.pack_into('<I', out, rec + 4, rsize + len(sub))
    struct.pack_into('<I', out, g0 + 4, u32(d, g0 + 4) + len(sub))
    fh = open(argv[2], 'wb')
    fh.write(bytes(out))
    fh.close()
    print('OK - VMAD attached (' + str(len(sub)) + ' bytes, right after EDID) -> ' + argv[2])
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
