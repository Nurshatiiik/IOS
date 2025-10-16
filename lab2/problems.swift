//Problem 1: FizzBuzz

for i in 1...100 {
    if i % 15 == 0 {
        print("FizzBuzz")
    } else if i % 3 == 0 {
        print("Fizz")
    } else if i % 5 == 0 {
        print("Buzz")
    } else {
        print(i)
    }
}

//Problem 2: Prime Numbers

import Foundation

func isPrime(_ number: Int) -> Bool {
    if number <= 1 { return false }
    if number <= 3 { return true }
    if number % 2 == 0 { return false }
    // check odd divisors up to sqrt(number)
    let limit = Int(Double(number).squareRoot())
    var i = 3
    while i <= limit {
        if number % i == 0 { return false }
        i += 2
    }
    return true
}

// Print primes 1..100
for n in 1...100 {
    if isPrime(n) {
        print(n)
    }
}

//Problem 3: Temperature Converter
import Foundation

print("Enter temperature value: ", terminator: "")
if let input = readLine(), let value = Double(input) {
    print("Enter unit (C, F, or K): ", terminator: "")
    if let unit = readLine()?.uppercased() {
        var celsius: Double = 0.0
        var fahrenheit: Double = 0.0
        var kelvin: Double = 0.0
        
        switch unit {
        case "C":
            celsius = value
            fahrenheit = (value * 9/5) + 32
            kelvin = value + 273.15
        case "F":
            fahrenheit = value
            celsius = (value - 32) * 5/9
            kelvin = celsius + 273.15
        case "K":
            kelvin = value
            celsius = value - 273.15
            fahrenheit = (celsius * 9/5) + 32
        default:
            print("Invalid unit. Please enter C, F, or K.")
            exit(0)
        }
        
        print("\nConverted temperatures:")
        print("Celsius: \(String(format: "%.2f", celsius)) °C")
        print("Fahrenheit: \(String(format: "%.2f", fahrenheit)) °F")
        print("Kelvin: \(String(format: "%.2f", kelvin)) K")
    }
} else {
    print("Invalid input.")
}

//Problem 4: Shopping List Manager

import Foundation

// Create an empty array to store shopping list items
var shoppingList: [String] = []

// Function to show the menu
func showMenu() {
    print("""
    \n=== Shopping List Manager ===
    1. Add item
    2. Remove item
    3. Show shopping list
    4. Exit
    """)
}

var isRunning = true

while isRunning {
    showMenu()
    print("Enter your choice (1-4): ", terminator: "")
    
    // Read user input
    if let choice = readLine() {
        switch choice {
        case "1":
            print("Enter item to add: ", terminator: "")
            if let item = readLine(), !item.isEmpty {
                shoppingList.append(item)
            } else {
                print("⚠️ Invalid item.")
            }
            
        case "2":
            print("Enter item to remove: ", terminator: "")
            if let item = readLine() {
                if let index = shoppingList.firstIndex(of: item) {
                    shoppingList.remove(at: index)
                } else {
                    print("⚠️ Item not found.")
                }
            }
            
        case "3":
            print("\n🛒 Your Shopping List:")
            if shoppingList.isEmpty {
                print("The list is empty.")
            } else {
                for (index, item) in shoppingList.enumerated() {
                    print("\(index + 1). \(item)")
                }
            }
            
        case "4":
            print("👋 Exiting the app. Goodbye!")
            isRunning = false
            
        default:
            print("⚠️ Invalid choice. Please enter a number between 1 and 4.")
        }
    }
}


//Problem 5: Word Frequency Counter
import Foundation

print("Enter a sentence:")
guard let sentence = readLine() else {
    print("No input.")
    exit(0)
}

// Remove punctuation characters using CharacterSet
let punctuation = CharacterSet.punctuationCharacters
let cleaned = sentence.unicodeScalars.map { punctuation.contains($0) ? " " : String($0) }.joined()
let lowercased = cleaned.lowercased()

// Split by whitespace
let words = lowercased.split { $0.isWhitespace }.map(String.init)

var freq: [String: Int] = [:]
for w in words where !w.isEmpty {
    freq[w, default: 0] += 1
}

