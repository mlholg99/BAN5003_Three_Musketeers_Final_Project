# BAN 5003 Final Project: Predicting a Movie's Chances for Success Using Movie Characteristics

**BAN 5003: Business Analytics & AI**  
**Final Project**  
**Team: Three Musketeers + 1**  
Meagan Holguin · Julia Poo · Emri Rodriguez  · Joe Garcia 

## Project Summary
This project uses historical movie data to identify which movie characteristics are associated with a higher likelihood of financial success. Our team uses logistic regression to predict whether a movie will achieve high profitability, defined as earning a profit of at least twice its production budget. By analyzing characteristics such as production budget, revenue, primary genre, runtime, original language, popularity, and release season, we aim to provide the Vice President of Film Production and Development with data-driven recommendations to support future production and funding decisions. On a held-out test set of 769 movies (20% of the data, stratified, `random_state=42`), our model achieved a precision of 99.31%, meaning that 288 of the 290 movies predicted to be highly profitable actually met our profitability threshold.

**How to read that number:** high profit is defined as revenue of at least 3× budget, so a model that sees both revenue and budget can recover the label almost exactly. Revenue is also only known after a film is released. With revenue removed, precision falls to 62.00% (recall 39.37%, AUC 0.70). Popularity is also measured after release; with both revenue and popularity removed, precision is 48.41% (recall 19.37%, AUC 0.60), the only version that uses information available before a film is released. About 41% of the movies are highly profitable, so that last result is only a little better than picking at random. All three versions, plus cross-validation, are in `outputs/`.

## Install

Requires **Python 3.12** (check with `python --version`).

**Windows (PowerShell):**
```powershell
git clone https://github.com/mlholg99/BAN5003_Three_Musketeers_Final_Project.git
cd BAN5003_Three_Musketeers_Final_Project
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

If PowerShell blocks the activate script, run `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` and try again.

**Mac / Linux:**
```bash
git clone https://github.com/mlholg99/BAN5003_Three_Musketeers_Final_Project.git
cd BAN5003_Three_Musketeers_Final_Project
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

When activation works, your terminal prompt starts with `(.venv)`. All package versions are pinned in `requirements.txt`. The analysis notebook is [`notebooks/movies_project_starter.ipynb`](notebooks/movies_project_starter.ipynb).

## Data

The curated CSV files are in:

[`data/`](data/)

The model uses `movies_metadata.csv`. The ratings, links, credits and keywords files are provided for exploration. No database server is needed.

> **Important:** `ratings.csv` is rating-event-level, not movie-level. Aggregate ratings by `movieId` before merging ratings into a movie-level ABT.

See [`data/README.md`](data/README.md) for row meanings, expected keys, and join guidance for each file.

### SQL Pulls

Every data pull is a `.sql` file in [`sql/`](sql/), written for **DuckDB**, which runs SQL directly on the data loaded into pandas. The notebook reads each file and runs it, so no SQL is hard-coded in the notebook. These queries are written for DuckDB and will not run in DBeaver or PostgreSQL as written.

| SQL file | What it returns | Rows returned |
|---|---|---|
| `sql/movie_data.sql` | Released movies with usable budget, revenue, runtime, release date, primary genre, original language and popularity; computes `profit`, the `high_profit` target and `release_season` | 3,845 rows × 12 columns |
| `sql/row_counts.sql` | Total movies and the high-profit vs. other split for the same filter | 1 row: 3,845 total, 1,576 high-profit, 2,269 other |
| `sql/sql_data_quality.sql` | Missing or invalid values among released movies | 1 row: 9,061 released; 4,423 missing budget; 4,306 missing revenue; 20 invalid runtime; 35 missing genre; 0 missing release date, language or popularity |

### Row Counts

After applying the SQL filtering and data quality requirements the final modeling dataset contains:
- Total released movies before filtering: 9,061
- Total movies after filtering: 3,845
- Highly profitable movies: 1,576 (41%)
- Other movies: 2,269

## Run Analysis

1. Open the repository in VS Code.
2. Activate the `.venv` environment (see Install) and select it as the notebook kernel (top right of the notebook in VS Code).
3. Open `notebooks/movies_project_starter.ipynb`.
4. Restart kernel and run all cells from top to bottom. The random seed is fixed at `42`, so every number matches the tables below on every run.
5. Review the generated tables, visualizations, and model results in the notebook and `outputs/` folder.

