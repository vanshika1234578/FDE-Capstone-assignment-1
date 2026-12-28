FROM python:3.10-slim 
WORKDIR /app
COPY . /app
HEALTHCHECK CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8501/_stcore/health')"
CMD ["python", "app.py"]
