@echo off
echo ===================================================
echo [ParkSmart IoT] Compiling Java Web Application...
echo ===================================================

set "JDK_PATH=C:\Program Files\Eclipse Adoptium\jdk-21.0.11.10-hotspot"
set "TOMCAT_LIB=C:\apache-tomcat-10.1.56\lib"
set "WEBINF_LIB=webapp\WEB-INF\lib"
set "CLASSES_DIR=webapp\WEB-INF\classes"

if not exist "%CLASSES_DIR%" mkdir "%CLASSES_DIR%"

echo Compiling Java source files...
"%JDK_PATH%\bin\javac.exe" -encoding UTF-8 -cp "%TOMCAT_LIB%\servlet-api.jar;%WEBINF_LIB%\mysql-connector-j-8.0.33.jar;%WEBINF_LIB%\javax.mail.jar" -d "%CLASSES_DIR%" src\main\java\com\smartparking\model\*.java src\main\java\com\smartparking\util\*.java src\main\java\com\smartparking\dao\*.java src\main\java\com\smartparking\filter\*.java src\main\java\com\smartparking\controller\*.java

if %ERRORLEVEL% equ 0 (
    echo [SUCCESS] Compilation completed successfully! Classes placed in %CLASSES_DIR%
) else (
    echo [ERROR] Compilation failed! Please check error output above.
)
