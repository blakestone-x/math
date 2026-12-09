# Degree-four, six-chord supports: both extreme contacts reveal the novel length

**Proposition.** Let \(O\) be a degree-four diameter vertex, and suppose its four short-arc neighbors give six distinct nonunit chord lengths. If a true crossing \(P Q\) has both extreme contacts, meaning \(|P-A_3|=|Q-A_0|=1\), at least one squared distance from \(P\) or \(Q\) to the four arc anchors lies outside the old palette \(\{1\}\cup\{\text{six squared chords}\}\). In a set with at most eight distances, this determines its single possible novel squared length from the seven-reference support. This proposition excludes the all-old double-contact case, not supports with a novel incidence and not all degree-four configurations.

The setting, the true crossing, and the five generic angular-order chambers, up to reversal, are established in [the degree-four structural reduction](diameter-degree-four-structure.md). Let the ordered arc gaps be \(x,y,z>0\) and \(\delta=x+y+z<\pi/3\). The endpoint \(P\) is on the left of the first spoke and its four arc incidence lengths strictly increase; for \(Q\) they strictly increase when reading the arc backwards.

## 1. Strict angular contraction leaves sixteen profiles

For an outside point of radius \(0<r<1\) let \(\theta\) be the positive deviation of a tested arc ray from its argument, on the monotone part of the short arc. If its squared distance to the ray's unit anchor is written \(2-2\cos\lambda\), then
\[
 \lambda(\theta)=\arccos(A+r\cos\theta),\qquad A=(1-r^2)/2 .
\]
This function is strictly increasing and strictly contracts differences of arguments. Indeed the square of its derivative is \(r^2\sin^2\theta/[1-(A+r\cos\theta)^2]\). The denominator minus the numerator is
\[
 A(2-A-2r\cos\theta)>0,
\]
because \(A>0\) and \(A+2r<2\) for \(0<r<1\). These formulas apply on the entire ray interval between the first and last anchors, not just the four sampled rays. An old chord's \(\lambda\) is precisely its positive arc-angle difference, and the diameter's \(\lambda\) is \(\pi/3\).

If all incidences are old, assign the three increasing nonunit labels \(a<b<c\) to \(P\)'s first three arc slots. Assign \(a'<b'<c'\) in the order read backwards for \(Q\). Contraction gives
\[
 b-a<x,\quad c-b<y,\quad \pi/3-c<z,\qquad
 b'-a'<z,\quad c'-b'<y,\quad \pi/3-c'<x.
\]
In the terminal inequalities replace \(\pi/3\) by the smaller \(\delta\) to obtain necessary homogeneous inequalities. All six are now strict linear inequalities on the gap ratios \(x/\delta,y/\delta,z/\delta\). Each chamber has \(\binom63^2=400\) nominal pairs of labels. Intersect the unit gap simplex with the chamber and these six inequalities, using its closed half-planes for clipping. A zero strict linear form, an empty intersection, or an intersection with no planar interior cannot contain a point satisfying all the original strict inequalities. Exact rational clipping gives respectively \(4,2,0,0,10\) surviving pairs in the five chambers, ordered by the samples \((2,4,5),(1,2,4),(4,2,5),(2,1,4),(1,4,2)\). Their closed ratio sets are triangles; the checker derives all of them directly from the inequalities.

## 2. Reconstruction in diameter coordinates

