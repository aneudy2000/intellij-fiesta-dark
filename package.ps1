# intellij-fiesta-dark/package.ps1
#
# Note on Gradle + OneDrive: when this project lives inside a OneDrive folder,
# OneDrive can hold files under build/ open while syncing, which makes Gradle's
# `clean` task fail with "Unable to delete directory". This script handles that
# by stopping Gradle daemons first, robustly deleting build/ with retries, and
# skipping Gradle's own `clean` task.

param(
    [switch]$Verify,
    [switch]$NoClean    # Skip the build/ wipe — fastest, but may leave stale files
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$gradlew = if ($IsWindows -or $env:OS -eq "Windows_NT") { ".\gradlew.bat" } else { "./gradlew" }
if (-not (Test-Path $gradlew)) { throw "Gradle wrapper missing — run 'gradle wrapper' first." }

# Check for gradle-wrapper.jar
$wrapperJar = "gradle\wrapper\gradle-wrapper.jar"
if (-not (Test-Path $wrapperJar)) {
    Write-Host "gradle-wrapper.jar not found. Attempting to download..." -ForegroundColor Yellow
    $jarUrl = "https://raw.githubusercontent.com/gradle/gradle/v8.10.0/gradle/wrapper/gradle-wrapper.jar"
    try {
        Invoke-WebRequest $jarUrl -OutFile $wrapperJar -UseBasicParsing
        Write-Host "Downloaded gradle-wrapper.jar" -ForegroundColor Green
    } catch {
        Write-Host "Could not download gradle-wrapper.jar automatically." -ForegroundColor Red
        Write-Host "Run:  gradle wrapper --gradle-version 8.10" -ForegroundColor Gray
        Write-Host "Then retry this script." -ForegroundColor Gray
        exit 1
    }
}

# --- OneDrive-friendly clean ---------------------------------------------------
if (-not $NoClean) {
    Write-Host "Stopping any running Gradle daemons..." -ForegroundColor Gray
    & $gradlew --stop 2>&1 | Out-Null

    if (Test-Path "build") {
        Write-Host "Removing build/ (with retries for OneDrive sync locks)..." -ForegroundColor Gray
        $maxAttempts = 5
        for ($i = 1; $i -le $maxAttempts; $i++) {
            try {
                Remove-Item -LiteralPath "build" -Recurse -Force -ErrorAction Stop
                break
            } catch {
                if ($i -eq $maxAttempts) {
                    Write-Host ""
                    Write-Host "Could not delete build/ after $maxAttempts attempts." -ForegroundColor Red
                    Write-Host "OneDrive is most likely holding files open. Try one of these and re-run:" -ForegroundColor Yellow
                    Write-Host "  1. Pause OneDrive sync (system tray -> OneDrive -> Pause syncing -> 2 hours)" -ForegroundColor Yellow
                    Write-Host "  2. Right-click the build/ folder -> OneDrive -> Always keep on this device = OFF" -ForegroundColor Yellow
                    Write-Host "  3. Run this script with -NoClean to skip the wipe step." -ForegroundColor Yellow
                    Write-Host ""
                    throw "Failed to clean build/ — OneDrive lock"
                }
                Write-Host "  attempt $i/$maxAttempts failed; waiting 2s and retrying..." -ForegroundColor DarkGray
                Start-Sleep -Seconds 2
            }
        }
    }
}

# --- Build (skip Gradle's own `clean` since we already wiped manually) --------
Write-Host "Building Fiesta Dark IntelliJ plugin..." -ForegroundColor Cyan
& $gradlew buildPlugin
if ($LASTEXITCODE -ne 0) { throw "Gradle buildPlugin failed" }

$zip = Get-ChildItem -Path "build\distributions" -Filter "*.zip" | Select-Object -First 1
if (-not $zip) { throw "No plugin .zip produced." }
Write-Host ""
Write-Host "Built: $($zip.FullName)" -ForegroundColor Green
Write-Host "Install in IDE: Settings -> Plugins -> gear icon -> Install Plugin from Disk..." -ForegroundColor Gray

if ($Verify) {
    Write-Host ""
    Write-Host "Running plugin verifier..." -ForegroundColor Cyan
    & $gradlew verifyPlugin
}
