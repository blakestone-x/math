# Set distance realization on general weighted graphs

A polynomial-time algorithm for the open general-weighted Set-DR problem of Bar-Noy, Peleg, Perry and Rawitz (2022, 2024), with no bound on the sizes of explicitly listed finite allowed-distance sets.

Start with the largest allowed distance for each pair. When one triangle inequality fails, lower its left-hand distance to the greatest allowed value not exceeding the new bound. If no value remains, the instance is infeasible. Otherwise the updates eventually yield the coordinatewise greatest feasible distance matrix. It is realized by a weighted complete graph on each finite-distance equivalence class.

A worklist processes only triangles affected by a changed distance, using O(n³+nL) arithmetic operations after sorting (L is total list length). Directed distances, rational weights and infinite distances are included.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [MFCS 2022 source](https://doi.org/10.4230/LIPIcs.MFCS.2022.13)
- [TCS 2024 journal source](https://doi.org/10.1016/j.tcs.2024.114810), Summary and open problems
- [Exact implementation and diagnostic](check.py), [results](check.log)

Run `python check.py` for 7,375 independent brute-force comparison instances. The algorithm is a specialization of the classical max-closed and monotone CSP theorems of Jeavons–Cooper (1995) and Woeginger (2002), both credited. The earlier complexity results for trees, unweighted graphs, and other restricted topologies are unchanged.
