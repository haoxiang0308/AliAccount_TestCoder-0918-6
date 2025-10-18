import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded by checking the title
        print(f"Page title: {driver.title}")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        # You can add more interactions here if needed
        assert "Google" in driver.title
        
        print("Selenium test completed successfully!")
        
    finally:
        # Close the browser
        driver.quit()

# Generate a random filename
random_filename = generate_random_filename()
print(f"Saving test to: {random_filename}")

# Save the test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write('''import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded by checking the title
        print(f"Page title: {driver.title}")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        # You can add more interactions here if needed
        assert "Google" in driver.title
        
        print("Selenium test completed successfully!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
''')

# Run the test
if __name__ == "__main__":
    selenium_test()