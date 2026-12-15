# Actual-cut low-deficit forests with seven outside sites (3258)

Normalize the three largest original distances to \(D>1>d\), let \(p=D^2-1,\delta=1-d^2\), and assume the original diameter graph has \(h\ge3\) edge-bearing tree components including a nonstar, there is an actual cut, and there is no actual selected seam. Set \(s=|S\setminus(A\cup C)|\), \(\rho=\mu(1)-n\), and assume \(\delta\le2p/3\). Under these literal hypotheses:

* For \(h=3,s\le7\), the original diameter and at least one of \(1,d\) are rare. No rank-side, matching, genuine vacancy, retained long path, or order restriction is necessary for this row.
* For \(h\ge4\), at \(n=25\) or \(26\) and an original retained path of order \(R\ge8\), the same follows for any \(s\). Consequently both rows apply at orders 25/26 in the weak band with real cuts, \(R\ge8,s\le7\); the weak original-minimum condition supplies no selected seam exactly as in 3221. Do not convert this to a proof outside low deficit.
* If \(h=3,s=8\) and both \(1,d\) are rich, the necessary original roster is recorded below; it is not excluded here.

Proof: the forest diameter is rare, so assume \(\rho\ge1,\ \mu(d)-n\ge1\). Write \(q,g\) for occupied jumps and cut components, \(\beta\) for multiedge components, \(a_\star\) for the original multiedge stars, \(b\) for missing original switches/vacant legs, \(w=\sum w_g\) for missing occupied arms, \(i\) for pins, \(j\) for ordinary doubles, and \(u\) for original omitted leaves. Thus \(g\ge q\ge1,\beta-a_\star\ge1\). Every count is taken before deleting any point. In [2678 (1)][T] use its \(k=h,a=a_\star,\beta_T=h-\beta,r'=\rho,Z=0\), with \(\gamma\le b_{\rm leg}/2\le b/2\). The printed sufficient condition \(\rho\ge h-\beta\) excludes cases with at most one bare for \(h=3\); it also excludes two bares with \(\rho\ge2\). Hence \(h=3\) can fail only with two bares, one nonstar, \(a_\star=0,\beta=1,\rho=1\). The right side of 2678 for \(\mu(d)-n\) is then
\[
 1-(b-\gamma)-(L-L_{\rm pool})-\Delta_*-2\ell_{\rm steps}
       -\sum_{\rm occupied}|w_g-2|-C_1 .
\]
The printed definitions guarantee every displayed saving nonnegative; integrality and \(\mu(d)-n\ge1\) force each zero. In particular \(b=\gamma=0\) and \(w_g=2\) at each actual occupied jump. Then \(k_{3202}=b+w=2q\) and [3202 (1)][S] yields
\[
 1\le\mu(d)-n\le s-q-2g-4-i-L-\Delta
                    \le s-3q-4\le s-7 .
\]
This gives the first claim without using the 3221 rank-side lemma.

For \(h\ge4\), before the positive-\(u\) coarse substitution, [3202 (4),(5)][S] give
\[
 \mu(d)-n\le s+q-g-\beta-\rho-2h+a_\star+u-L-\Delta .
\]
Here \(s+u=n-c-t\), where \(t\ge R+2(h-1)\) is the count of retained actives and \(c=|C|\ge2\). Using \(q-g\le0,a_\star-\beta\le-1,-\rho\le-1\) gives \(n-c-R-4h\le0\) when \(n\le26,\,R\ge8,h\ge4\). This is the exact n25/26 h≥4 no-rank argument of [3221][R]; its printed corollary places \(s\le6\) on the combined h3 and h≥4 statement, but its h≥4 argument itself uses no \(s\)-cap.

If \(h=3,s=8\), all inequalities in the preceding h3 bound are equalities. Thus \(q=g=1,\ i=L=\Delta=0,\ b=0,\ w=2,\ \mu(d)=n+1\) and the 2678 savings also vanish; in particular there is no simultaneous step, so the sole occupied cut group is a genuine connected single-coordinate staircase (a singleton cut remains possible). The uncoarsened 3202 bound above becomes \(1\le u\). The actual unit identity gives \(1=j+2-1-1-u-2=j-2-u\), hence \(j=u+3\le4\), so \(u=1,j=4\). Therefore both distinct genuine vacancies have both ordinary doubles and all actual crossed legs; no missing switch, pin or additional omitted leaf is present. The sole omitted leaf has a pivot with at least one nonleaf extreme mate by \(\Delta=0\). For \(n=25,26,\ R\ge8\), the retained actives number exactly \(R+4\), so \(c=n-R-13\ge2\): \(R\in\{8,9,10\}\) at 25, or \(R\in\{8,9,10,11\}\) at 26. These are only necessary conditions, not claimed configurations.

[T]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[S]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[R]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
