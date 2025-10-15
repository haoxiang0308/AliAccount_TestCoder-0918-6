#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs.
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            results.append((url, title))
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: Random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(8))
    return f"scraped_titles_{random_part}.py"

def main():
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.github.com",
        "https://www.stackoverflow.com"
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nResults:")
    for url, title in titles:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Generate random filename and save results
    filename = generate_random_filename()
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n\n")
        f.write("page_titles = [\n")
        for url, title in titles:
            f.write(f"    ('{url}', '{title}'),\n")
        f.write("]\n")
        
    print(f"\nResults saved to {filename}")

if __name__ == "__main__":
    main()