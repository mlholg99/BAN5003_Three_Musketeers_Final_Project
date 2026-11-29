# BAN 5003 Final Project: Predicting a Movie's Chances for Success Using Movie Characteristics 

**BAN 5003: Business Analytics & AI**  
**Final Project**  
**Team: Three Musketeers + 1**

## Project Summary
This project uses historical movie data to identify which movie characteristics are associated with a higher likelihood of financial success. Our team uses logistic regression to predict whether a movie will achieve high profitability, defined as earning a profit of at least twice its production budget. By analyzing characteristics such as production budget, primary genre, runtime, original language, popularity, and release season, we aim to provide the Vice President of Film Production and Development with data-driven recommendations to support future production and funding decisions. Our model achieved a precision of 99.31%, meaning that 288 of the 290 movies predicted to be highly profitable actually met our profitability threshold.

## Start Here

All data exploration, cleaning, and baseline modeling can be found in the starter notebook:

**Starter Notebook:** [`notebooks/movies_project_starter.ipynb`](notebooks/movies_project_starter.ipynb)

### How to Run
1. Install the required dependencies:
```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```
2. Open [`notebooks/movies_project_starter.ipynb`](notebooks/movies_project_starter.ipynb) in VS Code.
3. Run all cells from top to bottom (random seed is fixed at `42` for reproducibility).

The notebook includes starter sections for:

- loading the data
- basic data profiling
- Stage 1
- Stage 2
- Stage 3
- final interpretation, ethics, and recommendations

The starter notebook is not a finished project. Replace placeholders, add your own code, explain your decisions, and build your own final report.

## Data

The curated CSV files are in:

[`data/`](data/)

This option uses movie metadata, user ratings, links, credits, and keywords. A common final ABT is one row per movie.

> **Important:** `ratings.csv` is rating-event-level, not movie-level. Aggregate ratings by `movieId` before merging ratings into a movie-level ABT.

See [`data/README.md`](data/README.md) for row meanings, expected keys, and join guidance for each file.

### Row Counts

After applying the SQL filtering and data quality requirements the final modeling dataset contains:
- Total released movies before filtering: 9,061
- Total movies after filtering: 3,845
- Highly profitiable movies: 1,576
- Other movies: 2,269

## Run Analysis

1. Open the reporitory in VS Code.
2. Select the Python environment containing the installed dependencies.
3. Open 'notebooks/movies_project_starter.ipynb'
4. Restart kernel and run all cells from top to bottom.
5. Review the generated tables, visualizations, and model results in the notebook and outputs folder.

## Working Environment

**Recommended path:**

1. Create your own repository from this template.
2. Open the repository in GitHub Codespaces.
3. Wait for dependencies to install automatically.
4. Open [notebooks/movies_project_starter.ipynb](notebooks/movies_project_starter.ipynb).
5. Run cells from top to bottom.

**Local path:**

```bash
conda activate base
python -m pip install -r requirements.txt
code .
```

## Expected Repository Organization

Use the existing folders:

- `notebooks/`: your project notebook
- `data/`: provided data files
- `outputs/`: charts, tables, model scores
- `reports/`: HTML report or other final report files
- `ai/prompts/`: Ai prompts, responses, and edits.
- `requirements.txt`: Required python dependencies

## Reproducibility

To ensure consistent and reproducible results throughout the project:

- A random seed of `42` is established using `np.random.seed(42)`. 
- `random_state=42` is used for randomized modeling operations where applicable.
- Relative file paths are used throughout the analysis.
- Python dependencies and their exact versions are documented in `requirements.txt`, generated using `pip freeze`.
- Raw data files larger than 50 MB are excluded from the repository using `.gitignore`.

## Where Results Live:

The results of this project can be found in the `notebooks/` and `outputs/` folders.


## Final Submission

Submit your GitHub repository link through Canvas.

Your final repository should include:

- final notebook [movies_project_starter.ipynb](notebooks/movies_project_starter.ipynb)
- HTML report exported from the notebook
- final ABT, if required
- data dictionary
- model metrics or structured analysis outputs
- presentation or recording, according to Canvas instructions

> **Note:** If your repository is private, make sure the instructor has access before submitting the link.
