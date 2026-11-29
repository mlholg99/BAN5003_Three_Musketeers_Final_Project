# AI Component: Executive Summary Draft

| Field | Value |
|---|---|
| **Model** | ChatGPT, free tier |
| **Date run** | TODO: YYYY-MM-DD (rename this file to match) |
| **Run by** | TODO: name |
| **Reviewed by** | TODO: name(s) |
| **Purpose** | Draft a plain-language summary paragraph for the VP of Film Production and Development from the team's own findings and our model output |
| **Input** | (1) The team's key findings and recommendation, written by us as bullet points; (2) the coefficient/odds-ratio table and test-set metrics produced by our Python notebook |
| **Output** | Text only: a first-draft summary paragraph. The AI does not produce, calculate or change any numbers, and does not add findings or recommendations of its own. |

**Human vs. AI responsibility.** The team built the model, produced every number, and decided what the results mean and what to recommend (the bullet-point findings). ChatGPT turns those findings into a first-draft paragraph for a non-technical executive. The communications lead edits the draft and checks every statement against the Python output before anything goes into the deck or executive summary.

**Four-roles framework (AI Assistance Policy):** The policy lists authoring reasoning for the Final Project as "Partial — see final project spec," and the Stage 2 spec calls for the AI to produce text output such as an advisory summary, with numbers coming from our model and the AI's role limited to drafting. ChatGPT therefore acts as a **partial Author (drafting only)** and **Editor**: it writes and polishes the prose. The analytical reasoning, meaning which characteristics matter, how reliable the model is and what we recommend, is authored by the team in the findings below.

---

## 1. Prompt (copy exactly as sent)

```text
ROLE
You are a business writer who turns an analytics team's findings into
clear, plain-language summaries for film studio executives who have no
statistics background. You write; you do not do analysis.

CONTEXT
A movie production company is deciding which film projects to fund. Our team
built a logistic regression model on historical data for 3,845 movies.
The outcome is "high profitability": profit (revenue minus budget) of at least
twice the production budget. The audience is the Vice President of Film
Production and Development.

Below are the model results, exactly as produced by our Python code
(rounded for display):

MODEL COEFFICIENTS / ODDS RATIOS
(Version without revenue; baselines: Action genre, Fall release, non-English
language. Budget, runtime and popularity are standardized, so their odds
ratios are per one standard deviation.)
variable | coefficient | odds ratio | p-value
const | -0.8376 | 0.43 | 0.0002
budget | -0.5561 | 0.57 | <0.0001
runtime | 0.1493 | 1.16 | 0.0008
popularity | 1.7946 | 6.02 | <0.0001
primary_genre_Adventure | 0.2890 | 1.34 | 0.0798
primary_genre_Animation | 1.0367 | 2.82 | <0.0001
primary_genre_Comedy | 0.4077 | 1.50 | 0.0018
primary_genre_Crime | 0.0482 | 1.05 | 0.8108
primary_genre_Drama | 0.1862 | 1.20 | 0.1549
primary_genre_Fantasy | -0.0089 | 0.99 | 0.9718
primary_genre_Horror | 0.8676 | 2.38 | <0.0001
primary_genre_Other | 0.5203 | 1.68 | 0.0078
primary_genre_Romance | 0.4402 | 1.55 | 0.1163
primary_genre_Science Fiction | 0.2833 | 1.33 | 0.2922
primary_genre_Thriller | 0.0743 | 1.08 | 0.7455
original_language_en | 0.0392 | 1.04 | 0.8404
release_season_Spring | 0.2286 | 1.26 | 0.0424
release_season_Summer | 0.3234 | 1.38 | 0.0025
release_season_Winter | 0.2680 | 1.31 | 0.0142

TEST-SET PERFORMANCE (20% holdout: 769 movies, 41% of them highly profitable)
model | precision | recall | AUC
All seven proposal characteristics, including revenue | 0.9931 (99.31%) | 0.9143 (91.43%) | 0.996
Without revenue | 0.6200 (62.00%) | 0.3937 (39.37%) | 0.7042
Without revenue and popularity | 0.4841 (48.41%) | 0.1937 (19.37%) | 0.5975
Of the 290 movies the all-characteristics model predicted to be highly
profitable, 288 actually were.

OUR FINDINGS 
- How reliable the model is, using all seven characteristics from our
  proposal: precision is 99.31% (288 of the 290 movies it flagged were
  highly profitable) and recall is 91.43%. However, revenue is part of how
  "high profit" is defined and is only known after a film is released, so
  this near-perfect result does not show we can forecast a film's success.

- Before release, without revenue: precision is 62.00% and recall is
  39.37%. Without revenue and popularity: precision is 48.41% and recall is
  19.37%.

- Characteristics linked to a HIGHER chance of high profit (without
  revenue): popularity (odds ratio 6.02 per standard deviation); Animation
  (2.82), Horror (2.38) and Comedy (1.50) compared with Action; Spring
  (1.26), Summer (1.38) and Winter (1.31) releases compared with Fall;
  longer runtime (1.16 per standard deviation).

- Characteristics linked to a LOWER chance: larger budget (odds ratio 0.57
  per standard deviation), likely because the profit target is a multiple of
  the budget, so bigger budgets need much more revenue to qualify.

- Characteristics with no clear relationship: whether the original language
  is English (1.04, p-value 0.8404), and most other genres (Adventure,
  Crime, Drama, Fantasy, Romance, Science Fiction, Thriller) compared with
  Action.

- Our recommendation for the VP: use the model as a screening aid to decide
  which projects deserve a closer look, not as the only basis for funding.
  Before release it is right about 62.00% of the time when it flags a
  project and finds only 39.37% of the highly profitable ones, so combine it
  with the team's judgment.

TASK
Write a first-draft paragraph for the executive summary that turns OUR
FINDINGS into clear, plain language for a non-technical executive. Cover
every finding and the recommendation, in a logical order.

CONSTRAINTS
- Do not add, remove or change any finding, conclusion or recommendation.
  Do not draw new conclusions from the tables. If you think a finding is
  unclear or not supported by the tables, list it under
  "QUESTIONS FOR THE TEAM" instead of changing it.
- Use ONLY numbers that appear in OUR FINDINGS or the tables above. Do not
  calculate, round differently, estimate or invent any number.
- Keep relationships as associations, not causes. Do not say a
  characteristic "causes" or "guarantees" profit.
- No statistical jargon (no "coefficient", "log-odds" or "p-value") in the
  paragraph.
- REFUSE IF: if OUR FINDINGS are missing, or if a number in OUR FINDINGS
  does not match the tables, do not write the paragraph. Instead reply only
  with "CANNOT DRAFT:" followed by what is missing or which number does not
  match.

OUTPUT FORMAT
- One paragraph, 120 to 160 words.
- Plain text, no bullet points or headings.
- After the paragraph, add a line "NUMBERS USED:" listing every number
  you included, so we can check each one against our output.
- Then add "QUESTIONS FOR THE TEAM:" with anything you flagged, or "None".
```

