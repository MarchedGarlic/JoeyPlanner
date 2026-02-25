@echo off
echo Stopping JoeyPlanner servers...

REM Kill Java (backend)
taskkill /f /fi "WINDOWTITLE eq JoeyPlanner Backend" >nul 2>&1
for /f "tokens=1" %%p in ('wmic process where "commandline like '%%joeyplanner%%' and name='java.exe'" get processid 2^>nul ^| findstr /r "[0-9]"') do (
    taskkill /f /pid %%p >nul 2>&1
)

REM Kill Node (frontend)
taskkill /f /fi "WINDOWTITLE eq JoeyPlanner Frontend" >nul 2>&1

echo Done. Servers stopped.
pause
