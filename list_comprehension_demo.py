import random
import string

def generate_random_filename(ext="txt"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"sequence_output_{random_string}.{ext}"

def erlang_style_list_comprehension():
    """Simulate Erlang list comprehension to generate a sequence."""
    # This mimics Erlang's [X*X || X <- lists:seq(1, 10)] 
    # which generates squares of numbers from 1 to 10
    sequence = [x*x for x in range(1, 11)]
    return sequence

def save_sequence_to_random_file():
    """Generate a sequence using list comprehension and save to a random filename."""
    sequence = erlang_style_list_comprehension()
    filename = generate_random_filename()
    
    with open(filename, 'w') as f:
        f.write(f"Generated sequence using list comprehension: {sequence}\n")
        f.write(f"This represents the Erlang equivalent: [X*X || X <- lists:seq(1, 10)]\n")
        f.write(f"Which generates squares of numbers from 1 to 10: {sequence}")
    
    print(f"Generated sequence {sequence} and saved to {filename}")
    return filename, sequence

if __name__ == "__main__":
    filename, sequence = save_sequence_to_random_file()