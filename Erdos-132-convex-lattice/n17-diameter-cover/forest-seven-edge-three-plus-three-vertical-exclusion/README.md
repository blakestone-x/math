# The z-only finite-core tranche of the N17 (3,3) support

## Scope and result

This excludes the 96 **vertical first-factor charts** among the 1,654 finite-core charts in the [(3,3) seven-edge support reduction](../forest-seven-edge-three-plus-three-finite/README.md). “Vertical” means that the irreducible first collision factor depends on \(z\) alone, not on \(w\), in the exact coefficient-ordered marked-word enumeration of that packet. This is independent of the already excluded \(\Phi_{10}(wz)\) periodic chart. It neither excludes all 1,654 charts nor claims an exclusion for horizontal-only factors of the same enumeration.

The ambient hypotheses are the usual N17 diameter-forest residual: subcubic diameter forest, at most ten unit diameter edges in the 17-point set, at most eight ambient distances. Choose seven connected diameter edges with six direction gaps \(\alpha,\beta\), each of multiplicity three, in the selected staircase. Set \(z=e^{i\alpha},w=e^{i\beta}\). The strict aperture is
\[
0<\alpha,\beta,\qquad \alpha+\beta<\pi/3,\qquad \alpha\ne\beta.
\]
Each individual angle is then below \(\pi/3\). Selected anchors are eight strict hull vertices; any extra unit between them would close a forest cycle.

## Exact vertical specialization

Use the same 75 canonical marked words and same nine coefficient-sorted initial cleared squared polynomials as in the (3,3) reduction. Each squared Laurent form has been multiplied by the common monomial \(z^3w^3\); the unit label after clearing is that monomial. Factor the initial differences exactly; retain only first factors independent of \(w\). The same lexicographic division verifies the remainder identities, discards the trivial, forced zero and forced unit cases, and identifies 96 rows with at least nine remaining formal labels. The multiplicities of the six vertical polynomials over these 96 rows are:
 
| Polynomial \(P(z)\) | Rows |
|---|---:|
| \(z^2+z+1\) | 27 |
| \(z^4+1\) | 2 |
| \(\Phi_{10}(z)\) | 47 |
| \(z^4-z^3+z^2/2-z+1\) | 12 |
| \(z^6-z^4+z^3-z^2+1\) | 2 |
| \(\Phi_{14}(z)\) | 6 |

For the angle and fixed-z tests the checker uses no floating root approximations. A monic irreducible \(P\) with nonreal unit root must be palindromic of even degree (complex conjugation gives the reciprocal root; an odd palindromic or an antipalindromic polynomial has a real endpoint root). Its trace polynomial \(H(x)\) is obtained from \(z^{-\deg(P)/2}P(z)=H(z+z^{-1})\) by the elementary Chebyshev recurrence \(C_0=2,C_1=x,C_{j+1}=xC_j-C_{j-1}\). We require a real root in the exact rational enclosure \([1,2]\) of \(2\cos\alpha\). This conservative filter removes exactly the 27 \(\Phi_3\) rows.

For each remaining \(P\), specialize over \(K=\mathbb Q[z]/(P)\). The implementation allocates a fresh generator per \(P\), explicitly verifies the normalized coefficient modulus against \(P\), and verifies its unit generator represents the formal \(z\). No reuse of an unrelated symbolic generator or of a scaled primitive element is allowed. From the at least nine distinct specialized cleared squared polynomials in \(K[w]\), select nine distinct forms. If the anchor distances take at most eight values at some actual phase, one of their pair differences vanishes at \(w\); thus at least one irreducible factor of these differences vanishes. Verify the factorization identities in \(K[w]\) before the subsequent remainder tests.

The 69 fixed-z rows yield 2,099 irreducible \(w\)-factor rows. The checker applies the following exact necessary conditions to each monic irreducible factor \(D\):

* \(w=0,\pm1,z,z^{-1}\) cannot occur. The first three contradict the nonzero strict angle, \(z\) makes the gaps equal, and \(z^{-1}\) contradicts their small positive sum.
* If \(D\) divides \(z^3w^3+1\) then \(3(\alpha+\beta)=\pi\) in the actual arc, also excluded.
* The minimal polynomial of a physical unit root must equal its conjugate reciprocal, using \(z\mapsto z^{-1}\) in \(K\).
* The exact remainder palette mod \(D\) cannot contain zero, cannot make a formally nonunit pair identically unit, and cannot have more than eight distinct labels. Irreducibility makes equality of algebraic values at an actual root equivalent to equality in this quotient.

These tests leave six distinct phase ideals, as printed in the receipt. The 2,099 rows split as 309 endpoint/equal, 106 total-aperture endpoint, 485 zero/extra unit, 1,193 too many widths, and six retained (no row is rejected solely by conjugate reciprocity).

## Five angle exclusions and the only remaining support

