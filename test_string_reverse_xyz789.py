import pytest

def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]

def test_string_reversal():
    """Test function for string reversal."""
    # Test basic string reversal
    assert reverse_string("hello") == "olleh"
    assert reverse_string("world") == "dlrow"
    
    # Test with empty string
    assert reverse_string("") == ""
    
    # Test with single character
    assert reverse_string("a") == "a"
    
    # Test with palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test with numbers and special characters
    assert reverse_string("12345") == "54321"
    assert reverse_string("!@#$%") == "%$#@!"
    
    # Test with spaces
    assert reverse_string("hello world") == "dlrow olleh"

if __name__ == "__main__":
    pytest.main()