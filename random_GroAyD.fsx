// F# program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = List.averageBy float numbers

// Function to find even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Function to find odd numbers
let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Even numbers: %A" evenNumbers
printfn "Odd numbers: %A" oddNumbers
printfn "Squared numbers: %A" squaredNumbers

// Additional processing: find maximum and minimum
let max = List.max numbers
let min = List.min numbers
printfn "Maximum: %d" max
printfn "Minimum: %d" min