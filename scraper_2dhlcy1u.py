#!/usr/bin/env python3
"""
Web Scraper to extract page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
import random
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Get the title tag
        title_tag = soup.find('title')
        if title_tag:
            title = title_tag.get_text().strip()
        else:
            title = "No title found"
            
        return title
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {str(e)}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {str(e)}")
        return None


def scrape_multiple_pages(urls, delay_range=(1, 3)):
    """
    Scrape titles from multiple URLs with a random delay between requests
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        
        title = scrape_page_title(url)
        if title:
            results.append({
                'url': url,
                'title': title
            })
            print(f"  Title: {title}")
        else:
            print(f"  Failed to scrape title")
        
        # Add a random delay between requests to be respectful to the server
        if i < len(urls) - 1:  # Don't delay after the last request
            delay = random.uniform(*delay_range)
            time.sleep(delay)
    
    return results


def save_results_to_csv(results, filename='scraped_titles.csv'):
    """
    Save the scraped results to a CSV file
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        fieldnames = ['url', 'title']
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        
        writer.writeheader()
        for result in results:
            writer.writerow(result)
    
    print(f"Results saved to {filename}")


def main():
    """
    Main function to demonstrate the web scraper
    """
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Simple HTML page for testing
        'https://example.com',
        'https://httpbin.org/robots.txt',  # This will likely not have a title
    ]
    
    print("Starting web title scraper...")
    results = scrape_multiple_pages(urls)
    
    if results:
        save_results_to_csv(results)
        print("\nScraping completed successfully!")
        print("Results:")
        for result in results:
            print(f"  {result['url']}: {result['title']}")
    else:
        print("No results were obtained.")


if __name__ == "__main__":
    main()