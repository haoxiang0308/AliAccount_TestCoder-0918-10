-- Versão simplificada do programa para testar funcionalidade
import System.Random
import System.IO

main :: IO ()
main = do
    putStrLn "Digite uma linha de conteúdo para salvar no arquivo:"
    content <- getLine
    
    -- Gera nome aleatório para o arquivo
    gen <- newStdGen
    let randomChars = take 10 $ randomRs ('a', 'z') gen
    let fileName = "random_file_" ++ randomChars ++ ".txt"
    
    -- Escreve o conteúdo no arquivo
    writeFile fileName content
    
    putStrLn $ "Conteúdo salvo com sucesso no arquivo: " ++ fileName