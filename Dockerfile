# Use Python 3.11
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy project files
COPY requirements.txt .
COPY tests/ ./tests/

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Run tests by default
CMD ["pytest", "--junitxml=report.xml", "tests/"]
