import requests

def call_rest_api(url, method='GET', headers=None, params=None, data=None, json_data=None):
    """
    Call a REST API using the requests library.
    
    Args:
        url (str): The API endpoint URL
        method (str): HTTP method (GET, POST, PUT, DELETE, etc.)
        headers (dict): Optional HTTP headers
        params (dict): Optional query parameters
        data (dict): Optional form data
        json_data (dict): Optional JSON data
    
    Returns:
        dict: The JSON response from the API, or None if request fails
    """
    try:
        response = requests.request(
            method=method,
            url=url,
            headers=headers,
            params=params,
            data=data,
            json=json_data
        )
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Try to return JSON response
        try:
            return response.json()
        except ValueError:
            # If response is not JSON, return text
            return {'text': response.text}
            
    except requests.exceptions.RequestException as e:
        print(f"Request failed: {e}")
        return None


if __name__ == "__main__":
    # Example usage: Call JSONPlaceholder API (a free fake REST API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {api_url}")
    result = call_rest_api(api_url)
    
    if result:
        print("Response:")
        print(result)
    else:
        print("Failed to get response from API")
