@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ===Git: save and send to labs===
echo.

set /p text=Commit message: 
set /p author=Your name: 
set /p mail=Your email: 

if "%text%"=="" (
    echo Commit message is empty.
    pause
    exit /b 1
)

rem --- Запись конфига ---
set "GITCFG=%USERPROFILE%\.gitconfig"
if not "%author%"=="" git config --file "%GITCFG%" user.name "%author%"
if not "%mail%"==""   git config --file "%GITCFG%" user.email "%mail%"

echo.
echo Saving changes...
git add .

echo Making commit...
git -c user.name="%author%" -c user.email="%mail%" commit -m "%text%"

echo Sending to GitHub (labs)...
rem --- Жестко указываем адрес и ветку ---
git push https://github.com/egorscheglov8282-bot/labs.git main

if errorlevel 1 (
    echo.
    echo [ОШИБКА] Не удалось отправить.
    echo 1. Если просит пароль - вводи токен (Personal Access Token).
    echo 2. Если пишет "rejected" - на GitHub есть новые файлы, нужно сделать git pull.
) else (
    echo.
    echo Успешно отправлено в labs!
)

pause