# Librarian work notes, round one

Run of 17 December 2026, 08:08 to about 08:30 UTC. Output: `questions/PRIOR.md`.

## What could be opened

Two routes worked, both with `curl`. Nothing else was tried.

| File | Route | Where it is now |
|---|---|---|
| OpenFrontiers, arXiv:2610.37739v1 | given, already downloaded | text in `scratch/txt/2610.37739.v1.txt` |
| Apodex Discovery, arXiv:2608.11341v1 | given, already downloaded | text in `scratch/txt/2608.11341.v1.txt` |
| SciAtlas, arXiv:2605.22878 v1 and v2 | found in the same download folder; not asked for | text of v2 in `scratch/txt/2605.22878.v2.txt`. A knowledge graph of the literature. Not the Scientific Challenge Atlas |
| Open Quantum Problems README | raw.githubusercontent.com, `jpbruneton/open_quantum_problems`, branch `main` (branch `master` returns the same file) | `scratch/gh/oqp_README_main.md` |
| Open Quantum Problems `CONTRIBUTING.md` | same repository and branch | `scratch/gh/oqp_CONTRIBUTING.md`. `docs/comparisons/README.md` in that repository returned 404; the comparison files have other names |
| OpenProblemBench, arXiv:2610.11118v1 | arXiv mirror | `scratch/arxiv_2610.11118/`, text in `scratch/txt/2610.11118v1.txt` |
| arXiv:1208.3883v1, 2611.24114v1, 2508.17580v1, 2610.21767v1, 2610.16733v1 | arXiv mirror | `scratch/arxiv_*/`, first two pages in `scratch/txt/*.p1-2.txt` |
| arXiv:2308.15560v2, 2308.14920v3, 2005.12881v2, 1712.03846v1, 2310.13357v1 | arXiv mirror | `scratch/arxiv_*/`, first page in `scratch/txt/*.p1.txt` |

The first page of arXiv:1712.03846v1 (FantasySCOTUS) did not yield a readable abstract, so that source stays `(search)`.

Page 4 of the OpenFrontiers PDF was also viewed as an image, to check Table 1 against the extracted text. The numbers agree.

## Searches, in order

53 searches were answered. The 54th was refused: the search allowance for the whole fleet was used up.

