import xml.etree.ElementTree as ET
import random
import string

# Create the root element
root = ET.Element("book")

# Add child elements with sample data
title = ET.SubElement(root, "title")
title.text = "The Great Gatsby"

author = ET.SubElement(root, "author")
author.text = "F. Scott Fitzgerald"

isbn = ET.SubElement(root, "isbn")
isbn.text = "978-0-7432-7356-5"

# Generate a random filename
random_filename = "book_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".xml"

# Create the tree and write to the random file
tree = ET.ElementTree(root)
tree.write(random_filename, encoding="utf-8", xml_declaration=True)

print(f"XML file generated: {random_filename}")