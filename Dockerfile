FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY dashboards/ dashboards/
COPY reports/ reports/
COPY api/ api/
EXPOSE 8501
CMD ["streamlit","run","dashboards/app.py","--server.address=0.0.0.0"]
