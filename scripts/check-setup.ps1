# Chapter 0.1 setup check (Windows PowerShell): the project folder, your user folder and Gradle's
# folder must be plain ASCII paths. Run it from the repo folder:
#   powershell -ExecutionPolicy Bypass -File scripts\check-setup.ps1
$root = Split-Path -Parent $PSScriptRoot
$gradleHome = if ($env:GRADLE_USER_HOME) { $env:GRADLE_USER_HOME } else { Join-Path $env:USERPROFILE ".gradle" }
$items = [ordered]@{
  "the project folder" = $root
  "your user folder (USERPROFILE)" = $env:USERPROFILE
  "GRADLE_USER_HOME" = $gradleHome
}
$bad = $false
foreach ($k in $items.Keys) {
  $v = $items[$k]
  if ($v -match '[^\u0020-\u007E]') {
    Write-Host "Problem: $k has non-ASCII letters in its path: $v" -ForegroundColor Red
    $bad = $true
  } else {
    Write-Host "OK: $k ($v)"
  }
}
if ($bad) {
  Write-Host ""
  Write-Host "Java and the robot's native libraries can't load from such a folder on Windows."
  Write-Host "Fix: clone the project into a plain folder such as C:\frc\robot."
  Write-Host "If your user folder isn't plain ASCII, set the environment variable"
  Write-Host "  GRADLE_USER_HOME = C:\frc\gradle"
  Write-Host "(Start -> 'Edit environment variables for your account' -> New), then open a new terminal."
  exit 1
}
Write-Host "Setup looks good." -ForegroundColor Green
exit 0
