# Exact geometry on the cubic three-sum radius guards

**Scope.** Consider a 17-point planar set with at most eight distances, no five collinear points, and four collinear anchors with successive gaps \(a,b,a\). Normalize \(a=1\) and put \(t=b/a\). Suppose \(\deg_{\mathbf Q}(t)=3\), there is an eight-color full-rank realized palette, and its realized sum rows have rank three. The check below excludes the genuinely nongeneric radius branch. The all-generic radius branch, lower ranks and five-collinear sets are treated separately. This is not a proof of unrestricted Erdős #132.

## Origin records

Repeat the exact [three-sum radius projection](symmetric-cubic-three-sum-projection.md) without changing its search, including the \(A_j\equiv0,\deg B_j=3\) branch. Whenever a common residual factor meets the radius-orbit support bound, emit it together with the originating three-dimensional adjusted-sum space's ordered palette and all its eligible radius tuples. If that pencil's free variable is \(z=-B_i/A_i\), and its colors before substitution have numerators \(Y_k+V_kz\) and constant denominator \(d\), emit denominator \(\Delta=dA_i\) and numerators \(N_k=A_iY_k-V_kB_i\). Since \(A_i\) is nonzero of degree at most one, \(\Delta\ne0\) at a cubic root. Neither the per-origin radius list nor its palette is replaced by a global list of necessary ratios.

The projection uses the previously established low-color exclusions; the four isolated cubic exceptions that bypass them were independently rejected in the [isolated fiber check](symmetric-five-exceptional-cubic-fibers.md).

## Exact algebraic-fiber check

Factor the emitted residual over \(\mathbf Q\), retain irreducible cubic factors, and isolate each real root in the applicable interval \((1,14)\) or \((1/43,1)\). Endpoint roots are rational and hence cannot be relevant. In \(\mathbf Q[t]/(f)\), equality is polynomial reduction modulo the irreducible \(f\). For order or positivity, evaluate a reduced nonzero polynomial by rational interval arithmetic on the root's isolating interval and bisect until a sign is certified. This terminates because a nonzero polynomial of degree below three cannot vanish at the root, and its interval enclosure converges to the nonzero value.

Reject fibers with nonpositive or nonstrictly increasing palette colors; then recheck both radius equations and positive heights at the actual algebraic root. Radii \(R,Z\) from the first two anchors are represented by palette numerators, so \(X=R-Z+\Delta\) and \(4\Delta R-X^2=4\Delta^2y^2\). Include both signs of \(y\), and also the horizontal reflection when the profile is noncentered. Thus all actual off-line points are vertices of the resulting graph. If two distinct slots have radius and horizontal numerators \(R,X\) and \(S,Y\), heights of signs \(e,g\), and candidate squared distance \(C/\Delta\), put \(U=R+S-C\). The necessary and sufficient edge tests after positive height checks are
\[
 \Delta(U^2-4RS)-UXY+RY^2+SX^2=0,
 \qquad \operatorname{sgn}(2\Delta U-XY)=eg .
\]
They follow by isolating \(2y_1y_2\) before squaring; the sign test restores the original equality. Coincident slots do not give extra clique vertices because zero is not a palette color. The projection plus the absence of a 13-clique rules out the originating fibers.

A duplicate may be skipped only if the irreducible factor, tested side, ordered palette in the algebraic field, and full list of labeled radius slots all agree. In particular we do not discard an origin solely for having the same guard or the same unordered palette.

## Replay

`node verify_symmetric_cubic_three_sum_fiber_projection.js | python verify_symmetric_cubic_three_sum_fibers.py`

The first program asserts the prior projection counts. The second asserts the factor coverage and absence of a geometric survivor.

| Side | Origin records | Duplicates | Distinct root-and-origin tests | Palette order fails | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|---:|---:|
| Above 1 | 6,941 | 1,072 | 5,869 | 5,769 | 13 | 87 |
| Below 1 | 2,200 | 299 | 1,901 | 1,790 | 22 | 89 |

The retained irreducible cubic factor counts are 28 above 1 and 16 below, in agreement with the radius projection. No geometric fiber survives.
