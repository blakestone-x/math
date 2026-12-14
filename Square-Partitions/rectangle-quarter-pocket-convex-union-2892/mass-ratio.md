# A separate convex-domain mass-ratio comparison

**Separate quantitative proposition.** Suppose $U$ is bounded open convex, contained in an open quadrant based at $O$, and contains its open quarter disk $D$ of radius $r$ at $O$. Let $A=|D|$ and $M=|U|-A>0$. If
\[
                      M\le(\pi^2/4-1)A,                                  \tag{1}
\]
then some subset of $U$ of area $A$ has relative perimeter strictly less than $\sqrt{\pi A}$. Indeed $I_U$ is symmetric and nondecreasing up to half-volume by complement symmetry and the squared-profile concavity of arbitrary convex bodies in [Ritoré–Vernadakis, Corollary 4.2][rv]. By [Esposito–Ferone–Kawohl–Nitsch–Trombetti, Theorem 1.1][efknt], its half-volume value is below $2\sqrt{(A+M)/\pi}$: the strict equality case is a disk, and $U$ has the original right-angle vertex because it contains $D$ within that supporting quadrant. Thus
\[
 I_U(A)\le I_U((A+M)/2)<2\sqrt{(A+M)/\pi}\le\sqrt{\pi A}
\]
by (1), including equality in the mass threshold. A strict bound on an infimum supplies the claimed competitor. This proposition allows any convex $U$ with the stated containment, but does not extend to arbitrary nonconvex $U$.


This proposition is not used in the [regular-chamber theorem](theorem.md), where convexity is ruled out irrespective of the area ratio by a different argument. The threshold here is not asserted optimal for arbitrary convex domains.

[rv]: https://www.ugr.es/~ritore/preprints/convex_bodies-9.pdf#page=15
[efknt]: https://cvgmt.sns.it/media/doc/paper/556/EFKNT.pdf#page=3
