# Search strategy

Database: Scopus (title, abstract and keyword fields). Search date: August 6, 2026.
The three queries below are reproduced verbatim from the searches saved in Scopus on that date.

## Query 1. Base query (records identified: 739)

```
TITLE-ABS-KEY(( ( "financial literacy" OR "financial capability" OR "financial knowledge" OR "financial competence" OR "financial competencies" OR "financial numeracy" OR "debt literacy" OR "investor literacy" OR "insurance literacy" ) AND ( "machine learning" OR "deep learning" OR "artificial intelligence" OR "supervised learning" OR "unsupervised learning" OR "statistical learning" OR "predictive model*" OR "random forest*" OR "gradient boosting" OR "xgboost" OR "support vector machine*" OR "decision tree*" OR "neural network*" OR "naive bayes" OR "ensemble learning" OR "lasso regression" OR "elastic net" OR "regularized regression" OR "item response theory" OR "rasch model*" OR "computerized adaptive testing" OR "computerised adaptive testing" OR "adaptive testing" OR "item bank*" OR "differential item functioning" OR "cluster analysis" OR "k-means" OR "latent class analysis" OR "latent profile analysis" OR "natural language processing" OR "large language model*" OR "text mining" OR "data mining" OR "educational data mining" OR "learning analytics" OR "automated scoring" ) ))
```

## Query 2. Refined query, base query plus the automated Boolean exclusion block (records retained: 634)

```
(TITLE-ABS-KEY("financial literacy" OR "financial capability" OR "financial knowledge" OR "financial competence" OR "financial competencies" OR "financial numeracy" OR "debt literacy" OR "investor literacy" OR "insurance literacy") AND TITLE-ABS-KEY("machine learning" OR "deep learning" OR "artificial intelligence" OR "supervised learning" OR "unsupervised learning" OR "statistical learning" OR "predictive model*" OR "random forest*" OR "gradient boosting" OR "xgboost" OR "support vector machine*" OR "decision tree*" OR "neural network*" OR "naive bayes" OR "ensemble learning" OR "lasso regression" OR "elastic net" OR "regularized regression" OR "item response theory" OR "rasch model*" OR "computerized adaptive testing" OR "computerised adaptive testing" OR "adaptive testing" OR "item bank*" OR "differential item functioning" OR "cluster analysis" OR "k-means" OR "latent class analysis" OR "latent profile analysis" OR "natural language processing" OR "large language model*" OR "text mining" OR "data mining" OR "educational data mining" OR "learning analytics" OR "automated scoring")) AND NOT TITLE-ABS-KEY("knowledge graph*" OR "stock price*" OR "stock trend*" OR "stock market prediction" OR "stock movement*" OR "share price*" OR "algorithmic trading" OR "trading strateg*" OR "high-frequency trading" OR "asset pricing" OR "exchange rate*" OR "credit scoring" OR "credit risk" OR "credit default" OR "loan default" OR "bankruptcy prediction" OR "financial distress prediction" OR "fraud detection" OR "money laundering" OR "financial statement*" OR "financial reporting" OR "news recommendation" OR "news sentiment")
```

## Query 3. Control query, records removed by the exclusion block (105)

Query 2 with AND in place of AND NOT.

```
(TITLE-ABS-KEY("financial literacy" OR "financial capability" OR "financial knowledge" OR "financial competence" OR "financial competencies" OR "financial numeracy" OR "debt literacy" OR "investor literacy" OR "insurance literacy") AND TITLE-ABS-KEY("machine learning" OR "deep learning" OR "artificial intelligence" OR "supervised learning" OR "unsupervised learning" OR "statistical learning" OR "predictive model*" OR "random forest*" OR "gradient boosting" OR "xgboost" OR "support vector machine*" OR "decision tree*" OR "neural network*" OR "naive bayes" OR "ensemble learning" OR "lasso regression" OR "elastic net" OR "regularized regression" OR "item response theory" OR "rasch model*" OR "computerized adaptive testing" OR "computerised adaptive testing" OR "adaptive testing" OR "item bank*" OR "differential item functioning" OR "cluster analysis" OR "k-means" OR "latent class analysis" OR "latent profile analysis" OR "natural language processing" OR "large language model*" OR "text mining" OR "data mining" OR "educational data mining" OR "learning analytics" OR "automated scoring")) AND TITLE-ABS-KEY("knowledge graph*" OR "stock price*" OR "stock trend*" OR "stock market prediction" OR "stock movement*" OR "share price*" OR "algorithmic trading" OR "trading strateg*" OR "high-frequency trading" OR "asset pricing" OR "exchange rate*" OR "credit scoring" OR "credit risk" OR "credit default" OR "loan default" OR "bankruptcy prediction" OR "financial distress prediction" OR "fraud detection" OR "money laundering" OR "financial statement*" OR "financial reporting" OR "news recommendation" OR "news sentiment")
```

## Reproducing the August 6, 2026 snapshot

Scopus updates its index continuously, so the queries return more records today.
Appending the following restriction limits each query to the records loaded before August 7, 2026:

```
AND ORIG-LOAD-DATE BEF 20260807
```

Check run on November 26, 2026 with that restriction:

| Query | August 6, 2026 | November 26, 2026 (restricted) |
|---|---|---|
| 1. Base | 739 | 738 |
| 2. Refined | 634 | 634 |
| 3. Control | 105 | 104 |

One record of the excluded set (queries 1 and 3) is no longer retrieved. The refined set is unchanged:
the same counts were obtained for subject area (Computer Science 313; Economics, Econometrics and Finance 190;
Business, Management and Accounting 181; Social Sciences 167), language (English 625, Russian 5, Spanish 4,
Chinese 1, Croatian 1) and the keyword Financial Literacy (253). One record is now indexed as a conference paper
instead of an article (articles 315, conference papers 193; 316 and 192 on August 6). All 125 documents of the
final corpus (`corpus_125_scopus.csv`) are retrieved by Query 2. Without the date restriction, Query 2 returned
733 records on November 26, 2026.

## Filters and screening

Applied to the 634 records exported from Query 2: publication stage (25 articles in press removed),
language (7 records not in English or Spanish removed) and document type (40 removed; articles, conference papers,
book chapters and reviews were kept). The remaining 562 records were screened by title and abstract:
437 were excluded (E1 method mentioned but not applied or proposed, 83; E2 financial literacy or an equivalent
construct not assessed, 160; E3 other financial domain, 194) and 125 were included.

The record-level log with the exclusion code assigned to each excluded record was not retained. The 125 included
records are listed in `corpus_125_scopus.csv`; exclusions are reported as counts per criterion.
