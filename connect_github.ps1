$gitExe = 'C:\Program Files\Git\cmd\git.exe'
$ghExe = 'C:\Program Files\GitHub CLI\gh.exe'
$sshKey = Join-Path $env:USERPROFILE '.ssh\id_ed25519'
$sshPub = "$sshKey.pub"
$sshKeyGen = 'C:\Program Files\Git\usr\bin\ssh-keygen.exe'
$repoRoot = 'C:\Users\hp\Downloads\DivisionExceptions1'

Write-Output "REPO: $repoRoot"
Set-Location $repoRoot
Write-Output "PWD: $PWD"

Write-Output '--- GIT INFO ---'
if (Test-Path $gitExe) {
    & $gitExe --version
    & $gitExe branch --show-current 2>&1
    & $gitExe status --short --branch 2>&1
    & $gitExe remote -v 2>&1
} else {
    Write-Output "GIT MISSING: $gitExe"
}

Write-Output '--- SSH KEY ---'
if (-Not (Test-Path (Split-Path $sshKey))) {
    New-Item -ItemType Directory -Path (Split-Path $sshKey) | Out-Null
}
if (-Not (Test-Path $sshKey)) {
    if (Test-Path $sshKeyGen) {
        Write-Output "Generating SSH key at $sshKey"
        & $sshKeyGen -t ed25519 -f $sshKey -N '' -C 'VSCode key' -q
    } else {
        Write-Output "ssh-keygen missing: $sshKeyGen"
    }
} else {
    Write-Output "SSH key already exists: $sshKey"
}
if (Test-Path $sshPub) {
    Write-Output '---PUBKEY-START---'
    Get-Content $sshPub -Raw
    Write-Output '---PUBKEY-END---'
} else {
    Write-Output 'PUBLIC KEY NOT FOUND'
}

Write-Output '--- SSH DIR ---'
Get-ChildItem -Path (Split-Path $sshKey) -File | Select-Object -ExpandProperty Name | ForEach-Object { Write-Output "  $_" }

Write-Output '--- GH AUTH STATUS ---'
if (Test-Path $ghExe) {
    & $ghExe auth status --hostname github.com --show-token 2>&1
} else {
    Write-Output "GH MISSING: $ghExe"
}

Write-Output '--- TRY ADD SSH KEY ---'
if ((Test-Path $ghExe) -and (Test-Path $sshPub)) {
    & $ghExe ssh-key add $sshPub --title 'VSCode key' 2>&1
} else {
    Write-Output 'SKIPPING SSH KEY ADD: missing gh or pubkey'
}

Write-Output '--- TRY GIT PUSH ---'
if (Test-Path $gitExe) {
    & $gitExe push -u origin HEAD 2>&1
} else {
    Write-Output 'SKIPPING GIT PUSH: git missing'
}
git@github.com:alaincardichon/COP2360.git