@echo off
setlocal

rem =============================================================
rem  0_compile.bat - compile PartyFavors_Followers.psc without the CK UI
rem  BUILD.md flow: targets the Skyrim SE install on the Creation Kit
rem  machine. Auto-locates the vanilla Papyrus sources and the flags
rem  file under CKROOT. Edit CKROOT below if the install moved.
rem =============================================================

set "CKROOT=D:\SteamLibrary\steamapps\common\Skyrim Special Edition"
rem extra import dirs, separated by semicolons, e.g. ;C:\path\Scripts\Source
set "EXTRA_IMPORTS="

set "KIT=%~dp0"
set "SRC=%KIT%..\Scripts\Source"
set "STUBS=%KIT%stubs"
set "OUTDIR=%KIT%out"
set "PCC=%CKROOT%\Papyrus Compiler\PapyrusCompiler.exe"

echo === Papyrus compile kit (BUILD.md) ===
echo CK root     : %CKROOT%
echo compiler    : %PCC%
echo.
if not exist "%PCC%" (
    echo [FAIL] PapyrusCompiler.exe not found at:
    echo   %PCC%
    echo Edit CKROOT at the top of this bat if the install moved.
    pause
    exit /b 1
)

set "VSRC="
rem vanilla Papyrus sources: locate, never assume. Known SE CK layouts:
rem   Data\Scripts\Source   (flat layout)
rem   Data\Source\Scripts   (flags file seen here on this machine)
rem then: first Quest.psc anywhere under CKROOT.
if not defined VSRC if exist "%CKROOT%\Data\Scripts\Source\Quest.psc" set "VSRC=%CKROOT%\Data\Scripts\Source"
if not defined VSRC if exist "%CKROOT%\Data\Source\Scripts\Quest.psc" set "VSRC=%CKROOT%\Data\Source\Scripts"
if not defined VSRC for /f "delims=" %%F in ('dir /s /b "%CKROOT%\Quest.psc" 2^>nul') do (
    if not defined VSRC set "VSRC=%%~dpF"
)
if defined VSRC if "%VSRC:~-1%"=="\" set "VSRC=%VSRC:~0,-1%"
if not defined VSRC (
    echo [FAIL] no Quest.psc vanilla Papyrus source found anywhere under CKROOT.
    echo Steam's SE Creation Kit may ship the sources packed, for example as
    echo Scripts.rar in the game folder - extract that archive into the SE
    echo folder once, make sure Quest.psc exists on disk, then rerun this bat.
    pause
    exit /b 1
)
echo vanilla src : %VSRC%

set "FLAGS="
rem flags file: next to the sources first, then known spots, then any
rem *Papyrus*Flags*.flg, then any .flg at all.
if not defined FLAGS if exist "%VSRC%\TESV_Papyrus_Flags.flg" set "FLAGS=%VSRC%\TESV_Papyrus_Flags.flg"
if not defined FLAGS if exist "%VSRC%\TESV_PapyrusFlags.flg" set "FLAGS=%VSRC%\TESV_PapyrusFlags.flg"
if not defined FLAGS if exist "%CKROOT%\Data\Scripts\Source\TESV_Papyrus_Flags.flg" set "FLAGS=%CKROOT%\Data\Scripts\Source\TESV_Papyrus_Flags.flg"
if not defined FLAGS if exist "%CKROOT%\Data\Source\Scripts\TESV_Papyrus_Flags.flg" set "FLAGS=%CKROOT%\Data\Source\Scripts\TESV_Papyrus_Flags.flg"
if not defined FLAGS for /f "delims=" %%F in ('dir /s /b "%CKROOT%\*Papyrus*Flags*.flg" 2^>nul') do (
    if not defined FLAGS set "FLAGS=%%F"
)
if not defined FLAGS for /f "delims=" %%F in ('dir /s /b "%CKROOT%\*.flg" 2^>nul') do (
    if not defined FLAGS set "FLAGS=%%F"
)
if not defined FLAGS (
    echo [FAIL] no .flg flags file found anywhere under CKROOT.
    echo The Papyrus compiler needs one, normally TESV_Papyrus_Flags.flg.
    echo It ships inside the official Creation Kit package: extract it
    echo from the same package and drop it anywhere under CKROOT.
    pause
    exit /b 1
)
echo flags file  : %FLAGS%

for %%S in (Quest.psc Cell.psc ObjectReference.psc Actor.psc Debug.psc Form.psc TextureSet.psc Race.psc Game.psc) do (
    if exist "%VSRC%\%%S" (
        echo vanilla ok  : %%S
    ) else (
        echo [FAIL] missing vanilla source %%S in "%VSRC%"
        pause
        exit /b 1
    )
)

for %%S in (StorageUtil.psc PO3_SKSEFunctions.psc StringUtil.psc SkyrimNetApi.psc Cell.psc Form.psc ColorForm.psc ArmorAddon.psc FootstepSet.psc LightingTemplate.psc MaterialObject.psc SoundDescriptor.psc Art.psc Debris.psc) do (
    if exist "%STUBS%\%%S" (
        echo stub ok     : %%S
    ) else (
        echo [FAIL] missing stub %%S in "%STUBS%"
        echo Run this bat in place - the kit tree must stay intact.
        pause
        exit /b 1
    )
)

if not exist "%OUTDIR%" mkdir "%OUTDIR%"
if exist "%OUTDIR%\PartyFavors_Followers.pex" del "%OUTDIR%\PartyFavors_Followers.pex"
echo.
echo compiling PartyFavors_Followers.psc ...
"%PCC%" "%SRC%\PartyFavors_Followers.psc" -i="%STUBS%;%SRC%;%VSRC%%EXTRA_IMPORTS%" -o="%OUTDIR%" -f="%FLAGS%"
rem PapyrusCompiler.exe exits with code 0 even on failure:
rem success is decided by the produced .pex, not the exit code.
if not exist "%OUTDIR%\PartyFavors_Followers.pex" (
    echo.
    echo [FAIL] compilation produced no .pex - see the errors above.
    echo Send the full output back unchanged.
    pause
    exit /b 1
)
echo.
echo [OK] wrote %OUTDIR%\PartyFavors_Followers.pex
echo Next: run 1_ck_setup.bat, then CK - then 2_build_partyfavors.bat.
pause
