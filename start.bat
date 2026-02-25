@echo off
echo ========================================
echo   Starting JoeyPlanner
echo ========================================
echo.

REM Auto-detect JAVA_HOME if not set
if "%JAVA_HOME%"=="" (
    if exist "C:\Program Files\Java\jdk-25" (
        set "JAVA_HOME=C:\Program Files\Java\jdk-25"
        echo [INFO] JAVA_HOME set to %JAVA_HOME%
    ) else (
        echo [ERROR] JAVA_HOME is not set and could not be auto-detected.
        echo         Please set JAVA_HOME to your JDK installation directory.
        pause
        exit /b 1
    )
)

echo [1/2] Starting backend on http://localhost:8080 ...
start "JoeyPlanner Backend" cmd /k "cd /d %~dp0backend && .\mvnw.cmd spring-boot:run"

echo [2/2] Starting frontend on http://localhost:5173 ...
start "JoeyPlanner Frontend" cmd /k "cd /d %~dp0frontend && npm run dev"

echo.
echo ========================================
echo   Both servers are starting!
echo   Backend:  http://localhost:8080
echo   Frontend: http://localhost:5173
echo ========================================
echo.
echo You can close this window. The servers
echo are running in their own windows.
pause
