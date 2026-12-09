# AP4: no extreme-contact endpoint with two old nonunit hits at seventeen points

**Proposition.** Let a planar set \(S\) have diameter one and at most eight distances. Suppose a degree-four diameter vertex \(O\) has four equally spaced unit neighbors on a short arc of length less than \(\pi/3\). Suppose some outside point \(P\) contacts the far anchor and realizes two distinct nonunit anchor chord levels in its four anchor distances. Then \(|S|\le8\). Consequently at a seventeen-point AP4 star, every extreme-contact endpoint has at most one old nonunit anchor incidence. There is no reflection or true crossing hypothesis on \(P\).

By [the five-profile lemma](five-old-hit-profiles.md), the only possible near-to-far squared-distance pattern of \(P\) is \((S_2,b,S_3,1)\), with one unspecified value \(b\), and \(u>\pi/24\) for the half-step \(u\). The derivation in that lemma only uses that the endpoint lies beyond the near ray. Any extreme-contact point does lie there: if \(A_3\) is the far anchor and \(0<r<1\), the angular deviation at unit contact is \(\arccos(r/2)>\pi/3\), while its angular deviations from all four anchors have cosine at least \(r/2\). Only the ray on the side of \(A_0\) can satisfy these inequalities.

Place the anchor angles at \(-3u,-u,u,3u\) and set \(t=\tan(u/2)\). We have \(13/200<t<9/100\), the lower bound following from \(\tan(u/2)>u/2>\pi/48>13/200\). The upper bound is the same as in the preceding AP4 work. Write
\[
 T=(1+t^2)^3,\quad s=\sin u=S/T,\quad c=\cos u=C/T,\quad
 s_3=\sin3u=S_3^\ast/T,\quad c_3=\cos3u=C_3^\ast/T,\quad K=C-C_3^\ast .
\]
For a point with squared anchor distances \((a,b,c_0,d)\), angular consistency gives \(s(a-d)=s_3(b-c_0)\), which determines \(b\) from the assigned \(a=S_2,c_0=S_3,d=1\). The coordinates then satisfy
\[
 X=\frac{a+d-b-c_0}{4(c-c_3)},\qquad
 Y=\frac{b-c_0}{4s},\qquad
 X^2+Y^2=\frac{b+c_0}{2}-1+2cX.
\]
Substitute the stated three old values and the derived \(b\) into the last equation, clearing its denominators, which are nonzero on the physical interval. After removal of factors that cannot vanish there, its single irreducible factor has degree 32. The exact checker isolates precisely one possible real root in \(13/200<t<9/100\), within \(734/10000<t<736/10000\). It reconstructs \(P\) exactly in the corresponding rational number field. Among the six references \(O,A_0,\ldots,A_3,P\), there are exactly six distinct squared values: the four old values, \(b\), and \(X^2+Y^2\). The checker certifies that the enclosing intervals for these six values are disjoint and positive.

## Exhaustion of possible extensions

Use the six known squared values, not just the old four. There are at most two more squared values in \(S\). An extra point with at least two known incidences is an intersection of two known-radius circles. With exactly one known incidence, some pair among its other five incidences agrees, giving a line–circle intersection. With no known incidence, some three among six incidences agree, giving a circumcenter. All six references are diameter endpoints of \(S\), so they are strictly extreme and no three are collinear. There is no coincident-bisector or moving-axis case in this six-reference reconstruction.

The standalone checker uses the same outward \(2^{-150}\)-grid rational intervals, exact reference-collision tests, and overlap-group palette exhaustion as [the incomplete reflected extension](../ap4-reflected/reflected-incomplete-extension.md), with the construction pool changed to the three cases just stated. All algebraic zero tests here are simply residue tests in the single degree-32 rational number field. There are 22 generated boxes passing the first joint palette test, not necessarily 22 distinct geometric points. Their distance intervals and the reference's known values form ten disjoint groups. Six groups are fixed; choosing the two remaining slots with repetition gives \(\binom{11}{2}=55\) interval palettes. Every extension point's anchor and reference distances fit one of those choices. The four-anchor linear reconstruction then supplies at most two admissible tuples for any one palette, with the squared distances to \(O,P\) also tested. Each tuple determines at most one extra point at the fixed phase. Thus there are at most \(6+2=8\) points altogether.

**Replay.** `python ap4-contact-two-old.py | diff -u ap4-contact-two-old-replay.txt -`, Python 3 with SymPy 1.14.
