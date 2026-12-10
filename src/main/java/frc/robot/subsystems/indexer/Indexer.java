package frc.robot.subsystems.indexer;

import com.ctre.phoenix6.CANBus;
import com.ctre.phoenix6.hardware.TalonFX;
import org.wpilib.command2.SubsystemBase;

/**
 * The indexer: one roller that moves a ball from the intake to the shooter.
 *
 * <p>Chapter 0.1: make this a subsystem with {@code run()} and {@code stop()} command factories,
 * and bind it in {@link frc.robot.RobotContainer}.
 */
public class Indexer extends SubsystemBase {
  private final TalonFX motor = new TalonFX(IndexerConstants.MOTOR_ID, new CANBus());
}
