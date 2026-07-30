@echo off
echo PATH=%PATH%
where git
where gh
if exist "%USERPROFILE%\.ssh\id_ed25519.pub" (
  type "%USERPROFILE%\.ssh\id_ed25519.pub"
) else (
  echo NO_KEY
)
"C:\Program Files\Git\cmd\git.exe" --version
"C:\Program Files\GitHub CLI\gh.exe" --version
"C:\Program Files\Git\usr\bin\ssh-keygen.exe" -V
