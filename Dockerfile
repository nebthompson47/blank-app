FROM python:3.11-slim
WORKDIR /app

# Install requirements (fall back to streamlit if requirements.txt is missing or empty)
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt || pip install --no-cache-dir streamlit

COPY . .
EXPOSE 8501
ENV PYTHONUNBUFFERED=1
CMD ["streamlit", "run", "streamlit_app.py", "--server.port", "8501", "--server.headless", "true"]
