// F# program to process a list of numbers
open System

// Function to process a list of numbers (example: calculate sum, average, max, min)
let processNumbers numbers =
    if List.isEmpty numbers then
        printfn "List is empty"
        (0.0, 0.0, None, None)
    else
        let sum = List.sum numbers
        let avg = List.average numbers
        let max = List.max numbers
        let min = List.min numbers
        printfn "Sum: %f" sum
        printfn "Average: %f" avg
        printfn "Max: %f" max
        printfn "Min: %f" min
        (sum, avg, Some max, Some min)

// Example list of numbers
let numbers = [1.5; 2.7; 3.9; 4.1; 5.3; 6.8; 7.2; 8.6; 9.4; 10.0]

printfn "Processing list of numbers: %A" numbers
let result = processNumbers numbers

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Filter even numbers (checking if the integer part is even)
let evenNumbers = List.filter (fun x -> int x % 2 = 0) numbers
printfn "Numbers with even integer parts: %A" evenNumbers