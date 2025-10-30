#!/usr/bin/env python3
"""
Demonstração da lógica do programa Haskell em Python
"""
import random
import string

def generate_random_filename():
    """Gera um nome de arquivo aleatório no mesmo padrão do programa Haskell"""
    random_chars = ''.join(random.choices(string.ascii_lowercase, k=10))
    return f"random_file_{random_chars}.txt"

def main():
    print("Digite o conteúdo que deseja salvar no arquivo:")
    content_lines = []
    
    while True:
        line = input()
        if not line:  # Linha vazia para finalizar
            break
        content_lines.append(line)
    
    full_content = '\n'.join(content_lines)
    
    # Gera nome aleatório para o arquivo
    filename = generate_random_filename()
    
    # Escreve o conteúdo no arquivo
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(full_content)
    
    print(f"Conteúdo salvo com sucesso no arquivo: {filename}")

if __name__ == "__main__":
    main()