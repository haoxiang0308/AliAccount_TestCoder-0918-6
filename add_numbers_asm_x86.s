# x86 Assembly function to add two numbers
# This function takes two integer arguments and returns their sum

.section .text
.global add_numbers

# Function: add_numbers
# Parameters: two integers (passed in %edi and %esi for System V ABI on x86-64)
# Returns: sum of the two integers
add_numbers:
    # Function prologue (not strictly necessary for this simple function)
    pushq   %rbp
    movq    %rsp, %rbp
    
    # Add the two parameters
    # On x86-64 System V ABI:
    # - First parameter is in %rdi (or %edi for 32-bit)
    # - Second parameter is in %rsi (or %esi for 32-bit)
    movl    %edi, %eax    # Move first parameter to %eax
    addl    %esi, %eax    # Add second parameter to %eax
    
    # Function epilogue
    popq    %rbp
    ret                   # Return with result in %eax