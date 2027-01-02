$ErrorActionPreference = 'Stop'

$nativeArchitecture = if ($env:PROCESSOR_ARCHITEW6432) {
    $env:PROCESSOR_ARCHITEW6432
} else {
    $env:PROCESSOR_ARCHITECTURE
}
if ($nativeArchitecture -ne 'AMD64') {
    throw 'Cortex 0.9.4 requires x64 Windows.'
}

# Stamp this value with the SHA-256 of the verified Windows release ZIP.
$checksum64 = '03b532450dc1436edda21e15ef36602df28be727cd68ec0baa33a1d4c940968e'
if ($checksum64 -notmatch '^[a-fA-F0-9]{64}$') {
    throw 'The Cortex Windows release checksum must be stamped before installation.'
}

$packageArgs = @{
    packageName    = 'cortex'
    unzipLocation  = $PSScriptRoot
    url64bit       = 'https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.4/cortex-0.9.4-x86_64-pc-windows-msvc.zip'
    checksum64     = $checksum64
    checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

# The ZIP has cortex.exe at its root. Chocolatey adds its command shim.
if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'cortex.exe') -PathType Leaf)) {
    throw 'The Cortex release ZIP must contain cortex.exe at its root.'
}
