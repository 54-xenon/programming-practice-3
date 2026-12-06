FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# 何もせず待機
CMD ["sleep", "infinity"]
# CMD ["python", "src/main.py"] -> 実行時に指定したファイルのプログラムを実行する