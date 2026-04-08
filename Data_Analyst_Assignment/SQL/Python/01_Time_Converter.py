# 01_Time_Converter.py

def convert_minutes(total_minutes):
    """
    Convert minutes to "X hrs Y minutes" format
    
    Example:
    convert_minutes(130) → "2 hrs 10 minutes"
    """
    hours = total_minutes // 60      # Integer division (130 // 60 = 2)
    minutes = total_minutes % 60      # Modulo (130 % 60 = 10)
    
    return f"{hours} hrs {minutes} minutes"

# Test the function
test_values = [45, 90, 130, 200, 0, 75]

print("Time Conversion Results:")
print("-" * 30)
for minutes in test_values:
    result = convert_minutes(minutes)
    print(f"{minutes} minutes → {result}")

# Keep terminal open when double-clicked
input("\nPress Enter to exit...")