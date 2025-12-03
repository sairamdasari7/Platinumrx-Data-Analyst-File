# 01_Time_Converter.py
# Convert integer minutes to "X hrs Y minutes" human readable form

def minutes_to_human(minutes: int) -> str:
    if minutes < 0:
        raise ValueError("minutes must be non-negative")
    hrs = minutes // 60
    mins = minutes % 60
    parts = []
    if hrs > 0:
        parts.append(f"{hrs} hr" + ("s" if hrs != 1 else ""))
    if mins > 0 or hrs == 0:
        parts.append(f"{mins} minute" + ("s" if mins != 1 else ""))
    return " ".join(parts)

if __name__ == "__main__":
    test_values = [130, 110, 0, 60, 61]
    for t in test_values:
        print(f"{t} -> {minutes_to_human(t)}")
