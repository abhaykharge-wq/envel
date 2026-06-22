@echo off
echo Starting ENVEL Waste Classification Server...
.\venv\Scripts\python.exe -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
pause
