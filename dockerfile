FROM python:3.11

# Step 1 - Copy UV first (before WORKDIR)
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Step 2 - Set working directory
WORKDIR /app

# Step 3 - Copy requirements FIRST (for caching)
COPY requirements.txt .

# Step 4 - Install dependencies
RUN uv pip install --system --no-cache-dir -r requirements.txt
# Step 5 - Copy data file
COPY patient.json .

# Step 6 - Copy app code LAST (changes frequently)
COPY hello.py .

# Step 7 - Expose port
EXPOSE 8000

# Step 8 - Start command (fixed spelling + flags)
CMD ["uvicorn", "hello:app", "--host", "0.0.0.0", "--port", "8000"]


# FROM python:3.11-alpine 

# COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
# WORKDIR /app

# COPY patient.json /app/

# RUN uv pip install --no-cache-dir -r requirements.txt

# COPY . .

# EXPOSE 8000

# CMD [ "uvicorn", "hello:app", "--host", "0.0.0.0", "--port", "8000" ]
