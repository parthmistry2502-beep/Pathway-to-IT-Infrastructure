@echo off
ipconfig
set /p "IP=Enter your Wi-Fi IPv4 address: "
set /p "GW=Enter your Wi-Fi default gateway: "
(
echo Shreeji Pharmacy - Ping Ladder Test
echo.
echo ping -n 4 127.0.0.1
ping -n 4 127.0.0.1
echo.
echo ping -n 4 %IP%
ping -n 4 %IP%
echo.
echo ping -n 4 %GW%
ping -n 4 %GW%
echo.
echo ping -n 4 example.com
ping -n 4 example.com
echo.
echo ping -n 4 192.0.2.1
ping -n 4 192.0.2.1
) > "%~dp0pharmacy_ping_ladder.txt" 2>&1
echo Report saved beside this batch file.
pause