1. "Scientific Challenge Atlas" University of Michigan MICDE open problems
2. "If You Have a Hammer: What the Scientific Challenge Atlas Leaves in the Dark" — essay not returned
3. Convergent Research "gap map" fundamental development gaps R&D foundational capabilities
4. Science "125 questions: exploration and discovery" Shanghai Jiao Tong University 2021
5. NCI "Provocative Questions" initiative list of questions RFA 2026
6. "If You Have a Hammer" "Scientific Challenge Atlas" critique measurement-limited problems AI for science — essay returned, with summary
7. Scientific Challenge Atlas MICDE number of problems entries fields "Regime A" "Regime B" "Regime C" submissions template "answer shape" "verification path" — essay returned again, with the count of four cards
8. Wikipedia "lists of unsolved problems" fields covered ...
9. "Scientific Challenge Atlas" science.org "challenge atlas" ... how many problems — no count
10. CASP ... CAFA ... CAPRI ... independent assessors
11. CCDC crystal structure prediction blind test seventh results; SAMPL; CACHE
12. CAFA ...; CAGI; DREAM Challenges — only CAFA covered
13. SAMPL ...; CACHE; D3R Grand Challenge — CACHE not covered
14. CSEP ...; WeatherBench 2; WMO ... — only CSEP covered
15. SV-COMP 2026 ...; SAT Competition; SMT-COMP; CASC — only SV-COMP covered
16. Vesuvius Challenge grand prize criteria 2026 ...
17. Metaculus question writing guidelines resolution criteria ...
18. "twenty-three unsolved problems in hydrology" Blöschl 2019 ...
19. Reproducibility Project Psychology ...; Cancer Biology; DARPA SCORE
20. "UQ" "unsolved questions" benchmark ...
21. CACHE challenge "Critical Assessment of Computational Hit-finding Experiments" ...
22. M competitions Makridakis forecasting M4 M5 M6 ...
23. Trends journals "Outstanding Questions" box ... — no Cell Press page returned
24. James Lind Alliance Priority Setting Partnerships Top 10 ... — no current count
25. XPRIZE active prizes 2026 written winning criteria ...
26. "Hard Problems in Social Science" Harvard symposium 2010 ...; "unsolved problems in economics" list — economics list not returned
27. WeatherBench 2 ...; WMO Lead Centre for Deterministic NWP Verification
28. SAT Competition 2026 certified UNSAT proofs required; SMT-COMP 2026; CASC ... — CASC not returned
29. Sandia Fracture Challenge blind predictions; NIST AM-Bench; AIAA Drag Prediction Workshop — the last not returned
30. Fragile Families Challenge ...
31. registry of open legal questions circuit splits tracker ...; COLIEE — only COLIEE covered
32. Convergent Research Gap Map launch 2025 number of gaps ... — no count, no launch date
33. 2026 curated list open problems for AI scientists physics chemistry biology ... — returned OpenProblemBench and related benchmarks
34. Hutter Prize ...; Longitude Prize ...; Michelson Prize ... — only Hutter covered
35. Science 2005 "What Don't We Know" 125 questions ...
36. NAE "Grand Challenges for Engineering" 14 challenges; "23 Problems in Systems Neuroscience"; DARPA 23 mathematical challenges — only NAE covered
37. CDC FluSight forecasting challenge scoring ...; COVID-19 Forecast Hub evaluation
38. Tamil Nadu $1 million prize decipher Indus Valley script criteria 2025
39. adversarial collaboration consciousness theories IIT GNWT ...; Brain-Score — Brain-Score not covered
40. Science news "challenge atlas" AI science problems University of Michigan ... — this query carried one person's name taken from recall. The results did not confirm it. The name is not used anywhere in `PRIOR.md`
41. Longitude Prize on AMR winner 2024 criteria ...; Evolution 2.0 Prize ...
42. Kalshi Polymarket market resolution rules ...
43. "100 fundamental ecological questions" Sutherland; "one hundred questions of importance to the conservation of global biological diversity" method
44. DREAM Challenges ...; CAGI ... — only CAGI covered
45. Supreme Court "questions presented" circuit split list unresolved; "current circuit splits" Seton Hall Circuit Review — CRS reports returned; the law review list not returned
46. Matbench Discovery ...; Open Catalyst challenge; materials blind test ... — only Matbench Discovery covered
47. XPRIZE Healthspan winning criteria ...; Clay Millennium Yang-Mills mass gap prize rules — Clay not covered
48. substack "Scientific Challenge Atlas" hammer "third axis" measurement cost ... — essay not returned; returned a third Atlas page, https://micde.umich.edu/?p=50569
49. "What science problem should AI tackle next" "challenge atlas" Science news 2026 — article not returned; Atlas pages summarised again
50. NEON Ecological Forecasting Challenge ...; radiocarbon laboratory intercomparison ... — only NEON covered
51. FantasySCOTUS Supreme Court prediction tournament accuracy ...
52. Brain-Score ...; Algonauts challenge ...; Many Labs replication — only Brain-Score covered
53. blind prediction contest shake table test structural engineering E-Defense PEER; replication prediction markets ... — only PEER covered
54. erdosproblems.com number of problems solved open 2026 ... — refused, allowance used up

Lesson for the next round: a query that names two or three things returns one of them. One subject per query.

## Things to settle next round, if the Atlas pages can be opened

1. The Atlas's current number of entries and their fields. Today this rests on a critic's count (four cards, theoretical high-energy physics).
2. The exact fields of the Atlas's LaTeX template, and whether its review of submissions includes any test of wording.
3. Whether the Atlas has added entries outside physics since the essay.
4. The text of the essay "If You Have a Hammer", its author and its date.
5. Whether the 423-question Apodex registry is published at discovery.apodex.com.

## Leads seen but not followed

- IQOQI Vienna list of open quantum problems, https://oqp.iqoqi.oeaw.ac.at/ ; QIQCOP Zoo, https://qiqc-op.com/ (links in the Open Quantum Problems README).
- `docs/comparisons/` in the Open Quantum Problems repository: a comparison with similar catalogues. Reachable through raw.githubusercontent.com if the file names are known.
- "AI for Scientific Discovery is a Social Problem", arXiv:2509.06580 (returned by three searches). Abstract read at the end of the run: a position paper on social barriers, not a registry. Not used in `PRIOR.md`.
- US Department of Energy Genesis Mission "scientific challenges" (https://www.aip.org/fyi/doe-prepares-scientific-challenges-for-genesis-mission, returned by search 49; not read). Apodex says it cross-checked its domains against the Genesis Mission challenge areas.
- Structural Reliability Partnership, the successor of the Sandia Fracture Challenge.
- SMU dashboards of petitions docketed at the US Supreme Court (https://s2.smu.edu/~tbbennett/dashboards/), a daily list of questions presented.
- OpenProblemBench's comparison table names further benchmarks: HorizonMath, FIRE-Bench, PRL-Bench, PaperBench, AstaBench.
