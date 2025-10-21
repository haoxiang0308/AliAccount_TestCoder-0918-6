import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def save_to_random_file(content):
    """
    Function to save content to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    with open(random_name, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_name}")
    return random_name

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Create the content to save
        content = f'''# Auto-generated script with API response
import json

# API Response Data
api_response = {json.dumps(api_data, indent=2)}

def display_api_data():
    print("API Response:")
    print(api_response)

if __name__ == "__main__":
    display_api_data()
'''
        
        # Save the content to a randomly named file
        random_filename = save_to_random_file(content)
        print(f"Script saved as: {random_filename}")