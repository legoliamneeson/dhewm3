@echo off
setlocal
cd /d "%~dp0"
set "DATA=%CD%"
if not exist "base\pak000.pk4" set "DATA=%CD%\.."
if not exist "%DATA%\base\pak000.pk4" (
    echo Extract this folder inside your original Doom 3 installation.
    pause
    exit /b 1
)
set "GAME="
if /i "%~1"=="roe" set "GAME=+set fs_game d3xp"
if /i "%~1"=="diagnose" (
    set "ALSOFT_LOGLEVEL=3"
    set "ALSOFT_LOGFILE=%TEMP%\dhewm3-spatial.log"
)
start "" "%~dp0dhewm3.exe" +set fs_basepath "%DATA%" +set r_hdr 1 +set r_multiSamples 0 +set r_gammaInShader 1 +set s_alHRTF 0 +set s_useEAXReverb 1 %GAME%
