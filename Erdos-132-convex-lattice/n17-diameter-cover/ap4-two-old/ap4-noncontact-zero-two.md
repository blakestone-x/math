# AP4: no noncontact (zero, two) old-hit crossing at seventeen points

**Proposition.** In the seventeen-point AP4 degree-four residual, a true crossing with both endpoints noncontacting the anchors cannot have zero old nonunit anchor hits at one endpoint and two at the other. More precisely, the geometry below has no realization when the shared-label slot gaps are unequal. The equal-gap cases are excluded at seventeen points by the separate reflection packets.

Normalize the diameter to one. The four unit anchors are at angles \(-3u,-u,u,3u\), \(0<u<\pi/18\), and the three old nonunit squared levels are \(S_j=4\sin^2(ju)\). Both near-to-far arc lists are strictly increasing. The zero-old endpoint \(P\) therefore realizes four distinct nonunit novel distances. There are at most four novel levels globally, so the two novel incidences of the other endpoint \(Q\) must both appear among the four incidences of \(P\), in the same order. Those two incidences are the only shared labels. They have unequal positive slot gaps at seventeen points by the [central and shifted reflection exclusions](../ap4-reflected/ap4-double-shift.md).

The two old incidences of \(Q\) take one of [five possible profiles](five-old-hit-profiles.md). For each such profile, choose the two ordered slots of \(P\) receiving the two shared novel levels. After removing equal-gap placements there are respectively \(4,3,4,3,4\) choices for the five profiles, 18 in total.

## Double norm in one phase variable

Reflect \(Q\) to \(Q'\) through the central anchor bisector, so that \(P,Q'\) are both oriented from the same near end to the same far end. Put \(t=\tan(u/2)\). The needed sines and cosines are rational functions of \(t\), with \(0<t<9/100\). For any selected slots \(i<j\), put \(m=(i+j-3)u\) and \(\delta=(j-i)u\). Two squared assignments \(L_1,L_2\) then determine a unique physical circle intersection at the proposed phase, by the midpoint-frame formulas
\[
 y=\frac{L_1-L_2}{4\sin\delta},\qquad
 x=\cos\delta-\sqrt{L_1-(y+\sin\delta)^2}.
\]
Rotate by \(m\) to return to the central frame. The minus sign is necessary because the endpoint lies beyond the near ray, with norm below one, so its midpoint-axis projection is below \(\cos\delta\).

Apply this first to \(Q'\) at its two old assignments, obtaining both coordinates in a quadratic phase algebra over \(\mathbb Q(t)\). Explicitly, if its radicand is \(n/d\), factor \(nd\) and absorb every square factor into a rational coefficient \(K\), leaving a radical \(z\) with \(z^2=H(t)\). Then the unsigned physical square root equals one of the two values \(\pm Kz\). All subsequent algebraic conditions retain both signs, and the physical sign is selected only later by the geometric square-root formula.

Compute the other two arc values of \(Q'\) in this same quadratic algebra; they are the proposed novel assignments to \(P\). Apply the same midpoint formula to those two values. It gives \(P=p+v w\), where \(p\) has coordinates in \(\mathbb Q(t)[z]/(z^2-H)\), \(v\) is the negative midpoint-axis unit vector, and \(w^2=G\) is the new radicand in that algebra. The original \(Q\) is obtained by reflecting \(Q'\) back. Thus
\[
 |P-Q|^2-1=a+bw,\qquad
 a=|p-Q|^2+G-1,\quad b=2(p-Q)\cdot v .
\]
First form \(a^2-Gb^2=e+fz\), then its norm \(e^2-Hf^2\) in \(\mathbb Q(t)\). Vanishing of the resulting numerator is necessary. Rational denominators are nonzero on the physical phase interval: they come only from the trigonometric denominators, positive midpoint sine denominators, and the rational representation of the original radicand whose denominators have those same origins. The checker confirms every resulting numerator is nonzero, removes only the harmless factors \(t,1-t,1+t,1+t^2\), and retains every real root row of each branch polynomial in \(0<t<9/100\). Degrees are at most 88.

## Physical roots

The standalone checker isolates roots by rational intervals of width at most \(10^{-35}\). It evaluates the physical two-circle branches using outward rounding on the binary grid \(2^{-150}\mathbb Z\), without sampling or treating numerical overlap as an equality. To discard a row it certifies failure of a necessary geometric test: short arc, need for real circle intersections, radius below one, correct outer ray, both endpoints noncontacting, or the crossing distance one. There are 23 real phase rows across all unequal-gap placements:

| Verified reason for rejection | Rows |
|---|---:|
| Arc too long | 1 |
| Not both noncontacting | 1 |
| Wrong outer rays | 10 |
| Physical square-root branch does not give unit crossing | 11 |
| Surviving geometry | 0 |

The proof eliminates the seven-reference geometry itself in the unequal-gap case. It does not need radial palette assignments or extensions. Combined with the equal-gap exclusions, the remaining both-noncontact AP4 true crossings in the seventeen-point problem have old-hit counts \((1,1)\) or \((1,2)\), up to reversal.

**Replay.** `python ap4-noncontact-zero-two.py | diff -u ap4-noncontact-zero-two-replay.txt -`, Python 3 with SymPy 1.14.
