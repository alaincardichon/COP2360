$sshDir = Join-Path $env:USERPROFILE '.ssh'
if (-Not (Test-Path $sshDir)) { New-Item -ItemType Directory -Path $sshDir | Out-Null }
$keyPath = Join-Path $sshDir 'id_ed25519'
$pubKeyPath = "$keyPath.pub"
$sshKeyGen = 'C:\Program Files\Git\usr\bin\ssh-keygen.exe'
if (-Not (Test-Path $sshKeyGen)) { Write-Error "ssh-keygen not found: $sshKeyGen"; exit 1 }
if (-Not (Test-Path $keyPath)) {
    & $sshKeyGen -t ed25519 -f $keyPath -N '' -C 'VSCode key' -q
}
if (Test-Path $pubKeyPath) {
    Write-Output '---PUBKEY-START---'
    Get-Content $pubKeyPath -Raw
    Write-Output '---PUBKEY-END---'
} else {
    Write-Error 'Public key not found after generation.'
}
Write-Output 'SSH-DIR-CONTENTS:'
Get-ChildItem -Path $sshDir -File | Select-Object -ExpandProperty Name | ForEach-Object { Write-Output "  $_" }
