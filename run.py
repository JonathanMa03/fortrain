import numpy as np
import matplotlib.pyplot as plt
import train_core

n_steps = 5000
dt = 0.1

accel_rate = 0.8
brake_rate = 1.0
max_speed = 30.0

stations = np.array([500.0, 1200.0, 2000.0], dtype=np.float64)
dwell_time = 20.0

segment_starts = np.array([0.0, 600.0, 1200.0, 1800.0], dtype=np.float64)
segment_speeds = np.array([25.0, 15.0, 30.0, 10.0], dtype=np.float64)

time, x, v, a, state, station_id, speed_limit = train_core.simulate_train(
    n_steps,
    dt,
    accel_rate,
    brake_rate,
    max_speed,
    stations,
    dwell_time,
    segment_starts,
    segment_speeds,
)

plt.figure()
plt.plot(time, x)
plt.xlabel("Time")
plt.ylabel("Position")
plt.title("Train Position Over Time")
plt.show()

plt.figure()
plt.plot(time, v, label="Train Speed")
plt.plot(time, speed_limit, "--", label="Speed Limit")
plt.xlabel("Time")
plt.ylabel("Speed")
plt.title("Train Speed vs. Track Speed Limit")
plt.legend()
plt.show()

plt.figure()
plt.plot(time, a)
plt.xlabel("Time")
plt.ylabel("Acceleration")
plt.title("Train Acceleration Over Time")
plt.show()

plt.figure()
plt.plot(time, state)
plt.xlabel("Time")
plt.ylabel("State")
plt.title("Train Operating State")
plt.show()

plt.figure()
plt.plot(time, station_id)
plt.title("Current Target Station")
plt.xlabel("Time")
plt.ylabel("Station Index")
plt.show()

print("Final position:", x[-1])
print("Final velocity:", v[-1])
print("Final station:", station_id[-1])
print("Final state:", state[-1])