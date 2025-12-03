# 02_Remove_Duplicates.py
# Remove duplicate characters from a string preserving first occurrence using a loop

def remove_duplicates(s: str) -> str:
    result = ""
    seen = set()
    for ch in s:
        if ch not in seen:
            result += ch
            seen.add(ch)
    return result

if __name__ == "__main__":
    tests = ["banana", "aabbcc", "Hello Hello!", ""]
    for t in tests:
        print(f"'{t}' -> '{remove_duplicates(t)}'")
