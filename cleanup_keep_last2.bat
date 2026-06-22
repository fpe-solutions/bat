@echo off

echo Aurthor Amir mahdi ghorbani (Ammighorbani)
echo mail: ammighorbani1385@gmail.com
echo phone: 09363896309

set "FOLDER=D:\Sepidar\Backup\Sepidar01"

echo Cleaning up...

for /f "skip=2 delims=" %%F in ('dir /o-d /a-d /b "%FOLDER%\*.*"') do (
    echo حذف فایل: %%F
    del "%FOLDER%\%%F"
)

echo Cleaning up is done!.
pause
