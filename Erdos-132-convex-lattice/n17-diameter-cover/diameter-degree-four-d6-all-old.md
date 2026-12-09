# Every six-chord degree-four crossing support reveals its novel length

**Proposition.** Suppose a degree-four diameter star has four short-arc neighbors \(A_0,A_1,A_2,A_3\) with six different nonunit chords. Let \(P Q\) be any true crossing of its extreme spokes. In a point set with at most eight distances, at least one squared incidence from \(P\) or \(Q\) to an arc anchor is outside the old palette of the six squared chords and one. Consequently, the seven-point crossing support already determines **all eight** squared lengths. This covers zero, one, and two extreme contacts, and does not say that the novel-bearing supports are impossible.

The geometric setup is in [the degree-four structure packet](diameter-degree-four-structure.md), and the [previous double-contact check](diameter-degree-four-d6-double-contact-old.md) proves the special case that both endpoints contact opposite extremes. Here the same contraction-and-interval method is extended to all contact patterns. In particular this result does not constrain support families with fewer than six distinct short chords.

## 1. Exact angular narrowing

Write \(x,y,z>0\) for the successive arc gaps and \(\delta=x+y+z<\pi/3\). Orient \(x<z\) by reflection, which is possible in the six-chord regime. Label the six old short distances by their positive angular differences \(x,y,z,x+y,y+z,\delta\). Across the four arc anchors the incidences of \(P\) strictly increase, and those of \(Q\) strictly decrease. To test an all-old support, list each endpoint's labels in increasing order (which is the reverse anchor order for \(Q\)). Either choose four short labels, or three followed by a unit for the contacted extreme. No other choices are possible.

