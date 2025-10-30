// Swift enum with associated values
enum Color {
    case red
    case green
    case blue
    case custom(Int, Int, Int) // RGB values
    case named(String, Int, Int, Int) // Name with RGB values
}

// Example usage
let favoriteColor = Color.custom(255, 128, 0)
let themeColor = Color.named("Ocean Blue", 0, 128, 255)

switch favoriteColor {
case .red:
    print("Red color")
case .green:
    print("Green color")
case .blue:
    print("Blue color")
case .custom(let r, let g, let b):
    print("Custom color with RGB: \(r), \(g), \(b)")
case .named(let name, let r, let g, let b):
    print("Named color \(name) with RGB: \(r), \(g), \(b)")
}