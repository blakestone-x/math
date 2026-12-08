# Triple-antipodal six-circle core: finite seven-chord reduction

Let a planar set with at most eight distinct distances contain the six unit-circle points \(\{\pm v_0,\pm v_1,\pm v_2\}\). Suppose their own seven squared distances are all distinct as palette entries, namely \(4,2\pm a,2\pm b,2\pm c\), where \(a=2v_0\cdot v_1\), \(b=2v_0\cdot v_2\), and \(c=2v_1\cdot v_2\). The distinctness hypothesis here is exactly the seven-old subcase, not merely the existence of six antipodal anchors.

There is an explicitly generated finite set \(\mathcal E\) of angular parameters such that outside \(\mathcal E\) there are **at most three off-circle points**: the center, and at most one noncentral opposite pair. Every pair in \(\mathcal E\) has simultaneous algebraic degree at most 54. This statement does not exclude the finite exceptions.

## Rational angular chart and pins

The determinant of the three unit vectors' Gram matrix gives \(a^2+b^2+c^2-abc=4\). As \(b\ne2\), set
\[
q=\frac{c-a}{b-2},\qquad D=1+q^2-aq,\qquad
b=2+\frac{a^2-4}{D},\quad c=a+\frac{q(a^2-4)}{D}.
\]
Here \(|a|<2\) and \(D>0\) in the real angular domain. In the exact checker, \(O_j\) are the seven palette values multiplied by \(D\), and \(T_{ij}=2(v_i\cdot v_j)D\). The three Gram denominators \(4D^2-T_{ij}^2\), the old colors, and their differences cannot vanish on a physical fiber.

Write \(A=1+\|w\|^2\) and \(L_i=4w\cdot v_i\). The squared distances to \(\pm v_i\) are \(A\mp L_i/2\). For noncentral \(w\), a prescribed squared distance can occur at at most two of the six anchors, because distinct circles meet at most twice. Consequently at least one antipodal pair has two old colors. We exclude the center, which contributes at most one point; an extra point on the anchor circle is not counted here. If an old pair has scaled colors \(d,e\), write \(B=d+e\) and \(P=e-d\); then \(2A=B/D\) and \(L_i=P/D\). A formally complementary old pair forces \(B=4D\), hence \(w\) on the circle, and is omitted. At a physical noncentral off-circle point we likewise have \(B\notin\{2D,4D\}\).

**I. At least two entirely old antipodal pairs.** Fix them as \(i,j\), with \(k\) the remaining axis. Inversion \(w\mapsto-w\) permits the first pair to be index-oriented. Write \(B',Q\) for the second pair's scaled sum and difference. Put \(T=T_{ij},R=T_{ik},S=T_{jk}\), and \(H=4D^2-T^2\). Inverting the two-anchor Gram matrix gives the necessary and sufficient norm and projection equations
\[
 B=B',\quad D(P^2+Q^2)-TPQ=2(B-2D)H,\qquad
 (L_i,L_j,L_k)=\frac{(HP,HQ,Z)}{DH}
\]
where \(Z=(2DR-TS)P+(2DS-TR)Q\). If the remaining pair has an old color \(O_\ell/D\), then \((B-2O_\ell)H\pm Z=0\); the other value is \((B-O_\ell)/D\). If neither is old, the two must both equal the one new value, so \(Z=0\), and the extra color is \(B/(2D)\). If both values are old, no new-color restriction is imposed.

**II. Exactly one entirely old antipodal pair.** Each of the other pairs \(i,j\) contains the same new color \(n\). The two radii pairs have the same sum \(2A\), so their other color is also identical, and \(L_j=\epsilon L_i\) for \(\epsilon\in\{-1,1\}\). The noncentral point \(w\) lies along \(v_i+\epsilon v_j\), because that vector is perpendicular to \(v_i-\epsilon v_j\), and the latter is nonzero. Put \(H=R+\epsilon S\), \(J=2D+\epsilon T\), with \(T,R,S\) as before. We have \(H\ne0\) because the signed old trace colors are distinct. The entirely old pair \(k\) has nonzero width \(P/D\); orient \(w\) to make its first index smaller. Write \(w=\lambda(v_i+\epsilon v_j)\). Then \(\lambda=P/(2H)\) and \(\|w\|^2=P^2J/(4DH^2)\). Since \(2(1+\|w\|^2)=B/D\), the norm guard has no additional factor of \(D\) on the left. Now
\[
P^2J=2(B-2D)H^2,\qquad
(L_i,L_j,L_k)=\frac{(JP,\epsilon JP,HP)}{DH}.
\]
The shared new color leaves one old color \(O_\ell/D\) in each of the repeated pairs, so \((B-2O_\ell)H\pm JP=0\), and the other value is \(n=(B-O_\ell)/D\). These are all possibilities, including at special finite angular parameters.

## Exact exceptional set

Run \(\texttt{python verify_six_circle_antipodal_seven_chord_reduction_v2.py}\) using SymPy. The checker enumerates the finite palette labels in both cases and factors a nonzero initial equation for each pin over \(\mathbb Q[q,a]\). It drops factors on which a mandatory nonzero physical denominator or palette constraint vanishes. For every retained irreducible factor \(f\), each required equality either holds identically modulo \(f\), or the pin requires the isolated intersection of \(f=0\) with a polynomial \(g=0\) nonzero modulo \(f\). Capturing the first failed equality for each clause is sufficient, since every feasible point satisfies all its equalities. A constant nonzero remainder cannot yield an intersection. The 12 curve records obtained by all identities each describe exactly one opposite pin orbit and one prescribed extra color. More generally the checker groups any same-curve records by equal opposite pin coordinates and by the **same extra value** at that point, recording any accidental nonidentical extra-color equality as another isolated intersection. The two fixed projections \((L_0,L_1)\) determine \(w\) uniquely.

The exception ledger is a union of 3,326 pairs of polynomials with no common component; the largest degree product is 54. Irreducibility over \(\mathbb Q\) and \(g\) nonzero modulo \(f\) suffice even after extending coefficients to \(\mathbb C\): a common absolute component has its full conjugate orbit in both rational polynomials, which would force \(f\mid g\). Equivalently a Bezout identity in \(\mathbb Q(a)[q]\) gives the same assertion when \(f\) is nonvertical; a vertical absolute component would give a shared minimal polynomial in \(a\). Bézout bounds the number of geometric intersection points by the degree product. Each coordinate pair is algebraic, and its Galois conjugates remain in that intersection; separability gives the claimed simultaneous degree bound. Away from the ledger, every feasible noncentral point comes from a generic curve record, and two distinct curves can only both contribute at their own isolated intersections. The checker also adds all such curve-to-curve intersections; no pairwise outsider-distance constraint is needed for this reduction.
