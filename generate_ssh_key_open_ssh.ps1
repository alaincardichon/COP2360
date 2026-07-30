$sshKey = Join-Path $env:USERPROFILE '.ssh\id_ed25519'
$sshDir = Split-Path $sshKey
if (-Not (Test-Path $sshDir)) { New-Item -ItemType Directory -Path $sshDir | Out-Null }
$exe = 'C:\Windows\System32\OpenSSH\ssh-keygen.exe'
if (-Not (Test-Path $exe)) { Write-Error "Missing ssh-keygen: $exe"; exit 1 }
$args = @('-t','ed25519','-f',$sshKey,'-N','', '-C','VSCode key','-q')
Write-Output "Running: $exe $($args -join ' ')"
$proc = Start-Process -FilePath $exe -ArgumentList $args -NoNewWindow -Wait -PassThru
Write-Output "Exit: $($proc.ExitCode)"
if (Test-Path "$sshKey.pub") {
    Write-Output '---PUBKEY-START---'
    Get-Content "$sshKey.pub" -Raw
    Write-Output '---PUBKEY-END---'
} else {
    Write-Output 'NO_PUBKEY'
}
Get-ChildItem -Path $sshDir -File | Select-Object -ExpandProperty Name | ForEach-Object { Write-Output "SSHFILE: $_" }
