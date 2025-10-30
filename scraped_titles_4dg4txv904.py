# Auto-generated script with scraped titles

scraped_data = {
    "https://httpbin.org/html": "No title found",
    "https://example.com": "Example Domain",
    "https://httpbin.org/robots.txt": "Error fetching URL: 503 Server Error: Service Temporarily Unavailable for url: https://httpbin.org/robots.txt",
}

if __name__ == "__main__":
    for url, title in scraped_data.items():
        print(f"{url}: {title}")