The notebook:
- loads and profiles the data, then runs the SQL pulls in `sql/` to build the analysis table (ABT)
- applies the proposal's data rules (runtime under 40 minutes excluded and capped at 180; genres and languages with fewer than 50 movies grouped into "Other")
- splits 80/20 (stratified), fits the logistic regression and evaluates it on the test set
- compares versions with and without revenue, runs 5-fold cross-validation, and fits the same model in statsmodels
- saves every table and chart to `outputs/`

To run the notebook from the command line and export an HTML report:

```bash
jupyter nbconvert --to html --execute notebooks/movies_project_starter.ipynb --output-dir reports
```

## Where Results Live

Every number in this README comes from a file in `outputs/` or a notebook section.

| Result | File | Notebook section |
|---|---|---|
| 3,845 movies, 1,576 high-profit, 2,269 other | `outputs/movies_final_abt.csv` | Profitability ABT |
| Final analysis table (one row per movie) | `outputs/movies_final_abt.csv` | Export the final ABT and data dictionary |
| Data dictionary (12 columns) | `outputs/movies_data_dictionary.csv` | Export the final ABT and data dictionary |
| Precision 99.31%, recall, accuracy, F1, AUC (test set) | `outputs/movies_model_metrics.csv` | Evaluate on the test set |
| Confusion matrix and ROC curve | `outputs/charts/movies_model_roc_confusion.png` | ROC curve and confusion matrix |
| Coefficients and odds ratios | `outputs/movies_model_coefficients.csv` | Coefficients and odds ratios |
| Revenue check: `high_profit` equals revenue ≥ 3× budget for 3,845 of 3,845 movies | printed in the notebook | Comparison: what can be predicted before release? |
| Precision 62.00% without revenue, 48.41% without revenue and popularity | `outputs/movies_model_comparison.csv`, `outputs/charts/movies_model_comparison.png` | Comparison: what can be predicted before release? |
| 5-fold cross-validation (mean and standard deviation, and each fold) | `outputs/movies_model_cv_results.csv`, `outputs/movies_model_cv_folds.csv` | Cross-validation |
| Statsmodels coefficients and p-values | `outputs/movies_statsmodels_coefficients.csv` | Statsmodels logistic regression |
| AI prompt, response, edits and AI use disclosure | `ai/prompts/` | n/a |
| Full HTML report (optional) | `reports/movies_project_starter.html`, created by the command in Run Analysis | n/a |

**Reading the results**

- **Revenue.** The proposal model includes revenue, and the high-profit label is defined from revenue and budget, so its near-perfect scores reflect that definition and not forecasting skill. The comparison table shows the same model without revenue (precision 62.00%) and without revenue and popularity (precision 48.41%), the version closest to what could be known before release.
- **Statsmodels.** For the proposal version, statsmodels reports `LinAlgError: Singular matrix`, because revenue and budget separate the two classes perfectly. This is expected. The cell reports it and continues, and the without-revenue versions fit normally.
- **Test set.** The 20% test set is used only for final evaluation. Cross-validation uses the training data only.
- **Status.** The proposal lists `status` as a variable. All movies in the analysis are Released, so it is used as a filter and is not a predictor.

## AI Use

All AI use is documented in [`ai/prompts/`](ai/prompts/).

- **AI component (executive summary draft).** The team wrote the findings and recommendation from the model output. ChatGPT (free tier) was used only to draft the plain-language summary paragraph from those findings, under a prompt with a refuse-if rule. The prompt, ChatGPT's full unedited response, the team's edits and a verification checklist are in the file in `ai/prompts/`.
- **Other AI use.** The same file lists the rest: a ChatGPT rubric check of the repository, Claude for notebook modeling code, README and Stage 3 drafts, and AI help connecting Python to the SQL queries.
- **Responsibility.** The team built the model, produced every number and checked every number in the AI draft against the files in `outputs/`.

## Expected Repository Organization

Use the existing folders:

- `notebooks/`: your project notebook
- `data/`: provided data files
- `sql/`: SQL queries for every data pull (run with DuckDB)
- `outputs/`: charts, tables, model scores
- `reports/`: HTML report or other final report files
- `ai/prompts/`: AI prompts, responses, edits and AI use disclosure
- `requirements.txt`: Required python dependencies

## Reproducibility

To ensure consistent and reproducible results throughout the project:

- A random seed of `42` is established using `np.random.seed(42)`. 
- `random_state=42` is used for randomized modeling operations where applicable.
- Relative file paths are used throughout the analysis.
- Python dependencies and their exact versions are documented in `requirements.txt`, generated using `pip freeze`.
- Raw data files larger than 50 MB are excluded from the repository using `.gitignore`.
