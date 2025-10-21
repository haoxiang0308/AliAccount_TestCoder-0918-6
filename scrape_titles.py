import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"URL: {url}")
            print(f"Title: {title}")
            print("-" * 50)
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def save_titles_to_file(titles, filename="scraped_titles.txt"):
    """Save the scraped titles to a file"""
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Titles saved to {filename}")

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        "https://example.com",
        "https://python.org",
        "https://github.com",
        "https://stackoverflow.com"
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    # Save titles to a file
    save_titles_to_file(titles, "scraped_titles.txt")
    
    # Generate a random name for this script
    random_script_name = generate_random_filename(".py")
    print(f"This script could be saved with a random name like: {random_script_name}")