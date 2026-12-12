# No reflected AP4 crossing with a complete seven-point palette

**Proposition.** Let the planar set have diameter one and at most eight distances. Suppose it contains a vertex \(O\) of diameter degree exactly four, whose four diameter neighbors have angles \(-3u,-u,u,3u\) about its short-arc bisector, where \(0<u<\pi/18\). Suppose a true crossing \(PQ\) is interchanged by reflection in that bisector, and the seven references \(O,A_0,A_1,A_2,A_3,P,Q\) already realize eight different squared distances. Then the set has at most eleven points. In particular this cannot happen in a seventeen-point counterexample. This result does not assume all true crossings are reflected.

Place \(O=(0,0)\), \(P=(h,-1/2)\), \(Q=(h,1/2)\), where \(0<h<\sqrt3/2\). Use \(\gamma_k=(-3+2k)u\) for \(0\le k\le3\), old squared levels \(S_j=4\sin^2(ju)\) for \(j=1,2,3\) and \(1\), and the four strictly increasing squared distances from \(P\) to the anchors:
\[
 F_k=\tfrac54+h^2-2h\cos\gamma_k+\sin\gamma_k.
\]
The \(Q\) distances to the anchors are those four values in reverse order. Their common squared radius is \(\rho=h^2+1/4\). Thus there are two possibilities for the four additional levels.

* All four \(F_k\) are novel. Then \(\rho\) must be an old level \(S_j\) for \(j=2,3\), or a novel level \(F_k\). It cannot be \(1\) or \(S_1<1/4\). In the first case \(h^2=S_j-1/4\); in the second \(h=(1+\sin\gamma_k)/(2\cos\gamma_k)\). These are six one-parameter branches, and the proof does not assume discrete support phases.
* Exactly one \(F_k\) is old; the other three and \(\rho\) are novel and distinct. There are nine possible old incidence choices: \(k=0,1\) with \(S_1,S_2,S_3\); \(k=2\) with \(S_2,S_3\); and \(k=3\) with \(1\). In fact \(F_2\) has vertical distance \(1/2+\sin u>2\sin u\), and \(F_3\) has vertical distance \(1/2+\sin3u>2\sin3u\). The vertical distance alone rules out the omitted choices. The assigned equation \(F_k=L\) gives
\[
 (h-\cos\gamma_k)^2=L-(1/2+\sin\gamma_k)^2.
\]
This is another quadratic phase branch.

Two or more old \(F_k\) do not determine four novel values among the references, since \(P,Q\) have the same radius. That case is outside this packet.

## Exact extension test

An additional point \((X,Y)\) has a tuple of four squared distances \((a,b,c,d)\) to the anchors. It satisfies
\[
 \sin u(a-d)=\sin3u(b-c),\quad
 X=\frac{a+d-b-c}{4(\cos u-\cos3u)},\quad
 Y=\frac{b-c}{4\sin u}.
\]
Its radial value \(R\) must satisfy
\[
 R=(b+c)/2-1+2X\cos u=X^2+Y^2.
\]
All eight global label values are known expressions on the specified phase branch. Accordingly the checker tests every eight-label four-tuple, and every palette value of \(R\), against these necessary equations. Each feasible tuple fixes at most one point. The reflected reversal gives the same tests, so only one representative per reversal pair is evaluated; both are counted when a pair passes. A tuple with any label repeated three times is impossible for an additional point: a circle centered away from \(O\) meets the unit anchor circle in at most two points. Tuples of \(P,Q\) are explicitly skipped since they uniquely reconstruct those already counted references. All the remaining references are excluded by their zero arc distance or zero radius.

Set \(t=\tan(u/2)\in(0,9/100)\); the last inequality follows from \(u/2<\pi/36<11/126\), \(\sin x\le x\), and \(\cos x\ge1-x^2/2\). Use
\[
 T=(1+t^2)^3,\quad \sin u=S/T,\quad\cos u=C/T,\quad
 \sin3u=S_3^\ast/T,\quad\cos3u=C_3^\ast/T,\quad K=C-C_3^\ast .
\]
Here the starred symbols are trigonometric numerators, not the old labels. The palette values in each branch are \(v_j/D\), where \(D>0\) in the open interval and the numerators \(v_j\) are rational polynomials, or elements of a quadratic algebra over rational polynomials, depending on the branch. For a selected tuple put
\(A=v_a+v_d-v_b-v_c\), \(B=v_b-v_c\) and \(N=K(v_b+v_c-2D)+AC\), where subscripts denote the palette slots used by the tuple. The three exact conditions checked are
\[
 S(v_a-v_d)-S_3^\ast B=0,\quad
 T^2(A^2S^2+B^2K^2)-8DKS^2N=0,\quad
 N-2Kv_R=0.
\]
In quadratic cases use \(z=Th-C_0\), where \(C_0=0\) for an old radial branch and \(C_0=T\cos\gamma_k\) for an old-arc branch, and \(z^2=H(t)\). The norm of a polynomial pair \(a(t)+b(t)z\) is \(a^2-Hb^2\); its vanishing is necessary, without selecting a real or conjugate branch. The checker asserts that every identically zero norm it encounters has both coefficients zero, so the identity cases are recorded without dropping any continuous possibility.

For nonidentities, intersect the necessary equations by polynomial gcd and exact factorization. Removal of factors \(t,1\pm t,1+t^2\) is harmless on the open phase interval. A modular coprimality shortcut is used only when both degrees are preserved after reduction at the prime \(65521\); a common positive-degree characteristic-zero factor would then have remained after reduction. A conservative root test retains an irreducible factor whenever the coefficients after \(t=9x/(100(1+x))\) and multiplication by \((1+x)^{\deg f}\) have both signs. This test need not recognize every impossibility; a real positive \(x\) root cannot be discarded. At any specified phase, at most one rational irreducible polynomial can vanish, so counting separately over each surviving factor is valid.

For each surviving factor, the checker removes phases where the eight labels are provably not distinct. It then also requires both squared distances from the additional point to \(P,Q\) to lie in the palette. Their expressions are
\[
 R+\rho-2hX+Y,\qquad R+\rho-2hX-Y .
\]
After multiplication by \(4DKS\), and by the additional nonzero rational denominator for \(h\) in the rational branches, these are polynomial equality tests against each palette value. Divisibility by the phase factor is necessary; the norm again gives the conservative test in the quadratic branches. In particular allowing different conjugate choices in different conditions can only overcount, never remove an actual point. Tuples are deduplicated before counting, since different proposed radial slots do not give distinct points with the same four arc distances.

The full replay has no surviving generic tuples. Across the six all-novel arc branches it permits at most one additional point at any phase; across the nine one-old-arc, new-radius branches it permits at most four. Hence the overall bound is \(7+4=11\).

**Replay.** `python reflected-complete.py | diff -u reflected-complete-replay.txt -`, Python 3 with SymPy 1.14. Arguments `arc` and `radial` independently run the first six or last nine rows.
