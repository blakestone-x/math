# Positive graphs through eleven vertices

> **Prior-art update (22 December 2026):** Joonkyung Lee and David Conlon announced a proof of the full Positive Graph Conjecture at the [17 November 2026 IBS seminar](https://dimag.ibs.re.kr/event/2026-11-17/); the [host confirms that the talk took place](https://dimag.ibs.re.kr/2026/joonkyung-lee-2026-seminar/). We have not independently reviewed a full public manuscript. These contributions are independent explicit restricted classifications and witnesses, not claims to be first to resolve an open unrestricted conjecture.
Primary reduction CCHLL arXiv:1205.6510v2 §5 and component Lemma 6. Proof through ten vertices and exact checkers included; this packet extends the finite-order result to eleven.
## Reproduce
- node positive-graph-order11-reg4-classification-1728.js > replay.json
- python verify_8regular.py
- python verify_pair_kernels.py (requires SymPy)
- g++ -O3 -std=c++17 verify_g2.cpp -o /tmp/g2 && /tmp/g2
- g++ -O3 -std=c++17 verify_crown5.cpp -o /tmp/crown5 && /tmp/crown5
Expected quartic result: 265 graphs, 4 stable, 261 rejected, 1330 maximum-independent seeds, counts 1252/52/22/2/2. Raw Meringer shortcode data from https://www.mathe2.uni-bayreuth.de/markus/REGGRAPHS/SCD/11_4_3.scd; decode the included base64 file to check SHA256 cd9bb786a2a11399ced276d738bc90e725d7f03abd72c781eb71189f1e6d2c23.
We rely on the published exhaustive catalogue and the original regularity reduction, not on an independently generated complete list of order-11 graphs.
Internal independent cold-review and exact replays passed. External refereeing and formal verification remain open.
