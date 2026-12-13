# Independent internal audit: six-space carrier, batch 2366

**PASS, 2026-12-13.** This is a nonauthor audit of the integrated theorem and application. I previously audited the upstream singleton-lifting input (2362). The six-space proof does not require that input. The application uses it for the rank lower bounds. I make no claim of formal verification, priority, external review or a full dimension-eight exclusion.

## Exact inputs

I recomputed these SHA-256 hashes on the exact UTF-8 contents. The aggregate concatenates them in sorted bare-filename order.

~~~
325b6cb6042fe1cdb138398cc8403dce19e5fc3239291ebfd42e88c099abfa48  aggregate
d9a679921d40787e6cd4dbd2140dca2e41969611603efca2b2ba13bc34bf5714  application.md
cf0c35a78f7027f2a668fec281a3c5cfcd7ecdb32c01df5c9accf0717a64b802  replay.txt
f6dddf1e65a91a711ce8a5d9bb845582bafa7460727a9bc7e44bac2713590e44  theorem.md
28d68be5a6dd8b1cb84e32a63bda105c6de830ffe328a91f55ca260bd28508ea  verify.py
~~~

The author's replay matched byte-for-byte. I reread the [2362 rank corollary](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/application.md) at the exact revision, SHA-256 `350d3b997c599255e7b61cd090b071e8d0c0ee4454bfaecd772b942c87e6cd63`. It applies separately to **every** other column in this same fixed six-space. The 2345 citation in the six-space proof is contextual; the incidence assertions are checked directly here.

## Independent reconstruction

1. Rank sum greater than six forces a nonzero pairing between the complexified real coefficients of P and B. A second summand at that frequency gives a 32-edge, isolated for 33 also. Restricting the high expansion to this edge preserves both perpendicularities since no other incident high vertex is possible. Each endpoint is isotropic, and their bilinear pairing vanishes by uniqueness of the sum above the doubled h radius. They cannot be proportional: factoring a nonzero two-term Laurent polynomial would annihilate all P interactions. Their isotropic plane has zero intersection with its conjugate by positive Hermitian norm. This leaves precisely one free real two-plane.

2. In the resulting complex coordinates the edge uses the conjugate lift of a low field. The two surviving tied equations are at differences q+ minus (u+v) and q− minus (u−v), not at the opposite signs. The two off-diagonal products vanish individually. The dual columns of the same high matrix, with the second negated, therefore give the common factor for both low fields. Neither lower projection vanishes by rank. The square identity follows by subtracting the square of the prescribed real part from the product of the two free squared moduli.

3. If f varies, its two nonconstant harmonics have order two on each specified line. Factoring the difference of squares for a shift by π in the finite Laurent domain forces one parity of integer orders in J even if its original line exponents were fractional. For nonzero V the extreme orders are ±2, and reality ties the signs of their roots to give J = constant ± Vf. The constant squared is one; comparing first powers gives U² = 4V². Thus M = ±iL on an open set, impossible by the analytic product identity on distinct shells. With V zero, U positive forces only orders ±1; the doubled and constant coefficients imply U times the common maximum of f is one. This extends globally. The third-coordinate ±10 modes of the higher modulus cannot be canceled, forcing both moduli constant, hence monomials. Their relative phase cannot stay real. This proves constancy without excluding any zero of an individual scalar.

4. After normalization and unitary diagonalization neither free coordinate can vanish identically: the corresponding carrier would be a monomial, and the mixed product would have one strict sign in its first or third frequency coordinate while being purely imaginary. The free moduli are invariant in the v direction, so a top-minus-bottom product forces single heights. They agree by the mixed real part. A nonzero real part yields the two allowed low difference representations. In the zero case the positive third-coordinate block forces the L modes to be a real field up to constant phase. Its nonzero doubled coefficient requires a difference of z modes with midpoint ±v. These arguments give common height ±8. The fixed conjugations on all fields then give the stated four-space. D0 is a unit circle; the projection of P0 on its plane vanishes by the negative scalar shift. A unit plane-valued field has monomial complex coordinate, so the two fixed planes exhaust the four-space.

5. In **complex-coordinate**, not complexified-real, notation the combined low coefficient span is all of complex three-space: the first two coordinates of the four-space yield independent vectors (a,b) and (ia,−ib), and the last coordinate is free. Against a low mode v+d the three other possible high modes are q−2d, 2(v+d)−q and 2v−q. The first two are excluded by the chord tests; the last requires q·v=8. Thus every high coordinate rotates down to a transverse 2459 mode. Each projection onto a low circle plane has scalar perpendicular to its own circle frequency and to v. A nonzero such scalar creates a forbidden chord centered at v+l or v+k. In the remaining real plane a doubled h mode requires two transverse 2459 modes with half-difference of squared length 1 or 2026. The primitive integral normal to this plane has squared norm two. The required half cross-product squares are 1229 and 438629, respectively, neither square. Direct enumeration of transverse differences independently excludes both. Hence h vanishes before using any fourth field. The remaining plane gives a unit circle.

6. For the extra field, realification requires both shifts of the m shell. Overlap at difference 2w would require the original squared half-difference to be 2467 (too large) or 2459 (midpoint square negative or seven). Thus all coefficients are perpendicular to the fixed B0 plane. The linked first coordinates force zero height and squared shell m−8. In the last coordinate the nonzero-height part is real-orthogonal to both projected circles. Their phases are independently attainable since l and k are not parallel. If all projected pairs were dependent, the two nonzero projected spans would be a common line, contrary to their joint surjectivity. Analyticity now kills the nonzero-height part everywhere. The two circle-plane shifts are m−32 and m−33, not m−24 and m−25. A positive constant cannot be a sum of scalar squares on the indicated distinct positive shells: compare the largest occupied double frequency.

## Application signs

* Singleton 2466: the lower columns on 32, 33, 441 have no singleton-plane component. The high column loses a square on shell 1. The residual 441 column is already unit and perpendicular to the residual high column. The incompatible scalar shifts are 409 and 408.
* Singleton 441: the 2467 and 2466 columns lose squares at 2026 and 2025. The two removed components have inner product hc, so the **residual** inner product starts at −hc, not zero. The triple proof needs neither Y nor this cross equation. Once it forces h=0, the fourth field is perpendicular and the shifted squares have shells 2434, 2433, 2025. No conclusion for singleton 32, 33, 2467 or zero singletons is inferred from this packet.

## Independent checks

The supplementary checker generates signed spheres by unordered absolute triples. It builds every cross-difference bin directly, checks the two-term and forced one-term equations, and scans high pairings, low representations and both fourth supports over every signed direction. It checks 12,096 high pairing triples and 142,560 fourth shifts. Exact Gaussian-integer Laurent convolutions for the example with a=3/5 and b=4/5 test 432 real Gram identities over all signed variants, with independent complex columns at the two surviving frequencies. These are diagnostics, not a substitute for the analytic proof.

~~~bash
set -eo pipefail
python3 -IB referee-check.py | cmp - referee-replay.txt
~~~

Signed internally by the independent permutation-dynamics lane.
