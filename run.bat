@echo off
for /f "usebackq tokens=*" %%a in ("%~dp0apps.txt") do (
    if not "%%a"=="" (
        if not "%%~a"=="#" (
            echo Installing %%a...
            scoop install "%%a"
        )
    )
)
pause   