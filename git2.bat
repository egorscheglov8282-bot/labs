echo ===Git: save and send==
echo.

set /p text=Commit message: 
set /p author=Your name: 
set /p mail=Your email: 

if "%text%"=="" (
    echo Commit message is empty.
    pause
    exit /b 1
)

git config user.name "%author%"
git config user.email "%mail%"

echo.
echo Saving changes
git add .
git commit -m "%text%"

echo Send to GitHub
git push

echo Finished
pause