import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode for testing
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
        # Save this test to a randomly named .py file
        random_filename = create_random_filename()
        
        # Write the test code to the randomly named file
        with open(random_filename, 'w') as f:
            f.write('''import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode for testing
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page loaded
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
        # Save this test to a randomly named .py file
        random_filename = create_random_filename()
        
        # Write the test code to the randomly named file
        with open(random_filename, 'w') as f:
            f.write("# Selenium test saved to randomly named file")
        
        print(f"Test saved to: {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
''')
        
        print(f"Test saved to: {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()