// Print frequencies sorted by descending count then alphabetically
let sorted = freq.sorted { a, b in
    if a.value == b.value { return a.key < b.key }
    return a.value > b.value
}

print("Word frequencies:")
for (word, count) in sorted {
    print("\(word): \(count)")
}

//Problem 6: Fibonacci Sequence
import Foundation

func fibonacci(_ n: Int) -> [Int] {
    if n <= 0 {
        return []
    }
    if n == 1 {
        return [0]
    }
    // Start with the first two numbers: 0, 1
    var sequence = [0, 1]

    for i in 2..<n {
        let nextNumber = sequence[i - 1] + sequence[i - 2]
        sequence.append(nextNumber)
    }
    
    return sequence
}

print(terminator: "")
if let input = readLine(), let n = Int(input) {
    let result = fibonacci(n)
    print("Fibonacci sequence: \(result)")
}

//Problem 7: Grade Calculator
import Foundation

var students: [String: Int] = [:]

print("How many students? ", terminator: "")
if let input = readLine(), let count = Int(input) {
    for i in 1...count {
        print("Enter name of student \(i): ", terminator: "")
        let name = readLine() ?? "Unknown"
        
        print("Enter score: ", terminator: "")
        if let scoreInput = readLine(), let score = Int(scoreInput) {
            students[name] = score
        } else {
            print("Invalid score. Setting to 0.")
            students[name] = 0
        }
    }
    
    let scores = Array(students.values)
    
    if !scores.isEmpty {
        let total = scores.reduce(0, +)
        let average = Double(total) / Double(scores.count)
        let highest = scores.max() ?? 0
        let lowest = scores.min() ?? 0
        
        print("Average score: \(average)")
        print("Highest score: \(highest)")
        print("Lowest score: \(lowest)\n")
        
        for (name, score) in students {
            if Double(score) >= average {
                print("\(name): \(score) above")
            } else {
                print("\(name): \(score) below")
            }
        }
    } else {
        print("No student data entered.")
    }
}

//Problem 8: Palindrome Checker
import Foundation

func isPalindrome(_ text: String) -> Bool {
    let simple = text.lowercased().replacingOccurrences(of: " ", with: "")
    return simple == String(simple.reversed())
}

print("Enter text: ", terminator: "")
if let input = readLine() {
    if isPalindrome(input) {
        print("It's a palindrome")
    } else {
        print("Not a palindrome")
    }
}
//Problem 9: Simple Calculator
import Foundation

func add(_ a: Double, _ b: Double) -> Double { a + b }
func sub(_ a: Double, _ b: Double) -> Double { a - b }
func mul(_ a: Double, _ b: Double) -> Double { a * b }
func div(_ a: Double, _ b: Double) -> Double? { b == 0 ? nil : a / b }

var again = "y"

while again == "y" {
    print("First number: ", terminator: "")
    let a = Double(readLine() ?? "") ?? 0
    print("Second number: ", terminator: "")
    let b = Double(readLine() ?? "") ?? 0
    print("Choose (+, -, *, /): ", terminator: "")
    let op = readLine() ?? ""
    
    var result: Double?
    
    if op == "+" { result = add(a, b) }
    else if op == "-" { result = sub(a, b) }
    else if op == "*" { result = mul(a, b) }
    else if op == "/" {
        if let r = div(a, b) {
            result = r
        } else {
            print("❌ Can't divide by zero!")
        }
    } else {
        print("❌ Wrong operation!")
    }
    
    if let r = result {
        print("Result: \(r)")
    }
    
    print("Again? (y/n): ", terminator: "")
    again = readLine() ?? "n"
}

print("👋 Bye!")

//Problem 10: Unique Characters
import Foundation

func hasUniqueCharacters(_ text: String) -> Bool {
    var chars: [Character] = []
    for c in text {
        if chars.contains(c) {
            return false
        }
        chars.append(c)
    }
    return true
}

print("Enter text: ", terminator: "")
if let input = readLine() {
    if hasUniqueCharacters(input) {
        print("✅ All unique")
    } else {
        print("❌ Not unique")
    }
}
