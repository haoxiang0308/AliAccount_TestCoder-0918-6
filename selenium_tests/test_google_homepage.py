from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time
import random
import string

# Optional: Specify the path to your ChromeDriver if it's not in PATH
# service = Service('/path/to/chromedriver')
# driver = webdriver.Chrome(service=service)

# Initialize the Chrome driver (assuming ChromeDriver is in PATH)
driver = webdriver.Chrome()

try:
    # Navigate to Google
    driver.get("https://www.google.com")

    # Add a small delay to see the page load (optional)
    time.sleep(2)

    # Example assertion: Check if the title contains 'Google'
    assert "Google" in driver.title

    print("Selenium test passed: Google homepage loaded successfully.")

    # Example interaction: Find the search box by its name attribute
    search_box = driver.find_element(By.NAME, "q")
    search_box.send_keys("Selenium Python" + "\n") # Add "\n" to submit the search

    time.sleep(3) # Wait to see the search results

finally:
    # Close the browser window
    driver.quit()
