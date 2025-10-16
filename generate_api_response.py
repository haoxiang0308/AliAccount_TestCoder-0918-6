import json
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .json extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"api_response_{random_string}.json"

def create_sample_api_response():
    """Create sample API response data"""
    response_data = {
        "status": "success",
        "timestamp": datetime.now().isoformat(),
        "data": {
            "users": [
                {
                    "id": random.randint(1, 1000),
                    "name": random.choice(["Alice", "Bob", "Charlie", "Diana", "Eve"]),
                    "email": f"user{random.randint(1, 100)}@example.com",
                    "active": random.choice([True, False]),
                    "role": random.choice(["admin", "user", "moderator"])
                }
                for _ in range(random.randint(3, 7))
            ],
            "total_count": random.randint(10, 100),
            "page": random.randint(1, 10),
            "has_more": random.choice([True, False])
        },
        "message": "Data retrieved successfully"
    }
    return response_data

def main():
    # Generate random filename
    filename = generate_random_filename()
    
    # Create sample API response
    api_response = create_sample_api_response()
    
    # Write to JSON file
    with open(f"/workspace/{filename}", 'w') as f:
        json.dump(api_response, f, indent=2)
    
    print(f"Created API response file: {filename}")

if __name__ == "__main__":
    main()