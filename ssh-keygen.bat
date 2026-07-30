@echo off
set "KEYDIR=%USERPROFILE%\.ssh"
if not exist "%KEYDIR%" mkdir "%KEYDIR%"
set "SSHKEYGEN=C:\Program Files\Git\usr\bin\ssh-keygen.exe"
if exist "%SSHKEYGEN%" (
  "%SSHKEYGEN%" -t ed25519 -f "%KEYDIR%\id_ed25519" -N "" -C "VSCode key" -q
  if exist "%KEYDIR%\id_ed25519.pub" (
    echo PUBKEY_CREATED
    type "%KEYDIR%\id_ed25519.pub"
  ) else (
    echo NO_PUBKEY
  )
) else (
  echo NO_SSHKEYGEN
)
