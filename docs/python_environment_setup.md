Python Environment Setup Guide
1. Purpose
This document explains how to set up Python and Jupyter Notebook for the Business Sales Analysis project.
The goal is to create a separate Python environment for this project without affecting other projects.
2. Tools Required
Tool	Purpose
Python	Programming language used for data analysis
VS Code	Code editor
pip	Installs Python libraries
Jupyter	Runs Python notebooks
Git	Tracks project changes
GitHub	Stores project files online
3. Check Python Installation
Open the VS Code terminal and run:
python --version
This displays the installed Python version.
Next, check pip:
python -m pip --version
If both commands return version numbers, Python and pip are available.
4. Create a Virtual Environment
A virtual environment is an isolated space where Python packages are installed for a specific project.
Navigate to the project folder:
cd C:\Personal\business-sales-analysis
Create the environment:
python -m venv .venv
This creates a .venv folder inside the project.
Why is this important?
Different projects may require different versions of Python libraries.
Using a virtual environment prevents conflicts between projects.
5. Activate the Virtual Environment
Run:
.\.venv\Scripts\Activate.ps1
Expected terminal:
(.venv) PS C:\Personal\business-sales-analysis>
 
The (.venv) indicates that the virtual environment is active.
If PowerShell blocks activation, use the environment's Python executable directly rather than changing system-wide security settings.
6. Install Python Libraries
Run:
python -m pip install pandas matplotlib jupyter ipykernel sqlalchemy psycopg2-binary python-dotenv
Libraries explained
Library	Purpose
pandas	Analyze and manipulate data
matplotlib	Create charts
jupyter	Run interactive notebooks
ipykernel	Allows Jupyter to use the Python environment
sqlalchemy	Connect Python to databases
psycopg2-binary	PostgreSQL database driver
python-dotenv	Load environment variables securely
7. Verify Installed Libraries
Run:
python -m pip list
Check that the required packages appear.
8. Create requirements.txt
The requirements.txt file lists the Python libraries needed for the project.
Create this file in the repository's main folder:
business-sales-analysis/
└── requirements.txt
Add:
pandas
matplotlib
jupyter
ipykernel
sqlalchemy
psycopg2-binary
python-dotenv
To install these packages in a new environment, run:
python -m pip install -r requirements.txt
This makes the project easier to reproduce on another computer.
9. Configure .gitignore
Make sure .gitignore includes:
.venv/
.env
__pycache__/
.ipynb_checkpoints/
This prevents temporary files and local credentials from being uploaded to GitHub.
10. Create a Jupyter Notebook
Inside the notebooks/ folder, create:
sales_analysis.ipynb
Open the notebook in VS Code.
Click Select Kernel and choose the Python interpreter from:
business-sales-analysis/.venv/
This ensures the notebook uses the project's installed libraries.
11. Test the Environment
Run this code in your notebook:
import pandas as pd
import matplotlib.pyplot as plt
 
print("Python environment is working!")
print("Pandas version:", pd.__version__)
If the code runs without errors, the environment is ready.
12. Important Reminders
Activate the virtual environment before running project commands.
Install new libraries inside the project's virtual environment.
Keep requirements.txt updated when adding dependencies.
Never upload database passwords or credentials to GitHub.
Do not commit the .venv folder.
Save your setup instructions so the environment can be recreated.
Step 3: Save and commit your documentation
Once you've copied the guide:
Press Ctrl + S.
Open Source Control.
Stage python_environment_setup.md.
Enter this commit message:
Document Python environment setup
Click Commit, then Push.
