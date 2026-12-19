@echo off
set "LOG=%~dp0pharmacy_path_compare.txt"
echo Connect to your HOME Wi-Fi.
pause
(
echo Shreeji Pharmacy - Network Path Comparison
echo ==========================================
echo Network 1: Home Wi-Fi
echo.
echo ipconfig
ipconfig
echo.
echo tracert -d example.com
tracert -d example.com
) > "%LOG%" 2>&1
echo Disconnect from home Wi-Fi and connect to your phone hotspot.
echo Ensure mobile data is ON.
pause
(
echo.
echo Network 2: Phone Hotspot
echo.
echo ipconfig
ipconfig
echo.
echo tracert -d example.com
tracert -d example.com
) >> "%LOG%" 2>&1
echo Report saved to "%LOG%"
echo Verify that hop 1 matches the Wi-Fi default gateway in each trace.
pause
