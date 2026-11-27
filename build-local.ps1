$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & .\gradlew.bat :app:assembleRelease :zygote:assembleRelease --no-daemon --console=plain
    if ($LASTEXITCODE -ne 0) { throw "Release build failed" }
} finally {
    Pop-Location
}
