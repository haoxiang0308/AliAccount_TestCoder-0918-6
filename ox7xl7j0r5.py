from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to see the page load
    time.sleep(3)
    
    print("Successfully opened Google!")
    
    # Optional: You can add more interactions here
    
finally:
    # Close the browser
    driver.quit()
