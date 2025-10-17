import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_flask_file():
    """Create a Flask file with JSON route and save it with a random name"""
    flask_code = '''from flask import Flask, jsonify
import json
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_json_data():
    """Route that returns JSON data"""
    sample_data = {
        "id": random.randint(1, 1000),
        "name": "Sample Item",
        "description": "This is a sample item with JSON data",
        "status": "active",
        "tags": ["flask", "json", "api", "sample"]
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({"message": "Welcome to the Flask JSON API!"})

if __name__ == '__main__':
    app.run(debug=True)
'''

    random_filename = generate_random_filename()
    filepath = os.path.join('/workspace', random_filename)
    
    with open(filepath, 'w') as f:
        f.write(flask_code)
    
    print(f"Flask app with JSON route saved to: {filepath}")
    return filepath

if __name__ == '__main__':
    create_flask_file()