---

## 1a. Our Findings (written by the team before using AI)

> Can you compare our github(instserted the link) link to the rubric for stage 2? Please do not provide answers.

The findings pasted into the prompt above, kept here so reviewers can see what the team wrote before the AI was used.

- Reliability (all seven proposal characteristics): precision 99.31% (288 of 290), recall 91.43%. Revenue is part of how "high profit" is defined and is only known after release, so this does not show forecasting ability.
- Before release: without revenue, precision 62.00% and recall 39.37%; without revenue and popularity, precision 48.41% and recall 19.37%.
- Higher chance (without revenue): popularity 6.02; Animation 2.82, Horror 2.38, Comedy 1.50 vs. Action; Spring 1.26, Summer 1.38, Winter 1.31 vs. Fall; runtime 1.16.
- Lower chance: larger budget 0.57, likely because the target is a multiple of budget.
- Recommendation: use the model as a screening aid for which projects get a closer look, not as the only basis for funding.

---

## 2. Response (paste unedited)

```text
TODO:
Grading Criteria

Reproducibility: 30%

Analytical correctness: 25%

AI component quality: 20%

README quality: 15%

Distributed Git history: 10%

Areas to Review

1. Repository Structure and Reproducibility

Required folders and files

Pinned dependency versions

Random seed documentation and consistency

Relative file paths

Ability to reproduce results from a fresh clone

2. README

Project title and summary

Installation instructions

Data loading instructions and row counts

Instructions for running the analysis

Location of results and outputs

Consistency with notebook results

3. SQL Queries

Separate SQL files committed to GitHub

SQL execution through Python

Correct filtering and calculations

Consistent row counts

4. Python Analysis

Data cleaning and preparation

Unit of analysis and target definition

Model selection and evaluation

Potential data leakage

Interpretation of results

Exported tables, charts, ABT, and data dictionary

5. AI Component

Text input and output

Five-part structured prompt

Refuse-if constraint

Original prompt and complete AI response

Team edits

Model name and date

6. Git History

Public repository accessibility

Contributions from all team members

Distributed commits throughout Week 15

Descriptive commit messages

Final Evaluation

Identify which requirements are met, need improvement, are missing, or require further verification. Provide an estimated grade using the rubric's assigned weights and a prioritized checklist of any necessary improvements before submission. Do not assume requirements are satisfied if they cannot be verified.
```

---

## 3. Our Edits

**Final version used in the deliverable:**

> TODO:
>   - Repository Structure and Reproducibility: I double checked that all the files and folders were present and pinned as needed. Checked the random seed and relative file.
>   - ReadMe: Corrected the missing information to match what was discovered in the notebook. Add the row counts. Add instructions for the analysis, locations for the results and outputs.
>   - SQL Queries: Corrected the few lines I was unsure about and ensured the row counts remained consitent.
>   - Python Analysis: Adjusted the coding for the seed so it flows seamlessly.
>   - AI Component: Added this and put summaries to what was adjusted.
>   - Git History: We all contributed and assisted each other throughout this project, mainly through ideas discussions, and much much inspection of the written text to ensure everything flowed. 

**What we changed and why:**

| # | Change | Reason |
|---|---|---|
| 1 | TODO | TODO |
| 2 | TODO | TODO |

---

## 4. Verification Checklist

Completed by the reviewer before the text is used:

- [ ] Every number in the "NUMBERS USED" line matches the Python output exactly (files: `outputs/movies_statsmodels_coefficients.csv`, `outputs/movies_model_comparison.csv`, `outputs/movies_model_metrics.csv`; notebook test-set cell for 769, 41%, 288 of 290)
- [ ] No number appears in the draft that is not in our output
- [ ] No causal language ("causes", "guarantees", "will make")
- [ ] Characteristics described as meaningful match the ones with p < 0.05 in the without-revenue table (popularity, budget, runtime, Animation, Comedy, Horror, Spring, Summer, Winter)
- [ ] The paragraph contains only our findings and recommendation; the AI added no conclusions of its own
- [ ] The 99.31% result is described with its revenue caveat wherever it appears
