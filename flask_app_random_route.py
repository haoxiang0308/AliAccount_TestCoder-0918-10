from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'items': ['item1', 'item2', 'item3'],
        'status': 'active',
        'random_string': ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Flask app with JSON route is running!'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)