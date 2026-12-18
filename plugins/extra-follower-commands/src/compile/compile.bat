@echo off
setlocal

rem =============================================================
rem  compile.bat - compile REWorks_Followers.psc without the CK UI
rem  Paths pre-filled from the user's MO2 setup; edit CKMOD if moved.
rem =============================================================

set "CKMOD=C:\WabJk MGO 4RC4.1\mods\Creation Kit"
rem extra import dirs, separated by semicolons, e.g. ;C:\path\SKSE\Scripts\Source
set "EXTRA_IMPORTS="

set "KIT=%~dp0"
set "SRC=%KIT%..\Scripts\Source"
set "STUBS=%KIT%stubs"
set "OUTDIR=%KIT%out"
set "PCC=%CKMOD%\root\Papyrus Compiler\PapyrusCompiler.exe"

echo === Papyrus compile kit ===
echo CK mod folder : %CKMOD%
echo compiler      : %PCC%
echo import dirs   : %STUBS%;%SRC%;%CKMOD%\Source\Scripts%EXTRA_IMPORTS%
echo.

if not exist "%PCC%" (
    echo [FAIL] PapyrusCompiler.exe not found. Set CKMOD at the top.
    exit /b 1
)

set "FLAGS="
rem flags file search: known exact spots first, then any
rem *Papyrus*Flags*.flg spelling, then any .flg at all
if not defined FLAGS if exist "%CKMOD%\root\TESV_Papyrus_Flags.flg" set "FLAGS=%CKMOD%\root\TESV_Papyrus_Flags.flg"
if not defined FLAGS if exist "%CKMOD%\TESV_Papyrus_Flags.flg" set "FLAGS=%CKMOD%\TESV_Papyrus_Flags.flg"
if not defined FLAGS if exist "%CKMOD%\Source\Scripts\TESV_Papyrus_Flags.flg" set "FLAGS=%CKMOD%\Source\Scripts\TESV_Papyrus_Flags.flg"
for /f "delims=" %%F in ('dir /s /b "%CKMOD%\*Papyrus*Flags*.flg" 2^>nul') do (
    if not defined FLAGS set "FLAGS=%%F"
)
if not defined FLAGS for /f "delims=" %%F in ('dir /s /b "%CKMOD%\*.flg" 2^>nul') do (
    if not defined FLAGS set "FLAGS=%%F"
)
if not defined FLAGS (
    echo [FAIL] no .flg flags file found anywhere under the CK mod folder.
    echo The Papyrus compiler needs one, normally named TESV_Papyrus_Flags.flg
    echo or TESV_PapyrusFlags.flg - it ships inside the official CK package.
    echo Extract it from the same archive your CK came from and drop it
    echo anywhere under CKMOD.
    exit /b 1
)
echo flags file    : %FLAGS%

for %%S in (Quest.psc ObjectReference.psc Actor.psc Debug.psc Form.psc TextureSet.psc Race.psc) do (
    if exist "%CKMOD%\Source\Scripts\%%S" (
        echo vanilla ok    : %%S
    ) else (
        echo [FAIL] missing vanilla source %%S in "%CKMOD%\Source\Scripts"
        exit /b 1
    )
)

for %%S in (StorageUtil.psc PO3_SKSEFunctions.psc ColorForm.psc ArmorAddon.psc FootstepSet.psc LightingTemplate.psc MaterialObject.psc SoundDescriptor.psc Art.psc Debris.psc) do (
    if exist "%STUBS%\%%S" (
        echo stub ok       : %%S
    ) else (
        echo [FAIL] missing stub %%S in "%STUBS%"
        exit /b 1
    )
)

if not exist "%OUTDIR%" mkdir "%OUTDIR%"
if exist "%OUTDIR%\REWorks_Followers.pex" del "%OUTDIR%\REWorks_Followers.pex"

echo.
echo compiling REWorks_Followers.psc ...
"%PCC%" "%SRC%\REWorks_Followers.psc" -i="%STUBS%;%SRC%;%CKMOD%\Source\Scripts%EXTRA_IMPORTS%" -o="%OUTDIR%" -f="%FLAGS%"
rem PapyrusCompiler.exe exits with code 0 even when compilation fails,
rem so success is decided by the produced .pex file, not the exit code.
if not exist "%OUTDIR%\REWorks_Followers.pex" (
    echo.
    echo [FAIL] compilation produced no .pex - see the errors above.
    echo Send the full output back unchanged.
    exit /b 1
)
echo.
echo [OK] wrote %OUTDIR%\REWorks_Followers.pex
echo copy it to Data\Scripts\ of your REWorks mod, then build REWorks.esp per BUILD.md
