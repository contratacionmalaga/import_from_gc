param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$MavenArgs
)

$ErrorActionPreference = 'Stop'
$wrapper = Join-Path (Split-Path -Parent $PSScriptRoot) 'mvnw.cmd'
if (-not (Test-Path -LiteralPath $wrapper)) { throw "No se encuentra Maven Wrapper en $wrapper" }

$candidates = @($env:JAVA_HOME_21_X64, $env:JAVA_HOME)
if (Test-Path -LiteralPath 'C:\java\software') {
    $candidates += Get-ChildItem -LiteralPath 'C:\java\software' -Directory -Filter 'jdk-21*' |
        Sort-Object LastWriteTime -Descending | Select-Object -ExpandProperty FullName
}
$javaHome = $candidates | Where-Object {
    $_ -and (Test-Path -LiteralPath "$_\bin\javac.exe") -and
        (Test-Path -LiteralPath "$_\release") -and
        (Select-String -LiteralPath "$_\release" -Pattern '^JAVA_VERSION="21[."]' -Quiet)
} | Select-Object -First 1
if (-not $javaHome) { throw 'Configura JAVA_HOME con la ruta de un JDK 21.' }

$previousJavaHome = $env:JAVA_HOME
try {
    $env:JAVA_HOME = $javaHome
    if (-not $MavenArgs) { $MavenArgs = @('-version') }
    & $wrapper @MavenArgs
    exit $LASTEXITCODE
} finally {
    $env:JAVA_HOME = $previousJavaHome
}
