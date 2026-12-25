from flask import Flask
import os
import redis

app = Flask(__name__)

redis_host = os.environ.get("REDIS_HOST", "localhost")
r = redis.Redis(host=redis_host, port=6379, decode_responses=True)

@app.route("/")
def home():
    visits = r.incr("visits")
    return f"Hello from my DevOps End-to-End Lab! Visits: {visits}\n"

@app.route("/health")
def health():
    try:
        r.ping()
        return {"status": "ok", "redis": "connected"}, 200
    except Exception as e:
        return {"status": "error", "redis": str(e)}, 500

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port)

