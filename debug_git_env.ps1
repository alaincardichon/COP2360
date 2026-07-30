$gitPath = 'C:\Program Files\Git\cmd\git.exe'
$ghPath = 'C:\Program Files\GitHub CLI\gh.exe'
if (Test-Path $gitPath) { & $gitPath --version } else { Write-Output 'GIT-MISSING' }
if (Test-Path $ghPath) { & $ghPath --version } else { Write-Output 'GH-MISSING' }
$sshDir = Join-Path $env:USERPROFILE '.ssh'
Write-Output 'SSH-DIR:'
if (Test-Path $sshDir) { Get-ChildItem -Path $sshDir -File | Select-Object -ExpandProperty Name | ForEach-Object { Write-Output "  $_" } } else { Write-Output '  MISSING' }
Set-Location 'C:\Users\hp\Downloads\DivisionExceptions1'
if (Test-Path $gitPath) {
    & $gitPath status --short --branch
    Write-Output '---'
    & $gitPath remote -v
} else {
    Write-Output 'NO-GIT-CMD'
}
if (Test-Path $ghPath) {
    & $ghPath auth status --hostname github.com --show-token
} else {
    Write-Output 'NO-GH-CMD'
}
