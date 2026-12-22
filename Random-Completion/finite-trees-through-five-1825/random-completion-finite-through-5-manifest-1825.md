# Exact random completion for every tree with at most five edges
**Theorem.** Let T be any finite tree with 2≤m≤5 edges. For every graphon W and p∈(0,1), writing q=1−p,
 t(T,p+qW)−t(T,W) ≤ p^m/[1−q^{m/(m−1)}]^{m−1},
with equality exactly when W is regular of degree p q^{1/(m−1)}/[1−q^{m/(m−1)}]. For m=1 the primary paper's trivial extremum p attained only by zero graphon (formula above not applicable).
This is a complete finite-order result through m=5, partial toward Zhao–Wang–Zhou arXiv:2612.25514v1, Conj6.1. All original tree shapes covered, no host restriction.

## Attribution and exact scope
Primary paper already establishes all stars and even-length paths (Theorem 1.2/Lemmas 4.5–4.6). Our prior batch 1407/1409, established ALL paths incl odd, independently audited. Thus P4 1756 and P6 1801 are fresh independent alternative derivations, NOT new priority or necessary to finite theorem. New finite coverage is the unique nonstar/nonpath 4-edge fork and four nonstar/nonpath 5-edge trees below. Prior literature search found no matching external proof; remaining novelty provisional, internal audits not peer review.

## Exhaustive source shape list
m=2: path/star.
m=3: star and path.
m=4: star, even path, fork degree sequence (3,2,1,1,1).
m=5: star, path, balanced double star (3,3,1,1,1,1), unbalanced double star (4,2,1,1,1,1), central Y with arm lengths (2,2,1), and long broom (two direct leaves at one endpoint of nonleaf core path, core degrees 3,2,2). Completeness follows classification by number of nonleaf vertices and degree sequence: for m5, core size 1 gives star; size2 leaves split 3+1 or2+2; size3 core path with one extra pendant beyond the minimum, either central (Y) or endpoint (broom); size4 all core degrees2 gives path. Similarly m4.

## Common elementary toolkit
Mean ρ, f=d_W−ρ, V=E f²≤ρ(1−ρ)/2, ANOVA W=ρ+f_x+f_y+Z rowzero. HS(Z)^2≤ρ(1−ρ)−2V; centered self-adjoint norm ≤1/2 by sign split. These imply the moment bounds in each shape proof.
Uniform finite high-fill endpoint (1759 §3 & Tree 1757 independent reconstruction): for ANY m-edge tree, if mq≤(1−q)^{m−1}, exact gain and equality. Use Markov-tree law stationary d/ρ to obtain t(T,W)≥ρ^m exp((m−1)V/(2ρ)); effective degree ρ_eff=ρ exp((m−1)V/(2mρ))≤1. For A=p+qρ, centered subset expansion gives t(T,p+qW)≤A^m+binom(m,2)q²(A+q)^{m−2}V; every nonzero residual tree ≥2 edges bounded by V via two leaf integration, Schur, pruning. Sufficient condition ensures latter extra no more than scalar translation at ρ_eff; strict if V>0. Includes q≤1/(2m). For m4 low region q≤1/8; m5 use q≤(7/12)^4≈0.115789, exact 5·2401/20736≤(18335/20736)^4. Equality all cases regular at scalar optimal degree.

## Proof and reproducibility files
1. Fork4: random-completion-fork4-full-finite-exact-1759.md; random-completion-fork4-bernstein-checker-1759.js. Polynomial moment bound, bivariate Bernstein exact 25+37=62 nodes, zero failures.
2. Double star (2,2): random-completion-double-star-22-full-exact-1804.md; random-completion-double-star-22-checker-1804.js. Complete square centered operator, trivariate feasibility-aware certificate 815+123 nodes, zero failures.
3. Double star (3,1): random-completion-double-star-31-full-exact-1807.md; random-completion-double-star-31-checker-1807.js. Quartic chord envelope and Young, 4 trivariate modes 43+67+43+77 nodes, zero failures.
4. Y(2,2,1): random-completion-Y221-full-exact-1809.md; random-completion-Y221-checker-1809.js. Centered rooted branch square, Young, modes203+103 nodes, zero failures. Thin cold PASS receipt random-completion-Y221-broom5-full-exact-cold-audit-thin-1810.md.
5. Broom5: random-completion-broom5-full-exact-1810.md; random-completion-broom5-checker-1810.js. Block operator product and spectral Young bound, modes7+21+1+13 nodes, zero failures. Same Thin cold PASS.
6. Independent recorroboration P4: random-completion-P4-elementary-finite-exact-1756.md, exact degree12 Bernstein integer coefficients and independent high-fill proof. P6: random-completion-P6-full-finite-exact-1801.md; random-completion-P6-bernstein-checker-1801.js; two modes7+7 nodes. Credit earlier all-path result.
Moves: double22/31 checker+algebra cold PASS reported, shared low-q endpoint review requested; fork4 independently passed Thin and Move cold audits; exact checker replay passed for all five new shapes. All certificate scripts use Node.js or V8 exact BigInt, no dependencies. To reproduce save as named .js files and run node filename.js; checker prints node/leaf/depth/failure counts. Every terminal certified box uses strict signs: either coefficient negative or explicit strict scalar-gap polynomial positive, or infeasible in double22. Every boundary included (closed dyadic boxes). No numerical approximation. Optimal regular graphon equality is scalar; strict defect for irregular from certificate or negative coefficient.

## Suggested repository structure