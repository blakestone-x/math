# Reflected AP4 crossings with incomplete palettes: 59 real phase rows

Normalize the diameter to one. Assume a degree-four vertex \(O=0\) whose four neighbors have arguments \(-3u,-u,u,3u\), where \(0<u<\pi/18\), and a **reflected true crossing** \(P Q\), meaning reflection through the bisector of this short arc interchanges its two endpoints. Write \(P=(h,-1/2)\), \(Q=(h,1/2)\), where \(0<h<\sqrt3/2\). Let \(S_j=4\sin^2(ju)\), \(j=1,2,3\), and let the four old labels be \(S_1<S_2<S_3<1\). Write \(\gamma_k=(-3+2k)u\) for \(0\le k\le3\). The four squared incidences from \(P\) to the anchors are
\[
 F_k=\tfrac54+h^2-2h\cos\gamma_k+\sin\gamma_k,\qquad
 \rho=|P-O|^2=h^2+\tfrac14 .
\]
Because the chord is a true crossing, these four incidences strictly increase. Every distance among the seven references is old, one of the four \(F_k\), or \(\rho\).

**Proposition.** All reflected AP4 supports determining fewer than eight squared distances among their seven references have at most 59 real phase rows from the explicit ledger below, before checking the remaining support geometry. Each row has at most two possible \(h\) values. This does not itself exclude extensions in these rows.

An old arc incidence means \(F_k=L\) where \(L\) is old. The four \(F_k\) are distinct, so if none is old these four provide the complete novel palette already. If exactly one is old, an incomplete palette requires \(\rho\) to equal an old label or another \(F_k\), since otherwise the three novel arc labels plus the radial label complete the palette. The remaining case has at least two old arc incidences.

If the far incidence \(F_3\) is old, it must be one: its vertical distance alone is \(1/2+\sin(3u)>2\sin(3u)\), exceeding the largest old nonunit length. Also \(F_2>S_1\), since its vertical distance is \(1/2+\sin u>2\sin u\). Finally \(\rho>1/4>S_1\) and \(\rho<1\). Thus the possible \(k,L\) choices in ascending-index order are \(k=0,1\) with \(L=S_1,S_2,S_3\); \(k=2\) with \(L=S_2,S_3\); and \(k=3\) with \(L=1\).

For two old hits \(F_k=L_k,F_l=L_l\) with \(k<l\), require \(L_k<L_l\). The difference gives
\[
 2h(\cos\gamma_l-\cos\gamma_k)=L_k-L_l+\sin\gamma_l-\sin\gamma_k .
\]
The 17 pairs thereby give a single equation in the phase if the cosines are equal, and otherwise express \(h\) rationally in the phase. In the former case the original old incidence is still quadratic in \(h\). In the latter case substitute \(h\) into \(F_k=L_k\) and clear denominators. Neither type yields an identically vanishing condition: the right hand side has a nonzero first-order term near \(u=0\) (or a nonzero constant term when one old hit is the diameter). When the left coefficient is not identically zero, it is of exact order two near \(u=0\), so the substituted \(h\) diverges and cannot satisfy \(F_k=L_k\) identically.

For exactly one old hit \(F_k=L_k\) and \(\rho=S_m\) with \(m=2,3\), solve
\[
 h=\frac{1+S_m+\sin\gamma_k-L_k}{2\cos\gamma_k}
\]
and substitute into \(h^2=S_m-1/4\). This is not an identity since the latter right hand side tends to \(-1/4\) at phase zero while the rational \(h\) is real. For \(\rho=F_l\) with \(l\ne k\) solve \(h=(1+\sin\gamma_l)/(2\cos\gamma_l)\) and substitute into \(F_k=L_k\). This is not an identity because the substituted left hand side tends to \(1/2\) and \(L_k\) tends to zero or one. This gives 45 further assignments.

Set \(t=\tan(u/2)\); the actual range lies in \(0<t<9/100\). Indeed \(u/2<\pi/36<11/126\) and \(\tan x\le x/(1-x^2/2)\) in that range. The companion exact checker forms the univariate polynomials using common denominator \((1+t^2)^3\) for the needed sines and cosines. It discards only factors with no roots in this overinclusive interval, and retains every real root of each surviving irreducible polynomial by Sturm counting. The root totals count multiplicity across distinct support assignments, not multiplicity within the polynomial.

| Scope | Assignments | Phase factors in scope | Assignment/factor incidences | Real phase rows |
|---|---:|---:|---:|---:|
| Two old arc hits selected | 17 | 15 | 20 | 23 |
| One old arc hit, no new radial label | 45 | 28 | 36 | 36 |

Their union has 38 irreducible phase factors of degrees at most 24. The explicitly indexed polynomials in the checker define the finite support phases without choosing any missing distance labels.

**Replay.** Run `python reflected-incomplete-phases.py | diff -u reflected-incomplete-phases-replay.txt -` with Python 3 and SymPy 1.14.
