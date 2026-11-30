set -e

echo "[*] Creating nginx certs..."
mkdir -p /etc/nginx/ssl/
openssl req -x509 -newkey rsa:4096 -sha256 -days 365 -nodes \
  -keyout /etc/nginx/ssl/server.key \
  -out /etc/nginx/ssl/server.crt \
  -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
chmod 600 /etc/nginx/ssl/server.key

# this spins up everything in the app container (nginx & backend)
echo "[*] Starting supervisord..."
exec /usr/bin/supervisord -n -c /etc/supervisor/conf.d/supervisord.conf
