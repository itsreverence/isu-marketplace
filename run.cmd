@echo off
if not exist bin mkdir bin
if not exist db mkdir db

javac -d bin -cp ".;lib/sqlite-jdbc-3.51.3.0.jar;lib/bcrypt-0.10.2.jar;lib/bytes-1.6.1.jar;lib/json-simple-1.1.1.jar" .\*.java
if errorlevel 1 exit /b %errorlevel%

java --enable-native-access=ALL-UNNAMED -cp "bin;lib/sqlite-jdbc-3.51.3.0.jar;lib/bytes-1.6.1.jar;lib/bcrypt-0.10.2.jar;lib/json-simple-1.1.1.jar" Driver
exit /b %errorlevel%
