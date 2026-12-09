# AP4 true crossings: no two noncontact endpoints each with two old hits

**Proposition.** Suppose a planar diameter-one set has a degree-four diameter vertex \(O\) with equally spaced unit neighbors on an open arc shorter than \(\pi/3\). A true crossing \(PQ\) cannot have both endpoints noncontacting the anchors and each realizing two distinct old nonunit anchor chord lengths. This is an exact exclusion of the crossing geometry itself; no bound on the total number of points or distances is used in the proof.

By [the five-profile lemma](five-old-hit-profiles.md) the ordered near-to-far profile of two old hits is one of the following. The labels are \(S_j=4\sin^2(ju)\) with arc half-step \(0<u<\pi/18\). Slot numbering starts at zero.

| Profile ID | First slot and label | Second slot and label |
|---:|---|---|
| 0 | \(0,S_1\) | \(2,S_2\) |
| 1 | \(0,S_1\) | \(3,S_3\) |
| 2 | \(0,S_2\) | \(2,S_3\) |
| 3 | \(0,S_2\) | \(3,S_3\) |
| 4 | \(1,S_2\) | \(3,S_3\) |

Reflect the overall configuration if needed to identify reversed ordered pairs. There are ten distinct-profile pairs and five diagonal pairs.

## Physical square-root branch and eliminant

Center the four anchor angles at \(-3u,-u,u,3u\). For the endpoint on the left and hits at slots \(i<j\), rotate its coordinate frame to the midpoint angle \(m=(i+j-3)u\). The two known anchor positions become \((\cos\delta,-\sin\delta)\), \((\cos\delta,\sin\delta)\) with \(\delta=(j-i)u\). If the two assigned squared distances are \(L_1,L_2\), then
\[
 Y=\frac{L_1-L_2}{4\sin\delta},\qquad
 X=\cos\delta-\sqrt{L_1-(Y+\sin\delta)^2}.
\]
Only the minus sign is physical: the radius is below one and the endpoint lies beyond the near ray, so its angular deviation from the midpoint ray is greater than \(\delta\) and its \(X\) projection is strictly below \(\cos\delta\). Reflect the right endpoint through the short-arc bisector to apply the same near-to-far formula, and then reflect its resulting coordinates back. Thus each individual profile determines at most one endpoint on each side at a fixed phase.

Use \(t=\tan(u/2)\in(0,9/100)\), and a common trigonometric denominator \(T=(1+t^2)^3\). Write \(s_\delta=T\sin\delta\), \(c_\delta=T\cos\delta\), \(s_m=T\sin m\), \(c_m=T\cos m\), and \(l_i=T^2 L_i\). Multiplying the midpoint coordinates by \(D=4T s_\delta\) expresses them as
\[
 (4s_\delta c_\delta-\sqrt H,\ l_1-l_2),\qquad
 H=16s_\delta^2l_1-(l_1-l_2+4s_\delta^2)^2.
\]
The global coordinates have the form \((R+V\sqrt H)/(DT)\) with polynomial vectors \(R,V\), using the rotation numerator \((c_m,s_m)\). For the other endpoint use \(H',D',R',V'\) and include its reflection in the polynomial vectors. All denominators are nonzero on the open interval.

For distinct profiles, multiply the equality \(|P-Q|^2=1\) by \((DD'T)^2\). After substituting the squares of the radicals it takes the form
\[
 a+b\sqrt H+c\sqrt{H'}+d\sqrt{HH'}=0 .
\]
A necessary polynomial condition in \(t\) is the double norm
\[
 \bigl(a^2+b^2H-H'(c^2+d^2H)\bigr)^2
   -4H(ab-H'cd)^2=0.
\]
In a diagonal profile the inserted endpoint is the reflection of the first, by uniqueness of the negative branch. Its global \(Y\) coordinate must then be \(-1/2\), so a smaller eliminant is
\[
 (2R_y+DT)^2-4V_y^2H=0.
\]
These equations are used only as necessary conditions. The checker confirms they are nonzero, removes factors \(t,1\pm t,1+t^2\) which cannot vanish in the open interval, factors exactly, and retains all real roots of all remaining factors in the conservative phase interval.

## Exact physical tests

Using exact rational root isolators of width at most \(10^{-40}\), evaluate the prescribed minus branches with intervals rounded outwards on the binary grid \(2^{-150}\mathbb Z\). A phase is discarded only when a necessary condition cannot hold: the short-arc inequality, nonnegative radicand, radius below one, negative signed side for \(P\) and positive side for \(Q\) at the two extreme rays, strictly subunit anchor distances for two noncontact endpoints, and \(|P-Q|^2=1\). In particular the norm eliminants may admit roots of the wrong square-root conjugate; an interval that cannot contain one for the physical branch's squared distance excludes such a root. There is no test of any other points or labels.

| Pairs | Real phase rows | Physical distance not one | Incorrect outer rays | Not both noncontact | Survivors |
|---|---:|---:|---:|---:|---:|
| Ten distinct-profile pairs | 19 | 13 | 4 | 2 | 0 |
| Five diagonal pairs | 1 | 1 | 0 | 0 | 0 |

This proves the proposition. As a separate consequence, combining it with [the contacting two-old exclusion](ap4-contact-two-old.md), in a seventeen-point AP4 candidate **every** true crossing has at least one endpoint with at most one old nonunit anchor hit. The argument does not exclude the remaining AP4 crossings.

**Replay.** `python ap4-both-two-old.py | diff -u ap4-both-two-old-replay.txt -`, Python 3 with SymPy 1.14.
