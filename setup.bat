@echo off
echo ==================================================
echo   ENVEL Project Automatic Setup Script
echo ==================================================
echo.

:: Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in your system PATH.
    echo Please install Python (3.10 to 3.14) and try again.
    pause
    exit /b
)

echo [1/4] Creating Main Virtual Environment...
python -m venv venv --without-pip
if %errorlevel% neq 0 (
    echo ERROR: Failed to create main virtual environment.
    pause
    exit /b
)
call .\venv\Scripts\activate.bat
python -m ensurepip

echo [2/4] Installing Main Dependencies...
.\venv\Scripts\pip3.exe install torch torchvision --index-url https://download.pytorch.org/whl/cpu
if %errorlevel% neq 0 (
    echo.
    echo WARNING: Failed to install PyTorch from download.pytorch.org. Trying standard installation...
    .\venv\Scripts\pip3.exe install torch torchvision
)
.\venv\Scripts\pip3.exe install -r requirements.txt

echo [3/4] Creating SAM2 Virtual Environment...
cd SAM2-Adapter-CDW
python -m venv venv --without-pip
if %errorlevel% neq 0 (
    echo ERROR: Failed to create SAM2 virtual environment.
    cd ..
    pause
    exit /b
)
call .\venv\Scripts\activate.bat
python -m ensurepip

echo [4/4] Installing SAM2 Dependencies...
.\venv\Scripts\pip3.exe install torch torchvision --index-url https://download.pytorch.org/whl/cpu
if %errorlevel% neq 0 (
    echo.
    echo WARNING: Failed to install PyTorch in SAM2. Trying standard installation...
    .\venv\Scripts\pip3.exe install torch torchvision
)
.\venv\Scripts\pip3.exe install -r requirements.txt
cd ..

echo.
echo ==================================================
echo   Setup Complete!
echo   To start the server, double-click 'run.bat'
echo ==================================================
pause
