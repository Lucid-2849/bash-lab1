mkdir -p ~/lab3/.github/workflows
cd ~/lab3

cat > app.py <<'EOF'
from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/")
def index():
    return "Hello from Lab 3! CI with GitHub Actions works."


@app.route("/health")
def health():
    return jsonify(status="ok")


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
EOF

cat > test_app.py <<'EOF'
from app import app


def test_index():
    response = app.test_client().get("/")
    assert response.status_code == 200


def test_health():
    response = app.test_client().get("/health")
    assert response.get_json() == {"status": "ok"}
EOF

cat > requirements.txt <<'EOF'
flask==3.1.3
EOF

cat > Dockerfile <<'EOF'
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
EXPOSE 5000
CMD ["python", "app.py"]
EOF

cat > .github/workflows/sample-ci.yml <<'EOF'
name: Publish Docker image to Docker Hub

on:
  push:
    branches: ["main"]

jobs:
  build-and-push:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v7

      - name: Set up Python
        uses: actions/setup-python@v7
        with:
          python-version: "3.12"

      - name: Run tests
        run: |
          pip install -r requirements.txt pytest
          python -m pytest

      - name: Log in to Docker Hub
        uses: docker/login-action@v4
        with:
          username: ${{ secrets.DOCKERHUB_USERNAME }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v4

      - name: Build and push Docker image
        uses: docker/build-push-action@v7
        with:
          context: .
          push: true
          tags: ${{ secrets.DOCKERHUB_USERNAME }}/lab3-python:latest
EOF

ls -A . .github/workflows
