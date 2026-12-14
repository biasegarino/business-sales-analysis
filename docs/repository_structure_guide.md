Beginner's Guide to Repository Structure
Project: Business Sales Analysis
1. What is a repository?
A repository (repo) is a folder that contains everything related to a project.
Think of it as your project's main storage space.
For this project, your repository is called:
business-sales-analysis
It contains your SQL queries, Python code, datasets, documentation, and charts.
You work on these files in VS Code and use GitHub to store and track versions of your work.
Important difference:
VS Code: Where you create and edit files.
Git: Tracks changes to your files.
GitHub: Stores your repository online.
2. Understanding the folder structure
Your repository is organized like this:
business-sales-analysis/
│
├── README.md
├── .gitignore
├── requirements.txt
│
├── data/
│   ├── raw/
│   └── processed/
│
├── sql/
│
├── notebooks/
│
├── src/
│
├── docs/
│   └── repository_structure_guide.md
│
└── images/
 
Each folder has a specific purpose.
You don't need to use every folder immediately. You'll add files as your project progresses.
3. What goes inside each folder?
📁 1. data/ | Your datasets
What is it?
This folder stores the data you'll use for your analysis.
For example, you downloaded train.csv from Kaggle.
That file belongs here.
There are two subfolders:
A. raw/ | Original data
This stores the original dataset exactly as you downloaded it.
Example:
data/
└── raw/
    └── train.csv
Remember: Don't edit the original CSV. If something goes wrong during cleaning, you can always return to the original file.
B. processed/ | Cleaned data
This stores data that has already been cleaned or transformed.
Example:
data/
├── raw/
│   └── train.csv
│
└── processed/
    └── sales_clean.csv
For your project, you've already created a cleaned table called sales_clean in Supabase.
You don't need to export that table into this folder unless you want a CSV copy.
Simple way to remember:
raw/ = Before cleaning
processed/ = After cleaning
📁 2. sql/ | Your SQL queries
What is it?
This folder stores the SQL code you write and execute in Supabase.
You have already written SQL queries to:
Create your sales table.
Check for missing and duplicate records.
Create your cleaned table.
Analyze sales by category.
Instead of keeping these queries only in Supabase, save them as .sql files.
Example:
sql/
├── 01_create_tables.sql
├── 02_data_quality.sql
├── 03_data_cleaning.sql
└── 04_sales_analysis.sql
What does each file do?
File	Simple explanation
01_create_tables.sql	Creates the database table where your sales data will be stored
02_data_quality.sql	Checks whether your data contains problems
03_data_cleaning.sql	Converts and prepares your data for analysis
04_sales_analysis.sql	Answers business questions using SQL
Example:
Inside 04_sales_analysis.sql, you might have:
-- Question: Which category has the highest sales?
 
SELECT
    category,
    SUM(sales) AS total_sales
FROM public.sales_clean
GROUP BY category
ORDER BY total_sales DESC;
Remember: SQL files contain the instructions. Your actual database and tables are stored in Supabase.
📁 3. notebooks/ | Your Python analysis
What is it?
This folder stores your Jupyter Notebooks.
A Jupyter Notebook is a file where you can write Python code, run it in small sections, and see the results immediately.
Notebook files use the .ipynb extension.
Example:
notebooks/
└── sales_analysis.ipynb
What will you do here?
For this project, you'll use Python to:
Read sales data.
Check the dataset.
Calculate sales summaries.
Analyze sales trends.
Create charts.
For example:
import pandas as pd
 
df = pd.read_csv("../data/raw/train.csv")
 
