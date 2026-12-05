@echo off
call build.bat
if %errorlevel% neq 0 exit /b %errorlevel%
java -cp out com.snippetvault.SnippetStoreTest
