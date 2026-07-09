@echo off
chcp 65001 >nul
set ROOT=%~dp0
set ASPNETCORE_ENVIRONMENT=Development

echo ============================================
echo  Yuretskaya - запуск приложений
echo  Режим: Development (подробные ошибки)
echo ============================================
echo.

echo [1/3] Starting Yuretskaya.API on https://localhost:7002 ...
start "Yuretskaya.API" cmd /k "cd /d %ROOT%Yuretskaya.API && set ASPNETCORE_ENVIRONMENT=Development && set ASPNETCORE_URLS=https://localhost:7002;http://localhost:5002 && dotnet Yuretskaya.API.dll"

echo Waiting for API to start...
timeout /t 5 /nobreak >nul

echo [2/3] Starting Yuretskaya.UI on https://localhost:7001 ...
start "Yuretskaya.UI" cmd /k "cd /d %ROOT%Yuretskaya.UI && set ASPNETCORE_ENVIRONMENT=Development && set ASPNETCORE_URLS=https://localhost:7001;http://localhost:5001 && dotnet Yuretskaya.UI.dll"

timeout /t 2 /nobreak >nul

echo [3/3] Starting Yuretskaya.Blazor on https://localhost:7003 ...
start "Yuretskaya.Blazor" cmd /k "cd /d %ROOT%Yuretskaya.Blazor && set ASPNETCORE_ENVIRONMENT=Development && set ASPNETCORE_URLS=https://localhost:7003;http://localhost:5003 && dotnet Yuretskaya.Blazor.dll"

echo.
echo ============================================
echo  Готово! Откройте в браузере:
echo    UI:     https://localhost:7001
echo    API:    https://localhost:7002/api/Dishes
echo    Blazor: https://localhost:7003/products
echo.
echo  Admin: admin@yuretskaya.local / Admin123!
echo.
echo  ВАЖНО: API должен быть запущен ПЕРВЫМ!
echo  Если ошибка HTTPS - выполните:
echo    dotnet dev-certs https --trust
echo ============================================
pause
