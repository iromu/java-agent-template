@echo off

set "GRAALVM_DIR=%USERPROFILE%\.jdks\graalvm-ce-24.0.1"
set "PATH=%GRAALVM_DIR%\bin;%PATH%"
set "GRAALVM_HOME=%GRAALVM_DIR%"
set "JAVA_HOME=%GRAALVM_DIR%"

cd /d %~dp0..
call mvnw clean package -U -Pnative -DskipTests=true -DspringJavaFormatSkip=true -T 1
target\ProjectName.exe
