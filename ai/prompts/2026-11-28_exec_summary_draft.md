# AI Component: Executive Summary Draft

| Field | Value |
|---|---|
| **Model** | ChatGPT, free tier (TODO: exact model name shown in the ChatGPT interface, e.g. "GPT-x mini") |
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
built a logistic regression model on historical data for about TODO movies.
The outcome is "high profitability": profit (revenue minus budget) of at least
twice the production budget. The audience is the Vice President of Film
Production and Development.

Below are the model results, exactly as produced by our Python code:

MODEL COEFFICIENTS / ODDS RATIOS
[paste the table from outputs/TODO.csv here: variable, coefficient,
odds ratio, p-value]

TEST-SET PERFORMANCE (20% holdout)
[paste from outputs/movies_model_metrics.csv: precision, recall, AUC,
number of test movies, share of movies that were highly profitable]

OUR FINDINGS (written by the team)
[paste the team's bullet points here, for example:
- Characteristics linked to HIGHER chance of high profit: ...
- Characteristics linked to LOWER chance: ...
- Characteristics with no clear relationship: ...
- How reliable the model is: ...
- Our recommendation for the VP: ...]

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

- [ ] Every number in the "NUMBERS USED" line matches the Python output exactly (cell / file: TODO)
- [ ] No number appears in the draft that is not in our output
- [ ] No causal language ("causes", "guarantees", "will make")
- [ ] Characteristics described as meaningful match the ones with p < 0.05
- [ ] The paragraph contains only our findings and recommendation; the AI added no conclusions of its own
