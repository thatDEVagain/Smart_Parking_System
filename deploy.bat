@echo off
echo ===================================================
echo [ParkSmart IoT] Deploying to Apache Tomcat 10.1...
echo ===================================================

call compile.bat
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Cannot deploy due to compilation errors.
    exit /b %ERRORLEVEL%
)

set "TOMCAT_WEBAPPS=C:\apache-tomcat-10.1.56\webapps\smartparking"

echo Target deployment directory: %TOMCAT_WEBAPPS%
if not exist "%TOMCAT_WEBAPPS%" mkdir "%TOMCAT_WEBAPPS%"

echo Copying webapp files to Tomcat webapps...
xcopy /E /I /Y /Q "webapp\*" "%TOMCAT_WEBAPPS%\"

if %ERRORLEVEL% equ 0 (
    echo [SUCCESS] Application successfully deployed to %TOMCAT_WEBAPPS%!
    echo [URL] http://localhost:8080/smartparking/
) else (
    echo [ERROR] Deployment failed!
)
