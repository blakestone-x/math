# Five exceptional cubic fibers are empty

In a planar set with at least 17 points and at most eight distances, there is no symmetric four-point gap ratio among the following roots:
 
| Polynomial | Side |
|---|---|
| \(t^3+2t^2-t-1\) | \(0<t<1\) |
| \(t^3+4t^2+3t-1\) | \(0<t<1\) |
| \(t^3+t^2-2t-3\) | \(t>1\) |
| \(t^3+t^2-2t-1\) | \(t>1\) |
| \(t^3+2t^2-2\) | \(0<t<1\) |

The first four are the cubic exceptions in the [low-color radius theorem](symmetric-moving-colors.md). The fifth is the only additional nonfinite-palette cubic candidate in the [stationary projection](symmetric-cubic-radius-projections.md). Thus every remaining cubic ratio must have a full-rank palette outside the low-color exceptions. This is not a classification of its full-rank case. A fifth point on any line already makes the symmetric ratio at most quadratic, by the [five-collinear squared-spectrum theorem](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md). Otherwise at least 13 points are off the anchor line.

For each displayed primitive irreducible cubic \(f\), choose a certified root of \(f\) modulo the Mersenne prime \(p=2^{127}-1\). Irreducibility follows from the rational-root theorem and the verifier checks the modular root and the Lucas–Lehmer test for the prime. Transfer the [affine minor argument](symmetric-four-finite-algebraic.md) to the real field \(\mathbb Q(\tau)\), \(f(\tau)=0\). For each relevant raw minor \(P\), \(\deg P\le7\) and \(\|P\|_1\le C=35\,389\,440\). If \(P(\tau)\ne0\), the integer resultant is nonzero and has
\[
 |\operatorname{Res}(f,P)|\le \|f\|_1^7 C^3 < p
\]
by the row-norm bound on the Sylvester determinant. Therefore \(f\) and \(P\) share no root modulo \(p\), and the chosen root of \(f\) preserves \(P\ne0\). If \(P(\tau)=0\), divisibility by the monic integer polynomial \(f\) preserves its vanishing. This protects all affine rank, equality, and stationary-coordinate tests at once.

The modular affine search ignores the signs and numerical order of specialized colors and preserves separate sign/reflection labels even if coordinates collide. At each critical flat it permits every moving profile its full weight and tests the stationary subset only for the number of available extra colors. The integral square-root lifting from the earlier finite-field proof works over \(\mathbb Z[\tau,1/(2\Delta)]\) here: a square-root coordinate is integral and can be evaluated in the quadratic extension of \(\mathbb F_p\). Thus any actual completion of these anchors would survive the modular overcount. The verifier finds none.

| Polynomial | Order-specific flats visited | Critical rank 3 | Critical rank 4 | Survivors |
|---|---:|---:|---:|---:|
| \(t^3+2t^2-t-1\) | 1,216,523 | 300 | 9,487 | 0 |
| \(t^3+4t^2+3t-1\) | 1,125,239 | 260 | 7,185 | 0 |
| \(t^3+t^2-2t-3\) | 1,208,881 | 340 | 6,666 | 0 |
| \(t^3+t^2-2t-1\) | 1,179,770 | 340 | 9,384 | 0 |
| \(t^3+2t^2-2\) | 1,141,144 | 268 | 5,179 | 0 |

**Replay:** `node verify_symmetric_five_cubic_fibers.js` with Node.js 18 or newer, no dependencies. This checks the five exact integer/finite-field fibers; it does not resolve the other cubic candidates.
