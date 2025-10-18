import time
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
