import System.Random
import System.IO
import Data.List

-- Function to generate a random string of specified length
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- newStdGen
    let randomChars = take len $ randomRs ('a','z') gen
    return randomChars

-- Function to generate a random filename
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Generate an 8-character random string to use as part of the filename
    randomPart <- generateRandomString 8
    return $ "user_input_" ++ randomPart ++ ".txt"

main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Enter seguido de Ctrl+D para finalizar):"
    
    -- Read all input until EOF (Ctrl+D on Unix/Linux/Mac or Ctrl+Z on Windows)
    content <- getContents
    
    -- Generate a random filename
    fileName <- generateRandomFileName
    
    -- Write content to the file
    writeFile fileName content
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName