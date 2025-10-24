# Function to solve quadratic equations in Julia
function solve_quadratic(a, b, c)
    """
    Solves quadratic equation ax^2 + bx + c = 0
    Returns a tuple of the two solutions (roots)
    """
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One repeated root
        root = -b / (2*a)
        return (root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return (root1, root2)
    end
end

# Example usage:
# result = solve_quadratic(1, -5, 6)  # x^2 - 5x + 6 = 0
# println("Roots: ", result)