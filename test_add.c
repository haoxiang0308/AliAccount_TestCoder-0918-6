#include <stdio.h>

// Declare the assembly function
extern int add_numbers(int a, int b);

int main() {
    int x = 15;
    int y = 25;
    int result = add_numbers(x, y);
    
    printf("The sum of %d and %d is %d\n", x, y, result);
    
    // Test with other values
    printf("The sum of %d and %d is %d\n", 100, 200, add_numbers(100, 200));
    printf("The sum of %d and %d is %d\n", -5, 10, add_numbers(-5, 10));
    
    return 0;
}