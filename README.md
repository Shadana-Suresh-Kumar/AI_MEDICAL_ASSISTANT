# AI Medical Assistant — Diabetes Risk Prediction & Clinical Information Assistant

An end-to-end educational prototype that estimates a patient's diabetes risk category from anonymized clinical measurements and provides a controlled clinical-information assistant grounded in approved educational content.

> **Disclaimer:** Educational prototype only. This system must **not** be used as a medical diagnosis tool or as a substitute for qualified clinical judgment. Always consult a healthcare professional for medical decisions.

## Architecture

- **Backend (FastAPI + Uvicorn):** Runs on port `8000` (`api/app.py`) to serve risk predictions and grounded assistant responses.
- **Frontend (Streamlit):** Runs on port `8501` (`frontend/app.py`) for patient input, risk display, charts, and the assistant interface.
- **Models & RAG:** Compares XGBoost and Keras classifiers on anonymized tabular health data, and uses a Hugging Face transformer / LangChain-style assistant restricted to `data/approved_medical_edu.md`.

## Repository Structure

```text
├── api/                 # FastAPI backend (app.py)
├── data/                # Approved educational markdown (raw large CSVs excluded)
├── frontend/            # Streamlit dashboard (app.py)
├── models/              # Trained model artifacts (.joblib, .keras)
├── reports/figures/     # EDA plots and visualizations
├── sql/                 # Database loading and validation scripts
├── src/                 # Preprocessing, training, evaluation, and assistant logic
├── Dockerfile           # Container build for FastAPI + Streamlit
└── requirements.txt     # Python dependencies
```

## Run with Docker

1. **Build the image:**
   ```bash
   docker build -t ai-medical-assistant .
   ```

2. **Create a `.env` file locally** (never commit `.env` to GitHub) with any required API keys or configuration.

3. **Run the container:**
   ```bash
   docker run -p 8000:8000 -p 8501:8501 --env-file .env ai-medical-assistant
   ```

4. **Open the app:**
   - Streamlit Dashboard: `http://localhost:8501`
   - FastAPI Backend: `http://localhost:8000`

## Privacy & Notes

- Uses de-identified/public data only; no personally identifiable patient information is stored or logged.
- Large raw datasets (e.g., BRFSS CSVs), local databases, and `.env` secrets are intentionally excluded from version control via `.gitignore` and `.dockerignore`.
