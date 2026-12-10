#!/bin/sh
# Chapter 0.1 setup check (macOS / Linux / Git Bash): the project folder and Gradle's folder
# (GRADLE_USER_HOME) must be plain ASCII paths. Your home folder itself may have any name, as long
# as GRADLE_USER_HOME points to an ASCII folder. Run it from the repo folder: sh scripts/check-setup.sh
cd "$(dirname "$0")/.." || exit 1
bad=0
nonascii() { printf '%s' "$1" | LC_ALL=C grep -q '[^ -~]'; }
if nonascii "$(pwd)"; then
  echo "Problem: the project folder has non-ASCII letters in its path: $(pwd)"
  echo "  Fix: clone (or move) the project into a plain folder such as C:/frc/robot."
  bad=1
else
  echo "OK: the project folder ($(pwd))"
fi
gh="${GRADLE_USER_HOME:-$HOME/.gradle}"
if nonascii "$gh"; then
  if [ -n "$GRADLE_USER_HOME" ]; then
    echo "Problem: GRADLE_USER_HOME has non-ASCII letters in its path: $gh"
  else
    echo "Problem: Gradle's default folder is inside your home folder, whose name has non-ASCII letters: $gh"
  fi
  echo "  Fix: set GRADLE_USER_HOME to C:/frc/gradle (Windows: Start -> 'Edit environment variables"
  echo "  for your account' -> New), then reopen VS Code and every terminal. Your home folder can stay."
  bad=1
else
  echo "OK: Gradle's folder ($gh)"
fi
case "$(pwd)" in *" "*) echo "Note: the project folder has a space in its path; that works, but C:/frc/... is safer." ;; esac
[ $bad -ne 0 ] && exit 1
echo "Setup looks good."
