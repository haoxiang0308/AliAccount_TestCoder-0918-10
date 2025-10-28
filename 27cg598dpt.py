from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    # Return some sample JSON data
    data = {
        'message': 'Hello, this is JSON data from Flask!',
        'status': 'success',
        'data': {
            'users': [
                {'id': 1, 'name': 'Alice', 'email': 'alice@example.com'},
                {'id': 2, 'name': 'Bob', 'email': 'bob@example.com'},
                {'id': 3, 'name': 'Charlie', 'email': 'charlie@example.com'}
            ],
            'total_count': 3
        }
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    return 'Flask app is running! Visit /data to get JSON data.'

if __name__ == '__main__':
    app.run(debug=True)
