@echo off
pushd "%~dp0" || exit /b 1
if not exist "bin\tailwindcss.exe" (
    echo Save tailwindcss-windows-x64.exe as bin\tailwindcss.exe from
    echo https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5
    popd
    pause
    exit /b 1
)
bin\tailwindcss.exe -i style.css -o output.css --watch
if errorlevel 1 pause
popd
