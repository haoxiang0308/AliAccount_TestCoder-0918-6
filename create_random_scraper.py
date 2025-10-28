#!/usr/bin/env python3
"""
Script to create a randomly named Python file with BeautifulSoup scraping code
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    
    Args:
        extension (str): File extension to use
        
    Returns:
        str: Random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def create_scraper_script(filename):
    """
    Create a Python script that scrapes page titles using BeautifulSoup
    
    Args:
        filename (str): The name of the file to create
    """
    script_content = '''#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def main():
    """
    Main function to demonstrate the scraper
    """
    print("Page Title Scraper")
    print("=" * 20)
    
    # Example URL - you can change this to any URL you want to scrape
    url = input("Enter URL to scrape (or press Enter for example.com): ").strip()
    if not url:
        url = "https://example.com"
    
    title = scrape_page_title(url)
    print(f"Title of {url}: {title}")
    
    # Save the result to a file
    output_filename = "scraped_titles.txt"
    print(f"Saving result to: {output_filename}")
    
    with open(output_filename, 'a', encoding='utf-8') as f:
        f.write(f"URL: {url}\\n")
        f.write(f"Title: {title}\\n")
        f.write("-" * 40 + "\\n")
    
    print("Done!")

if __name__ == "__main__":
    main()
'''

    with open(filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Created scraper script: {filename}")

def main():
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Create the scraper script with the random filename
    create_scraper_script(random_filename)
    
    print(f"Successfully created a BeautifulSoup scraper in {random_filename}")

if __name__ == "__main__":
    main()