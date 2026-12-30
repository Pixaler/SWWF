@echo off
cd %systemroot%\system32
call :IsAdmin

echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------SET DEFAULT PROGRAM--------------------------------------
echo ---------------------------------------------------------------------------------
echo:
start /wait explorer.exe "C:\BATCH\!shit\!files"
pause
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------HDR CALIBRATION TOOLS--------------------------------
echo ---------------------------------------------------------------------------------
echo:
start "" "C:\PortableApps\Raven\Raven.exe"
pause
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------DEVICE MANAGER POWER---------------------------------
echo ---------------------------------------------------------------------------------
echo:
mmc devmgmt.msc
pause
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------INSTALL APPS-----------------------------------------
echo ---------------------------------------------------------------------------------
echo:
echo ---Gaming---
start /wait explorer.exe "D:\01_Windows\02_Programs\!Main\01_Games"
pause
echo:
echo ---Music---
start /wait explorer.exe "D:\01_Windows\02_Programs\!Main\02_VST"
pause
echo:
echo ---------------------------------------------------------------------------------
echo ----------------------------CHECK STARTUP APPS-----------------------------------
echo ---------------------------------------------------------------------------------
echo:
start "" "C:\BATCH\autoruns.bat"
pause
echo:

:IsAdmin
Reg.exe query "HKU\S-1-5-19\Environment"
If Not %ERRORLEVEL% EQU 0 (
 Cls & Echo You must have administrator rights to continue ... 
 Pause & Exit
)
Cls
goto:eof
