$outputFile = "C:\Users\hp\Downloads\DivisionExceptions1\env_output.txt"
Remove-Item $outputFile -ErrorAction SilentlyContinue
function o { param($text); Add-Content -Path $outputFile -Value $text }
o "BEGIN"
o "PWD: $PWD"
o "PATH:"
echo $env:PATH | Out-String | ForEach-Object { o $_ }
o ""
o "Git path exists: $(Test-Path 'C:\Program Files\Git\cmd\git.exe')"
if (Test-Path 'C:\Program Files\Git\cmd\git.exe') { o "Git version:"; o (& 'C:\Program Files\Git\cmd\git.exe' --version) }
o "GH path exists: $(Test-Path 'C:\Program Files\GitHub CLI\gh.exe')"
if (Test-Path 'C:\Program Files\GitHub CLI\gh.exe') { o "GH version:"; o (& 'C:\Program Files\GitHub CLI\gh.exe' --version) }
o "OpenSSH path exists: $(Test-Path 'C:\Windows\System32\OpenSSH\ssh-keygen.exe')"
if (Test-Path 'C:\Windows\System32\OpenSSH\ssh-keygen.exe') { o "OpenSSH version:"; o (& 'C:\Windows\System32\OpenSSH\ssh-keygen.exe' -V 2>&1) }
o "SSH dir exists: $(Test-Path "$env:USERPROFILE\.ssh")"
if (Test-Path "$env:USERPROFILE\.ssh") { o "SSH files:"; Get-ChildItem -Path "$env:USERPROFILE\.ssh" -File | Select-Object -ExpandProperty Name | ForEach-Object { o "  $_" } }
o "Git repo status:" 
Set-Location 'C:\Users\hp\Downloads\DivisionExceptions1'
if (Test-Path 'C:\Program Files\Git\cmd\git.exe') { o (& 'C:\Program Files\Git\cmd\git.exe' status --short --branch 2>&1) ; o '---' ; o (& 'C:\Program Files\Git\cmd\git.exe' remote -v 2>&1) } else { o 'NO GIT CMD' }
o "END"
