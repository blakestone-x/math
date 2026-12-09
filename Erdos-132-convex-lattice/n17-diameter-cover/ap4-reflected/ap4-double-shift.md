# AP4 double shifts: no extension beyond the seven references

**Proposition.** In the degree-four AP4 diameter-star setup with at most eight distances, a true crossing whose endpoints are reflected through the line at angle \(+2u\) or \(-2u\) from the central bisector has at most seven total points. Consequently in the seventeen-point residual, whenever the two near-to-far anchor lists of a true crossing share exactly two labels, their slot gaps are unequal, and the radii are unequal.

The radius-speed argument in [the shifted phase analysis](ap4-shifted-phases.md) shows that equal slot gaps between two common labels force equal radii. Those labels' positions must then differ by a common shift in the two four-slot lists. The shift has absolute value at most two. Shift zero is the already excluded central reflection. Shift one gives the interior-anchor reflection and therefore at least three shared arc levels; that shifted family is separately excluded. The only new case is shift two, whose reflection axis is at angle \(\pm2u\). Conversely equal radii force equal slot gaps. All other reflections and unequal-gap geometries are outside this packet.

## Six arc levels and the phase ledger

Choose the shifted reflection axis as coordinate axis and reverse if needed. The four anchor angles are then \(-5u,-3u,-u,u\), with \(P=(h,-1/2)\), \(Q=(h,1/2)\), \(0<h<\sqrt3/2\). The two lists collectively give six increasing squared values
\[
 F(\gamma)=\tfrac54+h^2-2h\cos\gamma+\sin\gamma,\qquad
 \gamma=-5u,-3u,-u,u,3u,5u .
\]
The last incidence is at most one and has vertical distance \(1/2+\sin5u\), giving \(u<\pi/30\). Indeed equality would force \(h=\cos(\pi/6)\), hence radius one. As usual the old levels are \(S_j=4\sin^2(ju)\) for \(j=1,2,3\) and \(1\). Since there are at most four novel levels, at least two of these six values must be old.

Eligible old slots, starting at zero, are as follows: all three \(S_1,S_2,S_3\) at \(-5u,-3u\); \(S_2,S_3\) at \(-u\); only \(S_3\) at \(u\); none at \(3u\); and only \(1\) at \(5u\). To see the exclusions, \(\sin u<1/6\) gives \(1/2-\sin u>2\sin u\) and \(1/2+\sin u>2\sin2u\). At \(3u,5u\) the vertical distance alone exceeds \(2\sin3u\), since \(\sin3u<1/2\). The unit value can only occur in the last slot, by strict increase.

Use \(t=\tan(u/2)\in(0,53/1000)\), since \(u/2<\pi/60<11/210\) and \(\tan x\le x/(1-x^2/2)\) there. For each of the 23 increasing pairs of eligible old hits, the difference
\[
 2h(\cos\gamma_j-\cos\gamma_i)
   =L_i-L_j+\sin\gamma_j-\sin\gamma_i
\]
either directly determines a nonzero phase polynomial if the cosine functions are equal, or specifies a rational \(h\) that is substituted into the first hit equation. In the latter case its numerator has order at most one at zero and its denominator order two, so the substituted \(h\) diverges at zero and the hit polynomial is not an identity. An equal-cosine hit reconstructs \(h\) from its original quadratic over the phase field. The checker uses the common trigonometric denominator \((1+t^2)^5\). Exact factorization and rational root isolation give 21 phase factors, maximal degree 32, and 31 real assignment/phase rows. Both quadratic signs are tried where appropriate.

## Exact extension test

The standalone checker reconstructs the seven references, rotates them back to the central anchor coordinates to ease the calculation, and checks geometry by exact rational algebra, signed quadratic-pair equality tests, and outward \(2^{-150}\)-grid intervals. Of the 31 rows, six geometric support descriptions remain; all six descriptions have the far slot \(5u\) at unit contact. Repeated descriptions are allowed in these counts.

For each retained support, apply the seven-reference reconstruction pool. Two old incidences give a two-circle intersection; exactly one old incidence gives a line–circle intersection by an equal pair; no old incidences give a circumcenter from an equal triple or the intersection of two equal-pair bisectors. The all-coincident-bisector exception is impossible for the same reason as in [the single-shift extension](ap4-shifted-extension.md): a central pairing of all four anchors forces the central bisector to be the axis of \(P,Q\), and a noncentral line pairing six references would reflect the diameter segment \(PQ\) to a shorter anchor chord. Neither can occur here.

The checker removes reference coincidences only with exact equality tests and otherwise checks every generated box against these necessary distance restrictions: radius below one, pairwise diameter bound against all seven references, and the at-most-eight palette. For the palette check, intervals of the candidate's seven distances and the support's known distances are merged when they overlap; disjoint groups require genuinely distinct values. In every retained support all candidate boxes fail these tests. Thus there are zero additional points, giving the bound of seven.

**Replay.** `python ap4-double-shift.py | diff -u ap4-double-shift-replay.txt -`, Python 3 with SymPy 1.14.
