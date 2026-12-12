# Symmetric four-point anchor lines: a finite algebraic candidate reduction

**Theorem (computer-assisted).** Let \(S\subset\mathbb R^2\) have at least 17 points and at most eight distinct positive distances, and contain four collinear points with consecutive gaps proportional to \(1:t:1\), \(t>0\). Then \(t\) is algebraic of degree at most 48. In fact, it is a zero of a nonzero integer polynomial of degree at most 48 and coefficient \(\ell_1\)-norm at most \(10^{17}C^8\), where
\[
C=5!\,8^4\cdot72=35\,389\,440.
\]
Thus there are only finitely many real gap ratios to consider. This is a finite candidate reduction, not a classification of the admissible ratios.

The [five-collinear result](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) handles a fifth point on the anchor line: at this size the five anchors must be equally spaced and the only symmetric four-anchor ratios there are 1 and 2. Assume below that exactly four points are on the line, so at least 13 are off it. The ratio 1 is already algebraic and can be put aside.

## 1. Palette equations, rank, and coefficient bounds

Normalize the anchors to \(0,1,1+t,2+t\). Pad to an increasing eight-color palette of squared lengths if necessary. The fixed colors are \(1,t^2,(1+t)^2,(2+t)^2\), with relative orders differing only by whether \(t<1\) or \(t>1\). Once their order and positions are chosen, four palette coordinates are unknown. The [real-tail certificate](symmetric-four-real-tails.md) derives the six possible radius-order representatives for points on or to the right of the perpendicular bisector; reflection recovers the other half. For a representative tuple,
\[
 r_0+r_3-r_1-r_2=2(1+t),\qquad
 t(r_0-r_3)=(t+2)(r_1-r_2),\qquad
 x=(r_0-r_1+1)/2,\quad h=r_0-x^2.
\]
Its two linear rows have variable coefficients of degree at most 1 and coefficient \(\ell_1\)-norm at most 8. Their constant entries have degree at most 3 and norm at most 72. For example the second row has multipliers \(t,-(t+2),t+2,-t\), whose norms sum to 8, and each known square has norm at most 9. The first row's norm bound on its constant entry follows from \(4\cdot 9+4=40\).

Adjoin, if needed, a row for a palette entry or for the difference of two entries. The same coefficient bounds hold. Every minor of any such coefficient matrix or augmented matrix has degree at most 7 and norm at most \(C\): there are at most four variable columns and one constant column, and determinant expansion is bounded termwise in the polynomial \(\ell_1\) norm. Adjoined variable-only rows for \(r_0\) and \(r_0-r_1\) also obey these bounds. These latter rank tests detect whether \(r_0\) and \(x\) are fixed on an affine palette flat.

## 2. Rank preservation in one finite field

The verifier takes \(t_0=2^{26}>C\) and uses a prime \(p>Ct_0^7\), with \(p\equiv3\pmod4\). Its source checks the chosen prime by a Pocklington certificate with the Mersenne prime \(2^{127}-1\) as the known factor. For any nonzero polynomial of degree at most 7 and norm at most \(C\), the leading term at \(t_0\) dominates the sum of the others, and the absolute value is at most \(Ct_0^7<p\). Thus evaluation \(t\mapsto t_0\pmod p\) preserves the zero/nonzero status of all the minors above, not just the minors observed in some numerical sample.

In particular, for any chosen tuple system, rank and affine consistency are preserved between \(\mathbb Q(t)\) and this finite field. Whether an affine flat forces two palette entries to coincide or one to be zero is also preserved: test the row of that difference or entry against the augmented-row span. Whether \(x\) and \(r_0\) are stationary, meaning fixed along the palette flat, is preserved by the variable-only row tests. No ordering or sign comparison is assumed to survive specialization.

## 3. Why any other ratio would survive the finite-field scan

Suppose an actual admissible ratio avoids the zeros of all nonzero integer polynomials of degree at most 48 and norm at most \(10^{17}C^8\). For a transcendental ratio this is automatic. Use the actual palette order to choose its placed known values and the tuples of the selected 13 off-line vertices. By the minor bounds their affine profile system has exactly the same rank, consistency, and stationary tests over \(\mathbb Q(t)\) as at the actual ratio. It cannot force a palette entry to be zero or two entries equal on the formal flat, since its actual palette is positive and distinct.

Take a Cramer pivot determinant \(\Delta\ne0\), with degree at most 4 and norm at most \(C\). A stationary palette color is \(N/\Delta\) with numerator of degree at most 6 and norm at most \(9C\), allowing the fixed anchor colors as well. A stationary horizontal coordinate, including a reflected one, can be written \(X/(2\Delta)\) with degree at most 6 and norm at most \(25C\). Before reflection its numerator bound is \(19C\), and reflection adds at most \(6C\). The squared height has the form \(H/(4\Delta^2)\) with degree at most 12 and norm at most \(1000C^2\). The last bound follows already from \(4\Delta N-X^2\) for the unreflected representative.

