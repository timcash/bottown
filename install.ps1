# Run as a script or with Invoke-RestMethod. Player installation only.
& {
    $ErrorActionPreference = 'Stop'
    if ($env:OS -ne 'Windows_NT' -or ($env:PROCESSOR_ARCHITECTURE -ne 'AMD64' -and $env:PROCESSOR_ARCHITEW6432 -ne 'AMD64')) {
        throw 'Use Windows x64 for this installer. On macOS or Linux use install.sh.'
    }
    $dest = if ($env:BOTTOWN_INSTALL_DIR) { $env:BOTTOWN_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA 'Programs\Bottown' }
    $version = $env:BOTTOWN_VERSION
    $base = 'https://github.com/timcash/bottown/releases'
    if (!$version -or $version -eq 'latest') { $base += '/latest/download' }
    elseif ($version -match '^v[0-9]+\.[0-9]+\.[0-9]+$') { $base += "/download/$version" }
    else { throw 'BOTTOWN_VERSION must be latest or vX.Y.Z.' }
    $asset = 'Bottown-windows-x86_64.zip'
    $stage = Join-Path $dest ('.install-' + [guid]::NewGuid())
    $zip = Join-Path $stage $asset
    New-Item -ItemType Directory -Path $stage -Force | Out-Null
    try {
        Write-Host 'Downloading Bottown for Windows x64 (experimental)'
        Invoke-WebRequest -UseBasicParsing -Uri "$base/$asset.sha256" -OutFile "$zip.sha256"
        $sum = Get-Content -LiteralPath "$zip.sha256" -Raw
        Invoke-WebRequest -UseBasicParsing -Uri "$base/$asset" -OutFile $zip
        $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $zip).Hash
        if ($sum.Trim() -ne "$hash  $asset") { throw 'Checksum mismatch. Current game unchanged.' }
        $files = Join-Path $stage 'game'
        Expand-Archive -LiteralPath $zip -DestinationPath $files
        $exe = Join-Path $files 'Bottown.exe'
        & $exe --preflight
        if ($LASTEXITCODE -ne 0) { throw 'Game self-test failed.' }
        $target = Join-Path $dest 'Bottown.exe'
        if (Test-Path -LiteralPath $target) { [IO.File]::Replace($exe, $target, (Join-Path $stage 'previous.exe')) }
        else { [IO.File]::Move($exe, $target) }
        Copy-Item "$files\LICENSE.*","$files\NOTICE.*" -Destination $dest -Force
        $menu = [Environment]::GetFolderPath('Programs')
        if ($menu) {
            $link = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $menu 'Bottown.lnk'))
            $link.TargetPath = $target
            $link.WorkingDirectory = $dest
            $link.Save()
        }
        Write-Host "Play from Start or run $target"
    } finally {
        Remove-Item -Recurse -Force -LiteralPath $stage
    }
}