For an off-center nonunit witness with radius \(\rho\), its angleified distance \(F(\theta)=\arccos(A+\rho\cos\theta)\), \(A=(1-\rho^2)/2\), is a strict contraction in the deviation angle \(\theta\). The [derivative proof](diameter-degree-four-d6-double-contact-old.md#1-strict-angular-contraction-leaves-sixteen-profiles) applies to every consecutive incidence. Therefore the difference between two consecutive short labels is strictly less than the corresponding actual anchor gap. A terminal unit label at gap \(g\) requires its preceding short label plus \(g\) to exceed \(\pi/3>\delta\). All these necessary conditions are homogeneous strict linear inequalities after the terminal relaxation. The checker clips the rational gap simplex (ratios to \(\delta\)) by the five angular-order chambers and the paired label conditions. Closures without planar interior are ruled out, and other closures can be covered by their fan triangulations. The surviving profile counts, in the same five reflected chamber orders as the double-contact packet, are:

| Contacts at \(P,Q\) | Chamber 0 | 1 | 2 | 3 | 4 | Total |
|---|---:|---:|---:|---:|---:|---:|
| \(0,0\) | 24 | 4 | 24 | 4 | 18 | 74 |
| \(0,1\) | 12 | 8 | 0 | 0 | 20 | 40 |
| \(1,0\) | 8 | 1 | 8 | 2 | 9 | 28 |
| \(1,1\) | 4 | 2 | 0 | 0 | 10 | 16 |

## 2. A common coordinate test for all contact patterns

Set \(P=0,Q=1\) in the complex plane, with the arc anchors above the real axis and \(O\) below it. If \(s,t\) are the squared distances of one arc anchor from \(P,Q\), its coordinates are uniquely
\[
 X=(s-t+1)/2,\qquad Y=+\sqrt{s-X^2}.
\]
Therefore the two extreme anchor coordinates \(B_0,B_3\) follow from their prescribed labels, whether or not one is a contact. Strict monotonicity gives \(X_0<X_3\), and \(0<X_0<X_3<1\) follows from the diameter and nonzero arc incidence bounds. The directed chord \(B_0B_3\) has \(O\) strictly on its right. Indeed \(P,Q,O\) all lie on the same side of this chord: in \(O\)-centered coordinates the arc chord has projection \(\cos(\delta/2)\) on the arc bisector ray, and each of \(P,Q\) has smaller projection because its radius is below one and its angular deviation from the bisector exceeds \(\delta/2\). The right side in the diameter coordinates is determined by a point of the segment \(P Q\) with horizontal coordinate strictly between \(X_0,X_3\), below the chord. Thus the anchor arc rotates clockwise around \(O\) in this normalization.

With \(\Delta=B_3-B_0\), \(V=e^{-i\delta}-1\) and \(D=|V|^2=2-2\cos\delta\), the entire support obeys
\[
 |\Delta|^2=D,\quad
 V A_j=B_0V+\Delta(e^{-is_j}-1),\quad
 VO=B_0V-\Delta,\qquad (s_1,s_2)=(x,x+y).
\]
For each interior anchor \(A_j\), test the two prescribed squared distances and their difference \(2\operatorname{Re}A_j-1\). Also test the radial bounds \(|O|,|O-1|<1\) and the side condition \(\operatorname{Im}O<0\). All tests can be applied after multiplication by \(D\), which is strictly positive. For the scale interval, each interior anchor has both incidences nonunit and old. Therefore \(1<|P-A_j|+|Q-A_j|\le 4\sin(\delta/2)<2\delta\), giving \(\delta>1/2\). Use the rational interval \([1/2,22/21]\); for both contacts the already-proved stronger lower bound \(\delta>\pi/5\) permits \([3/5,22/21]\).

## 3. Three exact profile refinements

The following deductions handle closures approaching a collapsed arc without treating a degenerate boundary configuration as a strict-angle support. All labels stated directly for \(Q\) in this section are in the order \(A_0,A_1,A_2,A_3\).

### I. A reflection obstruction

If \(Q\)'s labels are \((y+z,x+y,z,x)\), the distance circles about \(A_0,A_3\) required for \(Q\) also contain the unit-circle point \(B=e^{i(y+z)}\) in \(O\)-centered coordinates \(A_0=1\), \(A_1=e^{ix}\), \(A_2=e^{i(x+y)}\), \(A_3=e^{i\delta}\). The point \(Q\) is not \(B\) because its radius is below one. The other intersection is the reflection of \(B\) in \(A_0A_3\), namely \(Q=1+A_3-A_1\), by the reflection formula \(w\mapsto1+A_3-A_3\bar w\). With \(U=A_3-A_2\), \(W=A_1-A_0\), the required label \(z\) gives \(|U-W|=|U|\). But the angle between \(U,W\) is \(m=x/2+y+z/2<\pi/3\), so this equality forces \(|W|=2|U|\cos m>|U|\), contrary to \(x<z\). This removes 25 entire profiles before subdivision.

### II. Two radius bounds for a first-three pattern

In chamber \(x<y<z,\ z>x+y\), suppose \(P\)'s first three labels are \(x,y,x+y\) and \(Q\)'s first three labels are \(1,\delta,y+z\). Let \(\ell_u=2\sin(u/2)\). We first show \(y>6x/5\). In \(O\)-centered coordinates, \(v=P-A_0\) points down and left because \(P\) has negative argument and radius below one. The argument of \(U_2=A_2-A_0\) is larger than that of \(U_1=A_1-A_0\), but both are smaller than that of \(v\), with differences in \((0,\pi)\). From \(|v-U_2|=|U_2|\) and \(|v|=|U_1|=\ell_x\), the cosine with \(U_1\) is strictly less than the cosine with \(U_2\), which equals \(\ell_x/(2\ell_{x+y})\). Therefore
\[
 \frac{\ell_y^2}{\ell_x^2}
 >2-\frac{\ell_x}{\ell_{x+y}}
 >2-\frac{1}{2\cos(x/2)}
 >\frac{13}{9}>\left(\frac65\right)^2.
\]
Here \(y>x\), \(x<\delta/3\), and \(\cos(x/2)>9/10\); also \(\ell_y/\ell_x<y/x\) by strict decrease of \(\sin v/v\). The ordinary contraction at \(P\)'s first gap gives \(y<2x\).

Write \(\rho=|Q-O|\), \(A=(1-\rho^2)/2\), and \(S=\sin^2(y+z)\). The angleified distance change of \(Q\) between \(A_1,A_2\), in the increasing direction, has average slope \(x/y\). The mean-value derivative is at most \(\rho/\sin(y+z)\), and \(x/y>1/2\). Hence \(\rho^2>S/4\). On the same interval,
\[
 F'(\theta)^2=1-\frac{2A}{1+\cos F(\theta)}
                -\frac{A^2}{\sin^2 F(\theta)}
 \ \ge\ 1-\frac43A-\frac{A^2}{S}.
\]
Since the mean-value slope is also \(x/y<5/6\), necessarily \((4/3)AS+A^2>(11/36)S\). The code uses both bounds after multiplying by powers of \(D\). In particular, if \(R_* = |V(O-Q)|^2\) and \(Z=D-R_*\), the two interval tests are \(4R_*>DS\) and \(24ZDS+9Z^2>11D^2S\).

### III. A lower radius bound for a first-two pattern

In chamber \(x<z<y\), suppose \(P\)'s first two labels are \(x,z\), \(Q\)'s first two labels are \(1,\delta\), and \(Q\)'s last two labels are \((x+y,y)\) or \((y+z,x+y)\). In both cases
\[
 |Q-O|^2\ \ge\ \min(1/16,\sin^2 y/9).
\]
For the first label pair the slope over the last gap is \(x/z>1/2\), since contraction at \(P\) gives \(z-x<x\). The derivative bound then gives \(|Q-O|>\sin y/2\). For the second pair, \(|P-Q|=|A_0-Q|=1\) and \(|P-A_0|=\ell_x\), so in \(O\)-centered coordinates
\[
 P=Q+e^{-ix}(1-Q).
\]
The sign must be negative, because the positive rotation has imaginary part \(\operatorname{Im}Q(1-\cos x)+(1-\operatorname{Re}Q)\sin x>0\), whereas \(P\)'s argument is negative. Thus \(|P-e^{-ix}|=\ell_x|Q|\). By the triangle inequality at \(A_1\) and \(z>x\),
\[
 \frac{z}{x}>\frac{\ell_z}{\ell_x}\ge 2\cos(x/2)-|Q|.
\]
If \(|Q|\le1/4\), the right side exceeds \(3/2\), so the slope of \(Q\) over the last gap is \((z-x)/z>1/3\). Its smallest angleified value there is \(x+y\ge y\), so the derivative bound yields \(|Q|>\sin y/3\). If \(|Q|>1/4\), the other lower bound suffices.

## 4. Exact complete replay

The interval code uses the same fixed-point outward rounding, rational cell subdivision, and alternating Taylor bounds as the [double-contact certificate](diameter-degree-four-d6-double-contact-old.md#3-exhaustive-outward-rounded-integer-intervals). The only new operation needed for the baseline coordinates is the square root: for an interval represented by nonnegative scaled integers \(l,u\) at scale \(S_0=2^{45}\), take the integer floor of \(\sqrt{lS_0}\) and integer ceiling of \(\sqrt{uS_0}\), using integer square roots. The code intersects three algebraically identical enclosures for the squared vertical coordinate, and discards cells with strictly negative upper bound before taking a square root. No floating point is used. A cell is discharged only when at least one necessary equality or inequality fails throughout the cell; otherwise its two children cover it.

| Contacts \(P,Q\) | Profiles | Reflection exclusions | Exact cells visited | Max depth | Unresolved |
|---|---:|---:|---:|---:|---:|
| \(0,0\) | 74 | 18 | 319 | 5 | 0 |
| \(0,1\) | 40 | 0 | 5,498 | 13 | 0 |
| \(1,0\) | 28 | 7 | 363 | 8 | 0 |
| \(1,1\) | 16 | 0 | 13,010 | 23 | 0 |

No all-old true crossing therefore exists in the six-chord regime. Every remaining true crossing shows the novel label on an arc incidence; since six old nonunit labels and the diameter were already present, the resulting seven-reference support gives a complete eight-length palette. The geometry of those novel-bearing supports and their allowed extensions are not ruled out here.

**Replay.** Standard Python 3, no external packages:
`python diameter-degree-four-d6-all-old.py | diff -u diameter-degree-four-d6-all-old-replay.txt -`.