With \(D_0=4\Delta^2\), a distance square between stationary vertices is of the form \((A\pm\sqrt B)/D_0\), where
\[
\deg A\le12,\quad \|A\|_1\le4500C^2,\qquad
\deg B\le24,\quad \|B\|_1\le4\cdot10^6 C^4.
\]
Indeed \(A\) is the squared difference of the horizontal numerators plus the two height numerators, and \(B\) is four times the product of the height numerators. A constant palette square multiplied by \(D_0\) has degree at most 12 and norm at most \(36C^2\).

To lift the sign choices, choose the formal square roots of the stationary squared heights in a common algebraic extension of \(\mathbb Q(t)\), oriented to have the given positive residues at the actual ratio. At an algebraic ratio use lying-over for the extension obtained by adjoining these square roots to \(\mathbb Q[t]\) localized at the minimal polynomial: \(\Delta\ne0\) there, so the heights belong to the local ring and the square roots are integral. Their selected residues are positive after choosing signs, since the actual heights are positive. At a transcendental ratio use the induced isomorphism of rational-function fields.

For two stationary edges write \(U=A-A'\) and let \(\delta\) be the resulting signed difference of their two scaled squares in the formal field. Then \(\delta\) is a root of
\[
F(X)=\big((X-U)^2-B-B'\big)^2-4BB'.
\]
For a stationary edge and a constant palette square use \(U=A-E\) and \(F(X)=(X-U)^2-B\). In either case each coefficient in \(X\) is an integer polynomial in \(t\) of degree at most 48 and norm at most \(10^{17}C^8\). For example, in the two-edge case \(\|U\|_1\le9000C^2\); the bivariate \(\ell_1\) norm of \((X-U)^2-B-B'\) is at most \(1.08\cdot10^8 C^4\), and squaring and adding the product term stays below the stated bound. Strip the maximal power \(X^m\) from \(F\). If \(\delta\) were nonzero in the formal field, it would be a root of the stripped polynomial. At a realized equality its residue is 0, so the nonzero constant coefficient of that stripped polynomial would vanish at the actual ratio, contrary to our choice of ratio. Hence every realized equality holds identically for the lifted signed coordinates. This argument does not assume that the unstripped resultant has a nonzero constant term.

Now specialize the formal stationary heights and their chosen square roots to the certified finite field. The heights belong to \(R=\mathbb Z[t,1/(2\Delta)]\); root adjunction is integral over \(R\). Lying-over for the homomorphism \(R\to\mathbb F_p\), \(t\mapsto t_0\), puts all their images into an extension of \(\mathbb F_p\). Every image of a square-root coordinate lies in the same field \(\mathbb F_{p^2}\) inside an algebraic closure, since it satisfies a quadratic with radicand in \(\mathbb F_p\). All equalities among stationary edges and constant colors are retained. Consequently the number of distinct stationary pair squares not already in the constant palette cannot increase; at the real configuration it was at most the number of nonconstant entries. This argument requires neither a positive/nonzero height nor a nonzero pair distance after specialization.

## 4. Exhaustive specialized search

The verifier treats the two orders of the known colors and all 70 placements in each order. It uses the six real radius-order patterns only to generate labels that the actual configuration could have; it does **not** impose any ordered-field or positivity restriction on their specialized values. It enumerates affine intersections over \(\mathbb F_p\) using the same active-profile rank argument as the [real-tail proof](symmetric-four-real-tails.md). It discards only inconsistent systems and systems forcing coincident or zero palette entries as affine functions, which the protected minors justify. A rank branch is pruned only when even the total possible labeled profile weight is below 13.

At each critical flat grant each moving profile its full potential weight. Generate both vertical sign slots and, where applicable, both horizontal reflection slots of every stationary profile. Retain slots even if the specialized height is zero or the coordinates of different slots coincide. Treat squared lengths as elements of \(\mathbb F_{p^2}\); zero is allowed as an additional-color value. Search all sufficiently large stationary subsets and discard one only if its pair squares require too many colors outside the stationary palette. The previous section maps a hypothetical real configuration outside the finite root set into one that would survive this overcount. The independently replayable enumeration rejects every critical flat, contradiction.


| Actual pattern | Visited flats | Tuple appearances | Rank-3 critical flats | Rank-4 critical flats | Survivors |
|---|---:|---:|---:|---:|---:|
| \(t>1\) | 1,160,162 | 14,714 | 268 | 5,798 | 0 |
| \(t<1\) | 1,172,190 | 14,882 | 236 | 4,538 | 0 |

**Replay:** [verify_symmetric_four_finite_algebraic.js](verify_symmetric_four_finite_algebraic.js) uses Node.js 18 or newer and exact BigInt arithmetic without dependencies. It enumerates all 140 order placements. The resulting finite list is specified by bounds rather than explicitly enumerated; most of its roots need not be geometrically admissible.
