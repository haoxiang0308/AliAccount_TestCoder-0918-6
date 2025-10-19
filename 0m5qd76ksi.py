import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

# Set up Chrome options (use headless mode for compatibility)
chrome_options = Options()
chrome_options.add_argument('--headless')  # Run in background
chrome_options.add_argument('--no-sandbox')
chrome_options.add_argument('--disable-dev-shm-usage')

# Initialize the driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get('https://www.google.com')
    
    # Wait for the page to load
    time.sleep(3)
    
    # Print the title of the page to confirm it loaded
    print(f'Page title: {driver.title}')
    
    # Close the browser
    driver.quit()
    
    print('Test completed successfully!')
    
except Exception as e:
    print(f'An error occurred: {e}')
    if 'driver' in locals():
        driver.quit()
