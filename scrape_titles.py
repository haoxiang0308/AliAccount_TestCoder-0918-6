#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script will fetch web pages and extract their titles.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Return the text content of the title tag, stripped of extra whitespace
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: A random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.py"


def main():
    """
    Main function to demonstrate the scraping functionality
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page with HTML content
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    # Create a new script with the scraped data
    with open(random_filename, 'w') as f:
        f.write('# Auto-generated script with scraped titles\n\n')
        f.write('scraped_data = {\n')
        for url in urls:
            title = scrape_page_title(url)
            f.write(f'    "{url}": "{title}",\n')
        f.write('}\n\n')
        f.write('if __name__ == "__main__":\n')
        f.write('    for url, title in scraped_data.items():\n')
        f.write('        print(f"{url}: {title}")\n')
    
    print(f"New script saved as: {random_filename}")


if __name__ == "__main__":
    main()