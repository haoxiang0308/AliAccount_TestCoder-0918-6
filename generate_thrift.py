import random
import string

def generate_random_filename():
    """Generate a random filename with .thrift extension"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.thrift"

def generate_product_thrift():
    """Generate Apache Thrift struct for a Product"""
    thrift_content = '''struct Product {
    1: i32 id,
    2: string name,
    3: string description,
    4: double price,
    5: i32 category_id,
    6: string image_url,
    7: i32 stock_quantity,
    8: bool is_active = true,
    9: string created_at,
    10: string updated_at
}
'''
    return thrift_content

def main():
    # Generate the Product struct content
    product_thrift = generate_product_thrift()
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Write the content to the file
    with open(filename, 'w') as f:
        f.write(product_thrift)
    
    print(f"Generated Apache Thrift struct for Product and saved to {filename}")

if __name__ == "__main__":
    main()