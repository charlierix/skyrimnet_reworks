@echo off
setlocal

rem =============================================================
rem  2_build_partyfavors.bat - assemble the PartyFavors MO2 mod folder
rem  Run AFTER 0_compile.bat + 1_ck_setup.bat and your CK work
rem  (Quick build step 3). CK 1.7.x has no Save As - File > Save
rem  writes your work into Data\Starter.esp in place, and this
rem  bat ships it as PartyFavors.esp.
rem =============================================================

set "CKROOT=D:\SteamLibrary\steamapps\common\Skyrim Special Edition"
for %%I in ("%~dp0..") do set "KIT=%%~fI"
set "OUT=%KIT%\PartyFavors"

echo === Build PartyFavors mod folder ===
echo kit root : %KIT%
echo SE root  : %CKROOT%
echo.

if not exist "%CKROOT%\Data" (
    echo [FAIL] SE Data folder not found - edit CKROOT at the top of this bat.
    pause
    exit /b 1
)

rem -- find the step-3 save: File > Save writes Data\Starter.esp in
rem    place; a renamed Data\PartyFavors.esp is accepted too. The file
rem    must carry the script - that is the Add. --
set "ESPSRC="
set "ESPNOTE="
if exist "%CKROOT%\Data\Starter.esp" (
    findstr /m /c:"PartyFavors_Followers" "%CKROOT%\Data\Starter.esp" >nul
    if not errorlevel 1 (
        set "ESPSRC=%CKROOT%\Data\Starter.esp"
        set "ESPNOTE=Starter.esp, saved in place by CK - ships as PartyFavors.esp"
    )
)
if not defined ESPSRC if exist "%CKROOT%\Data\PartyFavors.esp" (
    findstr /m /c:"PartyFavors_Followers" "%CKROOT%\Data\PartyFavors.esp" >nul
    if not errorlevel 1 (
        set "ESPSRC=%CKROOT%\Data\PartyFavors.esp"
        set "ESPNOTE=PartyFavors.esp"
    )
)
if not defined ESPSRC (
    echo [FAIL] no esp with the script attached in the SE Data folder.
    echo Checked Data\Starter.esp and Data\PartyFavors.esp.
    echo - Starter.esp present without the script: the Add was skipped.
    echo - no Starter.esp at all: step 3 was never saved.
echo - this kit renamed the pack 2026-12-22: an older Data\Starter.esp carries
echo   the previous script name - let 1_ck_setup.bat refresh it, redo the Add, Save.
    echo Finish Quick build step 3 - Add, then File - Save - and rerun.
    pause
    exit /b 1
)
echo esp source : %ESPSRC%
echo   %ESPNOTE%
echo.

rem -- validate the esp BEFORE anything is deleted --
findstr /m /c:"PartyFavors_QST" "%ESPSRC%" >nul
if errorlevel 1 (
    echo [FAIL] %ESPSRC% has no PartyFavors_QST.
    echo Do CK Quick build step 3, then rerun this bat.
    pause
    exit /b 1
)

rem -- pre-check every kit piece BEFORE deleting anything --
set "MISSING="
if not exist "%~dp0out\PartyFavors_Followers.pex" set "MISSING=%MISSING% compile\out\PartyFavors_Followers.pex"
if not exist "%KIT%\Scripts\Source\PartyFavors_Followers.psc" set "MISSING=%MISSING% Scripts\Source\PartyFavors_Followers.psc"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\manifest.json" set "MISSING=%MISSING% SKSE manifest.json"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\spawnrabbit.yaml" set "MISSING=%MISSING% SKSE actions\spawnrabbit.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\pf_spawn.yaml" set "MISSING=%MISSING% SKSE actions\pf_spawn.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\pf_modify.yaml" set "MISSING=%MISSING% SKSE actions\pf_modify.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\pf_send.yaml" set "MISSING=%MISSING% SKSE actions\pf_send.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\setnpcscale.yaml" set "MISSING=%MISSING% SKSE actions\setnpcscale.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\setnearbynpcscales.yaml" set "MISSING=%MISSING% SKSE actions\setnearbynpcscales.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\sendsubliminalthought.yaml" set "MISSING=%MISSING% SKSE actions\sendsubliminalthought.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\spawncreature.yaml" set "MISSING=%MISSING% SKSE actions\spawncreature.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\spawnperson.yaml" set "MISSING=%MISSING% SKSE actions\spawnperson.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\freezenpc.yaml" set "MISSING=%MISSING% SKSE actions\freezenpc.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\resumenpc.yaml" set "MISSING=%MISSING% SKSE actions\resumenpc.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\freezenearbynpcs.yaml" set "MISSING=%MISSING% SKSE actions\freezenearbynpcs.yaml"
if not exist "%KIT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\resumenearbynpcs.yaml" set "MISSING=%MISSING% SKSE actions\resumenearbynpcs.yaml"
if defined MISSING (
    echo [FAIL] missing pieces - nothing deleted, nothing copied:
    echo   %MISSING%
    echo If the compiled .pex is listed, run 0_compile.bat first.
    pause
    exit /b 1
)

rem -- wipe and recreate --
if exist "%OUT%" rmdir /s /q "%OUT%"
if exist "%OUT%" (
    echo [FAIL] could not remove the old PartyFavors folder - an Explorer
    echo window is likely holding it open. Close it and run again.
    pause
    exit /b 1
)
mkdir "%OUT%"

rem -- esp - ships as PartyFavors.esp whatever the source file was named --
copy /y "%ESPSRC%" "%OUT%\PartyFavors.esp" >nul
if not exist "%OUT%\PartyFavors.esp" goto copyfail

rem -- every built script from compile out --
mkdir "%OUT%\Scripts"
xcopy /e /i /y /q "%~dp0out" "%OUT%\Scripts" >nul
if not exist "%OUT%\Scripts\PartyFavors_Followers.pex" goto copyfail

rem -- every .psc source - future scripts ride along --
xcopy /e /i /y /q "%KIT%\Scripts\Source" "%OUT%\Scripts\Source" >nul
if not exist "%OUT%\Scripts\Source\PartyFavors_Followers.psc" goto copyfail

rem -- the whole SKSE action tree - future YAMLs ride along --
xcopy /e /i /y /q "%KIT%\SKSE" "%OUT%\SKSE" >nul
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\manifest.json" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\spawnrabbit.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\pf_spawn.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\pf_modify.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\pf_send.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\setnpcscale.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\setnearbynpcscales.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\sendsubliminalthought.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\spawncreature.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\spawnperson.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\freezenpc.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\resumenpc.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\freezenearbynpcs.yaml" goto copyfail
if not exist "%OUT%\SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\resumenearbynpcs.yaml" goto copyfail

echo.
echo [OK] built %OUT%
echo Next: copy this whole folder to the VR PC - BUILD.md Quick build step 5.
pause
exit /b 0

:copyfail
echo.
echo [FAIL] a copy step did not land - see the messages above.
pause
exit /b 1
