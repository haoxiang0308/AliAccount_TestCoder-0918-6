#!/usr/bin/env python3
"""
Web Scraper - Page Title Extractor
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs.
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    titles = {}
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            # Send GET request
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()
            
            # Parse HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Extract title
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles[url] = title
            
        except requests.RequestException as e:
            titles[url] = f"Error: {str(e)}"
        except Exception as e:
            titles[url] = f"Error: {str(e)}"
    
    return titles


def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
        'https://httpbin.org/json'   # This will likely have no title
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped Titles:")
    print("-" * 50)
    for url, title in titles.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)


if __name__ == "__main__":
    main()