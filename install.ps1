$ErrorActionPreference = 'Stop'

$Repo = 'exec-cmd/dupe'
$Asset = 'dupe-windows-amd64.exe'
$Version = if ($env:DUPE_VERSION) { $env:DUPE_VERSION } else { 'latest' }
$DefaultDir = if ($env:DUPE_INSTALL_DIR) { $env:DUPE_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA 'dupe' }

$InstallDir = $DefaultDir
if ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected) {
    $CustomDir = Read-Host "Install directory [$DefaultDir]"
    if ($CustomDir -and $CustomDir.Trim() -ne '') {
        $InstallDir = $CustomDir.Trim()
    }
}

if ($Version -eq 'latest') {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
$Dest = Join-Path $InstallDir 'dupe.exe'

Write-Host "Downloading $Url..."
try {
    Invoke-WebRequest -Uri $Url -OutFile $Dest -UseBasicParsing
} catch {
    Write-Error "Download failed. You can also install via Go: go install github.com/$Repo/cmd/dupe@latest"
    exit 1
}

$UserPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$PathEntries = if ($UserPath) { $UserPath -split ';' | Where-Object { $_ -ne '' } } else { @() }
if ($PathEntries -notcontains $InstallDir) {
    $NewPath = ($PathEntries + $InstallDir) -join ';'
    [Environment]::SetEnvironmentVariable('Path', $NewPath, 'User')
    Write-Host "Added $InstallDir to your User PATH."
}

Write-Host "Installed dupe to $Dest"
Write-Host 'Restart your terminal if dupe is not yet on PATH.'
