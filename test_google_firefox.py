import random
import string
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.common.by import By
import time


def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def create_selenium_test():
    """Create the Selenium test code for Firefox."""
    test_code = '''
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Set up Firefox options
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode
    
    # Initialize the driver
    driver = webdriver.Firefox(options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to ensure page loads
        time.sleep(2)
        
        # Verify that we're on the Google page by checking the title
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''
    return test_code.strip()


def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the test code
    test_code = create_selenium_test()
    
    # Write the test code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to: {random_filename}")


if __name__ == "__main__":
    main()