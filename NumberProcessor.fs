open System
open System.IO

// Function to process a list of numbers (example: square each number)
let processNumbers numbers =
    List.map (fun x -> x * x) numbers

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let randomPart = random.Next(100000, 999999) // Generate a random 6-digit number
    sprintf "output_%d%s" randomPart extension

// Main program
let main() =
    // Example list of numbers
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Original numbers: %A" numbers
    
    // Process the numbers
    let processedNumbers = processNumbers numbers
    
    printfn "Processed numbers (squared): %A" processedNumbers
    
    // Generate a random filename
    let fileName = generateRandomFileName ".txt"
    
    // Convert the processed numbers to a string
    let content = sprintf "Original numbers: %A\nProcessed numbers (squared): %A" numbers processedNumbers
    
    // Write to the file
    File.WriteAllText(fileName, content)
    
    printfn "Results saved to file: %s" fileName

// Run the program
main()