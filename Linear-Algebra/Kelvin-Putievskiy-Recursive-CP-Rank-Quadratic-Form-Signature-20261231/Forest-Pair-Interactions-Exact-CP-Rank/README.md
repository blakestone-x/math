# Exact CP rank for recursive tensors with forest pair interactions

An exact ordinary CP-rank formula for every pair-interaction tensor whose nonzero pair graph is a forest, in arbitrary dimension over **any field**. Pair matrices may be rectangular and singular, and singleton and central terms are arbitrary.

Let b be the sum of edge matrix ranks, and d the number of vertices whose singleton is outside the sum of incident edge image spaces. The ordinary CP rank is b+d if d>0. If d=0 it is b or b+1, decided by whether the central scalar is realizable by distributing singleton vectors across incident edge image spaces and summing their canonical bilinear edge pairings. The attainable scalar set is either the entire field or a single constant κ (detectable by linear algebra and coefficient tests, even in characteristic two).

For Putievskiy's mixed-radix recursion at level r, the exact rank is rb+d for d>0; rb if d=0 and the central set is the whole field; otherwise rb plus the indicator σ_r(c0−κ)≠0, where σ_r=Σ N^s and capacity N is nonzero in the field. Thus exact affine growth in characteristic zero, with the positive-characteristic scalar correction explicitly handled. This includes arbitrary rectangular/singular star interactions and the two-pair Strassen family as special cases, rather than separate publications.

The [immutable triangle predecessor](https://github.com/blakestone-x/math/commit/4c9b7b4068682764ba11293220a6602894c4b950) has different cyclic hypotheses. No cyclic graph or higher-contrast universal theorem is claimed.

Primary sources: [Putievskiy 2612.48704](https://arxiv.org/abs/2612.48704) Remark 7.10/Conclusion (higher-dimensional CP rank open) and [Landsberg–Michałek 1504.03732](https://arxiv.org/abs/1504.03732) Prop 3.1 (substitution), §7.3 Eq10 (known Strassen rank 2q). Standard substitution and classical special cases are credited.

Run `python checker.py` for exact modular arithmetic, full small leaf-shift minimizations and constructive coefficient checks. Run `node independent-rank-bfs.js` for the independent exact CP-rank BFS over five small full ambient tensor spaces (338593 states, 11347 tested forests, zero mismatches). A third reviewer also independently replayed binary exact rank BFS (`node fresh-rank-bfs.js`, 1344 forest profiles). See paper.tex/paper.pdf for analytic proof and VERIFICATION.md for cold reviews.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
