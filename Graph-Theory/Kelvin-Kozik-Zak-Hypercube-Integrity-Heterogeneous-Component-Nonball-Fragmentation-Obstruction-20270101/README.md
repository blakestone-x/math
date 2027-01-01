# A heterogeneous component bound and nonball obstruction for hypercube integrity

Kozik–Żak [arXiv:2612.47453v1](https://arxiv.org/abs/2612.47453v1) established the sharp order (2^n\sqrt{\ln n/n}) for binary hypercube integrity, leaving the normalized leading limit open. This paper proves new structural constraints on any separator sequence achieving that order.

1. **Heterogeneous mass control.** If components of mass at most ε carry total mass at least δ, the separator mass is bounded below by c(δ)√(ln(1/ε)/n) when ln(1/ε) is sufficiently large. In particular, all but arbitrarily small mass of an order-optimal fragmentation lies in polynomially many components. Large and small components need not have comparable volumes.
2. **Small-ball cover obstruction.** Any polynomially sized family of Hamming balls whose maximum mass tends to zero and whose total mass is bounded leaves uncovered mass at least exp(−2×total mass)−o(1). This is obtained by a uniform relative binomial-tail comparison, high-dimensional Gaussian rectangle CLT, and symmetric Šidák inequality, without any nondegenerate full covariance assumption.
3. **Nonball fragmentation.** Ball representatives with individually rounded-down matching component volumes have total normalized symmetric difference at least (2e^{-2}-o(1)), uniformly in their centers; the same conclusion holds for aggregate volume mismatch o(1). Even unrestricted ball representatives incur a universal positive discrepancy with lower limit at least 1/16.

**Scope:** This rules out the tempting sharp-limit mechanism of approximating all order-optimal components simultaneously by volume-matched isoperimetric balls. It does not prove the integrity leading constant, a quantitative boundary-deficit stability theorem, or that every single fragment is nonball. It is consistent with the Balogh–Mészáros–Wagner construction, in which surviving pieces are contained in balls without constituting a near-partition into volume-matched balls.

The paper explicitly credits the Kozik–Żak random-subcube/hypercontractivity argument, Harper's vertex isoperimetry, Chernozhukov–Chetverikov–Kato's rectangle CLT, Šidák's symmetric rectangle inequality, and the distinct vertex-isoperimetric stability results of Przykucki–Roberts and Keevash–Long. No external peer review or computer-formal proof is claimed. See VERIFICATION.md for internal checks.

## New companion

The [new sharp profile](profile-README.md) gives the matched heterogeneous separator tradeoff at every discrete scale, plus logarithmic containing-ball envelope inflation. [PDF](profile-companion.pdf) · [TeX](profile-companion.tex) · [verification](profile-VERIFICATION.md).

## Oriented multicomponent noise-gauge companion

[New proof](noise-gauge-README.md) gives a finite oriented boundary-noise inequality, a uniform local Gaussian profile, a certified normalized lower limit strictly above one third, and a macrocomponent neighbor concentration result. [PDF](noise-gauge-paper.pdf) · [TeX](noise-gauge-paper.tex) · [verification](noise-gauge-VERIFICATION.md). No exact leading coefficient or limit is claimed.

## Sharp integrity order of mixed bounded-order Cartesian products

[The product theorem](mixed-products-README.md) establishes Θ(N√(ln n/n)) for arbitrary connected factors of orders 2–Q, not necessarily identical or regular. New heat likelihood moment and Gaussian profile estimates also hold with a degree/entropy parameter outside bounded-order families. [PDF](mixed-products-paper.pdf) · [TeX](mixed-products-paper.tex) · [verification](mixed-products-VERIFICATION.md). No matching-order claim for unbounded factors or exact leading limit.

## Size-independent upper bound for arbitrary Cartesian products

[The universal upper companion](universal-upper-README.md) removes all factor-order and connectedness restrictions from the upper estimate O(N√(ln n/n)) for n nontrivial factors, through near-balanced binary quotients and restricted good-center shell peeling. [PDF](universal-upper-paper.pdf) · [TeX](universal-upper-paper.tex) · [verification](universal-upper-VERIFICATION.md). No matching lower bound for unbounded factors or sharp leading coefficient.


## Anisotropic complete-factor entropy lower bound

[New theorem](anisotropic-README.md): for arbitrary complete factors, a lower bound of order N max{1/√n, √(ln n/(n+ln N))} gives matching Θ(N√(ln n/n)) when the geometric mean of alphabet sizes is bounded, even if the maximum size is unbounded. [PDF](anisotropic-paper.pdf) · [TeX](anisotropic-paper.tex) · [verification](anisotropic-VERIFICATION.md). No general matching lower for unbounded geometric mean.



## First-exit transport obstruction to rectangular fragmentation

[New theorem](Rectangular-First-Exit-Transport/README.md): for separated product rectangles of masses αᵢ under arbitrary finite product weights, Σαᵢ(2−αᵢ)≤1. Thus a single exact inscribed rectangle per component of vanishing maximal mass covers at most half asymptotically. Classical parity example credited; no approximate rectangle or general integrity lower claim. [PDF](Rectangular-First-Exit-Transport/paper.pdf) · [TeX](Rectangular-First-Exit-Transport/paper.tex) · [verification](Rectangular-First-Exit-Transport/VERIFICATION.md).


The rectangle companion also includes [local Lean-checked components](Rectangular-First-Exit-Transport/Lean-Local-Capacity/README.md), not an end-to-end formal proof.
