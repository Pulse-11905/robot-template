#!/bin/sh
# Chapter 0.1 setup check (macOS / Linux / Git Bash): the project folder, your home folder and
# Gradle's folder must be plain ASCII paths. Run it from the repo folder: sh scripts/check-setup.sh
cd "$(dirname "$0")/.." || exit 1
bad=0
check() {
  if printf '%s' "$2" | LC_ALL=C grep -q '[^ -~]'; then
    echo "Problem: $1 has non-ASCII letters in its path: $2"
    bad=1
  else
    echo "OK: $1 ($2)"
  fi
}
check "the project folder" "$(pwd)"
check "your home folder" "$HOME"
check "GRADLE_USER_HOME" "${GRADLE_USER_HOME:-$HOME/.gradle}"
case "$(pwd)" in *" "*) echo "Note: the project folder has a space in its path; that works, but C:/frc/... is safer." ;; esac
if [ $bad -ne 0 ]; then
  echo
  echo "Java and the robot's native libraries can't load from such a folder on Windows."
  echo 'Fix: clone the project into a plain folder such as C:/frc/robot, and if your user folder'
  echo "isn't plain ASCII, set GRADLE_USER_HOME to C:/frc/gradle and open a new terminal."
  exit 1
fi
echo "Setup looks good."
