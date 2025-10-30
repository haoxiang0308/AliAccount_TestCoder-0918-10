module Main where

import System.Random
import System.IO
import Control.Monad
import Data.Time
import Data.Char

-- Gera uma string aleatória de comprimento especificado
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- newStdGen
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        randomIndices = take len $ randomRs (0, length chars - 1) gen
    return $ map (chars !!) randomIndices

-- Gera um nome de arquivo único com timestamp e string aleatória
generateUniqueFileName :: IO String
generateUniqueFileName = do
    -- Obtém o timestamp atual
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Gera uma string aleatória curta
    randomStr <- generateRandomString 6
    
    -- Combina timestamp e string aleatória para criar o nome do arquivo
    return $ "entrada_" ++ timeStr ++ "_" ++ randomStr ++ ".txt"

main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Enter duas vezes para finalizar):"
    
    -- Lê múltiplas linhas de entrada até encontrar uma linha vazia
    lines <- readMultipleLines []
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateUniqueFileName
    
    -- Escreve o conteúdo no arquivo
    writeFile fileName (unlines lines)
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName

-- Função para ler múltiplas linhas até encontrar uma linha vazia
readMultipleLines :: [String] -> IO [String]
readMultipleLines acc = do
    line <- getLine
    if null line
        then return (reverse acc)
        else readMultipleLines (line : acc)