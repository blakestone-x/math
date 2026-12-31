# Verification record

## Scope of results
1. Exact zero-preserving weighted signed-pattern clique reduction for every integer \(s\ge2\).
2. Explicit large-alphabet short-diameter subcube maximum/necessary MOA-CW structure; exact all-length diameter-two and diameter-three formulas.
3. Normalized alphabet monotonicity and strict persistence, linear alphabet threshold at \(D=w-1\) without all-alphabet code existence.
4. Exact full hierarchy and all original extremizers whenever \(\min(n,s)>C_w\), and whenever \(n\ge N_w\) uniformly over ALL integer alphabets \(s\ge2\), for fixed positive weight \(w\) and \(0\le D\le2w\). Explicit constants \(C_w=(w+1)(2w^2)^w4^w w!\) and \(N_w=C_w^{w+1}+w^3+3w+1\). The general argument is analytic; no finite search establishes the asymptotic-range theorem.

## Independent internal audit
- Two separate internal analytic reviewers independently reconstructed the nonzero-symbol shifts, canonical closure and saturation, compatibility including same-pattern witnesses at \(q=3\), strict large-alphabet bound, star/top dichotomy, diameter-two alternatives, and all diameter-three subcases. The fresh reviewer independently replayed both exact certificate programs, matching author counts.
- The joint-large hierarchy proof passed independent root, fresh and formal reviewers. They separately verified the bounded hitting-set recursion, leaf inequality \(r+h\le D\), leading sunflower containment of the entire family, explicit threshold, cross-Hamming inverse shifts, support-fiber preservation and Kneser disjointness connectivity. Fresh and formal independently replayed the containment checker.
- Alphabet persistence passed independent fresh and formal reviews, including exact down-set strictness, normalized polynomial monotonicity, and classical extended Reed–Solomon consequence with no all-alphabet existence claim.
- Uniform length-only theorem passed independent root and fresh reviewers. Both reconstructed the bounded-alphabet leaf comparison, odd-diameter \(u=0\) case, intersecting-petal bound, equality/star structure and all-original classification. The binary nonzero alphabet \(s=2\) opposite-diagonal obstruction is checked using a third disjoint petal.

No unresolved mathematical objections in these scopes. No Lean formalization or external expert acceptance claimed.

## Reproduction
Node.js with BigInt support; no package dependencies:
    node verify-patterns.js
    node verify-diameter-three.js
    node verify-sunflower.js

Expected terminal JSON:
    {"cases":137,"totalWords":2723,"totalPatterns":915,"d2":15,"verdict":"PASS"}
    {"checks":70,"verts":16611,"verdict":"PASS"}
    {"tests":415460,"contained":100413,"excluded":315047,"status":"PASS"}

The first checker generates direct word compatibility graphs and compressed weighted pattern graphs, solves both maximum-clique optimizations exactly with positive BigInt weights, and compares values. Greedy independent-set color classes bound weighted clique size by summing maximum vertex weights. Cases \(1\le n\le4\), \(0\le w\le n\), \(q=3,4,5\) for \(n\le3\) and \(q=3,4\) for \(n=4\), \(0\le D\le n\); 15 diameter-two checks. The second compares weighted exact clique optimum with the six-term formula at diameter three, across \(4\le n\le7\), \(3\le w<n\), \(2\le s\le8\), totaling 16,611 pattern vertices. The third independently enumerates support/core configurations and checks the equivalence of canonical containment to compatible cross-distance against a leading sunflower petal disjoint from the tested support: \(1\le n\le9\), \(1\le w\le\min(5,n)\), \(0\le D\le2w\), all feasible types and tested words/masks, exact 415,460 comparisons. The checks corroborate but are not substitutes for the proofs.

## Exact prior and priority
- [Wang–Etzion–Krotov–Shi, arXiv:2503.15116v1](https://arxiv.org/abs/2503.15116), Theorems 7–8 fixed-alphabet sufficiently-large-length values, Theorems 9–10 and following \(q=3\) paragraph fixed-alphabet uniqueness, Lemmas 4–6 canonical hierarchy construction, counts and adjacent comparisons, Section 4 open maximality question. All lower constructions and fixed-q results prior. New result is an explicit single length threshold independent of alphabet and all-original-extremizer classification in the full hierarchy, with exact joint-large theorem and independent proof.
- [Wang–Li–Shi, arXiv:2612.48149v1](https://arxiv.org/abs/2612.48149v1), Dec 30 2026, Q5.5 general nonbinary diameter-perfect classification; restricted contributions only.
- [Etzion, arXiv:2109.00613](https://arxiv.org/abs/2109.00613), 2021/2022, Section 7 Problem 9 exact optimal anticode parameter ranges, Theorems 19–20 old MOA-CW perfection and tagged orthogonal-array construction.
- [Ahlswede–Khachatrian, 1998](https://www.math.uni-bielefeld.de/ahlswede/homepage/public/132.pdf), Section 2 Proposition FF (Frankl–Füredi), Lemmas 1–2, individual pushes attributed to Kleitman. Exact ordinary Hamming reduction and saturation prior; zero-preserving signed extension only.
- [Shi–Xia–Krotov, arXiv:2212.00048v2](https://arxiv.org/abs/2212.00048v2), Prop 1 fixed-n long-diameter eventual full-color maximum binary support lift and projected binary diameter-perfect conditional. Explicitly prior; no novel claim on that fixed-length mechanism.
- [Wang–Etzion–Shi, arXiv:2612.26472v1](https://arxiv.org/abs/2612.26472v1), Dec 16 2026, MDS/MOA-CW alphabet-size constructions and earlier standard Reed–Solomon minimum-weight construction.
- [Akhiiarov–Boyvalenkov–Cherkashin–Raigorodskii, arXiv:2609.23869v2](https://arxiv.org/abs/2609.23869v2), Oct 1 2026, Section 5.3 subcube/fixed-core anticode lower estimates in different proportional-weight regime.

Rolling ninety-day and older targeted searches found these directly relevant sources; current canonical main checked before work. No exact same uniform length threshold/all-alphabet hierarchy or all-length D2/D3 envelope located. Search coverage incomplete; external priority and peer review remain open.

A separate formal-methods reviewer also cold-reconstructed the complete uniform length-only argument, including bounded-alphabet sunflower leaves, the odd u=0 exceptional cores, multi-singleton meeting-petal bound, s=2 inverse projection obstruction, and connectivity; full PASS. The coordinator replayed all three exact checkers (137 signed-pattern, 70 diameter-three, 415,460 sunflower-containment comparisons) and compiled/rendered the final manuscript. The exact primary source fixed-alphabet theorems and ternary discussion are credited; the new scope is uniform over every alphabet at a length depending only on weight.
