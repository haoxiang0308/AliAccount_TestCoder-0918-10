#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    # Verifica se o número foi fornecido
    if [ -z "$number" ]; then
        echo "Erro: Nenhum número fornecido"
        return 1
    fi
    
    # Verifica se o número é um inteiro
    if ! [[ "$number" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$number' não é um número inteiro"
        return 1
    fi
    
    # Verifica se o número é par usando o operador módulo
    if [ $((number % 2)) -eq 0 ]; then
        echo "O número $number é par"
        return 0
    else
        echo "O número $number é ímpar"
        return 1
    fi
}

# Exemplo de uso (opcional - pode ser removido)
# if [ $# -eq 1 ]; then
#     is_even $1
# fi