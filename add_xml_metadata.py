import xml.etree.ElementTree as ET
import random
import string
import os

def random_string(length=8):
    """Função para gerar strings aleatórias"""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Função para adicionar atributos a todos os elementos
    def add_attributes_recursive(element, level=0):
        # Adiciona atributos de metadados
        element.set('id', f'elem_{random_string(6)}')
        element.set('created_at', f'2023-{random.randint(1, 12):02d}-{random.randint(1, 28):02d}')
        element.set('version', f'{random.randint(1, 3)}.{random.randint(0, 9)}')
        element.set('processed', 'true')
        
        # Adiciona atributo com nível de profundidade
        element.set('depth_level', str(level))
        
        # Processa recursivamente os filhos
        for child in element:
            add_attributes_recursive(child, level + 1)
    
    add_attributes_recursive(root)
    return root

def save_xml_with_random_name(root_element, prefix="metadata_xml_"):
    """
    Salva o elemento XML em um arquivo com nome aleatório
    """
    # Gera um nome de arquivo aleatório
    random_suffix = random_string(10)
    filename = f"{prefix}{random_suffix}.xml"
    
    # Salva o XML no arquivo
    tree = ET.ElementTree(root_element)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    return filename

# Exemplo de uso
if __name__ == "__main__":
    # XML de exemplo
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>John Doe</name>
        <age>30</age>
        <address>
            <street>123 Main St</street>
            <city>New York</city>
        </address>
    </person>
    <person>
        <name>Jane Smith</name>
        <age>25</age>
    </person>
</root>"""
    
    print("XML original:")
    print(sample_xml)
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    print("\nXML modificado com atributos de metadados:")
    # Converte para string para exibir
    modified_xml_str = ET.tostring(modified_root, encoding='unicode')
    print(modified_xml_str)
    
    # Salva em arquivo com nome aleatório
    filename = save_xml_with_random_name(modified_root)
    print(f"\nXML salvo em: {filename}")
    
    # Verifica o conteúdo do arquivo salvo
    with open(filename, 'r', encoding='utf-8') as f:
        saved_content = f.read()
        print(f"\nConteúdo do arquivo {filename}:")
        print(saved_content)