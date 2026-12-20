# Course Robot Project

Your robot repository for the PULSE 11905 FRC programming course (WPILib 2027, Java 25, Phoenix 6, AdvantageKit).

- **Course handbook:** <https://pulse-11905.github.io/frc-course/>
- **Hebrew handbook:** <https://pulse-11905.github.io/frc-course/he/>

## Day-one commands

Check your machine setup first:

```powershell
# Windows (PowerShell / VS Code terminal)
powershell -ExecutionPolicy Bypass -File .\scripts\check-setup.ps1
.\scripts\setup-advantagescope.cmd
```

```bash
# macOS / Linux
./scripts/check-setup.sh
```

Build, test, simulate, and run a chapter's public checks locally:

```powershell
# Windows (PowerShell / VS Code terminal)
.\gradlew.bat test                                 # compile + unit tests
.\gradlew.bat run                                  # start the robot in the course simulator
.\gradlew.bat courseGrade "-Pchapter=0.1"          # run chapter 0.1's public scenarios locally
```

```bash
# macOS / Linux
./gradlew test
./gradlew run
./gradlew courseGrade -Pchapter=0.1
```

In Windows PowerShell, keep quotes around `"-Pchapter=0.1"` so PowerShell does not split the flag at the dot.

## Workflow

1. Create a branch for each chapter (`git switch -c ch0-1`).
2. Read the chapter on the course site and build the mechanism or feature.
3. Run `.\gradlew.bat run` (or `./gradlew run` on macOS/Linux), inspect your `.wpilog` in AdvantageScope, and run `.\gradlew.bat courseGrade "-Pchapter=<id>"`.
4. Open a draft pull request against `main`, then fill in your proof and mark it **Ready for review**.
5. Need a hint? Comment `/hint <task>` on your PR. Stuck? Add the `need help` label.

Do not edit `.github/workflows/`, `src/main/java/frc/robot/CourseHooks.java`, or the course block at the bottom of `settings.gradle`.
