import xml.etree.ElementTree as ET
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .xml extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.xml"

def create_book_xml():
    """Create an XML file representing a book with title, author, and ISBN"""
    # Create the root element
    root = ET.Element("book")
    
    # Add book details
    title = ET.SubElement(root, "title")
    title.text = "The Great Adventure"
    
    author = ET.SubElement(root, "author")
    author.text = "Jane Smith"
    
    isbn = ET.SubElement(root, "isbn")
    isbn.text = "978-0-123456-78-9"
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Create the tree and write to file
    tree = ET.ElementTree(root)
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    
    print(f"Book XML saved to: {filename}")
    return filename

if __name__ == "__main__":
    create_book_xml()