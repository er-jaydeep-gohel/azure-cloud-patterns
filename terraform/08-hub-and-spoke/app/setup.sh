#!/bin/bash
sudo apt-get update
sudo apt-get install -y python3
echo "Creating app directory..."
mkdir -p /home/azureuser/app
echo "Creating app.py..."
cat <<EOF > /home/azureuser/app/app.py
import http.server
import socketserver
import socket

PORT = 8000

class Handler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-type', 'text/plain')
        self.end_headers()
        hostname = socket.gethostname()
        self.wfile.write(f"Hello from Hub-and-Spoke Spoke VM! Hostname: {hostname}\n".encode())

with socketserver.TCPServer(("", PORT), Handler) as httpd:
    print(f"Serving at port {PORT}")
    httpd.serve_forever()
EOF

echo "Starting app..."
nohup python3 /home/azureuser/app/app.py &
