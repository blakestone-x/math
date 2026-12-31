# All-order minimum extra edge-cut structure in binary bijective connection graphs

Complete recursive equality criterion for edge-isoperimetric extremizers in any BC graph (two arbitrary smaller BC graphs joined by arbitrary perfect matching). In every feasible extra-cut threshold, all minimum cuts have exactly two components.

The smaller-component orders are obtained by evaluating the edge profile at at most n dyadic ceilings of m, with every equality order retained. The maximum number of distinct such orders is floor(n/2)+1 and attained uniquely at m=ceil(2^(n−1)/3); the full saturation tie list is explicit. In ordinary hypercubes the smallest components are exactly automorphic binary initial segments of these orders.

The numerical BC suffix-minimum formula and sharp saturation threshold are **prior** Zhang–Meng–Yang–Tian 2014 (DOI 10.1016/j.ins.2014.03.125), and the 2026 Ba–Yang–Zhang small-m correction and Ellis–Keller–Lifshitz cube equality theorem are credited. New proposed contributions are the all-order recursive structural characterization, rounded full-argmin algorithm and sharp tie multiplicity.

See paper.tex and the exact integer diagnostic checker (all 262,143 thresholds in dimensions 1–18). This packet is binary only; no mixed alphabet or orbit-count theorem included. [Lean 4: actual recursive extremizers, minimum extra cuts and all dyadic minimizing orders](Lean/AllBinaryBC/README.md). Includes complete formal Theorems 1–3 and actual connectivity. [Lean 4: sharp saturation and exact maximum tie multiplicity (Theorem 4)](Lean/SharpTies/README.md). The arithmetic-operation cost and ordinary-cube shape classification remain in the paper.

