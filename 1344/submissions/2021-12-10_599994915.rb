def hour_to_angle(hour)
  (hour * 30)
end

def angle_clock(hour, minutes)
  hour_part = minutes / 60.0
  hour += hour_part
  
  # Calculate 1 value
  small_handle_angle = hour_to_angle(hour)
  large_handle_angle = minutes * 6
  
  value = (large_handle_angle - small_handle_angle).abs

  if value > 180
    value = (value - 360).abs
  end

  value
end

