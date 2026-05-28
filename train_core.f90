subroutine simulate_train(n_steps, dt, accel_rate, brake_rate, max_speed, &
                          stations, dwell_time, &
                          segment_starts, segment_speeds, &
                          time, x, v, a, state, station_id, speed_limit)

  implicit none

  integer, intent(in) :: n_steps
  real(8), intent(in) :: dt, accel_rate, brake_rate, max_speed, dwell_time

  real(8), intent(in) :: stations(:)
  real(8), intent(in) :: segment_starts(:)
  real(8), intent(in) :: segment_speeds(:)

  real(8), intent(out) :: time(n_steps), x(n_steps), v(n_steps), a(n_steps)
  real(8), intent(out) :: speed_limit(n_steps)
  integer, intent(out) :: state(n_steps), station_id(n_steps)

  integer :: i, curr_station, n_stations
  integer :: seg, n_segments
  real(8) :: curr_x, curr_v, curr_a
  real(8) :: dist_to_station, braking_dist, dwell_remaining
  real(8) :: active_limit

  n_stations = size(stations)
  n_segments = size(segment_starts)

  curr_x = 0.0d0
  curr_v = 0.0d0
  curr_a = 0.0d0
  curr_station = 1
  dwell_remaining = 0.0d0

  do i = 1, n_steps

     time(i) = (i - 1) * dt

     active_limit = segment_speeds(1)

     do seg = 1, n_segments
        if (curr_x >= segment_starts(seg)) then
           active_limit = segment_speeds(seg)
        end if
     end do

     active_limit = min(active_limit, max_speed)
     speed_limit(i) = active_limit

     if (curr_station > n_stations) then
        curr_a = 0.0d0
        curr_v = 0.0d0
        state(i) = 4

     else if (dwell_remaining > 0.0d0) then
        curr_a = 0.0d0
        curr_v = 0.0d0
        dwell_remaining = dwell_remaining - dt
        state(i) = 3

     else
        dist_to_station = stations(curr_station) - curr_x
        braking_dist = (curr_v * curr_v) / (2.0d0 * brake_rate)

        if (dist_to_station <= 2.0d0 .and. curr_v < 0.5d0) then
           curr_x = stations(curr_station)
           curr_v = 0.0d0
           curr_a = 0.0d0
           dwell_remaining = dwell_time
           curr_station = curr_station + 1
           state(i) = 3

        else if (dist_to_station <= braking_dist + 1.0d0) then
           curr_a = -brake_rate
           state(i) = 2

        else if (curr_v < active_limit) then
           curr_a = accel_rate
           state(i) = 0

        else
           curr_a = 0.0d0
           state(i) = 1
        end if

        curr_v = curr_v + curr_a * dt

        if (curr_v < 0.0d0) then
           curr_v = 0.0d0
        end if

        if (curr_v > active_limit) then
           curr_v = active_limit
        end if

        curr_x = curr_x + curr_v * dt
     end if

     x(i) = curr_x
     v(i) = curr_v
     a(i) = curr_a
     station_id(i) = curr_station

  end do

end subroutine simulate_train