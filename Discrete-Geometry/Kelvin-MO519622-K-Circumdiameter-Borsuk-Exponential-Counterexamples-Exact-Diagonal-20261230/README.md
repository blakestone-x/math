# The k-circumdiameter Borsuk problem

**Status:** independently audited answers to both main high-dimensional questions of [MathOverflow #519622](https://mathoverflow.net/questions/519622), external review and priority provisional.

[Three-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md)

For every fixed k≥2, the k-point enclosing-radius partition number b_k(n) is at least exp(c_k√n) for sufficiently large n; in particular the proposed n+1 analogue for the tri-diameter k=3 fails eventually. A universal cap-cover upper bound is O_k(n^{3/2} log(2n) (k/(k−1))^{n/2}), improving the elementary 2^n-type bound. The exact diagonal values b_n(n)=b_{n+1}(n)=n+1 hold for every n≥2.

Classical Frankl–Rödl orthogonal-clique theorem, rank-one projector method for ordinary Borsuk, generalized Jung/core radius, spherical covering and the source's n=3 cone argument credited. No numerical first counterexample dimension, optimal exponential base, or new ordinary k=2 result. No external announcement.

## Growing-order and near-diagonal companion (30 December)

[Proof](Growing-Order-Near-Diagonal-Block-Cover/manuscript.pdf) · [Scope and verification](Growing-Order-Near-Diagonal-Block-Cover/README.md)

For 1≤s≤n−2 and n≥s(s+2)+2, n+1≤b_(n−s)(n)≤n+s+2. For λ=(n+1)/k and n≥ceil(4λ²), b_k(n)≤C n√λ log(2λ) exp(λ/2), so the count is linear when k is proportional to n. The balanced-block cap criterion has the exact stated arithmetic cutoff; no optimal partition value is claimed. Two independent analytical checks, root exact integer replay (1,997,001 pairs), and three-page proof. Same-source extension, not another fixed-k question resolution.
