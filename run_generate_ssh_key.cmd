@echo off
set "KEYDIR=%USERPROFILE%\.ssh"
if not exist "%KEYDIR%" mkdir "%KEYDIR%"
set "SSHKEY=C:\Windows\System32\OpenSSH\ssh-keygen.exe"
if not exist "%SSHKEY%" (
  echo SSHKEYGEN_NOT_FOUND
  exit /b 1
)
"%SSHKEY%" -t ed25519 -f "%KEYDIR%\id_ed25519" -N "" -C "VSCode key" -q
echo EXIT=%ERRORLEVEL%
dir /b "%KEYDIR%"
if exist "%KEYDIR%\id_ed25519.pub" (
  echo PUBKEY:
  type "%KEYDIR%\id_ed25519.pub"
) else (
  echo NO_PUBKEY
)
