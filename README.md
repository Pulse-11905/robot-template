# Course Robot Project

Your robot repository for the PULSE 11905 FRC programming course (WPILib 2027, Java 25, Phoenix 6, AdvantageKit).

- **Course handbook:** <https://pulse-11905.github.io/frc-course/>
- **Hebrew handbook:** <https://pulse-11905.github.io/frc-course/he/>

## Day-one commands

Check your machine setup first:

```powershell
# Windows (PowerShell)
.\scripts\check-setup.ps1
.\scripts\setup-advantagescope.cmd
```

```bash
# macOS / Linux
./scripts/check-setup.sh
```

Build, test, simulate, and run a chapter's public checks locally:

```bash
./gradlew test                        # compile + unit tests
./gradlew run                         # start the robot in the course simulator
./gradlew courseGrade -Pchapter=1.1   # run chapter 1.1's public scenarios locally
```

On Windows PowerShell, use `.\gradlew.bat` in place of `./gradlew`.

## Workflow

1. Create a branch for each chapter (`git checkout -b ch1.1`).
2. Read the chapter on the course site and build the mechanism or feature.
3. Run `./gradlew run`, inspect your `.wpilog` in AdvantageScope, and run `./gradlew courseGrade -Pchapter=<id>`.
4. Open a pull request against `main` with your proof screenshot and short answer.
5. Need a hint? Comment `/hint` on your PR. Stuck? Add the `need help` label.

Do not edit `.github/workflows/`, `src/main/java/frc/robot/CourseHooks.java`, or the course block at the bottom of `settings.gradle`.
