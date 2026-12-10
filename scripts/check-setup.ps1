# Chapter 0.1 setup check (Windows PowerShell): the project folder and Gradle's folder
# (GRADLE_USER_HOME) must be plain ASCII paths; Java and the robot's native libraries can't load
# from a folder with Hebrew (or other non-ASCII) letters on Windows. Your user folder itself may
# have any name, as long as GRADLE_USER_HOME points to an ASCII folder. Run it from the repo folder:
#   powershell -ExecutionPolicy Bypass -File scripts\check-setup.ps1
$root = Split-Path -Parent $PSScriptRoot
$gradleHomeSet = [bool]$env:GRADLE_USER_HOME
$gradleHome = if ($gradleHomeSet) { $env:GRADLE_USER_HOME } else { Join-Path $env:USERPROFILE ".gradle" }
function Test-Ascii($v) { return -not ($v -match '[^\u0020-\u007E]') }
$bad = $false

if (Test-Ascii $root) {
  Write-Host "OK: the project folder ($root)"
} else {
  Write-Host "Problem: the project folder has non-ASCII letters in its path: $root" -ForegroundColor Red
  Write-Host "  Fix: clone (or move) the project into a plain folder such as C:\frc\robot."
  $bad = $true
}

if (Test-Ascii $gradleHome) {
  Write-Host "OK: Gradle's folder ($gradleHome)"
} else {
  if ($gradleHomeSet) {
    Write-Host "Problem: GRADLE_USER_HOME has non-ASCII letters in its path: $gradleHome" -ForegroundColor Red
  } else {
    Write-Host "Problem: Gradle's default folder is inside your user folder, whose name has non-ASCII letters: $gradleHome" -ForegroundColor Red
  }
  Write-Host "  Fix: set the environment variable GRADLE_USER_HOME = C:\frc\gradle"
  Write-Host "  (Start -> 'Edit environment variables for your account' -> New), then close and reopen"
  Write-Host "  VS Code and every terminal. Your user folder itself can stay as it is."
  $bad = $true
}

if (-not (Test-Ascii $env:USERPROFILE) -and -not $bad) {
  Write-Host "Note: your user folder has non-ASCII letters ($env:USERPROFILE); that's fine because GRADLE_USER_HOME is set."
}

if ($bad) { exit 1 }
Write-Host "Setup looks good." -ForegroundColor Green
exit 0
