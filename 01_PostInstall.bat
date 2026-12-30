@echo off
cd %systemroot%\system32
call :IsAdmin

echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------CHECK DISK PERMISSIONS-------------------------------
echo ---------------------------------------------------------------------------------
echo:
:TAKEOWN
set /P c="Perform takeown(y/n) "

if /I "%c%" NEQ "y" if /I  "%c%" NEQ "n" goto :TAKEOWN

if /I "%c%" EQU "y" goto :NEXT
if /I "%c%" EQU "n" goto :SKIP

:NEXT
takeown /f D:\ /a /r /d y
icacls D:\ /grant Administrators:F /t /c

:SKIP
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------RESTORE BACKUPS--------------------------------------
echo ---------------------------------------------------------------------------------
echo:
powershell.exe Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope LocalMachine
start /wait "" powershell "C:\Files\01_Restore.ps1"
pause
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------INSTALL DRIVERS--------------------------------------
echo ---------------------------------------------------------------------------------
echo:
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d 1 /f
start /wait explorer.exe "D:\01_Windows\03_Drivers\Devices\PC\"
pause
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------UPDATE SYSTEM----------------------------------------
echo ---------------------------------------------------------------------------------
echo:
start "" "C:\BATCH\update.url"
echo:
echo ---Then reboot system and launch 02_PostInstall.bat---
pause

:IsAdmin
Reg.exe query "HKU\S-1-5-19\Environment"
If Not %ERRORLEVEL% EQU 0 (
 Cls & Echo You must have administrator rights to continue ... 
 Pause & Exit
)
Cls
goto:eof
