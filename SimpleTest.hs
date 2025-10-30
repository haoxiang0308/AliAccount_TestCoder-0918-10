module Main where

import System.Random
import System.IO
import Data.Time
import Control.Monad

-- Gera um nome de arquivo aleatório com timestamp
generateRandomFileName :: IO String
generateRandomFileName = do
    currentTime <- getCurrentTime
    gen <- newStdGen
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
        chars = "abcdefghijklmnopqrstuvwxyz0123456789"
        randomStr = take 6 $ randomRs (0, length chars - 1) gen
        fileName = "entrada_" ++ timeStr ++ "_" ++ [chars !! i | i <- randomStr] ++ ".txt"
    return fileName

main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Enter para finalizar):"
    userInput <- getLine
    
    fileName <- generateRandomFileName
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName