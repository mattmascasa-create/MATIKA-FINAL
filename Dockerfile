# Use Python 3.11 slim image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Copy backend requirements and install Python dependencies
COPY backend/matika-backend/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the entire project
COPY . .

# Copy built frontend to Flask static directory
RUN cp -r frontend/matika-frontend/dist/* backend/matika-backend/src/static/ || true

# Set environment variables
ENV FLASK_APP=src/main.py
ENV FLASK_ENV=production
ENV PYTHONPATH=/app/backend/matika-backend

# Expose port
EXPOSE 5000

# Change to backend directory and start the application
WORKDIR /app/backend/matika-backend
CMD ["python", "src/main.py"]

