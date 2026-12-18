FROM python:3.11-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    API_BASE_URL=http://127.0.0.1:8000

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir --index-url https://download.pytorch.org/whl/cpu torch && \
    pip install --no-cache-dir -r requirements.txt
    
COPY api/ ./api/
COPY src/ ./src/
COPY frontend/ ./frontend/
COPY models/xgb_risk_weighted.joblib ./models/xgb_risk_weighted.joblib
COPY data/approved_medical_edu.md ./data/approved_medical_edu.md
COPY reports/figures/ ./reports/figures/

EXPOSE 8000 8501

CMD ["sh", "-c", "uvicorn api.app:app --host 0.0.0.0 --port 8000 & streamlit run frontend/app.py --server.address 0.0.0.0 --server.port 8501"]