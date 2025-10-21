import requests
import json
import random
import string

def call_rest_api():
    """
    Makes a call to a REST API and displays the response
    """
    try:
        # Example API - JSONPlaceholder (free testing API)
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make the GET request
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

if __name__ == "__main__":
    call_rest_api()