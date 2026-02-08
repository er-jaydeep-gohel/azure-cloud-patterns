import os
from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello():
    region = os.environ.get('REGION_NAME', 'Unknown Region')
    return f"Hello from Active/Passive DR App! Running in: {region}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8000)
