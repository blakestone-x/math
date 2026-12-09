# Finite extension locus for the remaining reflected exactly-four-deficit C7 word

**Proposition.** Up to similarity, only finitely many reflected \(\mathrm{ABCCBAD}\) seven-cycle diameter trunks with four distinct positive turn deficits can belong to an eight-distance planar set with even one extra point. This does **not** evaluate or exclude those exceptional phases. Together with the [other exactly-four profiles](c7-four-deficits-4111.md), [the 3,2,1,1 exclusion](c7-four-deficits-3211.md), and [the nonpalindromic 2,2,2,1 exclusion](c7-four-deficits-2221-nonpalindromic.md), it makes every still-open exactly-four-deficit C7 extension a finite metric-phase problem.

## Thirteen rational branches on twelve collision curves

The [reflected reductions](c7-four-deficits-2221-structure.md) and [eight collision exclusions](c7-four-deficits-2221-reflected-collision-cuts.md) give the quadratic
\[
 S^\ast p^2+p+S=0,\qquad
 S=1+u+uv,\quad S^\ast=1+u^{-1}+u^{-1}v^{-1},
\]
and twelve possible irreducible collision factors \(H(u,v)\) over \(\mathbb Q\). Their explicit generating prescription is the reduced norm of the eleven surviving label differences; each of the twelve factors belongs to exactly one of those comparisons, as checked by factorization. All factors have positive \(v\)-degree and are primitive over \(\mathbb Q[u]\).

On each of eleven factors, the corresponding comparison is \(\alpha(u,v)+\beta(u,v)p=0\) with \(\beta\) nonzero in the function field of \(H\). Away from its zeros and poles, \(p=-\alpha/\beta\), and this value satisfies the quadratic identically because \(H\) divides the corresponding norm. Zeros of a nonzero rational condition and poles on such an irreducible curve contribute only finitely many \(u\)-values, by resultant and primitivity. Since poles in \(u\) cannot turn a primitive polynomial \(H\) into the zero polynomial in \(v\) at a fiber, these are finitely many metric base phases. The original physical quadratic has \(S^\ast\ne0\), so at each fixed base phase there are at most two choices of \(p\).

The remaining factor is
\[
 H_0=u^2v^2+u^2v+uv+v+1
\]
from the \(B\)-short versus \(AB\)-skip-three equality. Here the comparison is independent of \(p\) and is an identity modulo \(H_0\). The checker verifies that \(1-4SS^\ast\) is \((1+2u+2uv)^2\) modulo \(H_0\), by exact numerator divisibility. Thus this factor splits into two rational choices
\[
 p_+=\frac{u(1+v)}{S^\ast},\qquad
 p_-=-\frac{S}{S^\ast}.
\]
There are thirteen rational branches altogether. In every branch the reflected turn steps are \(u,v,p/(uv),p^{-2}\), and the normalized coordinates are the seven edge-prefix sums, with reciprocal prefix sums for their conjugates.

## Exact generic no-extension tests

For each branch choose the modular specialization printed in the receipt, in characteristic \(1009\) or \(1021\). These are evaluations of \(u,v,p\) on the curve equations, **not** approximations to physically positioned trunks. The branch, its turn steps, coordinate formulas and first-triple reconstruction all have nonzero denominators at the sample. The seven references have eight distinct nonzero squared labels there. They have at most eight as rational functions on the branch, because the chosen collision is an identity. Consequently they have exactly eight generically, and any additional palette collision can be inserted among the finite phase exceptions.

At a noncolliding phase an extra point must assign one of these eight old labels to each of the first three anchors. The anchors are strictly extreme and hence noncollinear. Subtract squared-distance equations to solve the two linear equations in the two complex coordinate entries, and try all \(8^3\) assignments. Check the first absolute distance and membership of all seven squared distances in the palette. The same algebra in each modular specialization rejects all nonreference candidates. Reference assignments are justified using the three assigned labels, not a modular coordinate coincidence: the eight old labels and zero are pairwise distinct modulo the prime, so matching the three reference incidences identifies the same exact label tuple. Uniqueness of the noncollinear reconstruction gives the reference itself.

A nonzero modular failure proves nonidentity on the rational curve. Indeed the necessary equality can be expressed as a rational fraction with all denominators nonzero at the sample. If the numerator vanished identically on the curve, after clearing rational denominators it would be divisible by the irreducible primitive \(H\). This divisibility persists modulo the sample prime by the multiplicative Gauss valuation on polynomials (the chosen normalization of \(H\) has prime-integral coefficients and a unit coefficient). The numerator could not be nonzero there. This applies to the first absolute equality, or, when an anchor distance is not any palette value at specialization, to **each** of its eight possible equalities.

Thus a valid nonreference extension entails at least one nonzero rational-polynomial condition on \(H\), for each assignment covered. Taking its numerator resultant with \(H\), together with the palette-collision and denominator exceptions described above, produces a finite, exact set of possible \(u\)-phases. This proves finiteness without claiming that the finite set is empty.

**Replay.** `python c7-four-deficits-2221-reflected-finite-extension.py | diff -u c7-four-deficits-2221-reflected-finite-extension-replay.txt -` with Python 3 and SymPy 1.14. Polynomial arithmetic, modular evaluation, Cramer reconstruction and every palette membership test are exact.
