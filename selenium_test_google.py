import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def selenium_test():
    # Set up Chrome options with headless mode and additional options for containerized environments
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")  # Bypass OS security model
    chrome_options.add_argument("--disable-dev-shm-usage")  # Overcome limited resource problems
    chrome_options.add_argument("--disable-gpu")  # Applicable to Windows OS only
    chrome_options.add_argument("--remote-debugging-port=9222")  # This is important for containerized environments
    chrome_options.add_argument("--window-size=1920,1080")  # Set a specific window size
    chrome_options.binary_location = "/usr/bin/chromium"  # Specify the Chromium binary location
    
    # Setup ChromeDriver with webdriver-manager for Chromium
    service = Service(ChromeDriverManager(driver_version="141.0.7390.107").install())
    
    # Initialize the Chrome WebDriver
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        # Verify we're on the correct page by checking the title
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

# Create the Selenium test code as a string
test_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time

def test_open_google():
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")  # Bypass OS security model
    chrome_options.add_argument("--disable-dev-shm-usage")  # Overcome limited resource problems
    chrome_options.add_argument("--disable-gpu")  # Applicable to Windows OS only
    chrome_options.add_argument("--remote-debugging-port=9222")  # This is important for containerized environments
    chrome_options.add_argument("--window-size=1920,1080")  # Set a specific window size
    chrome_options.binary_location = "/usr/bin/chromium"  # Specify the Chromium binary location
    
    service = Service(ChromeDriverManager(driver_version="141.0.7390.107").install())
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        driver.get("https://www.google.com")
        time.sleep(2)
        assert "Google" in driver.title
        print("Successfully opened Google!")
    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''

# Generate a random filename
random_filename = create_random_filename()

# Save the test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(test_code)

print(f"Selenium test saved to: {random_filename}")

# Run the test
selenium_test()