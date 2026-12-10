package frc.robot;

import edu.wpi.first.wpilibj.RobotBase;

/** Don't add anything here. The course grader constructs {@link Robot} itself. */
public final class Main {
  private Main() {}

  public static void main(String... args) {
    RobotBase.startRobot(Robot::new);
  }
}
