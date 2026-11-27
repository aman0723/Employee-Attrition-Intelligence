FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Expose cloud ports
EXPOSE 10000
EXPOSE 7860

# Run Flask backend server dynamically on injected cloud PORT
CMD ["sh", "-c", "python -m src.app"]
