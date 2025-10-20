//
//  StringExtension.swift
//  String Extension for Reverse Method
//

import Foundation

// Extension to add reverse functionality to String type
extension String {
    /// Returns a new string with the characters in reverse order
    func reversed() -> String {
        return String(self.reversed())
    }
    
    /// Reverses the string in place by mutating the original string
    mutating func reverse() {
        self = String(self.reversed())
    }
}

// Example usage:
/*
let originalString = "Hello, World!"
let reversedString = originalString.reversed()
print("Original: \(originalString)")
print("Reversed: \(reversedString)")

var mutableString = "Swift"
print("Before reverse: \(mutableString)")
mutableString.reverse()
print("After reverse: \(mutableString)")
*/