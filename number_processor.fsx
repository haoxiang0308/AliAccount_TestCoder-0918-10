open System
open System.IO
open System.Collections.Generic

// Function to process a list of numbers
let processNumbers numbers =
    // Example processing: square each number, filter even results, and sort
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even results
    |> List.sort  // Sort the results

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [1..12] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let processedNumbers = processNumbers numbers

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers

// Generate random filename and save the processed numbers
let fileName = generateRandomFileName ".txt"
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers

File.WriteAllText(fileName, content)
printfn "Results saved to file: %s" fileName