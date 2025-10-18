"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2) where x1 and x2 can be real or complex numbers
"""
function solve_quadratic(a, b, c)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate the two solutions using the quadratic formula
    if discriminant >= 0
        # Real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
    else
        # Complex solutions
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
    end
    
    return (x1, x2)
end

# Example usage:
# println(solve_quadratic(1, -5, 6))  # Should output (3.0, 2.0) for x^2 - 5x + 6 = 0
# println(solve_quadratic(1, 0, 1))   # Should output a complex solution for x^2 + 1 = 0