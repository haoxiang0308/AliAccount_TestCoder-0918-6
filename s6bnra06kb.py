#!/usr/bin/env python3
"""
Web Scraper - Page Title Extractor

This script uses BeautifulSoup to scrape page titles from a given URL.
It saves the titles to a text file for further analysis.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time
from urllib.parse import urljoin, urlparse


def scrape_page_titles(url, max_pages=5):
    """
    Scrape page titles from a website and its linked pages.
    
    Args:
        url (str): The starting URL to scrape
        max_pages (int): Maximum number of pages to scrape
    
    Returns:
        list: List of tuples containing (page_url, title)
    """
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    visited_urls = set()
    titles_found = []
    
    # Add the starting URL to the queue
    urls_to_visit = [url]
    
    while urls_to_visit and len(titles_found) < max_pages:
        current_url = urls_to_visit.pop(0)
        
        if current_url in visited_urls:
            continue
            
        try:
            print(f"Scraping: {current_url}")
            response = requests.get(current_url, headers=headers, timeout=10)
            response.raise_for_status()
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Extract the title
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No Title Found"
            
            titles_found.append((current_url, title))
            visited_urls.add(current_url)
            
            # Find additional links to follow (only same domain)
            domain = urlparse(url).netloc
            links = soup.find_all('a', href=True)
            
            for link in links:
                href = link['href']
                absolute_url = urljoin(current_url, href)
                
                # Only follow links from the same domain
                if urlparse(absolute_url).netloc == domain and absolute_url not in visited_urls:
                    if absolute_url not in urls_to_visit:
                        urls_to_visit.append(absolute_url)
                        
        except requests.RequestException as e:
            print(f"Error fetching {current_url}: {e}")
        except Exception as e:
            print(f"Error parsing {current_url}: {e}")
            
        # Be respectful - add a small delay
        time.sleep(1)
    
    return titles_found


def save_titles_to_file(titles, filename="scraped_titles.txt"):
    """
    Save the scraped titles to a text file.
    
    Args:
        titles (list): List of tuples containing (page_url, title)
        filename (str): Output filename
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 50 + "\n\n")
        
        for url, title in titles:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Titles saved to {filename}")


def main():
    if len(sys.argv) < 2:
        print("Usage: python title_scraper.py <URL> [max_pages]")
        print("Example: python title_scraper.py https://example.com 5")
        return
    
    url = sys.argv[1]
    max_pages = int(sys.argv[2]) if len(sys.argv) > 2 else 5
    
    print(f"Starting to scrape titles from {url}")
    titles = scrape_page_titles(url, max_pages)
    
    if titles:
        print(f"\nFound {len(titles)} page titles")
        for url, title in titles:
            print(f"  - {title} ({url})")
        
        save_titles_to_file(titles)
    else:
        print("No titles found.")


if __name__ == "__main__":
    main()