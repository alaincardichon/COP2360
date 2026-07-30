@echo off
set KEYDIR=%USERPROFILE%\.ssh
if not exist "%KEYDIR%" mkdir "%KEYDIR%"
echo RUNNING
"C:\Windows\System32\OpenSSH\ssh-keygen.exe" -t ed25519 -f "%KEYDIR%\id_ed25519" -N "" -C "VSCode key" -q
echo EXIT %ERRORLEVEL%
dir /b "%KEYDIR%"
if exist "%KEYDIR%\id_ed25519.pub" type "%KEYDIR%\id_ed25519.pub"
