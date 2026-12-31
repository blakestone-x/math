# Technical verification

31 December 2026.

The theorem is the strictly smaller global exponential cap below 35/2. The primary source Pons Viver v2 Section 2 and Lemma 6.1 were checked directly. The actual Jung PDF Appendix A.2 pp. 9–10 contains the earlier global 35/2 star-cover argument, so that argument and the 77 local comparisons are expressly credited and are not claimed as new. Jung's Section 5 parallel and cubic local sums are also credited. The improvement consists of uniform slack for all non-equality stars, followed by additional retained dependencies between disjoint equality-pair clusters.

Two independent mathematical reconstructions checked the source component representation, 104 exact stronger non-equality comparisons, four tail bases and monotonic continuation, unused-incidence accounting with loops and parallel edges, the cluster conditional mean loss, and the exact rational mass split. Jung's Section 6 explicitly leaves further global improvement open.

## Reproduction

Run python check.py with the Python 3 standard library. It verifies the 77 prior local comparisons (sole equality C-C), 104 stronger non-equality comparisons, both finite-tail checks, 29,077 small underlying graph/eligible-good-set star-cover diagnostics, exact extra parallel and between-pair losses, and the rational base threshold. All numerical comparisons in this file are exact fractions. See [check.log](check.log).

The five-page PDF was compiled twice without final warnings and visually inspected. The exact proof is not predicated on a finite graph enumeration.

## Literature screen

Direct source: Pons Viver, arXiv:2612.00047v2, Sections 2 and 6. Prior: Henry Chan Jung, DOI 10.5281/zenodo.24981864, Section 5 and Appendix A.2. The exact prior PDF was inspected and the priority claim narrowed accordingly. Scoped current/historical, own-repository, WRS, AIRR and Tru reTuring searches did not identify the further uniform smaller-base theorem. Novelty is confined to that strengthening.
