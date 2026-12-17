@echo off
rem Run PlatformIO inside WSL2 Ubuntu, on this project folder.
rem Windows Smart App Control blocks the binaries PlatformIO builds on Windows,
rem so all builds and native tests run in Linux.
rem Usage (from any Windows shell):  wsl-pio.cmd test -e native
rem                                  wsl-pio.cmd run -e esp32dev
pushd "%~dp0" || exit /b 1
wsl -d Ubuntu --exec pio %*
set "rc=%ERRORLEVEL%"
popd
exit /b %rc%
