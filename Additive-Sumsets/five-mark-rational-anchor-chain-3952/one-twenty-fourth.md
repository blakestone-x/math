# A five-mark shape sector anchored at \(1/24\)

In the five-mark family \(K_s\), the exact fixed-shape calculation below gives \(\Delta(1/24)>2837/10000\). The two exact anisotropic inclusions verified in the center certificate therefore prove
\[
 \Delta(s)>7/25\qquad(1061/67200\le s\le149/2688).
\]
The whole range below this interval is not covered by the calculation.

For \(s=1/24\), use the scaled body \(48K_{1/24}\). Its exact vertices are \((\pm48,0,0),(0,0,\pm48)\), and \((\pm23,\pm48,\pm1)\), the latter signs independent. Its 18 facet normals of right-hand side 2304 are \((\pm48,\pm24,\pm48),(\pm48,\pm25,0),(0,\pm47,\pm48),(0,\pm48,0)\). The cross-sectional rectangle-plus-diamond description confirms these vertices and facets. Use the previously verified Minkowski contact sets, all critical contact bases without a determinant cutoff and only eight continuing reflection symmetries. The exact projection screens retain 829,536 plus and 416,832 minus raw charts with 17,422 plus and 2,316 minus representatives. All simultaneous guard choices and rank-drop cases are included as in the one-third and one-sixth calculations.

There are 491 plus and 2,175 minus surviving sectors. The 161,757 original mixed cubic coefficients have minimum \(792253464/2964640855\), which does not yet suffice. Exact active-set clipping and longest range bisection certify 5,444 passing leaves from 8,222 visited cells at depth at most 17. In every passing leaf the signed cubic determinant is a convex combination of its polarized coefficients, whose minimum over all leaves is recorded exactly as
\[
 \frac{6173260724959961649740654437473}{21759814157151818643958394250400}
 \ >\ \frac{2837}{10000}.
\]
The checker errors rather than using any unresolved branch. This proves the stated strict fixed-shape lower bound.

The general rescaling inequalities give the transfer window
\[
 \left[\,2-(2-1/24)\frac{2837}{2800},\
 (1+1/24)\frac{2837}{2800}-1\,\right]
   =[1061/67200,149/2688].
\]
Strictness at both ends follows from the exact strict anchor bound. This interval overlaps the interval anchored at \(1/12\), whose lower endpoint is \(17/480\).

Reproduce with `node check-one-twenty-fourth.cjs`.
