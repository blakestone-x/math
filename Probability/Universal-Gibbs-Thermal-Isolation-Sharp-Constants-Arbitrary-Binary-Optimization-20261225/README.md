# Sharp thermal isolation for arbitrary binary optimization and random-field systems

**Status:** candidate universal theorem; two mathematical audits passed, including a claim-first independent reviewer (prior graphic triangular proof overlap disclosed) and director proof reconstruction. Priority provisional. No external or Lean verification, no sampling-time or algorithmic complexity claim.

For every finite binary feasible family with arbitrary fixed interactions and random linear fields having bounded conditional coordinate densities, the expected disagreement with the ground state is at most (2 log 2)L/β, expected entropy at most π²L/(3β), and expected relative log partition at most π²L/(6β), where L is the sum of the active-coordinate density bounds. The three constants are sharp over the full class. This is a thermal mass theorem, not just the classical minimum-gap isolation lemma, and does not depend on the number of feasible configurations.

For iid bounded-density costs on matroid bases, the paper improves the leading cold constants by a factor two using an explicit representation-free exchange argument. An abstract rare-gap criterion yields full Poisson-product critical spectra; bounded-size direct sums, including nonrepresentable matroids, are exact examples. No universal critical-law claim for arbitrary matroids. The classical MVV isolation and Beier–Vöcking winner-gap results, and the earlier graphic threshold, are credited.

- [Exact audited manuscript](manuscript.md)
- [PDF](paper.pdf)
- [Independent mathematical audit](audit-taranenko.md), including exhaustive Vámos rank-permutation checks
- [Director mathematical audit](audit-director.md)

[Third mathematical and computational audit](audit-recovery.md) independently checked the same exact source, including the conditional-field and thermodynamic constants, Hall exchange and prefix basis replacement, and 550 environments/11,514 Hall matchings/2,181 simultaneous swaps/4,880 leave-one-out comparisons plus 2,000 arbitrary binary mode bounds.

## Arbitrary finite real alphabet extension
The [finite-alphabet theorem](finite-alphabet.md) extends the same sharp universal constants to arbitrary (not just binary) discrete optimization configurations with L_eff=sum_i L_i sum_j 1/(adjacent alphabet gaps), at β>0. Threshold bits are not treated as independent fields; instead the log-odds derivative is bounded below by β times the adjacent gap. Sharpness is over the whole class, not every fixed alphabet. Two mathematical reviews: [director](finite-alphabet-director-audit.md), [fresh independent exact tests](finite-alphabet-recovery-audit.md).
