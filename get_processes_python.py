#!/usr/bin/env python3
import psutil
import csv
import random
import string

def generate_random_filename():
    """Generate a random filename with .csv extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"processes_{random_string}.csv"

def get_processes_and_save():
    """Get list of processes and save to a CSV file with random name"""
    # Generate random filename
    filename = generate_random_filename()
    
    # Get list of processes
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Skip processes that are no longer running or inaccessible
            continue
    
    # Write processes to CSV file
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        if processes:
            fieldnames = processes[0].keys()
            writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
            
            writer.writeheader()
            for proc in processes:
                writer.writerow(proc)
    
    print(f"Process list saved to {filename}")

if __name__ == "__main__":
    get_processes_and_save()