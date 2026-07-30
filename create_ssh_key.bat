@echo off
set KEYDIR=%USERPROFILE%\.ssh
if not exist "%KEYDIR%" mkdir "%KEYDIR%"
if not exist "%KEYDIR%\id_ed25519" c:\progra~1\Git\usr\bin\ssh-keygen.exe -t ed25519 -f "%KEYDIR%\id_ed25519" -N "" -C "VSCode key" -q
if exist "%KEYDIR%\id_ed25519.pub" (
  echo PUBKEY:
  type "%KEYDIR%\id_ed25519.pub"
) else (
  echo NO_KEY
)
