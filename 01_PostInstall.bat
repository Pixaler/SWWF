@echo off
cd %systemroot%\system32
call :IsAdmin

echo
echo---------------------------------------------------------------------------------
echo----------------------------RESTORE BACKUPS--------------------------------------
echo---------------------------------------------------------------------------------
echo
start /wait "" powershell "C:\Files\01_Restore.ps1"
pause
echo
echo---------------------------------------------------------------------------------
echo----------------------------INSTALL DRIVERS--------------------------------------
echo---------------------------------------------------------------------------------
echo
start /wait explorer.exe "D:\01_Windows\03_Drivers\Devices\PC\"
pause
echo
echo---------------------------------------------------------------------------------
echo----------------------------UPDATE SYSTEM----------------------------------------
echo---------------------------------------------------------------------------------
echo
start "" "C:\BATCH\update.url"
echo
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
