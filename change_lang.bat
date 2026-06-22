@echo off

echo Aurthor Amir mahdi ghorbani (Ammighorbani)
echo mail: ammighorbani1385@gmail.com
echo phone: 09363896309

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
$c=(Get-Culture).Name; ^
if($c -eq 'en-US'){ ^
    Set-Culture fa-IR; ^
    Set-WinHomeLocation -GeoId 122; ^
} else { ^
    Set-Culture en-US; ^
    Set-WinHomeLocation -GeoId 244; ^
}; ^
Stop-Process -Name explorer -Force