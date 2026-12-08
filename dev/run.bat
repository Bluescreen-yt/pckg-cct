@echo off
setlocal EnableExtensions

where craftos >nul 2>&1
if errorlevel 1 (
    >&2 echo CraftOS-PC is required. Install it and add craftos to PATH.
    exit /b 1
)

set "PCKG_TEST_ROOT=%TEMP%\pckg_test_%RANDOM%_%RANDOM%"
mkdir "%PCKG_TEST_ROOT%\0\app\pckg"
if errorlevel 1 exit /b 1

xcopy "%~dp0..\src\*" "%PCKG_TEST_ROOT%\0\app\pckg" /E /I /Y >nul
if errorlevel 1 exit /b 1

echo CraftOS-PC test directory: "%PCKG_TEST_ROOT%"
call craftos -i 0 -C "%PCKG_TEST_ROOT%"
exit /b %errorlevel%
