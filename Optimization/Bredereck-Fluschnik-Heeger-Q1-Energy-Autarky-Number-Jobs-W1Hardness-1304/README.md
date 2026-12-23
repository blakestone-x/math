# Energy Autarky Scheduling: hardness in the number of jobs

This manuscript answers Question 1 of Bredereck–Fluschnik–Heeger (arXiv:2607.03260v1, Section 7.1) negatively unless FPT=W[1]. It proves W[1]-hardness parameterized only by the total number of jobs, separately for two battery regimes:

- Unit charging efficiency and full per-slot charging capacity, with input discharge efficiency.
- Lossless battery, with input per-slot charging cap.

These variants do **not** assert hardness simultaneously under both losslessness and full per-slot charging. Both constructions use equal-demand, equal-length choice jobs with disjoint start windows and three fixed jobs. The source's no-battery FPT theorem and lossless Partition reduction are credited.

The paper uses a parameterized multichoice sum reduction from Multicolored Clique. The horizon and encoding sizes are polynomial. The exact frozen source received two internal mathematical cold audits (included), which are not external peer review. Two author exact-integer replays and an independent Fraction replay are included as supplementary checks; they are not substitutes for the general proofs.

Prior-art search was provisional, including primary sources and direct WRS text search; no priority claim over unidentified work is established.

Files: paper.tex (exact audited source), paper.pdf, root-audit.md, independent-audit.md, lossy-replay.js, lossless-replay.js, independent-replay.py, SHA256SUMS.
