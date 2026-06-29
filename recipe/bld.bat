@echo off
setlocal enabledelayedexpansion

set "JQ_EXE=jq-win64.exe"
if "%target_platform%"=="win-arm64" set "JQ_EXE=jq-windows-arm64.exe"

copy "%SRC_DIR%\%JQ_EXE%" "%LIBRARY_BIN%\jq.exe"
if errorlevel 1 exit 1