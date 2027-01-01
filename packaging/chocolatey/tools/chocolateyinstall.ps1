$ErrorActionPreference = 'Stop'

$nativeArchitecture = if ($env:PROCESSOR_ARCHITEW6432) {
    $env:PROCESSOR_ARCHITEW6432
} else {
    $env:PROCESSOR_ARCHITECTURE
}
if ($nativeArchitecture -ne 'AMD64') {
    throw 'Cortex 0.9.3 requires x64 Windows.'
}

# Stamp this value with the SHA-256 of the verified Windows release ZIP.
$checksum64 = '7db1d7b6502233fd71da5dd1518862e8f4f46da1b666db7e78c8cc65611233bf'
if ($checksum64 -notmatch '^[a-fA-F0-9]{64}$') {
    throw 'The Cortex Windows release checksum must be stamped before installation.'
}

$packageArgs = @{
    packageName    = 'cortex'
    unzipLocation  = $PSScriptRoot
    url64bit       = 'https://github.com/0ryant/cortex-releases/releases/download/cortex-v0.9.3/cortex-0.9.3-x86_64-pc-windows-msvc.zip'
    checksum64     = $checksum64
    checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

# The ZIP has cortex.exe at its root. Chocolatey adds its command shim.
if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'cortex.exe') -PathType Leaf)) {
    throw 'The Cortex release ZIP must contain cortex.exe at its root.'
}
