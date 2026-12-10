package frc.robot;

import edu.wpi.first.math.geometry.Pose2d;
import edu.wpi.first.math.geometry.Pose3d;
import edu.wpi.first.wpilibj.RobotBase;
import frccourse.world.SimulateJava;
import frccourse.world.TruthSink;
import frccourse.world.World;
import java.util.Optional;
import java.util.function.IntFunction;
import org.littletonrobotics.junction.Logger;

/**
 * The only course code in your robot project. Given by the course: don't edit it (the grader reads
 * its fields by name). On a real robot every hook does nothing.
 *
 * <ul>
 *   <li>In SIM mode ({@code ./gradlew simulateJava}) it starts the course world, so the course
 *       robot's mechanisms move when your code drives them, and logs the world's truth under {@code
 *       World/...} so AdvantageScope shows it next to your own data.
 *   <li>When the grader runs a scenario, it sets {@link #loopHook} (loop stalls, counting) and, for
 *       stepped scenarios, {@link #motorIOFactory}.
 * </ul>
 */
public final class CourseHooks {
  private CourseHooks() {}

  /** Runs first in every {@code robotPeriodic()}. The grader injects loop stalls here. */
  public static volatile Runnable loopHook = () -> {};

  /**
   * Stepped grading (Phase 2): when set, mechanisms built on the generic {@code MotorIO} (given
   * from chapter 1.3 on) get their MotorIO from here, keyed by CAN ID, instead of a TalonFX.
   */
  public static volatile IntFunction<?> motorIOFactory = null;

  /** True when the course grader is running this program. */
  public static boolean isGraded() {
    return System.getProperty("course.harness") != null;
  }

  /** Where AdvantageKit writes the WPILOG when graded (a full .wpilog path). */
  public static String logPath() {
    return System.getProperty("course.logPath", "logs");
  }

  /** Called from the Robot constructor: in SIM mode, start the course world. */
  public static void robotInit() {
    if (RobotBase.isSimulation() && Constants.currentMode == Constants.Mode.SIM && !isGraded()) {
      SimulateJava.startIfSimulating();
    }
  }

  /**
   * SIM only: where the course world placed the robot (the scenario's intended start pose), so
   * odometry can start there instead of at the field's corner. Empty on a real robot, in REPLAY,
   * and before the world exists. Graded "noisy start" scenarios place the robot off this pose on
   * purpose: the robot only ever learns the intended one.
   */
  public static Optional<Pose2d> simStartPose() {
    World w = World.current();
    if (!RobotBase.isSimulation() || Constants.currentMode != Constants.Mode.SIM || w == null) {
      return Optional.empty();
    }
    return Optional.of(w.nominalStartPose());
  }

  /** Called from {@code simulationPeriodic()}: log the world's truth (World/... keys). */
  public static void simulationPeriodic() {
    World w = World.current();
    if (w != null) {
      w.publish(SINK);
    }
  }

  private static final TruthSink SINK =
      new TruthSink() {
        @Override
        public void put(String key, double value) {
          Logger.recordOutput(key, value);
        }

        @Override
        public void put(String key, boolean value) {
          Logger.recordOutput(key, value);
        }

        @Override
        public void put(String key, Pose3d... poses) {
          Logger.recordOutput(key, poses);
        }
      };
}
