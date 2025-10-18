from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    data = {
        'message': 'Hello, World!',
        'status': 'success',
        'data': {
            'id': 1,
            'name': 'Sample Item',
            'value': 42,
            'active': True
        }
    }
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True)