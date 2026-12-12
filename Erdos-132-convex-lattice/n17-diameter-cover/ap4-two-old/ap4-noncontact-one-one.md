# AP4: the remaining noncontact (one, one) crossing has no phase

**Proposition.** In a seventeen-point AP4 degree-four candidate, there is no true crossing whose two endpoints are both noncontacting the four anchors and each has exactly one old nonunit anchor hit. Together with the earlier [zero-two](ap4-noncontact-zero-two.md), [one-two](ap4-noncontact-one-two.md), [two-two](ap4-both-two-old.md), and reflection results, this rules out **every** true crossing with two noncontact endpoints at an AP4 star in the seventeen-point problem. Crossings incident to an endpoint with an extreme-anchor contact are not excluded here.

## Exhaustive label and slot choices

Normalize diameter one and let the four unit anchors have angles \(-3u,-u,u,3u\), \(0<u<\pi/18\). Write \(S_j=4\sin^2(ju)\) for the old nonunit squared labels. Reflect the right endpoint \(Q\) to \(Q'\) across the central anchor bisector, so both near-to-far lists use the same anchor order.

Each endpoint contributes three novel arc labels, out of at most four available novel labels. Thus at least two novel labels are shared. By [the reflection restrictions](../ap4-reflected/ap4-double-shift.md), there can be no third shared label and the slots of the two common labels have unequal positive gaps. The old singleton labels therefore differ. There are exactly four novel values: the two shared values and one unique value from each endpoint. The eight global squared labels are those four plus \(S_1,S_2,S_3,1\). Each radial value is one of the seven nonunit labels.

Normalize by reflection so the smaller shared gap is on \(P\). The inverse-speed argument at fixed chord angle gives \(r_P>r_{Q'}\). With the old slot chosen outside the shared pair, each endpoint has twelve possible exact placements of its old, pair-shared, and unique positions. Their positive shared gaps \(1,2,3\) occur with multiplicities \(6,4,2\). Choosing the smaller gap on \(P\) gives \(6\cdot4+6\cdot2+4\cdot2=44\) placement pairs. Choose the two old labels using [the single-slot old restrictions](five-old-hit-profiles.md), and the two radial labels among the seven nonunit labels. Discard only incompatible order choices: every near-to-far list must increase, \(S_1<S_2<S_3\), and \(r_P^2>r_{Q'}^2\). The checker uses transitive closure of these required strict orders. In particular equal radial labels are forbidden. Exactly 2,634 assignments remain.

## Reduction to two linear radial equations

Use \(t=\tan(u/2)\), \(T=(1+t^2)^3\), and denote by \(A_i\) the **polynomial numerator** of the \(i\)-th anchor coordinate, whose actual coordinate is \(A_i/T\). Put \(J_a=T^2S_a\) for old label \(a\), and scale the coordinates by \(U=2T P\), \(V=2TQ'\). If \(p,q\) are the old anchor slots and \(a,b\) their old label indices, the two old-distance equations are equivalent to
\[
 |U|^2-4U\cdot A_p-4(J_a-T^2)=0,\qquad
 |V|^2-4V\cdot A_q-4(J_b-T^2)=0.
\]
These allow substitution of the radial values into the shared squared-distance equations. For shared slots \((i,k)\), \((j,l)\), define two matrices
\[
 M=\begin{pmatrix}(A_p-A_i)^\top\\(A_p-A_j)^\top\end{pmatrix},\qquad
 B=\begin{pmatrix}(A_q-A_k)^\top\\(A_q-A_l)^\top\end{pmatrix}.
\]
With \(\Delta=J_a-J_b\), the shared equations are \(BV=MU+\Delta(1,1)^\top\). The polynomial \(D=\det B\) is nonzero at every physical phase because the old anchor and two shared anchors on the \(Q'\) side are three distinct circle points. Set \(N=\operatorname{adj}(B)M\), \(W=\operatorname{adj}(B)(1,1)^\top\); then \(DV=NU+W\Delta\).

Each radial assignment is now linear. Before eliminating \(V\), the three types for the \(P\) radius are
\[
\begin{array}{ll}
\text{old }S_c: & A_p\cdot U=J_c+T^2-J_a,\\
\text{a novel value at its own slot }i': & A_{i'}\cdot U=T^2,\\
\text{the \(Q'\)-unique value at slot }w: &
 A_p\cdot U-(A_q-A_w)\cdot V=T^2-\Delta .
\end{array}
\]
Use the exchanged equations for the other endpoint. A common novel value can be treated as the value at its own corresponding slot. Substitute \(DV=NU+W\Delta\) and clear \(D\) where necessary to obtain two polynomial affine lines \(x\cdot U=c,\ y\cdot U=d\) in the two coordinates of \(U\). For every enumerated assignment the determinant \(E=\det\binom{x^\top}{y^\top}\) is a **nonzero polynomial**, checked exactly; there are no generically rank-deficient assignments. It can still vanish at an isolated phase, which remains in the calculation.

## A root test that includes singular phases

Put \(C=\operatorname{adj}\binom{x^\top}{y^\top}(c,d)^\top\) and \(Z=NC+E W\Delta\). For any actual solution, **including \(E=0\)**, the adjugate identity gives \(C=EU\) and hence \(Z=EDV\). In particular at a singular phase the numerators \(C,Z\) necessarily vanish even if the radial equations have nontrivial freedom. Therefore the following three scalar polynomials must all vanish, with no division by \(E\):
\[
\begin{aligned}
 &|C|^2-4E\{A_p\cdot C+E(J_a-T^2)\},\\
 &|Z|^2-4ED\{A_q\cdot Z+ED(J_b-T^2)\},\\
 &(DC_x-Z_x)^2+(DC_y+Z_y)^2-4(EDT)^2 .
\end{aligned}
\]
The signs in the last line reflect \(Q'\) back across the anchor bisector before testing \(|P-Q|=1\). Removing phase factors \(t,1\pm t,1+t^2\) and factors of \(D\) is safe on the physical interval.

The exact common-gcd computation can first reject coprime cases modulo the prime \(65521\), but only with full-degree reductions. A primitive common factor over the rationals would retain its degree at such a prime, so this shortcut cannot remove an actual phase. The optional `--no-modular` argument disables it. The checker forms each remaining exact gcd, takes its square-free part and splits its factors by gcd with \(E\), thereby checking both the regular and singular phase sets separately.

The phase interval is essential. Both endpoints lie at distance at most \(2\sin(3u)<6u\) from their respective old-hit anchors; those two anchors are also at distance at most \(2\sin(3u)<6u\). Thus \(1=|P-Q|<18u\), and \(t=\tan(u/2)>u/2>1/36\). Conversely \(u/2<\pi/36\), so \(t<9/100\) by the same elementary tangent bound as the earlier AP4 packets. The physical interval is contained in the open rational interval \((1/36,9/100)\).

Of the 2,634 assignments, 105 leave a nonconstant common gcd after the safe factor removals. Exact rational root isolation shows **zero** real roots in \((1/36,9/100)\) among both the regular and singular parts. No coordinate approximations or extension-point tests are needed. This exhausts the remaining noncontact \((1,1)\) branch, not the contact-dependent AP4 branches.

**Replay.** `python ap4-noncontact-one-one.py | diff -u ap4-noncontact-one-one-replay.txt -`, Python 3 with SymPy 1.14.
