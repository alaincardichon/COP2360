$sshDir = Join-Path $env:USERPROFILE '.ssh'
if (-Not (Test-Path $sshDir)) { New-Item -ItemType Directory -Path $sshDir | Out-Null }
$keyPath = Join-Path $sshDir 'id_ed25519'
$pubPath = "$keyPath.pub"
$exe = 'C:\Windows\System32\OpenSSH\ssh-keygen.exe'
$logPath = 'C:\Users\hp\Downloads\DivisionExceptions1\sshkey_generation.log'

if (-Not (Test-Path $exe)) {
    Write-Output "MISSING_EXE:$exe"
    exit 1
}

if (-Not (Test-Path $keyPath)) {
    Write-Output "GENERATING_KEY:$keyPath"
    $args = @('-t','ed25519','-f',$keyPath,'-N','', '-C','VSCode key','-q')
    $output = & $exe @args 2>&1
    $output | Set-Content $logPath
    Write-Output "SSHKEYGEN_EXIT:$LASTEXITCODE"
    Write-Output "SSHKEYGEN_OUTPUT_START"
    $output | ForEach-Object { Write-Output $_ }
    Write-Output "SSHKEYGEN_OUTPUT_END"
} else {
    Write-Output "KEY_EXISTS:$keyPath"
}

if (Test-Path $pubPath) {
    Write-Output 'PUBKEY_EXISTS'
    Write-Output '---PUBKEY-START---'
    Get-Content $pubPath -Raw
    Write-Output '---PUBKEY-END---'
} else {
    Write-Output 'NO_PUBLIC_KEY'
}

Write-Output 'SSH_DIR_CONTENTS:'
Get-ChildItem -Path $sshDir -File | Select-Object -ExpandProperty Name | ForEach-Object { Write-Output "  $_" }