df.head()
This code reads your CSV and displays the first five rows.
Simple way to remember:
notebooks/ = Where you explore and analyze data using Python.
📁 4. src/ | Your reusable Python code
What is it?
src is short for source code.
This folder stores Python code that you want to reuse.
For example, imagine you need to connect Python to your Supabase database.
Instead of writing the same connection code repeatedly, you can create a Python file:
src/
└── database.py
Later, your notebook can use functions from this file.
What's the difference between notebooks/ and src/?
notebooks/	src/
Used to explore data	Used to store reusable code
Contains Python code and results	Usually contains Python functions
Good for analysis and charts	Good for repeatable tasks
Uses .ipynb files	Uses .py files
Simple example:
notebooks/: Analyze monthly sales.
src/: Store a reusable function that connects to PostgreSQL.
Beginner tip: You don't need to create Python scripts in src/ yet. We'll use this folder when we start writing reusable code.
📁 5. docs/ | Your project notes and documentation
What is it?
This folder stores written explanations about your project.
Think of it as your project's notebook or reference guide.
Example:
docs/
├── repository_structure_guide.md
├── project_setup.md
├── data_dictionary.md
└── business_insights.md
What goes inside?
File	Purpose
repository_structure_guide.md	Explains your repository folders
project_setup.md	Records how you set up VS Code, GitHub, and Supabase
data_dictionary.md	Explains what each dataset column means
business_insights.md	Records your findings from the sales analysis
Example:
Inside business_insights.md, you might write:
Technology generated the highest total sales among the three product categories, contributing approximately 36.6% of total revenue.
This is based on the SQL analysis you already completed.
What is .md?
.md stands for Markdown.
Markdown is a simple way to format text using headings, lists, and other elements.
For example:
GitHub automatically displays Markdown files in a readable format.
Simple way to remember:
docs/ = Where you explain your project and document what you've learned.
📁 6. images/ | Your charts and screenshots
What is it?
This folder stores images related to your project.
Examples include:
Sales charts
Database diagrams
Screenshots of SQL results
Python visualizations
Example:
images/
├── sales_by_category.png
├── monthly_sales.png
└── database_diagram.png
Why do you need this?
When someone visits your GitHub repository, you can show your results visually.
For example, you can insert a chart into your README using:
Simple way to remember:
images/ = Where you save visual results from your project.
4. What about the files outside the folders?
You'll notice three files directly inside your main repository.
These are called root-level files.
📄 README.md | Your project's introduction
Think of the README as the front page of your project.
When someone opens your GitHub repository, this is usually the first document they see.
It should answer:
What is this project about?
What problem are you trying to solve?
What tools did you use?
Where did the data come from?
What did you discover?
How can someone reproduce your analysis?
Remember:
README.md = Overview of the entire project.
docs/ = Detailed explanations and notes.
📄 .gitignore | Files Git should ignore
Not everything in your project needs to be uploaded to GitHub.
For example:
Temporary files
Python virtual environments
Passwords and credentials
Cache files
The .gitignore file tells Git which files to ignore.
Example:
.venv/
.env
__pycache__/
.ipynb_checkpoints/
Important: Your Supabase password should never be uploaded to GitHub.
Also, .gitignore doesn't remove sensitive files that Git is already tracking.
📄 requirements.txt | Your Python package list
Python has libraries that provide additional functionality.
For your project, you'll eventually use:
pandas: Analyze data.
matplotlib: Create charts.
sqlalchemy: Connect Python to databases.
psycopg2-binary: PostgreSQL database driver.
python-dotenv: Load environment variables.
Instead of installing packages individually every time, you can list them in requirements.txt.
Example:
pandas
matplotlib
jupyter
sqlalchemy
psycopg2-binary
python-dotenv
Then install them using:
pip install -r requirements.txt
Simple way to remember:
requirements.txt = List of Python packages needed for your project.
5. How everything connects
Here's how you'll use the folders throughout your Business Sales Analysis project.
Step	What you're doing	Where to save it
1	Download sales dataset	data/raw/
2	Write SQL to create tables	sql/
3	Check data quality	sql/
4	Clean sales data	sql/
5	Analyze sales using SQL	sql/
6	Analyze sales using Python	notebooks/
7	Create reusable Python functions	src/
8	Save charts and screenshots	images/
9	Document findings	docs/
10	Summarize the entire project	README.md
Remember: Supabase stores your actual database. GitHub stores the project files, code, and documentation you choose to commit.
6. Beginner rules to remember
Rule 1: Keep things organized
Put each file in the folder that matches its purpose.
For example:
SQL query → sql/
Python notebook → notebooks/
Chart → images/
Project notes → docs/
Rule 2: Don't modify your original dataset
Keep the downloaded train.csv unchanged.
Perform cleaning separately.
Rule 3: Save your work regularly
In VS Code, press Ctrl + S to save changes locally.
However, saving is not the same as uploading to GitHub.
Rule 4: Understand Git's three basic actions
Action	Meaning
Commit	Records a version of your changes locally
Push	Uploads your local commits to GitHub
Pull	Downloads changes from the remote repository
Rule 5: Don't upload passwords
Never commit:
Database passwords
API keys
Access tokens
Files containing credentials
Rule 6: You don't need to fill every folder immediately
It's normal for some folders to remain empty while you're learning.
Git doesn't track empty folders by default.
7. Quick Reference
Folder/File	Remember it as
data/raw/	Original data
data/processed/	Cleaned data
sql/	SQL queries
notebooks/	Python analysis
src/	Reusable Python code
docs/	Project notes
images/	Charts and screenshots
README.md	Project introduction
.gitignore	Files Git should ignore
requirements.txt	Python package list
8. Final takeaway
A good repository structure makes your project easier to understand, maintain, and share.
As a beginner, you don't need to memorize everything immediately.
The most important thing is to understand why each folder exists and what type of file belongs there.
As you build more projects, this structure will become familiar.