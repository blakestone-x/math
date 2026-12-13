# Four short pairs per positive site, and a three-shell reduction at a center tie

We first give an annular counting bound, independent of a rarity premise. All lengths count **unordered** pairs. Put
$$
                  C=.8664,\qquad 1.06\le d\le1.932 .
$$
Decimals here and below are exact. In particular $C>\sqrt3/2$.

**Theorem 1.** Let $N\ge10$ points have radii in $[d,d+C]$ about an origin $O$. Suppose every pair has length either one or at least $d$. There are at most $4N$ pairs of length at most $d+C$.

The proof uses a finite, directed-rounding angle certificate, not a rounding of the sites. Its combinatorial core is this: every chord in the count spans at most five cyclic gaps. A five-gap chord forces a missing four-gap chord **at one of the next two starts**, and these two-element sets of candidate starts are disjoint across the five-gap chords.

**Corollary 2 (center tie).** Let $n\ge19$ distinct planar sites have shortest length one and second-shortest distinct length $d$. Suppose $O$ is a site, the least positive radius about $O$ equals $d$, and the greatest radius $R$ satisfies $R-d\le\sqrt3/2$. If at most one realized length occurs on at most $n$ pairs, then:

* the diameter exceeds $R$;
* at most **four distinct lengths** are realized at or below $R$, and there are at most **three positive radii** about $O$;
* if there are three positive radii $d<e<R$, then every length at or below $R$ is one of $1,d,e,R$.

