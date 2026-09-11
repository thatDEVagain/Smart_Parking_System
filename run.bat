@echo off
title ParkSmart IoT - System Launcher
cls
echo ==========================================================
echo        ParkSmart IoT - Smart Parking System Launcher      
echo ==========================================================
echo.
echo Select which portal you would like to launch:
echo.
echo   [1] Public and Driver Portal   (http://localhost:8080/smartparking/)
echo   [2] Admin Operations Console  (http://localhost:8080/smartparking/admin-login.jsp)
echo   [3] Run Both Portals Simultaneously
echo   [4] Exit
echo.
set /p choice="Enter option [1-4] (default is 1): "

if "%choice%"=="" set choice=1
if "%choice%"=="1" goto launch_public
if "%choice%"=="2" goto launch_admin
if "%choice%"=="3" goto launch_both
if "%choice%"=="4" goto exit_launcher

echo Invalid choice. Launching Public and Driver Portal...
goto launch_public

:launch_public
call run-public.bat
goto end

:launch_admin
call run-admin.bat
goto end

:launch_both
call deploy.bat
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.11.10-hotspot"
set "CATALINA_HOME=C:\apache-tomcat-10.1.56"
netstat -ano | findstr /R /C:":8080 .*LISTENING" >nul 2>&1
if %ERRORLEVEL% neq 0 (
    start "Apache Tomcat 10.1 - ParkSmart" cmd /k "set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.11.10-hotspot&& set CATALINA_HOME=C:\apache-tomcat-10.1.56&& C:\apache-tomcat-10.1.56\bin\catalina.bat run"
    ping 127.0.0.1 -n 4 > nul
)
echo Opening Public and Driver Portal...
start http://localhost:8080/smartparking/
echo Opening Admin Operations Console...
start http://localhost:8080/smartparking/admin-login.jsp
goto end

:exit_launcher
exit /b 0

:end
