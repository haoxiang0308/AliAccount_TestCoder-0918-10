# Programa Haskell - Leitura de Entrada e Gravação em Arquivo com Nome Aleatório

Este programa em Haskell lê entrada do usuário e salva em um arquivo com nome aleatório.

## Funcionamento

O programa:
1. Solicita ao usuário que digite seu texto
2. Lê todas as entradas até encontrar EOF (Ctrl+D no Unix/Linux/Mac ou Ctrl+Z no Windows)
3. Gera um nome de arquivo aleatório no formato `user_input_xxxxxxxx.txt` onde `xxxxxxxx` é uma sequência aleatória de 8 letras minúsculas
4. Salva o conteúdo no arquivo gerado
5. Informa ao usuário o nome do arquivo onde o conteúdo foi salvo

## Como compilar e executar

Para compilar o programa:
```bash
ghc random_file_writer.hs
```

Para executar:
```bash
./random_file_writer
```

Ou execute diretamente com o interpretador:
```bash
runhaskell random_file_writer.hs
```

## Exemplo de uso

Após executar o programa, digite seu texto e pressione Ctrl+D para finalizar:

```
Digite seu texto (pressione Enter seguido de Ctrl+D para finalizar):
Esta é uma entrada de exemplo
que será salva em um arquivo
com nome aleatório.
^D
Texto salvo no arquivo: user_input_abc123de.txt
```

O conteúdo será salvo em um arquivo com nome aleatório no diretório atual.