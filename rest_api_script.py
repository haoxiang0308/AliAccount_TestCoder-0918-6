import requests
import random
import string
import os

def make_api_call():
    """
    Makes a REST API call to a sample API and returns the response
    """
    try:
        # Using JSONPlaceholder API which is a free testing API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API call: {e}")
        return None

def generate_random_filename():
    """
    Generates a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """
    Creates a new Python script with API call functionality and saves it with a random name
    """
    # Get the API response
    api_data = make_api_call()
    
    if api_data is not None:
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Create the content for the new script
        script_content = f'''import requests

def get_api_data():
    """
    Makes a REST API call to a sample API and returns the response
    """
    try:
        url = "https://jsonplaceholder.typicode.com/posts/1"
        response = requests.get(url)
        
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            return response.json()
        else:
            print(f"API call failed with status code: {{response.status_code}}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API call: {{e}}")
        return None

if __name__ == "__main__":
    print("This script was randomly generated!")
    get_api_data()
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to: {random_filename}")
        return random_filename
    
    return None

if __name__ == "__main__":
    saved_file = save_script_to_random_file()
    if saved_file:
        print(f"The API call script has been saved to {saved_file}")
    else:
        print("Failed to save the script")