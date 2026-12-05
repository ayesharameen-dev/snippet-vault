@echo off
if exist out rmdir /s /q out
mkdir out
javac -d out src\main\java\com\snippetvault\*.java src\test\java\com\snippetvault\*.java
if %errorlevel% neq 0 exit /b %errorlevel%
echo Build successful.
