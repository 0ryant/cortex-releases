$ErrorActionPreference = 'Stop'

$nativeArchitecture = if ($env:PROCESSOR_ARCHITEW6432) {
    $env:PROCESSOR_ARCHITEW6432
} else {
    $env:PROCESSOR_ARCHITECTURE
}
if ($nativeArchitecture -ne 'AMD64') {
    throw 'Cortex 0.9.0 requires x64 Windows.'
}

# Stamp this value with the SHA-256 of the verified Windows release ZIP.
$checksum64 = '5f2e93b3fb64960846505ccdf5deb46a75eb549bb14d9c6fd332879eda6d11ee'
if ($checksum64 -notmatch '^[a-fA-F0-9]{64}$') {
    throw 'The Cortex Windows release checksum must be stamped before installation.'
}

$packageArgs = @{
    packageName    = 'cortex'
    unzipLocation  = $PSScriptRoot
    url64bit       = 'https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.0-windows/cortex-0.9.0-x86_64-pc-windows-msvc.zip'
    checksum64     = $checksum64
    checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

# The ZIP has cortex.exe at its root. Chocolatey adds its command shim.
if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'cortex.exe') -PathType Leaf)) {
    throw 'The Cortex release ZIP must contain cortex.exe at its root.'
}
