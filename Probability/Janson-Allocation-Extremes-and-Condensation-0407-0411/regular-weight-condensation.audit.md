# Independent cold audit: Janson Problems 19.42 and 19.43 regular-weight counterexamples

December 23, 2026. Reviewed exact 6,698-byte regular-weight-condensation.tex. PASS symbolic math.

Primary preprint arXiv1112.0510v1 Problems18.41/18.42 (published19.42/19.43) ask whether eventual monotone weights / consecutive ratios→∞ imply complete condensation. Existing source irregular examples credited. Candidate only needs refute max proportion, not second-largest assertion.

- First sequence positive nonincreasing, w0=1,w1=.25, blocks b_{j-1}<k≤b_j at height b_j^−3. Recursion feasible arbitrary b_j; radius1 from all weights≤1 and endpoint root b_j^−3/b_j→1. Tail mean ≤sum b_j^−1 plus .25 <.5 via b_j≥2^{j+4}; ν>0 and <.5, finite Φ(1)<2. At n_j=b_j², path allocation weight (.25)^(n−1) lower bounds denominator. Mark bad index k>b_j, each such k≤n−1 has w_k≤exp(−n²) by next block assumption. Drop constraint on remaining entries to bound total n² exp(−n²)2^(n−1). Divide denominator →0. Therefore max≤b_j=o(n_j) whp, contradicting 1−ν>0. Optional strictly-decreasing variation (not needed for stated nonincreasing claim): inside each block multiply by 1+(b_j−k)/b_j, between1 and2 and strictly steps; choose b_j≥2^{j+6} and 2b_j^−3≤exp(−n²) for next block, maintaining mean and tail bounds as well as strict between blocks. Endpoint radius unchanged.
- Second sequence stages b1=2, n_j=b_j²+1,b_{j+1}=n_j+1, step ratio r_j=j+2. Choose A_j large satisfying finite prior bounds and transition ratio. All weights positive defined exactly once, consecutive ratios ≥r_j throughout stage, hence →∞, radius0, ν=0. Normalize by A_j^k, every allocation same global factor A_j^−m. Old k<b_j normalized≤1 by A_j bound, endpoint w'_b=1, w'_0=1; k>b_j within accessible m gives ≤e^(−b_j²(k−b_j)). Feasible b_j entries of size b_j and rest zero gives normalized partition weight1. Any entry≥2b_j contributes ≤e^(−b_j³), others≤1. Count weak compositions ≤4^(n−1), probability→0. Thus max=o(n_j) whp contradicts full condensation limiting1. Tree orders all feasible due w0,w1>0.

No gap; internal proof audit and provisional novelty. Does not settle full-sequence absence problems, as explicitly scoped.

Editorial attribution, date, citation and formatting changes were applied after the exact mathematical review. Mathematical content is unchanged. This audit is not external peer review or formal verification.

