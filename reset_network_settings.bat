@echo off

echo Aurthor Amir mahdi ghorbani (Ammighorbani)
echo mail: ammighorbani1385@gmail.com
echo phone: 09363896309

echo.
echo ==========================================================
echo       Reseting network settings..
echo ==========================================================
echo.

:: 1. Reset Winsock
netsh winsock reset

:: 2. Reset TCP/IP Stack
netsh int ip reset

:: 3. Reset Firewall
netsh advfirewall reset

:: 4. Flush DNS
ipconfig /flushdns

:: 5. Release and Renew IP
ipconfig /release
ipconfig /renew

:: 6. Reset Route Table
route -f

:: 7. Reset ARP Cache
arp -d *

:: 8. Reset Proxy Settings
netsh winhttp reset proxy

:: 9. Network Stack Reset (Windows 10/11)
netcfg -d

echo.
echo ==========================================================
echo      Settings done!, System will be restart.
echo ==========================================================
echo.
pause
shutdown /r /t 5