In particular a fourth positive radius, or a fifth realized length at or below $R$, suffices for two rare lengths in this case of [Erdős #132](https://www.erdosproblems.com/132). The reduction itself does not exclude three positive radii.

## 1. Continuous bounds and the angle tables

The rays are distinct since the radial width is less than one. For offsets $x,y\in[0,C]$ and lengths $p\in\{1,d,d+C\}$, let
$$
 F_p(x,y)=2\arcsin\sqrt{\frac{p^2-(x-y)^2}{4(d+x)(d+y)}} .
$$
All three lengths satisfy strict triangle inequalities with the radii since $C<1<d$. This is the minor angle at length $p$, strictly increasing in $p$. All counted pairs have minor angle strictly less than $\pi$; orient such a pair counterclockwise along its minor arc. We will use only consecutive sequences along arcs of angular width less than $\pi$, so directed angles along any of their subarcs are also minor.

Partition the $d$-range into 80 closed boxes $[l,h]$ of length .0109, and the offset interval into 48 closed bins $[a,a+q]$ of length $q=.01805$. Overlapping endpoints are deliberate: choose a bin once for each point. For two bins with left endpoints $a,b$, form the following matrices, measured in units $10^{-4}$ radians. $P,U$ bound $F_1$ below and above, $D$ bounds $F_d$ below, and $H$ bounds $F_{d+C}$ above. These names refer to matrices and $D$ is not a diameter.

* $P$: set $d=h$ and take the least of the four endpoint values of $F_1$. $D$: set $d=l$ and take the least of the four endpoint values of $F_d$. Round each downward. For fixed offsets $F_1$ decreases and $F_d$ is nondecreasing as $d$ increases, the latter by dividing the squared half-sine numerator and denominator by $d^2$. At a fixed $d$ and fixed other radius, the maximum cosine is at an endpoint: as a function of a radius $z$ it is proportional to $z+A/z$, convex for $A\ge0$ and increasing otherwise. Apply this successively to the two radii.
* $U$: use the upper squared half-sine
$$
       \frac{1-\max(0,|a-b|-q)^2}{4(l+a)(l+b)}
$$
and round the angle upward.
* $H$: set $d=l, x=a,y=b$, and round $F_{d+C}$ upward. At fixed $d$, a length as large as both radii gives an angle nonincreasing in each radius, by the cosine rule. For variation in $d$, put $t=d+C,\ u=C-x,\ v=C-y,\ s=u+v$. Differentiating the squared half-sine in $t$, its derivative has the sign of
$$
 2t(t-u)(t-v)-(t^2-(u-v)^2)(2t-s)
            =-s(t-s)^2-(6t-4s)uv\le0
$$
since $s\le2C<t$.

For matrices write $(A*B)_{ij}=\min_z(A_{iz}+B_{zj})$; ordinary min and max are entrywise, and transpose is denoted by a superscript $\mathsf T$. The following $L_k$ bound from **below** the angular width of a minor arc of $k$ consecutive gaps with the specified endpoint bins:
$$
   L_1=P,\qquad B_2=\max(P,P*P),\qquad
 (L_2)_{ij}=
 \begin{cases}
     \max((B_2)_{ij},D_{ij}) &(B_2)_{ij}>U_{ij},\\
     (B_2)_{ij}&\text{otherwise}.
 \end{cases}
$$
Indeed the minimum length is at least one, and if the two-gap lower bound already exceeds the upper angle for a unit chord, its length must be at least $d$. For $3\le k\le6$ use
$$
           L_k=\max\left(D,\ \max_{1\le j<k}L_j*L_{k-j}\right).
$$
Here the first guard below precludes unit endpoints over three or more gaps. Every split gives a valid lower bound regardless of the intervening bin, so the recursion follows by induction. The implementation uses each split up to the midpoint and its transpose.

## 2. The five guards and the injection

For any matrix $A$ write $\min A,\max A$ for its least and greatest entries when there is only one argument. Define
$$
       V_{ij}=\max_a (H_{aj}-P_{ai}),\qquad
       W_{ij}=\max_b (\min(H_{bj},V_{bj})-P_{bi}).
$$
The following strict inequalities hold on every box, with the displayed smallest integer slacks over **all** boxes (for matrix comparisons also over all entries):
$$
\begin{array}{rcl|r}
 3\min P&>&\max U&627\\
 L_6&>&H&537\\
 \min L_6+\min P&>&\max H&3065\\
 L_4&>&\min(V,V^{\mathsf T})&265\\
 L_3&>&\min(W,V^{\mathsf T})&45
\end{array}                                                     \tag{1}
$$
Section 3 gives the reproducible integer verification.

Use indices modulo $N$, writing $x_i$ for the bin of a point and $T(i,j)$ for the counterclockwise angle from site $i$ to $j$ along the listed gaps, in the same angle units. Call an arc short if its width is less than $\pi$ and its chord length is at most $d+C$. The second comparison excludes six-gap short arcs and the third excludes any longer ones by taking the first six and one more gap. A five-gap short arc at start 0 gives
$$
                    T(1,5)\le V_{x_1 x_5}.
$$
If a five-gap short arc starts at 1 as well, removing its last gap gives $T(1,5)\le V_{x_5 x_1}$, impossible by the fourth comparison. Hence five-gap starts are not consecutive.

Now suppose a five-gap short arc at 0 and a four-gap short arc at 1 coexist. Then
$$
 T(1,5)\le\min(V_{x_1 x_5},H_{x_1 x_5}),\qquad
 T(2,5)\le W_{x_2 x_5}.
$$
If there is a four-gap short arc at 2, removing its last gap also gives $T(2,5)\le V_{x_5 x_2}$, impossible by the last comparison. Therefore every five-gap start $i$ lacks a four-gap short arc at $i+1$ or $i+2$. The two-element candidate sets $\{i+1,i+2\}$ are disjoint for the distinct nonconsecutive starts: a common element would make their difference $0,1$ or $-1$ modulo $N$. This includes wraparound. Injecting five-gap short arcs into absent four-gap short arcs shows their combined count is at most $N$. There are at most $3N$ others, at one, two or three gaps, proving Theorem 1.

## 3. Reproducing the guard certificate

Run python3 -IB verify.py and compare the output with [replay.txt](replay.txt). The [checker](verify.py) uses only the Python standard library and unbounded integers. The length scale is $10^5$; thus the $d$-intervals have step 1090 and offset bins step 1805. It encloses angles by inverting
$$
 f(z)=\sin^2(z/2)=(1-\cos z)/2
$$
on the grid $z=j/10^4,\ 0\le j\le26000$. This function is increasing there. For $0\le z\le2.6$, the degree-16 and degree-18 truncations of its even Taylor series bound it below and above, respectively, by alternating terms decreasing from degree two. After clearing the common denominator $2(10^4)^{18}18!$, the integer lower polynomial numerator is the Horner sum for degrees 2 through 16 and the upper numerator adds $j^{18}$. Round those bounds outward at scale $10^{12}$ and check monotonicity of both tables.

For squared half-sine $u$, a lower angle uses the last upper-table entry at most $\lfloor 10^{12}u\rfloor$; an upper angle uses the first lower-table entry at least $\lceil 10^{12}u\rceil$. All calls check the needed grid indices exist. Thus no floating-point choice, sampling assumption or inferred strict sign at a box boundary is needed. The last two matrices $V,W$ use the negatives of min-plus products with negated second argument, exploiting symmetry of $P$.

## 4. The center-tie corollary

Write $N=n-1\ge18$. The diameter is rare: each ordered diameter pair uniquely maximizes and minimizes projection on an open interval about its direction, and the maximizing and minimizing vertices of the convex hull together change at most $2n$ times in a full turn (also true for a segment). Hence there are at most $n$ unordered diameter pairs. The shortest length is strictly smaller, since the center has a partner at $d>1$. Under the failure hypothesis the unit length therefore occurs more than $n$ times.

We include the two elementary guards of [2045 §1](../annular-two-rank-local-configurations-2045/theorem.md) for clarity. If $d\le1.06$, for radii in $[d,d+\sqrt3/2]$ differing by $a$, any minor separation angle has squared half-sine at least
$$
 \frac{1-a^2}{4(d+\sqrt3/2)(d+\sqrt3/2-a)}
 \ \ge\ \min\left\{\frac1{4(d+\sqrt3/2)^2},
                    \frac1{16d(d+\sqrt3/2)}\right\}.
$$
For the second inequality subtract the proposed lower bound times the denominator from the numerator and use concavity in $a$ and the endpoint tests. Both endpoint bounds exceed $(\pi/18)^2$ by $16(1.06)(1.927)(22/7)^2<18^2$ and the easier first comparison. Thus all cyclic gaps would exceed $2\pi/18$, impossible. For the upper guard, the unit count gives three unit neighbors at a pin by average degree. If $d>\sqrt{2+\sqrt3}$, any angular separation of these neighbors about that pin is either $60^\circ$ or strictly above $150^\circ$ in minor angle. Their cyclic gaps are at least $60^\circ$ and none can be $300^\circ$. Two large gaps already sum with the third to more than a turn, while two $60^\circ$ gaps give a forbidden $120^\circ$ separation. Hence $d\le\sqrt{2+\sqrt3}<1.932$.

The positive sites now meet Theorem 1's hypotheses. As $\binom N2>4N$, at least one pair is longer than $d+C\ge R$. Thus every length at or below $R$ must be nonrare. There are at most $4N$ positive-positive pairs in this range, and exactly $N$ more involving the center. Five distinct lengths there would demand at least $5(n+1)=5(N+2)>5N$ pairs. All positive radii are realized lengths via the center, different from one. This proves Corollary 2. $\square$

This is a conditional structural reduction, not a proof for three radii or for general sets. The guard computation is part of the proof, not a formalization or an external review.
