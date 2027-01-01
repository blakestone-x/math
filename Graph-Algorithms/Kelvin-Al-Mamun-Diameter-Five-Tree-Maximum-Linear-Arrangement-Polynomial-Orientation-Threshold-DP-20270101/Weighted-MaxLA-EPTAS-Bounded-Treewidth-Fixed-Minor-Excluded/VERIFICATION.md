# Verification

## Independent analytical proof checks

The frozen theorem (A: tree EPTAS; B: supplied bounded-width tree decomposition; C: all fixed minor-excluded graphs) passed root mathematical verification and two independent nonauthor full cold reviews. They checked weighted separator charging, exact LP feasibility and marginal-polytope convex hull via conditional sampling, extreme-point product-slice direction argument, rational vertex-solving bit complexity, deterministic coordinate identification, separator-boundary edge loss, capacity repair, random-arrangement normalization, small orders and all parameter dependencies. The graph-minor extension was checked directly against Demaine–Hajiaghayi–Kawarabayashi Theorems 3.1 and 3.10, including the edge version, fixed-H polynomial decomposition exponent independent of accuracy, retention of isolated vertices, and nonnegative restoration.

A separate reviewer independently reconstructed a second EPTAS mechanism before reading the author proof: balanced bounded-width decomposition, witness count-vector multiplicative rounding, retaining exact labels/counts and scores, geometric buckets controlled by polylogarithmic decomposition height, and final position prefix-shift repair. This independently corroborates the EPTAS claim; geometric rounding and balancing machinery are classical (Lampis arXiv:1311.2466v2, Bodlaender–Hagerup), and the alternate argument is not counted as another novel result. The main paper presents the exact-capacity separator-LP proof. No finite checker or formalization is claimed; proofs are analytic/algorithmic.

## Source and prior

Direct source [Al Mamun et al., arXiv:2612.51032v1](https://arxiv.org/html/2612.51032v1), Proposition 2 (rounded block PTAS), Section XI (EPTAS request), Theorem 1 and Corollary 1 (prior hardness at diameter six and pathwidth three). Immutable exact diameter-five result pinned at 4cb11d9b5538f1fe953d774b34b18aa06feb7e96. 

Classical direct dependencies: Wainwright–Jordan (2008) Proposition 4.1 and junction-tree framework; Dantzig–Wolfe (1960) block-angular LP decomposition; Demaine–Hajiaghayi–Kawarabayashi FOCS 2005 [full primary PDF](https://erikdemaine.org/papers/Decomposition_FOCS2005/paper.pdf), Theorems 3.1 and 3.10; Baker layer deletion; related but distinct near-balanced minimum-cut tree partition work of Feldmann–Foschini. These ingredients are prior. Novel delta is their exact-capacity weighted MaxLA approximation mechanism, answering the stated source question and extending its scope. Targeted rolling 90-day and older primary searches and canonical overlap gates did not locate equivalent EPTAS; no absolute priority claim.

