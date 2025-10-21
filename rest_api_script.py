#!/usr/bin/env python3
"""
A Python script that demonstrates calling a REST API using the requests library.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder as a demo API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("Successfully called the REST API!")
            print(f"Status Code: {response.status_code}")
            print("Response Data:")
            print(json.dumps(response.json(), indent=2))
            return response.json()
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    """
    Main function to execute the script
    """
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script to a randomly named file: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write the content to the new random filename
        with open(random_filename, 'w') as dest_file:
            dest_file.write(script_content)
        
        print(f"Script successfully saved as {random_filename}")

if __name__ == "__main__":
    main()