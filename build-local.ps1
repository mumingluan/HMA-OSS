$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & .\gradlew.bat :app:assembleRelease --no-daemon --console=plain
    if ($LASTEXITCODE -ne 0) { throw "Manager build failed" }
    & .\gradlew.bat :zygote:generateReleaseSignInfo --rerun-tasks --no-daemon --console=plain
    if ($LASTEXITCODE -ne 0) { throw "Manager embedding failed" }
    & .\gradlew.bat :zygote:assembleRelease --no-daemon --console=plain
    if ($LASTEXITCODE -ne 0) { throw "Module build failed" }
} finally {
    Pop-Location
}
