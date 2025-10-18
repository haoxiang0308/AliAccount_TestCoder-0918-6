import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Generate a random filename
random_filename = generate_random_filename()
print(f"Saving test to: {random_filename}")

# Save the test code to the randomly named file
test_code = '''import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    chrome_options.add_argument("--disable-gpu")
    chrome_options.add_argument("--remote-debugging-port=9222")
    
    # Initialize the Chrome driver
    try:
        driver = webdriver.Chrome(options=chrome_options)
    except Exception as e:
        print(f"Error initializing Chrome driver: {e}")
        # Try without specific options
        driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded by checking the title
        print(f"Page title: {driver.title}")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        assert "Google" in driver.title
        print("Selenium test completed successfully!")
        
    except Exception as e:
        print(f"Error during test execution: {e}")
    finally:
        # Close the browser
        try:
            driver.quit()
        except:
            pass

if __name__ == "__main__":
    selenium_test()
'''

with open(random_filename, 'w') as f:
    f.write(test_code)

print(f"Created file: {random_filename}")

# List the content of the workspace to confirm the file was created
import os
print("Files in workspace:")
for file in os.listdir('/workspace'):
    if file.endswith('.py'):
        print(f"  - {file}")