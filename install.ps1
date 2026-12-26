param([string]$Target = $env:LOCALAPPDATA)

$Root = $PSScriptRoot
if (-not $Root) { $Root = Split-Path -Parent $MyInvocation.MyCommand.Path }
$Src    = Join-Path $Root 'typemoon'
$EpkSrc = Join-Path $Src 'fsn2\data\root\data\locale\us\epk'
if (-not (Test-Path $EpkSrc)) {
    Write-Host "ERROR: run this from inside the build folder." -ForegroundColor Red
    Write-Host "Expected to find: $EpkSrc" -ForegroundColor Red
    exit 1
}
Write-Host ""
Write-Host "Installing Mirror Moon patch - mature-explicit"
Write-Host "  from: $Src"
Write-Host "  to:   $Target\typemoon"
$Dest = Join-Path $Target 'typemoon'
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
Copy-Item -Recurse -Force -Path (Join-Path $Src '*') -Destination $Dest
$Epk = Join-Path $Dest 'fsn2\data\root\data\locale\us\epk'
$n = @(Get-ChildItem -Path $Epk -Filter '*.epk').Count
Write-Host ""
Write-Host "Installed $n .epk files (expected 717) into:"
Write-Host "  $Epk"
Write-Host "To revert, delete $Dest."
Write-Host "Done."
