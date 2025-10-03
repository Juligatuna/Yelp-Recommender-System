# Use a stable base with working BLAS/LAPACK libraries
FROM python:3.9-bullseye

# Set working directory
WORKDIR /app

# Install system dependencies (needed for numpy, pandas, scikit-surprise)
RUN apt-get update && apt-get install -y \
    build-essential \
    gfortran \
    libatlas-base-dev \
    && rm -rf /var/lib/apt/lists/*


COPY requirements.txt .


RUN pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt


COPY . .


EXPOSE 8501


CMD ["streamlit", "run", "appy.py", "--server.port=8501", "--server.address=0.0.0.0"]
