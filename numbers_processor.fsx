// F# Program to process a list of numbers

// Function to calculate the sum of a list of numbers
let sumList lst = List.sum lst

// Function to calculate the average of a list of numbers
let averageList lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = sumList lst |> float
        sum / (lst |> List.length |> float)

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to filter even numbers
let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers
let filterOdd lst = List.filter (fun x -> x % 2 <> 0) lst

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the list and display results
printfn "Original list: %A" numbers
printfn "Sum: %d" (sumList numbers)
printfn "Average: %.2f" (averageList numbers)
printfn "Maximum: %A" (maxList numbers)
printfn "Minimum: %A" (minList numbers)
printfn "Even numbers: %A" (filterEven numbers)
printfn "Odd numbers: %A" (filterOdd numbers)

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Additional processing: find numbers greater than 5
let greaterThanFive = List.filter (fun x -> x > 5) numbers
printfn "Numbers greater than 5: %A" greaterThanFive