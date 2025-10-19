// F# program to process a list of numbers
open System

// Function to process the list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = 
        match numbers with
        | [] -> 0.0
        | _ -> (float sum) / (float (List.length numbers))
    let max = List.max numbers
    let min = List.min numbers
    (sum, average, max, min)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, average, max, min) = processNumbers numbers

// Print the results
printfn "Numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Max: %d" max
printfn "Min: %d" min