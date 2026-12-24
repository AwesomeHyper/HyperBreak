#Requires -Version 7.0
<#
.SYNOPSIS
Check the AwesomeHyper Android signer, package ID and alignment of a HyperBreak APK.
.EXAMPLE
./Test-ReleaseSignature.ps1 -Apk ./HyperBreak-2.0.0.apk
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Apk,
    [string] $Sdk = $env:ANDROID_HOME
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$expected = '2C44D19F51CABA41D553FE19B2C0ED94001F03FEBCDCC1F0EC55081627179888'
if (!$Sdk) { $Sdk = $env:ANDROID_SDK_ROOT }
if (!$Sdk) { throw 'Set ANDROID_HOME or pass -Sdk.' }
$tools = Join-Path $Sdk 'build-tools/37.0.0'
$extension = if ($IsWindows) { '.exe' } else { '' }
$java = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME "bin/java$extension" } else { 'java' }
$file = Get-Item -LiteralPath $Apk
if ($file.PSIsContainer -or $file.Extension -ine '.apk') { throw 'Specify a regular APK file.' }
$inputHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
$details = @(& $java -jar (Join-Path $tools 'lib/apksigner.jar') verify --verbose --print-certs $file.FullName)
if ($LASTEXITCODE) { throw 'Android signature verification failed.' }
$signers = @($details | ForEach-Object {
    if ($_ -match '^(?:V[1-4](?:\.\d+)? )?Signer[^:]*:?\s+certificate SHA-256 digest:\s*([a-f0-9]{64})\s*$') { $Matches[1].ToUpperInvariant() }
} | Sort-Object -Unique)
if (!($details -match '^Number of signers: 1$') -or $signers.Count -ne 1 -or $signers[0] -cne $expected) {
    throw 'Unexpected Android signing certificate.'
}
& (Join-Path $tools "zipalign$extension") -c -P 16 4 $file.FullName
if ($LASTEXITCODE) { throw '16 KiB alignment check failed.' }
$manifest = @(& (Join-Path $tools "aapt2$extension") dump badging $file.FullName)
if ($LASTEXITCODE -or !($manifest -cmatch "^package: name='org\.awesomehyper\.hyperbreak' ") -or
    ($manifest -cmatch '^(application-debuggable|instrumentation:|application-testOnly)')) {
    throw 'Not an optimized HyperBreak application package.'
}
if ($inputHash -cne (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash) {
    throw 'File changed during inspection.'
}
[pscustomobject]@{
    File = $file.Name
    Package = 'org.awesomehyper.hyperbreak'
    Bytes = $file.Length
    Sha256 = $inputHash
    SignerSha256 = $expected
    Aligned = $true
}
