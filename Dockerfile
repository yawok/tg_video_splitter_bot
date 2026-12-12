# syntax=docker/dockerfile:1
FROM python:3.11-slim

# set working directory
WORKDIR /katana

# install system dependencies (ffmpeg needed for splitting)
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# install bot dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# copy bot files
COPY . .

# final configuration
CMD ["python", "main.py"]
