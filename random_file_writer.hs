import System.Random
import Control.Monad
import Data.Char

-- Função para gerar um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- newStdGen
    let randomChars = take 10 $ randomRs ('a', 'z') gen
    return $ "random_file_" ++ randomChars ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite o conteúdo que deseja salvar no arquivo:"
    content <- getLine
    
    -- Lê múltiplas linhas até o usuário digitar uma linha vazia
    additionalContent <- readMultipleLines []
    
    let fullContent = unlines (content : additionalContent)
    
    -- Gera nome aleatório para o arquivo
    fileName <- generateRandomFileName
    
    -- Escreve o conteúdo no arquivo
    writeFile fileName fullContent
    
    putStrLn $ "Conteúdo salvo com sucesso no arquivo: " ++ fileName

-- Função auxiliar para ler múltiplas linhas de entrada
readMultipleLines :: [String] -> IO [String]
readMultipleLines lines = do
    nextLine <- getLine
    if null nextLine
        then return lines
        else readMultipleLines (lines ++ [nextLine])