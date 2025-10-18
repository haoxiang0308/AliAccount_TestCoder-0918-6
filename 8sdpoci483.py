from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def run_selenium_test():
    # Set up the webdriver (make sure you have ChromeDriver installed)
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page
        time.sleep(2)
        
        # You can add more interactions here if needed
        print("Successfully opened Google")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()
