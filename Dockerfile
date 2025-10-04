FROM python:3.12-slim

# # Install Python 3.12 and pip
# RUN apt-get update && apt-get install -y software-properties-common && \
#     add-apt-repository ppa:deadsnakes/ppa && \
#     apt-get update && \
#     apt-get install -y python3.12 python3.12-venv python3.12-dev && \
#     ln -s /usr/bin/python3.12 /usr/bin/python3 && \
#     ln -s /usr/bin/pip3.12 /usr/bin/pip

WORKDIR /app

# Copy and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Run a simple CUDA availability check
CMD ["python3", "-c", "import torch; print(torch.cuda.is_available())"]
