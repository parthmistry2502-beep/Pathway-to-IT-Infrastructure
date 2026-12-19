@echo off
ipconfig
set /p "GW=Enter your phone hotspot default gateway: "
echo Switch OFF mobile data but keep the hotspot enabled.
pause
set "LOG=%~dp0pharmacy_fault_log.txt"
(
echo Shreeji Pharmacy - Network Fault Log
echo Phase 1: Mobile data OFF
echo.
echo ping -n 4 %GW%
ping -n 4 %GW%
echo.
echo ping -n 4 example.com
ping -n 4 example.com
echo.
echo nslookup example.com
nslookup example.com
) > "%LOG%" 2>&1
echo Switch mobile data back ON and wait for internet connectivity.
pause
(
echo.
echo Phase 2: Mobile data ON
echo ping -n 4 example.com
ping -n 4 example.com
) >> "%LOG%" 2>&1
echo Report saved to "%LOG%"
pause
