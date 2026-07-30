@echo off
setlocal enabledelayedexpansion
set KEYDIR=%USERPROFILE%\.ssh
if not exist "%KEYDIR%" mkdir "%KEYDIR%"
set EXE=C:\Windows\System32\OpenSSH\ssh-keygen.exe
echo EXE=%EXE%
echo EXIST_EXE=%~$PATH:EXE%
echo FILE_EXISTS=%EXE%
if exist "%EXE%" echo EXE_EXISTS
"%EXE%" -t ed25519 -f "%KEYDIR%\id_ed25519" -N "" -C "VSCode key" -q > "%KEYDIR%\sshkeygen.log" 2>&1
echo EXIT=%ERRORLEVEL%
type "%KEYDIR%\sshkeygen.log"
if exist "%KEYDIR%\id_ed25519.pub" (
  echo PUBKEY_EXISTS
  type "%KEYDIR%\id_ed25519.pub"
) else (
  echo NO_PUBKEY
)
endlocal
