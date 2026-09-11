@echo off
title ParkSmart IoT - Admin Operations Console
echo ===================================================
echo [ParkSmart IoT] Launching Administrator Portal...
echo ===================================================

set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.11.10-hotspot"
set "CATALINA_HOME=C:\apache-tomcat-10.1.56"

call deploy.bat
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Deployment failed. Aborting startup.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Checking if Tomcat server is already active on port 8080...
netstat -ano | findstr /R /C:":8080 .*LISTENING" >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo Tomcat server is already running on port 8080.
) else (
    echo Starting Apache Tomcat 10.1 server...
    start "Apache Tomcat 10.1 - ParkSmart" cmd /k "set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.11.10-hotspot&& set CATALINA_HOME=C:\apache-tomcat-10.1.56&& C:\apache-tomcat-10.1.56\bin\catalina.bat run"
    echo Waiting for server to initialize...
    ping 127.0.0.1 -n 4 > nul
)

echo.
echo ===================================================
echo [ADMIN OPERATIONS PORTAL READY]
echo URL: http://localhost:8080/smartparking/admin-login.jsp
echo.
echo Administrator Credentials:
echo   Username : admin
echo   Password : Admin@123
echo ===================================================
echo.
echo Opening Admin Operations Console in your browser...
start http://localhost:8080/smartparking/admin-login.jsp

ping 127.0.0.1 -n 2 > nul
exit /b 0
