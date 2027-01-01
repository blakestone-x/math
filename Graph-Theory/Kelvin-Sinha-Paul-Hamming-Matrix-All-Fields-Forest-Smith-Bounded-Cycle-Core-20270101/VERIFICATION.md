# Verification

The full proof was independently reconstructed by two nonauthors (root and pure mathematics lane). They checked the source real-kernel precursor, all-field case split including characteristic 2 and m=0, unimodular forest incidence completion and signed subtree sums, Euclidean support elimination with inverse column changes, odd-prime Schur border elimination and exact minors, graph cycle-rank reduction including disconnected and edgeless graphs. Both gave full mathematical PASS. The standalone exact checker was independently replayed.

Python 3 with SymPy 1.14.0: run python checker.py. Expected output:

    {"graphs":1449,"forests":564,"rank_comparisons":10143,"odd_primary_comparisons":3228,"core_max":12,"forest_core_max":5,"status":"PASS"}

Source SHA256 e7a59a8f315de568a8db15faf08555edb88661c6509da54b9df08d64c0f20b66; output SHA256 cd460bdca07fb89e96019ebed2a445632131bea39fa0cae6b7c5e675de664e9a. Graphs are all labeled through order five and seeded larger instances, not exhaustive for arbitrary n. No numerical approximation or theorem-level formalization claimed.

Priority: Sinha–Paul arXiv:2612.49721v1 Lemma 2.1, Corollary 3.6 and §§3.2–3.4 exact source; Ramane et al. incidence Hamming identity, ordinary graph-distance Smith literature, general incidence and elementary matrix methods credited. Current canonical category gate c3912952 (Graph-Theory, Graph-Algorithms, Combinatorics, Algebra, archives) returned no exact same-source result. Direct WRS full-PDF index (14,457 versions, 106,000 pages) returned zero for 2612.49721, Sinha Paul Hamming matrix, Hamming Smith signless Laplacian. Targeted 90-day and older searches found no matching arithmetic extension. These are bounded negative searches, not absolute priority certification. No external acceptance claimed.


Final gate: Root and pure independent A–D full mathematical PASS, source Cor3.6 real kernel precursor explicitly credited. Pure final fidelity PASS for exact manuscript. Both root and independent reviewer actually replayed exact Python/Sympy checker, output matches byte-for-byte. WRS full-text 14,457 PDF versions queries zero for exact source ID and Hamming matrix Smith terms. Root untruncated current Graph-Theory 412, Graph-Algorithms 86, Combinatorics 306, Algebra 365; current archives exact names/ID no hit. Final 6-page PDF compiled twice, visually inspected all pages, no warnings. SHA256:
```
67bfb6f10dc5c66e8308b4c00bab8153f0ef8e7d274a2fbad4b2f09ceba1f6ad  paper.tex
de8c286d3a1689bbefd51ec01a570ad48a855645553a6c3ac3be13750dd4b45f  paper.pdf
e7a59a8f315de568a8db15faf08555edb88661c6509da54b9df08d64c0f20b66  checker.py
cd460bdca07fb89e96019ebed2a445632131bea39fa0cae6b7c5e675de664e9a  checker-output.txt
```
