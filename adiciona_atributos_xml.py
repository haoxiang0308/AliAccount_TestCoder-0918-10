import xml.etree.ElementTree as ET
import random
import string
import os

def adiciona_atributos_metadados(xml_file):
    # Parse do arquivo XML
    tree = ET.parse(xml_file)
    root = tree.getroot()
    
    # Função para gerar um nome aleatório
    def nome_arquivo_aleatorio():
        return ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.xml'
    
    # Adicionando atributos de metadados a cada elemento
    for elem in root.iter():
        # Adicionando atributo de identificação
        elem.set('id', ''.join(random.choices(string.ascii_letters + string.digits, k=8)))
        # Adicionando atributo de timestamp (simulado)
        elem.set('timestamp', f'2023-{random.randint(1,12):02d}-{random.randint(1,28):02d}T{random.randint(0,23):02d}:{random.randint(0,59):02d}:{random.randint(0,59):02d}')
        # Adicionando atributo de versão
        elem.set('version', f'1.{random.randint(0,9)}.{random.randint(0,9)}')
    
    # Gerando nome de arquivo aleatório
    nome_arquivo_saida = nome_arquivo_aleatorio()
    
    # Salvando o XML modificado no novo arquivo
    tree.write(nome_arquivo_saida, encoding='utf-8', xml_declaration=True)
    
    print(f'Arquivo XML modificado salvo como: {nome_arquivo_saida}')
    return nome_arquivo_saida

if __name__ == "__main__":
    # Caminho para o arquivo XML original
    xml_original = 'exemplo.xml'
    
    # Executando a função
    adiciona_atributos_metadados(xml_original)