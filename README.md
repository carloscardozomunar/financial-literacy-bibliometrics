# financial-literacy-bibliometrics

Data and code for the paper "Computational Methods and Machine Learning for Assessing Financial Literacy",
a two-layer bibliometric and technical review based on Scopus (search date: August 6, 2026).

## Files

| File | Content |
|---|---|
| `search_string.md` | Search strings exactly as executed in Scopus, record counts, filters, screening criteria and how to reproduce the August 6, 2026 record set |
| `corpus_125_scopus.csv` | The 125 documents included in Layer A (bibliometric analysis), Scopus export |
| `screening_trace_634.csv` | Record-level trace of the 634 records retrieved by the refined query: bibliographic data as displayed by Scopus on November 26, 2026 and the selection outcome of each record |
| `script.R` | Bibliometric analysis in R 4.6.1 with bibliometrix 5.4.1 |
| `matriz_extraccion_capaB.csv` | Layer B extraction matrix (in Spanish): 27 shortlisted studies, 25 included and 2 excluded at extraction (column `Estado_final`) |
| `estudios_capaB.md` | Abstracts and metadata of the 27 studies shortlisted for Layer B (in Spanish) |
| `Fig1_prisma_EN.png` | Fig. 1 of the paper, PRISMA 2020 flow diagram |
| `Fig3_red_coocurrencia.png` | Fig. 2 of the paper, keyword co-occurrence network |
| `Fig2_mapa_tematico.png` | Fig. 3 of the paper, thematic map |
| `Fig4_architecture_EN.png` | Fig. 4 of the paper, proposed reference data architecture |
| `Fig_anexo_red_preliminar.png` | Preliminary co-occurrence network, not used in the paper |

## Selection summary

739 records identified; 105 removed by the automated Boolean exclusion block (634 left); 25 in press, 7 by language
and 40 by document type removed (562 screened by title and abstract); 437 excluded (E1 83, E2 160, E3 194);
125 included in Layer A. For Layer B, 27 studies were shortlisted by purposive selection across method families and
2 were excluded at extraction because the assessed object was not individuals' financial literacy, leaving 25.

`screening_trace_634.csv` lists the 634 records and marks each one as included, not included, or removed before
screening (publication stage, language or document type). It was regenerated on November 26, 2026 from the
date-restricted Scopus search described in `search_string.md` and from the included corpus, because the original
working sheet was not preserved. That sheet also held the exclusion code (E1, E2 or E3) of each excluded record,
so exclusion reasons are available as counts per criterion. On November 26, 2026, 17 of the 25 records that were in
press on August 6 were still in press; the other 8 had reached final publication stage and are among the 445
records marked "Not included" (437 excluded at screening plus these 8), from which they cannot be told apart.

## License

MIT (see `LICENSE`).
