# Programa Haskell: Leitura e Escrita em Arquivo com Nome Aleatório

Este diretório contém um programa Haskell que lê entrada do usuário e salva em um arquivo com nome aleatório.

## Descrição

O programa `random_file_writer.hs` faz o seguinte:

1. Lê a entrada do usuário (várias linhas até uma linha vazia ser inserida)
2. Gera um nome de arquivo aleatório no formato `random_file_xxxxxxxxxx.txt`
3. Salva o conteúdo no arquivo com nome aleatório
4. Informa ao usuário o nome do arquivo criado

## Como usar

Para compilar e executar o programa, você precisa ter o compilador Haskell (GHC) instalado:

```bash
# Compilar o programa
ghc random_file_writer.hs

# Executar o programa
./random_file_writer
```

Ou executar diretamente com o interpretador:

```bash
runhaskell random_file_writer.hs
```

## Dependências

O programa usa os seguintes módulos do Haskell:
- `System.Random`: Para gerar o nome aleatório do arquivo
- `Control.Monad`: Módulo padrão para programação funcional
- `Data.Char`: Módulo padrão com funções para caracteres

## Exemplo de uso

Após executar o programa, você será solicitado a digitar o conteúdo que deseja salvar. Digite as linhas que deseja salvar e pressione Enter em uma linha vazia para finalizar. O programa criará um arquivo com nome aleatório contendo o conteúdo digitado.