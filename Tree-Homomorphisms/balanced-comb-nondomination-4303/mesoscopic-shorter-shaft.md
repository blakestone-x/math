# A mesoscopic shorter shaft still obstructs domination

For fixed integer \(K\ge1\), give hub \(X\) two shafts of lengths \(K(h_j+1)\), \(j=1,2\), with a pendant tooth at each depth \(K,2K,\ldots,h_jK\). Join \(X\) to hub \(Y\), which has \(n=h_1+h_2\) balancing leaves. Let \(E=(K+2)n+2K+1\) and let \(s=\min_j K(h_j+1)\). There exist constants \(A_K,m_K\) such that for every odd \(m\ge m_K\), if
\[
s\ge A_K\sqrt m,\qquad m\le E\le m+\frac{s}{1000(K+2)},
\]
then this comb does not dominate the \(m\)-edge path. In particular the short shaft can have \(s=o(m)\) and \(s/\sqrt m\to\infty\). This is genuine finite-host nondomination, not a comparison only in a limit or at fixed positive proportions. It does not settle the smaller short-shaft regime or the universal linear threshold.

Use the reflection-folded exact certificate of [4281](https://github.com/blakestone-x/math/blob/75a9ccf491269bd525366b7e030e75d24e0c1c69/Tree-Homomorphisms/folded-boundary-layer-4281/theorem.md) derived from Behague–Crudele–Noel–Simbaqueba [Theorem 2.15](https://arxiv.org/html/2305.16542v2). Suppose a certificate exists. Write \(F\) for the step CDF of the folded level at \(Y\) divided by \(m\), and \(G_1,G_2\) for the tip CDFs, shorter shaft first. Set \(I_U(t)=\int_0^t U(x)\,dx\), \(e=E/m\), \(\epsilon=e-1\), \(\ell=s/m\), \(\beta=n/m\), \(\alpha=K\beta/(K+1)\), \(C=2-4\beta+2\alpha\), and \(d=2+2/K\). The pointwise aggregate degree-bound is \(4e/m\) after dividing degrees by \(m\) (endpoint level 0 carries half). Comparing the whole balancing star with the hub, whose leaves differ from its level by at most \(1/m\), yields uniformly
\[
 F(b)-F(a)\le 3(K+2)(b-a)+O_K(1/m)\quad (0\le a\le b\le1/2).
\]
Indeed the event \(Y/m\in(a,b]\) forces the entire star into \((a-1/m,b+1/m]\), so apply the degree bound to that interval and divide by the star degree \((2n+1)/m\). Each level at \(Y\) has probability \(O_K(1/m)\), so the CDF of \(X\) differs from \(F\) by \(O_K(1/m)\) uniformly. The tip distance gives \(G_1(t)\le F(t+\ell+1/m)\) below the upper level.

Use the [4297 weighted packet inequality](https://github.com/blakestone-x/math/blob/75a9ccf491269bd525366b7e030e75d24e0c1c69/Tree-Homomorphisms/hub-tip-localization-4297/theorem.md). Its argument needs neither equal shaft lengths nor even tooth spacing: the \(K\)-site packets are disjoint, use degree \(2K+2\) each and have paths of length at most \(K\) to their roots, as in the [4308 unequal-shaft extension](https://github.com/blakestone-x/math/blob/75a9ccf491269bd525366b7e030e75d24e0c1c69/Tree-Homomorphisms/balanced-comb-nondomination-4303/unequal-shafts.md). For \(q\) full initial cuts use uniform weights, total variation \(2/q\), and multiply by \(q/m^2\). The normalized prefixes become their exact step integrals at \(t=q/m\); the hub average contributes \(\alpha F(t)-2\alpha t+O_K(1/m)\), since \(qC_Y/m=F((q-1)/m)\). The remainder is \(O_K((1+E/q)q/m^2)=O_K(1/m)\), uniformly even if \(t\to0\). The contributions of \(X,Y\) cancel to this precision. Rounding \(mt\) changes integrals by at most \(1/m\) and \(F\) by \(O_K(1/m)\). Thus at all \(0<t<1/2-O(1/m)\) with \(mt\ge1\),
\[
 I_{G_1}(t)+I_{G_2}(t)+\alpha F(t)\ge Ct-O_K(1/m).\tag{1}
\]

For each shaft count the tip cone of spatial length \(t\) when \(t\le\ell\); at \(t\le\ell/2\) also count the hub cone of spatial length \(t\). A site of distance \(j\) edges from an endpoint must lie in the level prefix \(t\) whenever the endpoint lies in \(t-j/m\); for the associated pendant tooth use an additional unit of distance. After omitting the hubs themselves the contributions are disjoint, except at most one spatial midpoint packet per shaft, whose degrees are \(O_K(1)\). The normalized degree-weighted contribution on a cone from endpoint CDF \(U\) is at least \(d I_U(t)-O_K(1/m)\), uniformly in \(t,U\): use the periodic weights 2 for ordinary shaft positions plus 2 at every \(K\)-th tooth-parent position, omitting up to \(O_K(1)\) terminal positions. Under any monotone bounded sampled CDF, the difference of these periodic weights from their mean \(d\) has sum \(O_K(1)\) by summation by parts. The unit distance adjustment for the tooth costs another \(O(1)\) unnormalized by telescoping a shifted monotone sample. The sum-to-integral error is at most a constant times \(1/m\), regardless of tip atoms. Shaft-hub cones use the \(X\) CDF, replaced by \(F\) with \(O_K(1/m)\) error. The star at \(Y\) contributes \(2\beta F(t)+O_K(1/m)\) in that normalization, separately. The full capacity is \(4et+O_K(1/m)\), including rounding to levels. Divide by \(d\) and note \(2\beta/d=\alpha\), \(4e/d=C+2\epsilon+O_K(1/m)\). This yields
\[
 I_{G_1}(t)+I_{G_2}(t)+\alpha F(t)\le(C+2\epsilon)t+O_K(1/m)\quad(0<t\le\ell),\tag{2}
\]
and the same inequality with \(2I_F(t)\) added on the left for \(t\le\ell/2\).
 
At \(t=\ell/2\) subtract (1) from this latter bound. Monotonicity gives \(F(\ell/4)\le2\epsilon+O_K(1/(m\ell))\). Put \(\zeta=1/[100(K+2)]\) and \(t_0=\zeta\ell\). By (1),
\[
 G_1(t_0)+G_2(t_0)\ge C-\frac{2\alpha\epsilon}{\zeta\ell}-O_K(1/(m\ell^2)).\tag{3}
\]
The monotone tip CDFs each obey \(I_{G_j}(\ell)\ge(\ell-t_0)G_j(t_0)\). Put these in (2), then use (3) to obtain
\[
 F(\ell)\le \frac C\alpha t_0+\frac {2\epsilon\ell}{\alpha}+\frac{2\epsilon}{\zeta}+O_K(1/(m\ell)).
\]
The range \(\ell+t_0+1/m<1/2\) holds for large \(m\). First \(E\ge 2s\) and \(E\le m+s/[1000(K+2)]\) imply \(\ell<1\). Then use \(\ell\le eK/[2(K+2)]+O_K(1/m)\) and \(e\le1+1/[1000(K+2)]\). The short tip satisfies \(G_1(t_0)\le F(\ell)+3(K+2)t_0+O_K(1/m)\), whereas \(G_2\le1\). For the moment take \(K\ge2\). For large \(m\) we have \(1/[2(K+2)]\le\alpha\le2/(K+2)\) and \(1.332<C<2\). From \(\epsilon\le\ell/[1000(K+2)]\) and \(\ell<1/2\), the lower bound (3) is at least \(1.232-O_K(1/(m\ell^2))\); the upper bound from the short tip plus one is at most \(1+.035+.001+.1+O_K(1/(m\ell))\). These are incompatible for \(m\ell^2=s^2/m\) above a suitable \(K\)-dependent constant. Exact forest LP duality yields a strictly separating finite host. This is a quantitative mesoscopic use of the two-end cone argument, not an external review or universal lower-bound improvement.


**Spacing one.** For \(K=1\), \(\alpha=(E-3)/(6m)\) is between .16 and .17 for large \(m\), and \(C=2-e+O(1/m)\). The two shaft lengths sum to \((E+3)/(3m)\) after normalization, so \(\ell\le .17\) and the long length \(b\le .34\), and \(t_0\le .0006\). Retain \(\epsilon\le\ell/3000\), \(\zeta=1/300\). The loss term \(2\alpha\epsilon/(\zeta\ell)\) in (3) is at most .034. The same short-tip upper bound as above is \((C/\alpha+9)t_0+2\epsilon\ell/\alpha+2\epsilon/\zeta+O(1/(m\ell))<.045+O(1/(m\ell))\); the first three terms are less than .01, .001 and .034 respectively. Since \(C>.999\), (3) forces \(G_2(t_0)\ge .9\) when \(m\ell^2\) is sufficiently large. At \(t=b\) count just the long tip cone and the star at \(Y\), valid even though \(b>\ell\). As \(4e/d=e\) at \(K=1\), this gives \(\alpha F(b)\le eb-(b-t_0)G_2(t_0)+O(1/m)\), hence \(F(b)<.22+O(1/m)\) using \(e<1.001\), \(b\le.34\), and \(t_0\le.0006\). The long-tip distance bound \(G_2(t_0)\le F(b+t_0+1/m)\le F(b)+9t_0+O(1/m)\) contradicts \(G_2(t_0)\ge.9\). The theorem therefore holds for every positive integer spacing.


An independent internal audit reconstructed the uniform cut and periodic cone errors, the strict constants for spacings at least two, and the long-tip capacity estimate for spacing one. No external review.