# Inputs and audit notes

13 December 2026 · Author's checklist

## Dependencies and scope

The [checkpoint 14 base](https://github.com/blakestone-x/math/commit/e86a39f041b79a90441d3a1eef41d95135b16c0c) supplies the earlier project sources.

| Input | Role |
|---|---|
| [First comparison](../../../../../proof.pdf), pp. 2–6 | Exact rounded score and the explicit strip for $n\ge1024$, including $n<K^2$ at ties. |
| [Arithmetic proof](../../../../proof.pdf), Prop. 3 and [census](../../../../search.txt) | Only the two small ties through $2^{32768}$. Used for the height exclusions beyond the census. |
| [Effective proof](../../../proof.pdf), pp. 2–5 and [checks](../../../check.py) | Rounding bounds for $k>2^{32}$, 88 shifts, cubic normalization and the exclusion of a degree-four union. The new proof does not invoke the old exponent 356. |
| [Window proof](../../proof.pdf), p. 4 and [checks](../../check.py) | Smoothness and the rational lines of all 88 surfaces. The earlier proof gives the geometric justification for the slope elimination, reproduced algebraically here. |
| Stacks Project, [Tag 0B5D](https://stacks.math.columbia.edu/tag/0B5D), [Section 53.22](https://stacks.math.columbia.edu/tag/0E39), [Tag 0E3D](https://stacks.math.columbia.edu/tag/0E3D) | Vanishing and interpolation on proper integral curves over a field, including singular points. The existence of the rational tie gives constant field $\mathbb Q$. |
| [Absolute count](../proof.pdf), p. 6 | Context only. Neither the quantitative Subspace Theorem nor its number of height intervals enters the new height proof. |

There is no asymptotic threshold hidden in the height argument. One may assume $K>2^{1500}H^{30}$ in either case, which already implies $k>2^{32}$ and $n\ge K+4$. The finite search enters only when translating the theorem to exclusions. The qualitative first reduction to finitely many quadrics gives no usable upper bound on their heights. If an upper bound $H_0$ for one cover were available, the corresponding order cutoff would be $\max(1024,2^{3000}H_0^{106})$.

## Adversarial checks

1. **Field of definition.** The relevant union $C$ is integral over $\mathbb Q$. It can have multiple geometric components. The four conjugate points are smooth and simple, so each belongs to exactly one component. Galois transitivity on those components proves irreducibility over the ground field. A proper integral curve with a rational point has no larger constant field. In the residual-line case the tie is off the line because $K+J=2b_0$ would be bounded.
2. **Degree and multiplicity.** At infinity the four points are transverse. The [prior resultant argument](../../../proof.pdf) excludes a residual conic or pair of lines, including the double residual direction and the infinite-slope case. The complete intersection has no embedded points. The possible residual degree one is a single reduced rational line. Its self-intersection is $-1$, so its intersection with the rest has length three. This gives genus two on the quintic even without transverse intersection with the line.
3. **A singular point is one condition.** The length-one subscheme at the tie need not be Cartier. The interpolation theorem applies directly to its ideal. The entire scheme has degree 29 or 37. Interpolating only at the four directions would fail to control nonvanishing at the tie.
4. **Integral columns.** Elimination of $Y$ from $f$ is used only to prove a rank statement. The actual 337-row matrix keeps the local multiples of $f$ and $g$ in the integral basis. Eliminating them numerically first would introduce untracked denominators. In selecting the 31 columns to omit, the diagonal blocks come from the plane cubic at $t=0$. The lower bound $4(6-a)>3(4-a)$ gives injectivity in the block of original power $a$. The sum of the 31 powers is 34.
5. **Weighting.** The change by $64$ costs at most $2^{168}$ on the determinant. The final row is evaluated after scaling at $64/(3K)$ in the time variable, with the positive real embedding on the radical basis. The local columns carry their full monomial multiplier, so only degrees seven and eight can survive. The code uses all 88 shifts and all vertices of the six-dimensional coefficient cube. The resulting squared norm maxima are exact.
6. **Residual line.** Its direction forces $A=-2B$. The substitution $v=t/B$ is made before dividing the second equation by $B$. The first-order Jacobian then has no coefficient-height denominator. The change $v=96^2\tau$ clears every formal coefficient. The order sums for the 32 fixed columns cancel against the 32 selected jet rows, including when a last-row entry comes from a fixed column. At most 30 powers of $2^{40}H$ survive.
7. **Sample computations.** The first four stress cases take $(K,J,N)=(14,18,23)$, the order-86 tie, and quadrics with zero gradient at that point. The first two split over quadratic fields, the third has the repeated residual direction, and the fourth uses both square terms. The other three examples take rational points of the cubic surfaces off their rational lines and construct sections containing the respective lines. These are algebraic test points, with no claim that they are ties. A sign error in the first trial construction was detected by symbolic substitution and corrected before recording the ranks. Both the line and the point are checked before interpolation. The modular tests use ordinary $t$ in place of $\tau$ since the change is invertible at 1009 for these examples. All matrix and convolution operations reduce modulo 1009, well within signed 64-bit range.

## Remaining obstruction

For any large tie, all six integers $1,K,J,N,J^2-2K^2,N^2-3K^2$ are $O(K)$. A pigeonhole argument gives a relation of height $O(K^{1/5})$. This construction uses only bounded rounding errors. Replacing that exponent by $1/59$ with constant one would decide the two-tie question by the new bound. The previously established finite pair count provides no bound on an isolated location.
