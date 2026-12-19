# Exact rational anchors leave only the bottom of the five-mark shape interval

December 19, 2026 UTC. Independently internally audited. Write \(\Delta(s)\) for the critical determinant of the five-mark body \(K_s\), \(0\le s\le1/2\). Together with the [center certificate](../five-mark-global-upper-sector-and-elimination-3949/theorem.md) and [one-third anchor](../five-mark-one-third-anchor-3951/theorem.md), the exact checks here prove
\[
 \Delta(s)\ge 7/25\qquad(109/13440\le s\le1/2),
 \qquad
 \Delta(s)>7/25\qquad(109/13440<s\le1/2).
\]
The certified interval accounts for more than 98% of the parameter range. The remaining positive shapes are not covered, and no value at a positive anchor is claimed exact.

| Anchor | Certified lower bound on \(\Delta\) | Transferred interval | Details |
|---|---:|---:|---|
| \(1/6\) | \(>59/200\) | \([23/336,11/48]\) | [Proof](one-sixth.md) · [exact replay](check-one-sixth.cjs) |
| \(1/12\) | \(\ge287/1000\) | \([17/480,53/480]\) | [Proof](one-twelfth.md) · [exact replay](check-one-twelfth.cjs) |
| \(1/24\) | \(>2837/10000\) | \([1061/67200,149/2688]\) | [Proof](one-twenty-fourth.md) · [exact replay](check-one-twenty-fourth.cjs) |
| \(1/48\) | \(\ge1409/5000\) | \([109/13440,263/9600]\) | [Proof](one-forty-eighth.md) · [exact replay](check-one-forty-eighth.cjs) |

The adjacent intervals overlap with positive length. On each transferred interval the \(7/25\) bound is strict in its interior, including both endpoints when the anchor is strict. The upper endpoint \(1/2\) is strict by the center result. Arithmetic uses the two diagonal inclusions
\[
 \Delta(s_0)\ge\frac{2-s_1}{2-s_0}\Delta(s_1),\qquad
 \Delta(s_1)\ge\frac{1+s_0}{1+s_1}\Delta(s_0)\qquad(s_0\le s_1),
\]
proved in the center certificate. In particular any verified lower anchor \(D\) at \(s_\star\) transfers to the interval from \(2-(2-s_\star)D/(7/25)\) to \((1+s_\star)D/(7/25)-1\), intersected with the shape domain whenever the anchor itself reaches \(7/25\).

A complementary [effective local result](effective-local-rigidity.md) proves a quantitative determinant margin in both known endpoint basis neighborhoods, with [its exact replay](check-local.cjs). A global quantitative localization to these neighborhoods at small positive shape has not been proved. The [very small general endpoint interval](../five-mark-global-upper-sector-and-elimination-3949/endpoint-window.md) does not yet connect to the lower end of this anchor chain.

For each anchor, the named Node check starts from the scaled exact geometry, enumerates Minkowski chart orbits and simultaneous guard halfspaces, and verifies the polarized coefficients on a closed rational subdivision. The checks fail closed on unresolved leaves. No floating tolerances are used, and no external or formal refereeing is claimed.
