# 1. اختيار نظام تشغيل خفيف جداً ومستقر
FROM python:3.11-slim

# 2. تحديد مجلد العمل داخل الحاوية
WORKDIR /app

# 3. نسخ ملف المكتبات وتثبيتها أولاً (للاستفادة من التخزين المؤقت Cache)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. نسخ باقي ملفات المشروع
COPY . .

# 5. توضيح المنفذ اللي يشتغل عليه التطبيق
EXPOSE 5000

# 6. أمر تشغيل التطبيق عند إقلاع الحاوية
CMD ["python", "app.py"]
