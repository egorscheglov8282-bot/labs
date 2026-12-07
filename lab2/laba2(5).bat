@echo off 
@echo vvod min \/ max
@echo exit == "-"
set /p A=num: 
if "%A%"=="-" exit 
set min=%A%  
set max=%A%  

:loop 
set /p A=num: 
if "%A%"=="-" goto end 
if %A% LSS %min% set min=%A% 
if %A% GTR %max% set max=%A% 
goto loop 

:end
echo min=%min% 
echo max=%max% 