Use the complex coordinate normalization \(P=0,Q=1\) with the arc anchors above the real axis. Take \(\alpha=a\), \(\beta=a'\), the near incidence angles at \(P,Q\) respectively. The contacts and the distances from both diameter endpoints force
\[
 b_0=A_0=1-e^{-i\alpha},\qquad b_3=A_3=e^{i\beta}.
\]
For example \(A_0\) has squared distances \(2-2\cos\alpha\) and 1 from \(P,Q\), giving horizontal coordinate \(1-\cos\alpha\) and positive vertical coordinate \(\sin\alpha\). Likewise \(A_3\) has horizontal coordinate \(\cos\beta\) and vertical coordinate \(\sin\beta\).

The circular arc from \(A_0\) to \(A_3\) is clockwise in this normalization. To verify the sign, \(P,Q,A_0,A_3\) are in strict convex position, with the two opposite unit contact edges crossing. Thus \(PQ\) and \(A_0A_3\) are opposite sides of their convex quadrilateral. The latter is directed left-to-right since \(1-\cos\alpha<1/2<\cos\beta\), and \(P,Q\) are on its right side, as seen by a vertical segment from the base to the chord at a horizontal coordinate between the two anchors. Also \(O,P,Q\) are on the same side of the line \(A_0A_3\): in coordinates centered at \(O\) with horizontal ray the arc bisector, the chord line has projection \(\cos(\delta/2)\), whereas \(O,P,Q\) have smaller projection. For the endpoints this uses radius below one and arguments strictly outside the short arc. It follows that \(O\) is strictly right of \(A_0A_3\), giving the clockwise sign.

Put \(\Delta=b_3-b_0\), \(V=e^{-i\delta}-1\), and \(D=2-2\cos\delta=V\bar V\). Then \(V\ne0\), the initial chord gives \(|\Delta|^2=D\), and for the two interior anchors with offsets \(s_1=x,s_2=x+y\) one has
\[
 A_j=N_j/V,\qquad N_j=b_0 V+\Delta(e^{-is_j}-1).
\]
Thus the five necessary real equations are the chord equation and
\[
 |N_j|^2-D L_j=0,\qquad |N_j-V|^2-D M_j=0
 \quad(j=1,2),
\]
where \(L_1,L_2\) are the squared chords from the labels \(b,c\), and \(M_1,M_2\) those from \(c',b'\) in that order.

There is a useful positive lower bound on \(\delta\). Expanding the initial chord,
\[
 2-2\cos\delta=|\Delta|^2
 =1-8\cos((\alpha+\beta)/2)\sin(\alpha/2)\sin(\beta/2).
\]
On \(0<\alpha,\beta<\delta<\pi/3\) the product on the right before its negative coefficient is strictly increasing in each argument. For example differentiating the factors involving \(\alpha\) gives \(\tfrac12\cos(\alpha+\beta/2)>0\) times the positive remaining factor. Substituting \(\alpha=\beta=\delta\) strictly lowers the expression for \(|\Delta|^2\), yielding \(1+2\cos\delta-4\cos^2\delta>0\). Thus \(\cos\delta<(1+\sqrt5)/4=\cos(\pi/5)\), or \(\delta>\pi/5\).

## 3. Exhaustive outward-rounded integer intervals

For each of the sixteen rows test the product of its entire **closed** ratio triangle with the overinclusive scale interval \([3/5,22/21]\), which contains \((\pi/5,\pi/3)\). On a ratio subtriangle, any normalized angle is a nonnegative linear form, so its extrema occur at the three vertices. Multiplying the extreme values by the corresponding bounds on \(\delta\) gives a rigorous angle enclosure. All angles involved are in \([0,22/21]\).

In the checker every interval endpoint is an integer times \(2^{-45}\). Addition and negation are exact; multiplication, squaring, and conversion of a rational bound explicitly round down the lower endpoint and up the upper endpoint. On \([0,11/10]\) cosine is decreasing and sine increasing. Their endpoint values are enclosed by their alternating Taylor partial sums ending at indices six and seven (zero-indexed), respectively upper and lower bounds, with each term itself rounded in the correct direction. The alternating tails are valid on this domain, since term magnitudes decrease. No floating-point trigonometry, optimizer, or library numerical tolerance participates in the proof.

On each cell, evaluate the five necessary real equations above by interval arithmetic. The cell is excluded if any resulting interval omits zero; otherwise bisect the scale interval or split the triangle on a longest edge. In either case the two children cover the whole parent. The checker fails if a cell remains at its declared depth limit. In the exact replay all 16 rows terminate, after 13,730 cells total, with maximum depth 23 and no unresolved cells. Thus even the overinclusive closed domains cannot contain a valid all-old double-contact support.

**Replay.** Standard Python 3, no external packages:
`python diameter-degree-four-d6-double-contact-old.py | diff -u diameter-degree-four-d6-double-contact-old-replay.txt -`.
