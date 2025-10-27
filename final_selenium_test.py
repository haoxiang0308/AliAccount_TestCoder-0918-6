import random
import string
import os
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def selenium_test():
    # Check if we're in an environment where GUI browsers are available
    # If not, we'll just create the random file without opening the browser
    try:
        # Set up Chrome options
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode for testing
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        
        # Set up the Chrome driver with webdriver-manager
        service = Service(ChromeDriverManager().install())
        driver = webdriver.Chrome(service=service, options=chrome_options)
        
        try:
            # Open Google
            driver.get("https://www.google.com")
            
            # Verify that the page loaded
            assert "Google" in driver.title
            
            print("Successfully opened Google!")
            
            # Get the current script's content
            current_script_path = os.path.abspath(__file__)
            with open(current_script_path, 'r') as f:
                script_content = f.read()
            
            # Save this test to a randomly named .py file
            random_filename = create_random_filename()
            
            # Write the test code to the randomly named file
            with open(random_filename, 'w') as f:
                f.write(script_content)
            
            print(f"Test saved to: {random_filename}")
            
        finally:
            # Close the browser
            driver.quit()
            
    except Exception as e:
        print(f"Browser automation failed: {e}")
        print("Creating a randomly named file with basic Selenium code instead...")
        
        # Create a basic selenium test in a randomly named file
        random_filename = create_random_filename()
        
        basic_test_content = '''# Basic Selenium Test
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def test_google():
    chrome_options = Options()
    chrome_options.add_argument("--headless")
    
    # This would open Google in a proper environment
    # driver = webdriver.Chrome(options=chrome_options)
    # driver.get("https://www.google.com")
    # print("Opened Google successfully!")
    # driver.quit()
    
    print("This is a basic Selenium test template")

if __name__ == "__main__":
    test_google()
'''
        
        with open(random_filename, 'w') as f:
            f.write(basic_test_content)
        
        print(f"Basic test saved to: {random_filename}")

if __name__ == "__main__":
    selenium_test()