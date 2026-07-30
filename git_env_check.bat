@echo off
"C:\Program Files\Git\cmd\git.exe" --version
"C:\Program Files\GitHub CLI\gh.exe" --version
if exist "%USERPROFILE%\.ssh\id_ed25519.pub" (
  echo PUBKEY_EXISTS
  type "%USERPROFILE%\.ssh\id_ed25519.pub"
) else (
  echo NO_PUBKEY
)
cd /d "C:\Users\hp\Downloads\DivisionExceptions1"
"C:\Program Files\Git\cmd\git.exe" status --short --branch
echo ---
"C:\Program Files\Git\cmd\git.exe" remote -v
