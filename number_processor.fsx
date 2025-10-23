// F# program to process a list of numbers
open System

// Function to calculate sum of numbers
let sumList lst = List.sum lst

// Function to calculate average of numbers
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (List.sum lst |> float) / (lst |> List.length |> float)

// Function to find maximum value in the list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find minimum value in the list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to filter even numbers
let evenNumbers lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers
let oddNumbers lst = List.filter (fun x -> x % 2 <> 0) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (averageList numbers)
    
    match maxList numbers with
    | Some max -> printfn "Maximum: %d" max
    | None -> printfn "Maximum: None"
    
    match minList numbers with
    | Some min -> printfn "Minimum: %d" min
    | None -> printfn "Minimum: None"
    
    printfn "Even numbers: %A" (evenNumbers numbers)
    printfn "Odd numbers: %A" (oddNumbers numbers)

// Example usage with a sample list of numbers
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20]
processNumbers sampleNumbers

// Additional example with negative numbers
printfn "\n--- Processing list with negative numbers ---"
let mixedNumbers = [-5; -2; 0; 3; 7; -10; 15]
processNumbers mixedNumbers