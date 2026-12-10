package frc.robot.subsystems.indexer;

/** The indexer on the course robot (robot-spec.yml {@code indexer}). Given by the course. */
public final class IndexerConstants {
  private IndexerConstants() {}

  /** CAN ID of the indexer's TalonFX. */
  public static final int MOTOR_ID = 41;

  /** Motor rotations per roller rotation. */
  public static final double GEAR_RATIO = 4.0;

  /** Voltage that feeds a ball towards the shooter (positive = towards the shooter). */
  public static final double RUN_VOLTS = 6.0;
}
