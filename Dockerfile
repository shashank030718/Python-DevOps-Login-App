
# 1. Use Python 3.10 as the base image
FROM python:3.10-slim

# 2. Set the working directory
WORKDIR /app

# 3. Copy requirements first
COPY requirements.txt .

# 4. Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy application files
COPY . .

# 6. Expose Flask port
EXPOSE 5000

# 7. Start the Flask application
CMD ["python", "app.py"]
