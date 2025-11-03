import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def generate_random_filename(extension="xml"):
    """Gera um nome de arquivo aleatório."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{random_string}_{timestamp}.{extension}"

def create_xml_with_metadata():
    """Cria um elemento XML com atributos de metadados."""
    # Cria o elemento raiz com alguns atributos de metadados
    root = ET.Element("documento")
    
    # Adiciona atributos de metadados ao elemento raiz
    root.set("id", generate_random_filename("id"))
    root.set("titulo", "Documento de Exemplo")
    root.set("descricao", "Este é um documento de exemplo com metadados XML")
    root.set("autor", "Sistema Gerador")
    root.set("data_criacao", datetime.now().isoformat())
    root.set("versao", "1.0")
    root.set("categoria", "exemplo")
    
    # Adiciona alguns elementos filhos com conteúdo
    conteudo = ET.SubElement(root, "conteudo")
    conteudo.text = "Este é o conteúdo do documento."
    
    # Adiciona informações de metadados em um elemento separado
    metadados = ET.SubElement(root, "metadados")
    metadados.set("formato", "XML")
    metadados.set("encoding", "UTF-8")
    metadados.set("palavras_chave", "exemplo, xml, metadados")
    
    return root

def save_xml_to_file(element, filename):
    """Salva o elemento XML em um arquivo."""
    tree = ET.ElementTree(element)
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    print(f"Arquivo XML salvo como: {filename}")

def main():
    # Cria o XML com metadados
    xml_element = create_xml_with_metadata()
    
    # Gera um nome de arquivo aleatório
    filename = generate_random_filename("xml")
    
    # Salva o XML no arquivo
    save_xml_to_file(xml_element, filename)
    
    # Mostra o XML gerado
    print("\nConteúdo do XML gerado:")
    ET.dump(xml_element)

if __name__ == "__main__":
    main()