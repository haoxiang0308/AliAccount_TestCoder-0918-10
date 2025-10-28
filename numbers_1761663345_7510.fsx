// F# program to process a list of numbers

open System

// Function to calculate the sum of numbers in a list
let sumList lst = List.sum lst

// Function to find the maximum value in a list
let maxInList lst = List.max lst

// Function to find the minimum value in a list
let minInList lst = List.min lst

// Function to filter even numbers from a list
let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers from a list
let filterOdd lst = List.filter (fun x -> x % 2 <> 0) lst

// Function to square each number in a list
let squareList lst = List.map (fun x -> x * x) lst

// Function to calculate the average of numbers in a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = List.sum lst
        let count = List.length lst
        float sum / float count

// Function to double each number in a list
let doubleList lst = List.map (fun x -> x * 2) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Maximum: %d" (maxInList numbers)
    printfn "Minimum: %d" (minInList numbers)
    printfn "Even numbers: %A" (filterEven numbers)
    printfn "Odd numbers: %A" (filterOdd numbers)
    printfn "Squared numbers: %A" (squareList numbers)
    printfn "Doubled numbers: %A" (doubleList numbers)
    printfn "Average: %.2f" (averageList numbers)
    printfn ""

// Example usage with different lists
let numbers1 = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let numbers2 = [15; 23; 8; 42; 7; 31; 19; 100]
let numbers3 = [-5; -2; 0; 3; 8; -1; 12; -10]

printfn "Processing first list:"
processNumbers numbers1

printfn "Processing second list:"
processNumbers numbers2

printfn "Processing third list (with negative numbers):"
processNumbers numbers3

// Create a new list with random numbers using System.Random
let random = System.Random()
let randomNumbers = [for i in 1..15 -> random.Next(-50, 51)] // Random numbers between -50 and 50
printfn "Processing randomly generated list:"
processNumbers randomNumbers