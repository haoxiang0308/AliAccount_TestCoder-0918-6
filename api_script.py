import requests
import json

def call_api_and_save():
    """
    Calls a REST API and processes the response
    """
    try:
        # Example API call to JSONPlaceholder (a test API)
        response = requests.get("https://jsonplaceholder.typicode.com/posts/1")
        
        # Check if request was successful
        if response.status_code == 200:
            data = response.json()
            print("API call successful!")
            print("Data received:")
            print(json.dumps(data, indent=2))
            return data
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

if __name__ == "__main__":
    call_api_and_save()