# College Tuition and Household Income Across U.S. States (STAT 184 Final Project)

**Team:** The Data Dudes — Anderson White & Suhas Kothuru

## Project Description

This project explores how average in-state public four-year college tuition relates to state median household income across all 50 U.S. states from 2004 through 2015. We combine OnlineMBAPage.com tuition data (compiled from College Board Table 5) with U.S. Census Bureau historical median household income data (Table H-8), compare regional tuition burdens (`tuition_pct_income`) across the Northeast, Midwest, South, and West, map state-level disparities in 2015, and evaluate year-by-year linear regressions with Bonferroni-adjusted hypothesis tests.

## Key Takeaways

* **Income–Tuition Association:** Within individual years (2009, 2013, and 2015), states with `$10,000` higher median household income had `$951` to `$1,248` higher fitted average tuition (significant at the 5% level after Bonferroni adjustment; 2004 was positive but just above the 0.05 cutoff at `p = 0.0536`).
* **Regional Burden:** The **Northeast** consistently had the highest tuition burden (`17.9%` to `19.1%` of median income), while the **South** experienced the steepest increase (`14.2%` to `17.9%`, `+3.7` percentage points). The **West** remained lowest (`10.7%` to `13.5%`), and the **Midwest** stayed near `16.3%`.
* **State-Level Context:** States with similar incomes can have sharply different tuition levels (e.g., Wyoming `$4,900` vs. Iowa `$7,900` in 2015 despite similar `~$60,900` median incomes), and low-income/high-tuition states like South Carolina (`25%`) face a much heavier burden than states like Alaska (`9%`).

## Project Checklist

- [x] Read through README
- [x] Find 1 or 2 other individuals who you want to work with and form a team.
- [x] Create a repo using this template repo (`STAT184F26_FP_Anderson_Suhas`, owned by `Stat184-Fall-2026-Section-3`).
- [x] Make sure that each team member has access to the repo.
- [x] Come up with a topic and set of research questions your team will explore.
- [x] Complete and submit your group's teamwork contract.
- [x] Make a plan for your work and get data sources/initial work plan approved.
- [x] Locate appropriate main and supplementary data sources (`us_avg_tuition.xlsx` and `h08.xlsx`).
- [x] Read in data and perform data wrangling and cleaning.
- [x] Conduct Exploratory Data Analysis.
- [x] Prepare a reproducible report (`STAT184_FP_Document.qmd` $\to$ PDF) with section headings, Code Appendix only, research questions, data provenance, FAIR/CARE principles, attributes, summary tables, varied visualizations with captions/cross-references/narrative, and APA7 citations.
- [x] Use GitHub with 2+ commits per member, branches, and Pull Requests reviewed/merged by a teammate.
- [x] List coding Style Guide (`https://style.tidyverse.org/`) as a code comment in the first code chunk.
- [x] Sign up for and complete Work-in-Progress Presentation.
- [ ] Finalize work and submit rendered PDF + GitHub repo link to Canvas by Dec. 16, 11:59 PM.
- [ ] Complete and submit individual Self & Peer Evaluations (`EvaluationTemplate.qmd`) by Dec. 17, 11:59 PM.
