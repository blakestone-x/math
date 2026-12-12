# Degree-five diameter stars: exclusion of the full five-term arc

**Proposition.** A 17-point counterexample to the first question of Erdős–Pach #132 cannot have a diameter-degree-five vertex whose five diameter neighbors form a full arithmetic progression along the strict short arc. This is the remaining rank-one template in [the degree-five rank-one reduction](diameter-degree-five-rank-one.md). It does not address the [rank-two templates](diameter-degree-five-rank-two-templates.md).

Normalize the diameter to one and the star center to 0. The neighbors are \(1,z,z^2,z^3,z^4\), where \(z=e^{i\theta}\), \(0<\theta<\pi/12\). The five known squared lengths form the set \(L\) consisting of 1 and \(S_j=2-z^j-z^{-j}\) for \(1\le j\le4\). The full spectrum has eight, so three are initially unknown.

## A monotone witness determines a finite support

By the [monotone-witness geometry](diameter-degree-six-ap6.md#geometric-reduction-to-monotone-incidences) for a short unit-circle arc, a diameter to an arc anchor can only contact an extreme anchor. If such a contact occurs, reflect to put it at the first anchor. The outside partner has a strictly decreasing list of five squared distances, beginning with 1. Otherwise a diameter not incident to the origin must exist by the cover condition. Its two endpoints cross the extreme spokes, giving an outside point \(p\) above the arc whose five distances strictly decrease and are all nonunit. This is the crossing case. In both cases \(0<|p|<1\), because the five diameter neighbors of the origin are already specified.

The five decreasing values contain at least two known values, since there are only three unknown labels. They contain at most three known values by the at-least-four-known part of the **same four-incidence checker** used in the preceding rank-one reduction, with shortest arc exponent profile \(0,1,2,3,4\). The supplied verifier repeats this 16-row contact and five-row crossing check exactly with the same short-arc factors, so no separate assumption about this extra condition is needed.

Let \(q=\overline p\). Three known incidences use the [standard Cramer/norm method](diameter-degree-six-ap6.md#exact-four-incidence-check). For two known incidences \(d_i,d_j\), the other three distinct arc distances are exactly the three unknown labels. Therefore the radial squared length \(R=pq\) is either a known chord \(S_m\) or one of the three unused arc distances at some \(z^k\). In the first case reconstruct from
\[
 pz^{-i}+qz^i=1+R-d_i,\qquad pz^{-j}+qz^j=1+R-d_j.
\]
The determinant \(z^{j-i}-z^{i-j}\) is nonzero on the short arc. In the second case use
\[
 pz^{-k}+qz^k=1,\qquad
 p(z^{-j}-z^{-i})+q(z^j-z^i)=d_i-d_j.
\]
The determinant of these two equations is
\((z^j-z^i)(z^{-k}+z^{k-i-j})\), nonzero on the arc since \(0<|j-i|\theta<\pi/3\) and \(|2k-i-j|\theta<\pi\). In each case the absolute norm must hold, using the known \(R\) or \(pq=d_i-1+pz^{-i}+qz^i\), respectively.

These are Cramer formulas in one phase. From each norm polynomial we remove only factors forcing the denominator zero, \(p=0\), \(q=0\), radius one, a low-order phase, or a phase proved outside the unit arc by the [exact reciprocal-polynomial test](diameter-degree-five-rank-one.md#exact-phase-check). The code asserts no remaining noncentral, nonunit norm identity. It validates all exact factorizations by recomposition. This leaves the following bounded cases, where a factor occurrence is counted before pooling identical phase fields:

| Monotone case | Known arc incidences | Assignments | Residual phase-factor rows |
|---|---:|---:|---:|
| Contact | 2 | 112 | 57 |
| Contact | 3 | 36 | 23 |
| Crossing | 2 | 420 | 103 |
| Crossing | 3 | 40 | 7 |

For each irreducible univariate factor, work in its exact number field and reconstruct \((p,q)\). All conjugates are covered by the field computation. Test necessary equality and incidence-count conditions, allowing nonphysical embeddings. In the 113 distinct phase fields this leaves 184 distinct pairs, counted within their own fields. For every pair the union of its distances to the origin and the five arc anchors with \(L\) consists of **all eight** squared lengths. This statement is checked exactly; in particular there is no remaining unknown length to choose when completing any support.

## Exact extension exclusions

Each support has seven already specified points: the origin, five arc neighbors, and the witness. Every further point is determined by assigning three of the eight known squared lengths to the first three arc anchors; these anchors are noncollinear, so subtraction and Cramer's rule give at most one point. Enumerate all 512 assignments. The checker first reduces into a suitable prime field, choosing a root of the irreducible phase polynomial modulo a prime. It checks that this polynomial's leading coefficient, all data denominators and the anchor determinant do not vanish, and the eight lengths and zero stay distinct. For every actual exact witness satisfying those equations its reduction therefore satisfies these same necessary tests. Each modular survivor is reconstructed **exactly** against all seven points; there is no bound based on the cardinality of residues alone.

The histogram of exact additional points beyond the seven is \(0\) for 170 supports, \(1\) for eleven supports, and \(3\) for three supports. In particular the permissive exact support bound is ten total points, less than seventeen. This excludes the full five-term progression in free rank one.

**Replay.** Python 3 with SymPy: `python diameter-degree-five-ap5.py | diff -u diameter-degree-five-ap5-replay.txt -`. The checker evaluates bounded one-phase witnesses and their exact extensions, not a planar configuration census.