Only \(P=\Phi_{10}\) or \(\Phi_{14}\) occurs among the six late rows. In \(0<\alpha<\pi/3\) their only positive allowed primitive root angles are \(\pi/5\) and \(\pi/7\), respectively. The coefficient lists in the checker give:
 
| Marked word; \(\beta\)-positions | \(P\) | \(D(w)\) | Result |
|---|---|---|---|
| \(\mathrm{LLRLRL};(0,1,2)\) | \(\Phi_{14}\) | \(w+z^2\) | impossible |
| \(\mathrm{LLRLRL};(0,1,5)\) | \(\Phi_{14}\) | \(w^2-z\) | \(\beta=\pi/14\) |
| \(\mathrm{LRLLRL};(0,2,5)\) | \(\Phi_{10}\) | \(w^2+z^4\) | impossible |
| \(\mathrm{LRLRLR};(0,1,3)\) | \(\Phi_{10}\) | \(w^2-zw+z^2\) | impossible |
| \(\mathrm{LRLRRL};(0,3,4)\) | \(\Phi_{10}\) | \(w^2-z^3w-z\) | impossible |
| \(\mathrm{LRRLLR};(0,1,4)\) | \(\Phi_{10}\) | \(w+z^3\) | impossible |

In the two impossible linear rows the argument of \(-z^2\) or \(-z^3\) is \(9\pi/7\) or \(8\pi/5\), not in the required small positive angle range. If \(w^2+z^4=0\) with \(\alpha=\pi/5\), then \(w^2=-z^4\) has argument \(9\pi/5\) but \(2\beta\) is strictly between 0 and \(4\pi/15\). If \(w^2-zw+z^2=0\), then \(w/z\) is a primitive sixth root, impossible since \(|\beta-\alpha|<\pi/3\). In the row \(w^2=z^3w+z\), the two unit vectors on the right have argument difference \(2\alpha+\beta<2(\alpha+\beta)<2\pi/3\), so their sum has modulus \(2\cos(\alpha+\beta/2)>1\). Finally \(w^2=z\) in the remaining \(\Phi_{14}\) row gives \(\beta=\pi/14\) in the required angle range.

## Exact hidden-label completion at conductor 28

In the last row put \(\xi=e^{i\pi/14}\), so \(z=\xi^2,w=\xi\). Work directly with polynomial remainders modulo the integral cyclotomic polynomial
\[
\Phi_{28}(t)=t^{12}-t^{10}+t^8-t^6+t^4-t^2+1
\]
in \(\mathbb Q[t]\). No number-field constructor is needed for this completion. The checker constructs the eight anchor coordinates \((P+\overline P,P-\overline P)\), whose metric is four times squared distance \(x^2-y^2\), and obtains exactly seven distinct observed values including the unit. Hence an ambient support has at most one extra unknown label.

Since the selected seven unit edges form a strict hull tree and \(m\le10\), at least six of the nine outside points have no unit distance to the core. Such a point has either three known nonunit radii or three equal hidden radii among the five anchors with indices \(0,1,3,5,7\) (the \(A\)-list concatenated with the \(B\)-list). Three chosen centers are noncollinear. A known tuple determines a point by subtracting the first radius equation from the other two, while the equal-radius case gives a circumcenter. There are ten triples and \(6^3+1=217\) proposed recipes per triple.

Reduce at \((p,\xi_0)=(113,2)\), where the root, integer coefficients, pairwise distinct observed and zero residues, and all ten recipe determinants are verified. Every polynomial coordinate and distance is represented in the exact coefficient quotient; the only additional denominator in solving a recipe is its linear determinant, inverted only after its residue is checked nonzero. A true exterior point reduces to the same solution in the assigned recipe, and has at most one residue among its eight anchor distances outside the known nonunit palette. An unknown length may reduce to an observed value, zero, or 1; no restriction is imposed on that residue.

Crucially, for a known-radius recipe the checker first verifies the **unsubtracted first radius equation** before recognizing a base anchor residue. Two subtracted equations alone would allow a spurious common offset. The retained equal-radius recipe does not specify an absolute radius, so the two differences are sufficient for it. The base cases after the first-radius check are symbolically lifted and checked identically equal to their anchors. The final exact split is:

- 2,119 fail the unsubtracted first radius;
- 16 are exact anchor identities;
- 34 yield more than one unknown residue;
- one retained recipe, whose explicit exact lift has unit distances to anchors 0 and 7.

There are therefore no allowed unit-free outside points, contradicting the required six. This excludes the last phase and all 96 vertical finite-core rows.

## Replay

Run `python verify.py` with Python 3.12 and SymPy 1.14. It recomputes the vertical census, fixed-z phase filters and the six retained coefficient rows, then checks the conductor-28 completion. No numerical geometry, rounded root phases, or implicit first-radius matching is used.
