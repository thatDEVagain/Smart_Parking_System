#!/bin/sh
set -e

# If Render provides a dynamic PORT, replace 8080 in Tomcat's server.xml
if [ -n "$PORT" ]; then
    echo "[Render] Binding Tomcat to port $PORT..."
    sed -i "s/port=\"8080\"/port=\"$PORT\"/g" /usr/local/tomcat/conf/server.xml
fi

# Execute Tomcat
exec catalina.sh run
