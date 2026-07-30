@echo off
set "KEYDIR=%USERPROFILE%\.ssh"
if not exist "%KEYDIR%" mkdir "%KEYDIR%"
set "LOGFILE=%KEYDIR%\sshkeygen_debug.log"
if exist "%LOGFILE%" del "%LOGFILE%"
"C:\Windows\System32\OpenSSH\ssh-keygen.exe" -t ed25519 -f "%KEYDIR%\id_ed25519" -N "" -C "VSCode key" -q > "%LOGFILE%" 2>&1
echo EXIT=%ERRORLEVEL% >> "%LOGFILE%"
dir /b "%KEYDIR%" >> "%LOGFILE%" 2>&1
if exist "%KEYDIR%\id_ed25519.pub" (
  echo PUBKEY_EXISTS
  type "%KEYDIR%\id_ed25519.pub"
) else (
  echo NO_PUBKEY
)
type "%LOGFILE%"
