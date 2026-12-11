package frc.robot;

import org.wpilib.framework.RobotBase;

/**
 * The runtime mode AdvantageKit uses. On a SystemCore it is always REAL. In simulation it is {@link
 * #simMode}: SIM (the course world moves the robot) or REPLAY (re-run a log through your code).
 */
public final class Constants {
  private Constants() {}

  public static final Mode simMode = Mode.SIM;
  public static final Mode currentMode = RobotBase.isReal() ? Mode.REAL : simMode;

  public enum Mode {
    /** Running on a real robot. */
    REAL,
    /** Running the course world simulator. */
    SIM,
    /** Replaying a log file. */
    REPLAY
  }
}
