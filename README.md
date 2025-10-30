# Programa Haskell: Leitura e Gravação de Entrada do Usuário

## Descrição
Este projeto contém um programa Haskell que lê entrada do usuário e a salva em um arquivo com nome aleatório. O nome do arquivo é composto por:
- Prefixo: "user_input_"
- Timestamp no formato: YYYYMMDD_HHMMSS
- Número aleatório entre 100000 e 999999
- Extensão: .txt

## Código Fonte
O arquivo `random_file_writer.hs` contém o código-fonte do programa.

## Como Executar
Para executar este programa, você precisa ter o compilador Haskell (GHC) instalado em seu sistema:

```bash
# Instalar GHC (no Debian/Ubuntu)
sudo apt update
sudo apt install ghc

# Compilar o programa
ghc random_file_writer.hs -o random_file_writer

# Executar o programa
./random_file_writer
```

## Funcionalidades
1. O programa solicita ao usuário que digite seu texto
2. Lê toda a entrada do usuário até encontrar EOF (Ctrl+D no Linux/Mac ou Ctrl+Z no Windows)
3. Gera um nome de arquivo aleatório combinando timestamp e número aleatório
4. Salva o texto digitado pelo usuário no arquivo com o nome gerado
5. Informa ao usuário o nome do arquivo onde o texto foi salvo

## Bibliotecas Utilizadas
- `System.Random`: Para gerar números aleatórios
- `Data.Time.Format` e `Data.Time.Clock`: Para obter e formatar o timestamp
- `System.IO`: Para operações de entrada e saída