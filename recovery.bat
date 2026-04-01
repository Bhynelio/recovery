@echo off
title RECOVERY (ADMINISTRATOR) 
color 05
:recovery
cls
mode con: cols=80 lines=25
echo ÛÛÛÛÛÛป ÛÛÛÛÛÛÛป ÛÛÛÛÛÛป ÛÛÛÛÛÛป ÛÛป   ÛÛปÛÛÛÛÛÛÛปÛÛÛÛÛÛป ÛÛป   ÛÛป
echo ÛÛษออÛÛปÛÛษออออผÛÛษออออผÛÛษอออÛÛปÛÛบ   ÛÛบÛÛษออออผÛÛษออÛÛปศÛÛป ÛÛษผ
echo ÛÛÛÛÛÛษผÛÛÛÛÛป  ÛÛบ     ÛÛบ   ÛÛบÛÛบ   ÛÛบÛÛÛÛÛป  ÛÛÛÛÛÛษผ ศÛÛÛÛษผ 
echo ÛÛษออÛÛปÛÛษออผ  ÛÛบ     ÛÛบ   ÛÛบศÛÛป ÛÛษผÛÛษออผ  ÛÛษออÛÛป  ศÛÛษผ  
echo ÛÛบ  ÛÛบÛÛÛÛÛÛÛปศÛÛÛÛÛÛปศÛÛÛÛÛÛษผ ศÛÛÛÛษผ ÛÛÛÛÛÛÛปÛÛบ  ÛÛบ   ÛÛบ   
echo ศอผ  ศอผศออออออผ ศอออออผ ศอออออผ   ศอออผ  ศออออออผศอผ  ศอผ   ศอผ   
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo Type help to view commands
:Lrecovery
set Lcmd=0
set /p Lcmd="> "
if "%Lcmd%"=="help" goto help
if "%Lcmd%"=="r_u" goto restore/update
if "%Lcmd%"=="boot" goto boot
if "%Lcmd%"=="cls" goto recovery
if "%Lcmd%"=="0" goto Lrecovery
if "%Lcmd%"=="update" goto Urecovery
echo such command does not exist
goto Lrecovery
:help
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         HELP MENU                            บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                              บ
echo บ   cls     - Clear screen                                     บ
echo บ   r_u     - Recovery / Update                                บ
echo บ   boot    - System startup                                   บ
echo บ   update  - update RECOVERY                                  บ
echo บ                                                              บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
goto Lrecovery
:restore/update
cls
echo ÛÛปÛÛÛป   ÛÛปÛÛÛÛÛÛÛปÛÛÛÛÛÛÛÛป ÛÛÛÛÛป ÛÛป     ÛÛป     ÛÛÛÛÛÛÛปÛÛÛÛÛÛป
echo ÛÛบÛÛÛÛป  ÛÛบÛÛษออออผศออÛÛษออผÛÛษออÛÛปÛÛบ     ÛÛบ     ÛÛษออออผÛÛษออÛÛป
echo ÛÛบÛÛษÛÛป ÛÛบÛÛÛÛÛÛÛป   ÛÛบ   ÛÛÛÛÛÛÛบÛÛบ     ÛÛบ     ÛÛÛÛÛป  ÛÛÛÛÛÛษผ
echo ÛÛบÛÛบศÛÛปÛÛบศออออÛÛบ   ÛÛบ   ÛÛษออÛÛบÛÛบ     ÛÛบ     ÛÛษออผ  ÛÛษออÛÛป
echo ÛÛบÛÛบ ศÛÛÛÛบÛÛÛÛÛÛÛบ   ÛÛบ   ÛÛบ  ÛÛบÛÛÛÛÛÛÛปÛÛÛÛÛÛÛปÛÛÛÛÛÛÛปÛÛบ  ÛÛบ
echo ศอผศอผ  ศอออผศออออออผ   ศอผ   ศอผ  ศอผศออออออผศออออออผศออออออผศอผ  ศอผ
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
set /p choice="enter the name of the parameter> "
if "%choice%"=="module" goto install_module
if "%choice%"=="recovery" goto install_recovery
goto restore/update
:install_module
mode con: cols=85 lines=30
setlocal enabledelayedexpansion

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  0%%            บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
timeout /t 1 /nobreak >nul

set "SOURCE=https://github.com/Bhynelio/moduleBAT/archive/refs/heads/main.zip"
set "TEMP_ZIP=%temp%\moduleBAT_temp.zip"
set "EXTRACT_DIR=%temp%\moduleBAT_extract"
set "CURRENT_DIR=%~dp0"
set "SYSTEM42_DIR=%CURRENT_DIR%system42"

if not exist "%EXTRACT_DIR%" mkdir "%EXTRACT_DIR%"

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  10%%            บ
echo บ   [*] Downloading files...                                               บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

powershell -Command "Invoke-WebRequest -Uri '%SOURCE%' -OutFile '%TEMP_ZIP%'" >nul 2>&1

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  30%%            บ
echo บ   [*] Extracting archive...                                              บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

powershell -Command "Expand-Archive -Path '%TEMP_ZIP%' -DestinationPath '%EXTRACT_DIR%' -Force" >nul 2>&1

for /d %%i in ("%EXTRACT_DIR%\moduleBAT-*") do set "MODULE_DIR=%%i"

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  50%%            บ
echo บ   [*] Installing to current directory...                                 บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

xcopy "%MODULE_DIR%\*" "%CURRENT_DIR%" /E /I /Y >nul 2>&1
set "LOG1=  - Installed to: %CURRENT_DIR%"

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  70%%            บ
echo บ   [*] Installing to system42 directory...                                บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

if not exist "%SYSTEM42_DIR%" mkdir "%SYSTEM42_DIR%"
xcopy "%MODULE_DIR%\*" "%SYSTEM42_DIR%" /E /I /Y >nul 2>&1
set "LOG2=  - Installed to: %SYSTEM42_DIR%"

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  90%%            บ
echo บ   [*] Cleaning up temporary files...                                     บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

del "%TEMP_ZIP%" >nul 2>&1
rmdir /s /q "%EXTRACT_DIR%" >nul 2>&1

cls
echo.
echo ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
echo บ                         MODULEBAT INSTALLER                              บ
echo ฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออน
echo บ                                                                          บ
echo บ   [ฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒฒ]  100%%          บ
echo บ   [?] INSTALLATION COMPLETE!                                             บ
echo บ                                                                          บ
echo ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
echo.
echo ============================================================================
echo  INSTALLATION LOG
echo ============================================================================
echo [!] Files copied successfully:
echo %LOG1%
echo %LOG2%
echo.
echo [!] Files installed:
dir "%CURRENT_DIR%*.exe" /b 2>nul
echo.
echo ============================================================================
echo.
echo Press any key to continue...
pause >nul

goto recovery

:install_recovery
cls
echo Installing Recovery System...
timeout /t 2 >nul
goto recovery

:boot
start start.bat
exit

:Urecovery
start recovery_updater.bat
exit