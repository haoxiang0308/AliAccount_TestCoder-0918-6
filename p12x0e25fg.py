import requests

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
            print(f"API call failed with status code: {response.status_code}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API call: {e}")
        return None

if __name__ == "__main__":
    print("This script was randomly generated!")
    get_api_data()
