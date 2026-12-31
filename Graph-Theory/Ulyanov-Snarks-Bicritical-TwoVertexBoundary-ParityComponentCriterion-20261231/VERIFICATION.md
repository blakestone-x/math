# Verification

Two mathematical audits independently reconstructed the stub-colouring parity argument, all Z4 orientations including same-endpoint odd paths, both binary incidence component criteria and the wide parity-slice correspondence. Source Problem 7.1 in Ulyanov's section of arXiv:2511.02892v1 explicitly conjectures the forward almost-connectivity statement and notes reverse computational evidence. Classical group-connectivity and snark-decomposition references are cited.

Current and historical prior screen on 31 December 2026 included author/title/ID terminology, the existing research repository, and direct raw World Research State index (14,045 entries). No exact overlapping reverse/even-boundary characterization was identified; the sole snark-index hit concerned metric resolving sets. Standard zero-boundary 4-flow equivalence and classical bicriticality results are acknowledged. Scope is the reverse and exact supported-pair equivalence plus a criterion, not the full unrestricted forward conjecture.

Independent finite diagnostic: compile with
`g++ -std=c++17 -O3 check.cpp -o check && ./check`.
It enumerates every nonzero edge assignment over both groups on K4, K3,3, the triangular prism, and Petersen, and independently enumerates every parity-subgraph witness and allowed component residues. Exact all-boundary agreement holds in every graph. Counts of admissible boundaries for each group: 64, 1024, 1024, 262143 respectively. Wide parity-slice comparisons: 112, 1024, 1024, 47104. Petersen's count is a reproduction of prior evidence, not a new solution of the source's forward conjecture. The general result is mathematical and does not rely on finite tests.
