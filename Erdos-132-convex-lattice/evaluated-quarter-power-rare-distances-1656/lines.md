# An explicit rich-point inequality for real lines in three dimensions

Consider $L\ge1$ distinct real affine lines in $\mathbb R^3$. Suppose that, among their complex extensions in $\mathbb C^3$, no plane contains more than $4\sqrt L$ lines and no quadric more than $8\sqrt L$. Suppose no real point is incident to more than $2\sqrt L$ lines. For every integer $k\ge2$ the number $N$ of real points incident to at least $k$ lines satisfies
$$
N\le 2^{27}L^{3/2}/k^2 .
\tag{L1}
$$
This is an evaluated variant of the [Guth–Katz rich-point bound](https://arxiv.org/pdf/1011.4105v3). We use their finite polynomial bisection and critical/flat line bounds, with a single application of a multiplicity estimate to all exceptional lines. We give the details because a bound with an unknown dependence on the plane or quadric cap would not justify the numerical transfer.

## 1. Precise external inputs

* [Kollár, *Szemerédi–Trotter-type theorems in dimension 3*, arXiv:1405.2243v3, Definition 1 (1.1) and Theorem 6, pp. 1–2](https://arxiv.org/pdf/1405.2243v3#page=2) ([published version](https://doi.org/10.1016/j.aim.2014.11.014)). For $s$ distinct lines in $\mathbb C^3$, if no plane has more than $c\sqrt s$ and no quadric more than $2c\sqrt s$ of them, the sum of $r(x)-1$ over points incident to $r(x)\ge2$ such lines is at most
$$
(29.1+c/2)s^{3/2}.
$$
The dependence here is **linear in $c$**, and the sum does **not** count pairs of lines. For any subfamily of $1\le s\le L$ lines in the present problem we can use $c=4\sqrt{L/s}$. It follows that for **any** $N$ real points, the incidences with that subfamily satisfy
$$
I\le N+29.1s^{3/2}+2s\sqrt L\le N+32s\sqrt L .
\tag{L2}
$$
Each incident point contributes at most one incidence besides the counted excess. The same upper bound is immediate for $s=0$.

* [Guth and Katz, arXiv:1011.4105v3, Corollary 4.4, p. 20](https://arxiv.org/pdf/1011.4105v3#page=20) ([published version](https://annals.math.princeton.edu/2015/181-1/p02)). Any family of at most $\binom{b+3}{3}-1$ finite point sets in $\mathbb R^3$ can be simultaneously bisected by a nonzero polynomial of degree at most $b$: for each set, each strict sign gets at most half the points. Fewer sets can be padded by empty sets.
* [Guth and Katz, same version, Lemmas 4.19 and 4.21, pp. 29–30](https://arxiv.org/pdf/1011.4105v3#page=29), citing [Elekes, Kaplan and Sharir](https://doi.org/10.1016/j.jcta.2010.11.008). For a squarefree polynomial of degree at most $d$, there are at most $d^2$ critical lines in its zero set. With no planar component there are at most $3d^2$ flat lines. A critical line has vanishing gradient throughout; a flat line is noncritical and has zero second fundamental form at every regular point of the line.
* In any sign cell we use the planar line incidence bound $I\le16((ab)^{2/3}+a+b)$ on $a$ points and $b$ lines from [batch 1651, occupancy (A1)](../effective-rare-distance-biclique-transfer-1651/occupancy.md#1-crossings). Generic linear projection preserves the distinctness of any finite family of points and of any finite family of lines and loses no incidences. To see this, avoid directions parallel to a line or point difference, and directions in the common plane of any two distinct coplanar lines. Two skew lines cannot have the same projected line since its preimage is a plane.

## 2. Off the partition surface

Write $P$ for the $N$ points in (L1), finite since every such point is a pairwise intersection. By (L2), or directly Kollár on the full family,
$$
(k-1)N\le32L^{3/2}.
$$
This proves (L1) for $k<40$. For $k>2\sqrt L$ there is nothing to prove. Hence suppose $40\le k\le2\sqrt L$ and $N>0$.

Let $S=2^u$ be the least power of two with nonnegative integral exponent at least $\sqrt L/k$. Then
$$
\sqrt L/k\le S\le2\sqrt L/k.
$$
Bisect $P$ for $3u$ rounds by the finite bisection theorem. At stage $j=0,\dots,3u-1$ bisect all $2^j$ strict-sign subsets simultaneously, using degree at most $\lceil(6\cdot2^j)^{1/3}\rceil\le3\cdot2^{j/3}$. The binomial dimension condition holds since $\binom{b+3}{3}-1\ge b^3/6$. The sum of the degrees is at most $12S$ by the geometric series, since $2^{1/3}>5/4$. Let $p$ be the squarefree product of the distinct irreducible real factors of all bisectors; for no rounds use $p=1$. Its zero set is the union of their zero sets and $d=\deg p\le12S$.

The $S^3$ **strict sign classes of the original bisectors**, not necessarily connected cells, have at most $N/S^3$ points each. A line not contained in $Z(p)$ visits at most $d+1$ such classes, since the signs are constant between successive roots. No contained line visits any. Write $n_i,l_i$ for the point and line counts of the classes. Then $\sum n_i\le N,\ \sum l_i\le13LS$. Using the projected planar bound and Hölder,
$$
\begin{aligned}
I_{\rm off}
&\le 16\left((N/S^3)^{2/3}\sum_i l_i^{2/3}+N+13LS\right)\\
&\le 128 N^{2/3} L^{2/3} S^{-1/3}+16N+208LS ,
\end{aligned}
\tag{L3}
$$
since $\sum_i l_i^{2/3}\le S(13LS)^{2/3}$.

## 3. On the partition surface

Lines not contained in $Z(p)$ account for at most $dL$ incidences on the surface by univariate restriction. Factor $p$ as its linear factors times a squarefree $q$ without linear factors; in particular $Z(q)$ has no planar component. If $q$ is constant its line families below are empty. Among the contained lines set aside:

1. every line in any plane factor of $p$;
2. every critical or flat line of $Z(q)$.

Every other contained line is in $Z(q)$, since on a line the product of univariate polynomials is identically zero only when one factor is. The total number $s$ of set-aside lines, counting a line only once, satisfies
$$
s\le\min(L,4d\sqrt L+4d^2)\le 8d\sqrt L .
$$
Indeed there are at most $d$ plane components with at most $4\sqrt L$ lines each, and the other two counts follow from §1. The second inequality uses the second bound for $d\le\sqrt L$ and the first otherwise. By (L2) their incidences cost at most $N+256dL$.

To bound the remaining contained lines, consider any point on three of them. At that point either $\nabla q=0$ or the three distinct line directions are tangent to $Z(q)$ and the quadratic form of the Hessian vanishes on all three directions, by restricting $q$ to each line. A quadratic form on the two-dimensional tangent plane vanishing on three distinct directions vanishes identically. Thus, in either case, all nine polynomials
$$
(e_i\times\nabla q)^T(\operatorname{Hess}q)(e_j\times\nabla q),\qquad 1\le i,j\le3 ,
$$
vanish, for the three coordinate unit vectors $e_i$. Each has degree at most $3d$. They cannot all vanish identically on any one remaining line: it is not critical, and at every regular point the vectors $e_i\times\nabla q$ span the tangent plane, where vanishing would imply flatness. In fact the second fundamental form there is the Hessian restricted to that plane divided by the gradient norm, up to sign. Each remaining line therefore contains at most $3d$ such multiple points. At all other points there are at most two incidences from the remaining lines.

Consequently
$$
I_{\rm on}\le dL+(N+256dL)+(2N+3dL)=3N+260dL .
\tag{L4}
$$
This handles lines on ruled surfaces too: it does not require an upper bound on **all** the lines of a nonplanar ruled surface, only on critical and flat lines. No assumption of irreducibility of $Z(q)$ is needed.

## 4. Combination

By (L3), (L4) and $d\le12S$,
$$
kN\le128N^{2/3}L^{2/3}S^{-1/3}+20N+2^{12}LS.
$$
For $k\ge40$ either the first term or the last is at least $kN/4$. Accordingly,
$$
N\le 2^{27} L^2/(Sk^3)
\quad\text{or}\quad
N\le 2^{14}LS/k .
$$
Substitute the lower bound on $S$ in the first case and the upper bound in the second to get (L1).
