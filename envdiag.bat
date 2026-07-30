@echo off
set "outfile=C:\Users\hp\Downloads\DivisionExceptions1\envdiag.txt"
del "%outfile%" 2>nul
echo PATH=%PATH%>>"%outfile%"
where git >> "%outfile%" 2>&1
where gh >> "%outfile%" 2>&1
if exist "%USERPROFILE%\.ssh\id_ed25519.pub" (
  echo PUBKEY_EXISTS>>"%outfile%"
  type "%USERPROFILE%\.ssh\id_ed25519.pub" >> "%outfile%"
) else (
  echo NO_PUBKEY>>"%outfile%"
)
"C:\Program Files\Git\cmd\git.exe" --version >> "%outfile%" 2>&1
"C:\Program Files\GitHub CLI\gh.exe" --version >> "%outfile%" 2>&1
"C:\Program Files\Git\usr\bin\ssh-keygen.exe" -V >> "%outfile%" 2>&1
cd /d "C:\Users\hp\Downloads\DivisionExceptions1"
"C:\Program Files\Git\cmd\git.exe" status --short --branch >> "%outfile%" 2>&1
echo --- >> "%outfile%"
"C:\Program Files\Git\cmd\git.exe" remote -v >> "%outfile%" 2>&1
