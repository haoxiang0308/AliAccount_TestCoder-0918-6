import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def save_script_to_random_file(source_file, destination_dir="."):
    """Save the content of source_file to a randomly named file in destination_dir."""
    # Read the content of the source file
    with open(source_file, 'r') as f:
        content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the full path for the destination file
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Write the content to the randomly named file
    with open(destination_path, 'w') as f:
        f.write(content)
    
    print(f"Script saved to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    # Save the API script to a randomly named file
    source_script = "api_script.py"
    saved_file_path = save_script_to_random_file(source_script, ".")
    print(f"Randomly named file created: {saved_file_path}")