import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and processes the response
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            data = response.json()
            
            # Print the response data
            print("Response data:")
            print(json.dumps(data, indent=2))
            
            # Save the response to a file
            filename = "api_response_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"
            with open(filename, 'w') as f:
                json.dump(data, f, indent=2)
            
            print(f"Response saved to {filename}")
            return filename
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()