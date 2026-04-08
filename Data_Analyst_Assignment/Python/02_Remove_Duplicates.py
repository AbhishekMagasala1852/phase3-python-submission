# 02_Remove_Duplicates.py

def remove_duplicates(input_string):
    """
    Remove duplicate characters from a string using a loop
    
    Example:
    remove_duplicates("hello") → "helo"
    remove_duplicates("aabbcc") → "abc"
    """
    result = ""  # Empty string to build our result
    
    for char in input_string:        # Loop through each character
        if char not in result:        # If we haven't seen it before
            result = result + char     # Add it to the result
    
    return result

# Test the function
test_strings = ["hello", "aabbcc", "programming", "mississippi", "abracadabra"]

print("Remove Duplicates Results:")
print("-" * 40)
for text in test_strings:
    cleaned = remove_duplicates(text)
    print(f"'{text}' → '{cleaned}'")

# Keep terminal open when double-clicked
input("\nPress Enter to exit...")