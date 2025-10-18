import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Generate a random filename
random_filename = generate_random_filename()
print(f"Creating Selenium test file: {random_filename}")

# Create the Selenium test code
selenium_test_code = '''import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By

def run_selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    chrome_options.add_argument("--disable-gpu")
    chrome_options.add_argument("--window-size=1920,1080")

    # Initialize the Chrome driver with ChromeDriverManager
    driver = webdriver.Chrome(ChromeDriverManager().install(), options=chrome_options)

    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded by checking the title
        print(f"Page title: {driver.title}")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        # Check if the title contains "Google"
        assert "Google" in driver.title
        print("Selenium test completed successfully!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()
'''

# Write the test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_test_code)

print(f"Successfully created: {random_filename}")

# List all Python files in the workspace
print("\\nAll Python files in workspace:")
for file in os.listdir('/workspace'):
    if file.endswith('.py'):
        print(f"  - {file}")