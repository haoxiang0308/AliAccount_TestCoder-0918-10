// F# Program to process a list of numbers
// Random filename generated for this program

// Define functions for processing numbers
let processNumbers inputList =
    // Calculate sum
    let sum = List.sum inputList
    
    // Calculate average
    let average = 
        if List.isEmpty inputList then 0.0
        else (List.sum inputList |> float) / (List.length inputList |> float)
    
    // Find min and max
    let minVal = List.min inputList
    let maxVal = List.max inputList
    
    // Filter even and odd numbers
    let evens = List.filter (fun x -> x % 2 = 0) inputList
    let odds = List.filter (fun x -> x % 2 <> 0) inputList
    
    // Calculate squares of numbers
    let squares = List.map (fun x -> x * x) inputList
    
    // Return a tuple with all results
    (sum, average, minVal, maxVal, evens, odds, squares)

// Example list of numbers to process
let sampleNumbers = [5; 12; 8; 21; 3; 17; 9; 14; 6; 11]

// Process the numbers
let (sum, avg, minVal, maxVal, evens, odds, squares) = processNumbers sampleNumbers

// Print the results
printfn "Input list: %A" sampleNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Minimum value: %d" minVal
printfn "Maximum value: %d" maxVal
printfn "Even numbers: %A" evens
printfn "Odd numbers: %A" odds
printfn "Squares: %A" squares

// Additional processing: Find numbers greater than the average
let aboveAverage = List.filter (fun x -> float x > avg) sampleNumbers
printfn "Numbers above average: %A" aboveAverage