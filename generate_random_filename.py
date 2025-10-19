import os
import random
import string
import shutil

# Define the content of the F# program
fsharp_code = """// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
    let sum = List.sum numbers
    let average = if List.isEmpty numbers then 0.0 else (float sum) / (float (List.length numbers))
    let max = if List.isEmpty numbers then 0 else List.max numbers
    let min = if List.isEmpty numbers then 0 else List.min numbers
    
    (evenNumbers, oddNumbers, sum, average, max, min)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]

// Process the numbers
let (even, odd, sum, avg, max, min) = processNumbers numbers

// Display results
printfn "Original numbers: %A" numbers
printfn "Even numbers: %A" even
printfn "Odd numbers: %A" odd
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Maximum: %d" max
printfn "Minimum: %d" min

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Filter numbers greater than 10
let greaterThan10 = List.filter (fun x -> x > 10) numbers
printfn "Numbers greater than 10: %A" greaterThan10
"""

# Generate a random filename with .fsx extension
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.fsx"

# Create the file with random name
random_filename = generate_random_filename()
file_path = os.path.join("/workspace", random_filename)

with open(file_path, 'w') as f:
    f.write(fsharp_code)

print(f"F# program saved to: {file_path}")