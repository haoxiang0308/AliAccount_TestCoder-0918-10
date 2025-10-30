open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let randomPart = String.init 8 (fun _ -> 
        let chars = [| 'a'..'z'; 'A'..'Z'; '0'..'9' |]
        chars.[random.Next(chars.Length)]
    )
    sprintf "data_%s%s" randomPart extension

// Example function that uses pipeline to process data
let processDataPipeline data =
    data
    |> List.map (fun x -> x * 2)  // Double each value
    |> List.filter (fun x -> x > 10)  // Keep only values greater than 10
    |> List.sort  // Sort the values
    |> List.rev  // Reverse the list

// Function to save processed data to a randomly named file
let saveDataToFile data =
    let fileName = generateRandomFileName ".txt"
    let content = 
        data 
        |> List.map string 
        |> String.concat "\n"
    File.WriteAllText(fileName, content)
    fileName

// Example usage
let originalData = [1; 5; 3; 8; 12; 7; 15; 2; 20; 9]
let processedData = originalData |> processDataPipeline
let savedFileName = saveDataToFile processedData

printfn "Original data: %A" originalData
printfn "Processed data: %A" processedData
printfn "Data saved to file: %s" savedFileName