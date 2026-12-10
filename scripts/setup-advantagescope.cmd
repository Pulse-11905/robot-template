@echo off
rem Installs the course robot's 3D model where AdvantageScope looks for robots, so its 3D view
rem draws the course robot (with a moving arm, elevator and shooter). Double-click it, or run it
rem from any terminal. Run it once, and again after a pull that changes assets\Robot_CourseBot;
rem then close AdvantageScope completely and open it again (it reads models only at launch).

setlocal
set "SOURCE=%~dp0..\assets\Robot_CourseBot"
set "TARGET=%APPDATA%\AdvantageScope\userAssets\Robot_CourseBot"

if not exist "%SOURCE%\config.json" (
  echo Cannot find the robot model in "%SOURCE%".
  goto :fail
)
robocopy "%SOURCE%" "%TARGET%" /MIR /NJH /NJS /NFL /NDL /NP >nul
if errorlevel 8 (
  echo Copying the model to "%TARGET%" failed.
  goto :fail
)
echo Installed the course robot model in:
echo   %TARGET%
echo.
echo Close AdvantageScope completely and open it again, then pick "Course Bot" as the robot
echo in a 3D Field tab. Components: World/ComponentPoses.
call :pause_if_double_clicked
exit /b 0

:fail
call :pause_if_double_clicked
exit /b 1

:pause_if_double_clicked
echo %cmdcmdline% | "%SystemRoot%\System32\find.exe" /i "%~nx0" >nul && pause
exit /b 0
