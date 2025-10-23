from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_json_data():
    """A route that returns JSON data with random values"""
    json_data = {
        'id': random.randint(1, 10000),
        'title': 'Random Data Endpoint',
        'values': [random.choice(['active', 'inactive', 'pending']) for _ in range(3)],
        'timestamp': '2023-01-01T00:00:00Z',
        'metadata': {
            'version': '1.0',
            'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
    }
    return jsonify(json_data)

@app.route('/', methods=['GET'])
def index():
    """Main route that describes the API"""
    return jsonify({
        'message': 'Flask API with JSON route',
        'endpoints': ['/api/data']
    })

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)