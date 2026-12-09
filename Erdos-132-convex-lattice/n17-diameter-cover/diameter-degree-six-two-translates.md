# Degree-six diameter stars: the two-translate arc

**Proposition.** A putative 17-point counterexample to the first question of Erdős–Pach #132 cannot have a diameter-degree-six vertex whose six diameter neighbors, in the strict arc about that vertex, have the rank-two template of two translates of one three-term progression. This is the second residual template in [the degree-six narrowing](diameter-degree-six-rank-one.md). The full six-term progression is treated separately in [the AP6 packet](diameter-degree-six-ap6.md).

Normalize the diameter to one and the degree-six vertex to the origin. Translate the angle interval to begin at zero. Reversing a progression if necessary and interchanging the two translates if necessary allows the angle set to be written
\[
 \{0,\alpha,2\alpha\}+\{0,\beta\},\qquad
 \alpha,\beta>0,\qquad 2\alpha+\beta<\pi/3.
\]
Write \(Z=e^{i\alpha}\), \(W=e^{i\beta}\). The anchors are \(Z^jW^e\), \(j=0,1,2,\ e=0,1\). All seven known positive nonunit squared lengths are the values
\[
 S_{a,b}=2-W^aZ^b-W^{-a}Z^{-b},
 \quad (a,b)\in\{(0,1),(0,2),(1,-2),(1,-1),(1,0),(1,1),(1,2)\}.
\]
They are distinct, positive and shorter than the unit diameter, since the angle difference set has size fifteen and all angles lie in the strict short arc. Thus there are no unknown lengths in this case.

## Monotone witnesses and order regions

The geometric argument from [AP6](diameter-degree-six-ap6.md#geometric-reduction-to-monotone-incidences) works for any six anchors in a strict unit-circle arc, regardless of their spacing. Every extra point has radius below one. Its projections on all anchor rays are positive, and its argument lies between the last angle minus \(\pi/2\) and the first angle plus \(\pi/2\). A diameter to an anchor must hit an arc endpoint, since the largest absolute angular deviation, and so the smallest cosine, occurs there. Reflect the whole configuration about the arc midpoint if needed, so this is a contact at the first endpoint. The extra point's argument must then be above \(\pi/3\), and its other five distances strictly decrease; they are five distinct known nonunit values.

If there is no such contact, take any diameter not incident to the origin, which the cover obstruction guarantees. Its endpoints are extra points, and their segment crosses both extreme spokes. The two angular arguments straddle both extreme angles, so the endpoint lying above the arc yields six strictly decreasing known nonunit distances. This is the crossing case. The arc reflection used above preserves the rank-two template as a set, since \(2\alpha+\beta\) minus the sum template is the same template.

Put \(u=\beta/\alpha\). The anchor order and the order of the seven positive magnitudes change only at \(u=1/2,1,3/2,2,3,4\) (and the excluded boundary zero). This is immediate by taking zeros and pairwise equalities of the affine forms \(0,1,2,u,u+1,u+2\) for anchors and of the absolute values of \(1,2,u-2,u-1,u,u+1,u+2\) for differences. Each positive breakpoint gives repeated anchors or repeated difference magnitudes, so only the seven open intervals remain. The checker generates the orders at rational representatives. Since chord values are strictly increasing with the absolute angles in the short arc, assigning the decreasing distance sequence amounts to 21 choices in each contact interval (unit then five of seven short values), or seven in each crossing interval (six of the seven).

## Exact elimination

For each assignment use the three anchors \(1,Z,Z^2\) to reconstruct the coordinates \(p,q=\overline p\), irrespective of how those three interleave with the other triple in arc order. The linear Cramer equations are those in [AP6](diameter-degree-six-ap6.md#exact-four-incidence-check). Let \(\Delta\) be their determinant and \(P,Q\) the numerators, so \(p=P/\Delta,\ q=Q/\Delta\); the determinant is nonzero because the three distinct circle points are not collinear. Put \(T=d_0\Delta+P+Q\), with \(d_0\) the assigned first-anchor squared distance. The norm equation is \(PQ-\Delta(T-\Delta)=0\), and the other three anchor incidences have equations
\[
 T-PW^{-1}Z^{-j}-QWZ^j-d'_j\Delta=0,\qquad j=0,1,2.
\]
Here \(d'_j\) is the assigned squared distance to \(WZ^j\). These are exact integer Laurent polynomials. Treat powers of \(Z,W\ne0\) as units. The checker discards an identity of the unit-radius numerator \(PQ-\Delta^2\) and removes only equation factors that would force one of the forbidden events: coincident anchors, repeated/zero/unit short values, \(Z=\pm1\), or unit radius. The short arc and strict spectrum guarantee all the forbidden polynomials are nonzero at any true outside witness.

After those removals, every row has a nonzero constant contradiction or a nonzero univariate necessary polynomial in \(Z\). In the latter case obtain it as the gcd of nonzero pairwise resultants eliminating \(W\), or directly from equations independent of \(W\). The verifier checks there is no unresolved common bivariate factor or all-zero resultant row. Since \(0<\alpha<\pi/6\), a factor of \(Z^m-1\) for \(m\le12\) cannot contain the true \(Z\). A rational polynomial coprime to its reversal cannot have a nonzero unit-circle root: the inverse root would be the complex conjugate and also a root of the original polynomial. Exact factorizations and these tests remove all \(Z\) factors in the crossing case. They leave just five (assignment, factor) pairs in the contact case, each with factor \(\Phi_{18}(Z)\) or \(2Z^4+Z^3-5Z^2+Z+2\).

For each of those five pairs specialize to the exact number field \(\mathbb Q[Z]/(f(Z))\) of the irreducible surviving factor. This covers every conjugate root because the specialized identities use only rational coefficients and are preserved under the field embeddings. Compute the gcd of the specialized \(W\)-polynomials, removing any of its factors in a forbidden polynomial. If a forbidden polynomial specializes identically to zero, the entire fiber is invalid. Otherwise all five rows have constant gcd after these removals. Thus neither a contact nor a crossing witness exists. Since a diameter not incident to the origin must exist by the cover bound, this excludes the two-translate pattern.

**Replay.** Python 3 and SymPy: `python diameter-degree-six-two-translates.py | diff -u diameter-degree-six-two-translates-replay.txt -`. A region row reports case, interval index, assignments, unit-radius identities, constant contradictions, and rows reaching a univariate condition. The two specialization rows report tested factors and surviving factors. There is no finite-field reduction, approximate phase computation, or planar configuration census.
