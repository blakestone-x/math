# Independent cold audit — FULL deficit-two PASS

Exact integrated 17,050-byte TeX `Allagan-Deficit-Two-Choice-Threshold-Asymptotic-Conjecture-8-2-Review-0337.tex` reviewed. Type T analytic proof unchanged from independently audited 0328; no integration corruption. Primary Allagan et al arXiv:2612.00371v1, Theorem 7.11 p30 gives Γ2=min{p²,ΩT,ΩS}, ΩS=min over normalized support polytope P5, and ΩT may impose outside-only mass zero. Corollary7.12 p31 describes triple-complement graph intersecting edges, enlarged support pattern. Conj8.2 p36 is general δ weight bound, whose δ2 instance is exactly Γ2=p². Theorem6.11 gives normalized t2 limit. Scope complete δ2 and hence all δ≤2 combined with known cases; no arbitrary-deficit, exact finite canonical optimality, or next-order claim.

## Independent polynomial proof audit
Any two positive supports cannot cover five lists because deficit≤2 entails cover size≥3. Each support size≤3. Complements E of triple supports are pairwise intersecting two-sets; no edge of E is positive pair. A pairwise intersecting edge family either has common endpoint (star of sizes1–4) or contains triangle of three distinct intersection endpoints; any edge meeting all triangle edges is a triangle edge. Empty/star1–4/triangle exhaust. Enlarge allowed supports to all five singletons, all pairs not E, all triple complements of E; exactly 15 supports (ten nonsingleton); pair/triple and triple/triple covering exclusions respected. Zero masses safely extend originals. Minimal hitting sets correspond exactly to distinct support minimal covers, each has private list, hence ≤5 supports; weights are products of support masses. The row substitutions z_i=1−sum incident nonsingletons give z_i≥0, x_j∈[0,1]. Every enlarged support system includes its feasible originals.

Automorphism group G_E permutes supports, preserves substitutions and the weight polynomial. Each certificate term is average of a product of at most six nonnegative z's, so nonnegative pointwise on original row-sum polytope. Weighted coefficients verified nonnegative rationals. For polynomial averaging, group action permutes ordinary monomials within orbits; averaging preserves sum of coefficients per orbit and makes all coefficients equal within orbit. Therefore for invariant residual R, coefficient l1 norm exactly sum over orbits of absolute orbit coefficient sum; not just upper/lower approximation. Unit cube bound |R(x)|≤||R||1 rigorous. Target 2/5 with tolerance1/10000 yields lower3999/10000. e<68/25 via series (through degree4 plus geometric tail) gives p²<1849/4624<3999/10000 by exact rational comparison. Combined ΩT≥79/192 and known p² upper/exact variational identity establishes full result.

## Exact independent replay
Artifact directory `asymptotic-certificates/`. Executed actual author checker `python verify_choiceS.py` (standard library only), exit0. Inspected source completely: support order pair combinations then sorted triple masks agrees TeX; group all permutations preserving E; singleton expansion exact; minimal cover deletion test exhaustive incl sizes≤5; coefficient data target and residual verified exactly. Reproduced pattern/group/covers/nonnegative terms/l1:
- 0: 120,111,138,0.
- 1: 12,100,887,3271/100000000000.
- 2: 4,89,2301,54053/500000000000.
- 3: 6,73,1040,46971/1000000000000.
- 4: 24,48,206,1493/200000000000.
- 5: 12,82,888,158919/1000000000000.

Also implemented genuinely separate verification (saved `Allagan-Deficit-Two-Independent-Explicit-Average-Checker-0337.py`): encode monomial exponents as integer base8 digits; expand each polynomial product by multiplication; enumerate every one of 2^15 support subsets by direct private-list criterion (not size truncation/deletion test); aggregate the full unaveraged residual with integer common denominator; explicitly apply every group element to every ordinary expanded monomial, then compute l1 directly of full averaged polynomial (no orbit-key canonicalization). Exit0:
0 111 120 7977 0
1 100 12 7999 3271/100000000000
2 89 4 7995 54053/500000000000
3 73 6 4997 46971/1000000000000
4 48 24 2997 1493/200000000000
5 82 12 8006 158919/1000000000000
Columns pattern,covers,group,averaged dictionary keys including zeros,exact residual. Maximum 1.58919e−7 far below 1e−4.

Thus certificates, completeness, and all source transfers PASS. Final implication eventual extremal type C follows from uniform strict gaps for T/S, canonical normalized upper→p² and source weight lower relation; does not prove exact finite canonical optimum. Internal AI cold audit and exact rational computational verification, not external peer review or Lean formalization.

