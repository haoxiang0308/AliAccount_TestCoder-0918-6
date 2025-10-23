# F# Number Processing Program

This project contains an F# program that processes a list of numbers and saves the results to a file with a random name.

## Files

- `NumberProcessor.fs`: The main F# source code
- `NumberProcessor.fsproj`: The F# project file

## How to Run

To compile and run this F# program, you need to have .NET SDK installed with F# support.

1. Compile the program:
   ```bash
   dotnet build
   ```
   
2. Run the program:
   ```bash
   dotnet run
   ```

Alternatively, if you have the F# compiler directly installed:
   ```bash
   fsharpc NumberProcessor.fs -o NumberProcessor.exe
   ./NumberProcessor.exe
   ```

## Program Functionality

The program:
1. Creates a list of numbers [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
2. Processes these numbers (in this case, squares each number)
3. Generates a random filename in the format "output_[random_number].txt"
4. Saves both the original and processed numbers to the file
5. Prints the name of the output file to the console