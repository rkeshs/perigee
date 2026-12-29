# Builds the Windows app, installer and zip into dist. Needs Blood, Python and Inno Setup 6.
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")
$version = [regex]::Match((Get-Content -Raw app/package.blood), 'version: "([^"]+)"').Groups[1].Value
$out = "dist/windows"
Remove-Item -Recurse -Force $out -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $out | Out-Null
blood build perigee.app.main -o "$out/Perigee.exe"
if ($LASTEXITCODE) { exit 1 }
# The command line tool has a folder of its own, which its Settings page adds to Path. Windows
# doesn't tell perigee.exe from Perigee.exe, so they can't share one.
New-Item -ItemType Directory -Force "$out/bin" | Out-Null
blood build perigee.cli.main -o "$out/bin/perigee.exe"
if ($LASTEXITCODE) { exit 1 }
Copy-Item -Recurse app/assets "$out/assets"
Copy-Item LICENSE, THIRD-PARTY-NOTICES.md $out
# The icon and the details Explorer shows.
$rcedit = Join-Path ([IO.Path]::GetTempPath()) "rcedit.exe"
if (!(Test-Path $rcedit)) { Invoke-WebRequest https://github.com/electron/rcedit/releases/download/v2.0.0/rcedit-x64.exe -OutFile $rcedit }
& $rcedit "$out/Perigee.exe" --set-icon app/icon/dark.ico --set-file-version $version --set-product-version $version `
  --set-version-string ProductName Perigee --set-version-string FileDescription Perigee --set-version-string LegalCopyright "Copyright (c) 2026 Rishikesh S"
if ($LASTEXITCODE) { exit 1 }
# Marks it as an app with a window, so that no console opens behind it.
python scripts/windowed.py "$out/Perigee.exe"
if ($LASTEXITCODE) { exit 1 }
Compress-Archive -Force "$out/*" "dist/Perigee-$version-windows.zip"
$iscc = @("${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe", "$env:ProgramFiles\Inno Setup 6\ISCC.exe", "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
& $iscc /Q "/DVersion=$version" scripts/windows.iss
if ($LASTEXITCODE) { exit 1 }
Get-ChildItem dist/Perigee-*
