#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string


def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if not present
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
            
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results


def main():
    """Main function to demonstrate the scraper."""
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Scraping example URLs...")
    results = scrape_multiple_pages(urls)
    
    print("\nSummary of Results:")
    print("-" * 30)
    for url, title in results.items():
        print(f"{url}: {title}")
    
    # Allow user to input custom URL
    print("\n" + "=" * 40)
    user_url = input("Enter a URL to scrape its title (or press Enter to skip): ").strip()
    if user_url:
        title = scrape_page_title(user_url)
        print(f"Title of {user_url}: {title}")


if __name__ == "__main__":
    main()