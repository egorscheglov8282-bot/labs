@echo off 
set /p poisk1=poisk1:
set /p poisk2=poisk2:
for %%A in ("%poisk1%\*") do if exist "%poisk2%\%%~nxA" echo %%~nxA 