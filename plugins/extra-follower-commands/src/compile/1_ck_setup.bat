@echo off
setlocal

rem =============================================================
rem  1_ck_setup.bat - deploy kit script files into the SE install
rem  so Creation Kit can find and compile them. Safe to rerun.
rem  Starter.esp is installed or refreshed, but a copy that
rem  already carries the attached script is never overwritten.
rem =============================================================

set "CKROOT=D:\SteamLibrary\steamapps\common\Skyrim Special Edition"
for %%I in ("%~dp0..") do set "KIT=%%~fI"

echo === CK setup: deploy script files and Starter.esp ===
echo kit root : %KIT%
echo SE root  : %CKROOT%
echo.

if not exist "%CKROOT%\Data" (
    echo [FAIL] SE Data folder not found - edit CKROOT at the top of this bat.
    pause
    exit /b 1
)

tasklist /FI "IMAGENAME eq CreationKit.exe" 2>nul | find /I "CreationKit.exe" >nul
if not errorlevel 1 (
    echo WARNING: CreationKit.exe is running right now.
    echo The CK Data list is built once at launch - close CK completely
    echo and start it again only AFTER this bat finishes.
    echo.
)

set "MISSING="
if not exist "%~dp0out\PartyFavors_Followers.pex" set "MISSING=%MISSING% compile\out\PartyFavors_Followers.pex"
if not exist "%KIT%\Scripts\Source\PartyFavors_Followers.psc" set "MISSING=%MISSING% Scripts\Source\PartyFavors_Followers.psc"
if not exist "%~dp0stubs\StorageUtil.psc" set "MISSING=%MISSING% stubs\StorageUtil.psc"
if not exist "%~dp0stubs\PO3_SKSEFunctions.psc" set "MISSING=%MISSING% stubs\PO3_SKSEFunctions.psc"
if not exist "%~dp0stubs\StringUtil.psc" set "MISSING=%MISSING% stubs\StringUtil.psc"
if not exist "%~dp0stubs\SkyrimNetApi.psc" set "MISSING=%MISSING% stubs\SkyrimNetApi.psc"
if not exist "%~dp0stubs\Cell.psc" set "MISSING=%MISSING% stubs\Cell.psc"
if not exist "%~dp0stubs\Form.psc" set "MISSING=%MISSING% stubs\Form.psc"
if not exist "%KIT%\Starter.esp" set "MISSING=%MISSING% Starter.esp"
if defined MISSING (
    echo [FAIL] missing pieces - run 0_compile.bat first if the .pex is listed:
    echo   %MISSING%
    pause
    exit /b 1
)

if not exist "%CKROOT%\Data\Scripts" mkdir "%CKROOT%\Data\Scripts"
if not exist "%CKROOT%\Data\Scripts\Source" mkdir "%CKROOT%\Data\Scripts\Source"
if not exist "%CKROOT%\Data\Source\Scripts" mkdir "%CKROOT%\Data\Source\Scripts"

rem -- bridge the vanilla Papyrus sources when they only live in Data\Source\Scripts --
if not exist "%CKROOT%\Data\Scripts\Source\Quest.psc" if exist "%CKROOT%\Data\Source\Scripts\Quest.psc" (
    echo bridging vanilla Papyrus sources into Data\Scripts\Source ...
    xcopy "%CKROOT%\Data\Source\Scripts\*.psc" "%CKROOT%\Data\Scripts\Source" /y /q >nul
    if not exist "%CKROOT%\Data\Scripts\Source\Quest.psc" goto copyfail
    if exist "%CKROOT%\Data\Source\Scripts\*.flg" copy /y "%CKROOT%\Data\Source\Scripts\*.flg" "%CKROOT%\Data\Scripts\Source" >nul
)

copy /y "%~dp0out\PartyFavors_Followers.pex" "%CKROOT%\Data\Scripts" >nul
if not exist "%CKROOT%\Data\Scripts\PartyFavors_Followers.pex" goto copyfail

