# ใช้ Python 3.9 เป็นพื้นฐาน
FROM python:3.9-slim

# ติดตั้ง ffmpeg (สำหรับ Demucs) และเครื่องมือของ opencv (สำหรับ DeepFace)
RUN apt-get update && apt-get install -y ffmpeg libsm6 libxext6 libgl1-mesa-glx

# กำหนดพื้นที่ทำงาน
WORKDIR /app

# ก็อปปี้ไฟล์ requirements.txt แล้วติดตั้ง
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ก็อปปี้โค้ดทั้งหมดในโฟลเดอร์ backend ไปไว้ใน Server
COPY . .

# เปิดพอร์ตรับการเชื่อมต่อ
EXPOSE $PORT

# คำสั่งรันโปรแกรมบน Server จริง (ใช้ gunicorn แทนการรัน python app.py ตรงๆ)
CMD gunicorn --bind 0.0.0.0:$PORT app:app --timeout 120