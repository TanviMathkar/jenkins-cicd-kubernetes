FROM python:3.12-slim
WORKDIR /app
RUN printf 'from http.server import HTTPServer, SimpleHTTPRequestHandler\nHTTPServer(("0.0.0.0", 8080), SimpleHTTPRequestHandler).serve_forever()\n' > main.py && echo '<h1>Demo app deployed by Jenkins to Kubernetes</h1>' > index.html
RUN useradd --create-home appuser
USER appuser
EXPOSE 8080
CMD ["python", "main.py"]
