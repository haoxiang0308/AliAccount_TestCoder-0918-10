import System.Random
import Data.Time.Format
import Data.Time.Clock
import Data.Char
import Control.Monad
import System.IO

-- Função para gerar um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Gerar um número aleatório
    randomNum <- randomRIO (100000, 999999) :: IO Int
    -- Obter timestamp atual para mais variação
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    let fileName = "user_input_" ++ timestamp ++ "_" ++ show randomNum ++ ".txt"
    return fileName

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D ou Ctrl+Z para finalizar):"
    
    -- Ler toda a entrada do usuário
    userInput <- getContents
    
    -- Gerar nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escrever a entrada no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName