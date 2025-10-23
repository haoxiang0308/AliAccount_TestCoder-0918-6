import random
import string

# Generate a random filename with .fs extension
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"/workspace/{random_name}.fs"

# F# function to compute the square of a number
fsharp_code = '''// Function to compute the square of a number
let square x = x * x

// Example usage
let result = square 5
printfn "The square of 5 is %d" result
'''

# Write the code to the randomly named file
with open(filename, 'w') as f:
    f.write(fsharp_code)

print(f"F# function saved to {filename}")