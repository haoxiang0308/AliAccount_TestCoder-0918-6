#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and display the response.
"""

import requests
import json

def call_rest_api(url):
    """
    Makes a GET request to the specified URL and returns the response data.
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def main():
    # Example API endpoint (JSONPlaceholder - a fake online REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Making API request to: {api_url}")
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from the API")

if __name__ == "__main__":
    main()