copy /y "%KIT%\Scripts\Source\PartyFavors_Followers.psc" "%CKROOT%\Data\Scripts\Source" >nul
copy /y "%~dp0stubs\StorageUtil.psc" "%CKROOT%\Data\Scripts\Source" >nul
copy /y "%~dp0stubs\PO3_SKSEFunctions.psc" "%CKROOT%\Data\Scripts\Source" >nul
copy /y "%~dp0stubs\StringUtil.psc" "%CKROOT%\Data\Scripts\Source" >nul
copy /y "%~dp0stubs\SkyrimNetApi.psc" "%CKROOT%\Data\Scripts\Source" >nul
copy /y "%KIT%\Scripts\Source\PartyFavors_Followers.psc" "%CKROOT%\Data\Source\Scripts" >nul
copy /y "%~dp0stubs\StorageUtil.psc" "%CKROOT%\Data\Source\Scripts" >nul
copy /y "%~dp0stubs\PO3_SKSEFunctions.psc" "%CKROOT%\Data\Source\Scripts" >nul
copy /y "%~dp0stubs\StringUtil.psc" "%CKROOT%\Data\Source\Scripts" >nul
copy /y "%~dp0stubs\SkyrimNetApi.psc" "%CKROOT%\Data\Source\Scripts" >nul
rem -- compile shadows for SKSE-era Papyrus natives: Cell GetNumRefs / GetNthRef
rem    and Form GetName. The vanilla CK sources never declared these functions.
rem    Copy the kit shadow ONLY when the machine copy lacks the marker function,
rem    so an already-extended or hand-customized source file is never overwritten;
rem    a missing file also installs - findstr just fails and the copy lands fresh.
findstr /m /c:"GetNumRefs" "%CKROOT%\Data\Scripts\Source\Cell.psc" >nul 2>nul
if errorlevel 1 copy /y "%~dp0stubs\Cell.psc" "%CKROOT%\Data\Scripts\Source\Cell.psc" >nul
findstr /m /c:"GetNumRefs" "%CKROOT%\Data\Source\Scripts\Cell.psc" >nul 2>nul
if errorlevel 1 copy /y "%~dp0stubs\Cell.psc" "%CKROOT%\Data\Source\Scripts\Cell.psc" >nul
findstr /m /c:"GetName" "%CKROOT%\Data\Scripts\Source\Form.psc" >nul 2>nul
if errorlevel 1 copy /y "%~dp0stubs\Form.psc" "%CKROOT%\Data\Scripts\Source\Form.psc" >nul
findstr /m /c:"GetName" "%CKROOT%\Data\Source\Scripts\Form.psc" >nul 2>nul
if errorlevel 1 copy /y "%~dp0stubs\Form.psc" "%CKROOT%\Data\Source\Scripts\Form.psc" >nul
if not exist "%CKROOT%\Data\Scripts\Source\Cell.psc" goto copyfail
if not exist "%CKROOT%\Data\Source\Scripts\Cell.psc" goto copyfail
if not exist "%CKROOT%\Data\Scripts\Source\Form.psc" goto copyfail
if not exist "%CKROOT%\Data\Source\Scripts\Form.psc" goto copyfail
if not exist "%CKROOT%\Data\Source\Scripts\PartyFavors_Followers.psc" goto copyfail
rem -- retire the pack name used before 2026-12-22 so the CK Add list stays unambiguous --
if exist "%CKROOT%\Data\Scripts\REWorks_Followers.pex" del "%CKROOT%\Data\Scripts\REWorks_Followers.pex"
if exist "%CKROOT%\Data\Scripts\Source\REWorks_Followers.psc" del "%CKROOT%\Data\Scripts\Source\REWorks_Followers.psc"
if exist "%CKROOT%\Data\Source\Scripts\REWorks_Followers.psc" del "%CKROOT%\Data\Source\Scripts\REWorks_Followers.psc"

rem -- Starter.esp: install or refresh the launchpad shell, but never
rem    touch a copy that already carries the attached script --
set "STARTER_MSG=Starter.esp installed or refreshed"
rem -- rename migration: a Data Starter.esp still carrying the previous pack name loses its protection --
if exist "%CKROOT%\Data\Starter.esp" findstr /m /c:"REWorks" "%CKROOT%\Data\Starter.esp" >nul
if not errorlevel 1 del "%CKROOT%\Data\Starter.esp"
if exist "%CKROOT%\Data\Starter.esp" (
    findstr /m /c:"PartyFavors_Followers" "%CKROOT%\Data\Starter.esp" >nul
    if not errorlevel 1 set "STARTER_MSG=Starter.esp kept - it already has your CK work"
)
if not "%STARTER_MSG%"=="Starter.esp kept - it already has your CK work" copy /y "%KIT%\Starter.esp" "%CKROOT%\Data\Starter.esp" >nul
if not exist "%CKROOT%\Data\Starter.esp" goto copyfail

echo.
echo [OK] deployed into the SE install.
echo %STARTER_MSG%
echo Next: close CK if it is open, start it, then Quick build step 3.
echo After the script Add, File - Save saves your work into
echo Data\Starter.esp in place - then run 2_build_partyfavors.bat.
pause
exit /b 0

:copyfail
echo.
echo [FAIL] a copy step did not land - see the messages above.
pause
exit /b 1
