# Base Tomcat image with JDK 21
FROM tomcat:10.1-jdk21-temurin

# Remove default Tomcat sample web applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy webapp directory (JSPs, CSS, JS, images, WEB-INF, lib jars) to ROOT
COPY webapp/ /usr/local/tomcat/webapps/ROOT/

# Copy Java source code
COPY src/ /app/src/

# Compile Java sources directly into WEB-INF/classes
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    find /app/src/main/java -name "*.java" > /app/sources.txt && \
    javac -encoding UTF-8 \
      -cp "/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/webapps/ROOT/WEB-INF/lib/*" \
      -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
      @/app/sources.txt && \
    rm -rf /app

# Copy and setup entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

# Default port
EXPOSE 8080

ENTRYPOINT ["/entrypoint.sh"]
