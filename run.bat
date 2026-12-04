@echo off
scoop bucket list | findstr /i "myapps" >nul || scoop bucket add myapps https://github.com/BobbyBoyGaming/mybucket
for /f "usebackq tokens=*" %%a in ("%~dp0apps.txt") do (
    if not "%%a"=="" (
        if not "%%~a"=="#" (
            echo Installing %%a...
            scoop install "%%a"
        )
    )
)
pause   