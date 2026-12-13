param(
    [Parameter(Mandatory)][string]$Engine,
    [Parameter(Mandatory)][string]$Audio,
    [Parameter(Mandatory)][string]$OpenAL,
    [Parameter(Mandatory)][string]$Libraries,
    [Parameter(Mandatory)][string]$Destination
)
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path "$PSScriptRoot/../..").Path
$root = Join-Path $Destination 'dhewm3-spatial'
$archive = Join-Path $Destination 'dhewm3-spatial-win64-preview1.zip'
if ((Test-Path $root) -or (Test-Path $archive)) { throw 'Choose a new output directory.' }
$licenses = New-Item -ItemType Directory -Path "$root/Licenses" -Force
Copy-Item "$Engine/dhewm3.exe","$Engine/base.dll","$Engine/d3xp.dll","$Audio/OpenAL32.dll" $root
Copy-Item "$Libraries/bin/SDL2.dll","$Libraries/bin/libcurl-4.dll" $root
foreach ($file in 'Play.cmd','Play-RoE.cmd','Diagnose.cmd','alsoft.ini','README-Spatial.md') {
    Copy-Item "$PSScriptRoot/$file" $root
}
Copy-Item "$repo/README.md" "$root/README-dhewm3.md"
Copy-Item "$repo/docs/NativeHDR.md" "$root/README-HDR.md"
Copy-Item "$repo/COPYING.txt","$PSScriptRoot/LibLicenses.txt","$PSScriptRoot/RenoDX-MIT-LICENSE.txt" $licenses.FullName
Copy-Item "$OpenAL/COPYING" "$licenses/OpenAL-COPYING.txt"
Copy-Item "$OpenAL/LICENSE*" $licenses.FullName
$prefix = (Resolve-Path $root).Path.Length+1
Get-ChildItem $root -File -Recurse | Sort-Object FullName | ForEach-Object {
    '{0}  {1}' -f (Get-FileHash $_.FullName).Hash.ToLowerInvariant(), $_.FullName.Substring($prefix).Replace('\','/')
} | Set-Content "$Destination/manifest.tmp" -Encoding ascii
Move-Item "$Destination/manifest.tmp" "$root/SHA256SUMS.txt"
Compress-Archive -Path $root -DestinationPath $archive -CompressionLevel Optimal
Get-FileHash $archive
