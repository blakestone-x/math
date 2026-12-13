# The first correction to the maximum bipartite distance energy

For finite planar sets $P,Q$ of cardinalities $2\le m\le n$, let
$$
 r_d=\#\{(p,q)\in P\times Q: |p-q|=d\},\qquad
 E(P,Q)=\sum_{d>0}r_d^2 .
$$
All counts are ordered and zero lengths are excluded. Overlap is allowed. Let $E_{\max}(m,n)$ be the maximum over these sets; it exists by integrality and boundedness. Logs are natural. Put $M=m(m-1)$.

**Theorem.** Uniformly along integer sequences with $2\le m=o(\log n)$,
$$
 E_{\max}(m,n)=n^2+(1+o(1))\,2m^2(m-1)n.                         \tag{1}
$$
In particular the first correction has the exact coefficient $2m^2(m-1)$ at each fixed $m$. More precisely:

* For an absolute $C_0$, whenever $n\ge C_0m^3\log^2(2m)$,
$$
 E(P,Q)\le U_m(n):=n^2+2m^2(m-1)n-M^2.                          \tag{2}
$$
This upper bound is **strict for $m\ge3$**; we do not claim it gives the true constant term.
* For $m=2$ in the same range the exact maximum is
$$
                 n^2+8n-4-b(4-b),\quad b=(n-2)\bmod 4
$$
with least nonnegative residue.
* The lower construction for (1) uses collinear equally spaced pins, disjoint from the targets. It works at every sufficiently large integer $n$, not just a subsequence.
* At fixed $m$, every sequence attaining the right side of (1) up to $o(n)$ has a common radius (allowed to vary along the sequence) with $n/m+o(n)$ targets on the circle of that radius around **each** pin. The number of targets **outside** the union is eventually zero.

The input is the exceptional-mass decomposition in [2142, (1)](../bipartite-distance-energy-exceptional-mass-2142/theorem.md). For background, the circle grids in [Mathialagan, §2](https://arxiv.org/pdf/1912.01883) concern few distinct bipartite distances. Our lower bound instead uses almost invariant finite samples for signed affine maps; every match counted is an exact distance equality. No priority claim is made.

## 1. Finding the main radius and charging omissions

Let $C\ge1$ be any absolute constant bounding the remainder in 2142, (1), and take $C_0=100(C+1)^2$. Thus the threshold is in terms of an incidence constant, not a numerically evaluated onset. We may assume $E(P,Q)\ge n^2$, since otherwise (2) is strict and the energy is also below the stated two-pin maximum.

By 2142 the exceptional counts satisfy
$$
 \sum e_d^2\ge n^2-C(mn)^{3/2}\log(2m)\ge .9n^2,\qquad
 \sum e_d\le n .
$$
Thus for some $T>0$ at least $.9n$ **distinct targets** occur among the exceptional incidences at $T$. Let $Q_1$ consist of all targets on the union of the $m$ radius-$T$ circles about the pins. Write $s=|Q_1|$ and $y=n-s$. We have $s\ge .9n>M$.

Write $r_T=s+q$. A target on $b'$ of the circles contributes $b'-1\le\binom{b'}2$ excess incidences. Any pair of circles has at most two intersections, so $0\le q\le M$. At every positive $d\ne T$ the count from $P$ to $Q_1$ is at most $2M$: for each ordered pair of different pins $p_i,p_j$ there are at most two targets on the $T$-circle about $p_i$ at distance $d$ from $p_j$. This may count a target incidence more than once if the target lies on several $T$-circles. The sum of the non-$T$ counts is at most $ms-r_T$, with inequality possible for zero pairs. Hence
$$
 E(P,Q_1)\le(s+q)^2+2M((m-1)s-q)\le U_m(s).                      \tag{3}
$$
The quadratic increases strictly for $0\le q\le M$ since $s>M$.

If $m\ge3$, equality is impossible. It would require $q=M$, so all pin-circle pairs meet twice, every intersection is selected, and no selected point lies on three circles. Take any intersection and a third pin. A zero distance to that pin costs a positive deficit in the sum of non-$T$ counts. Otherwise this is a positive non-$T$ incidence counted at least twice in the $2M$ bound, so the corresponding nonempty bin has size strictly below $2M$.

The targets off the union cost at most $y^2+.1ny$ in energy. For $y\ge m$ use 2142, (2), with $C(m y)^{3/2}\log(2m)\le .1ny$ by the threshold. For $y<m$ use $(my)^2\le m^3 y$. They give no $T$-incidences. The cross term in the energy expansion is therefore at most $4Mmy\le .04ny$. On the other hand,
$$
 U_m(n)-U_m(s)=2ny-y^2+2mM y\ge1.9ny.
$$
Together these imply $E(P,Q)\le U_m(n)-ny$ and prove (2), including strictness for $m\ge3$.

## 2. Two pins and fixed-size stability

For $m=2$ any $y>0$ loses at least $n$ compared with $U_2(n)$. At $y=0$ taking $q<2$ loses at least $2n-1$ in (3). At $y=0,q=2$ there are at most $n-2$ remaining positive-length incidences in bins of capacity four. Their sum of squares is at most $4(n-2)-b(4-b)$: transfer units toward larger bins until at most one bin is partially full. Adding $(n+2)^2$ gives the claimed maximum bound. For attainment take pins a unit apart, $T=2$, and include both intersections of the two $T$-circles. Every radius $d\in(1,3)\setminus\{2\}$ gives four distinct further points on their union at distance $d$ from the opposite pin, two in each direction. Different choices give disjoint sets since each added point is on just one $T$-circle. Fill complete bins and take the required part of a last bin.

Now fix any $m\ge2$ and suppose $E(P,Q)=n^2+2mM n+o(n)$. The loss $ny$ above forces $y=0$ eventually. Even $q<M$ would lose at least $2n-1$ in (3), so eventually $q=M$. The non-$T$ counts satisfy
$$
                     \sum_{d\ne T,\ d>0} r_d(2M-r_d)=o(n)
$$
by the slack in (3). Thus all but $o(n)$ non-$T$ incidences are in full bins. In a full bin each of the $M$ ordered pin profiles supplies two incidences with no overcount. For each pin $p_i$ these bins supply the same number of incidences from targets on its $T$-circle to other pins, namely $2(m-1)$ per full bin. Only $O_m(1)$ targets lie on multiple $T$-circles or equal pins. Every other target on the circle contributes exactly $m-1$ positive non-$T$ incidences in all, with a total of $o(n)$ incidences in unfilled bins. Hence the circle populations differ by $o(n)$ and sum to $n+O_m(1)$, proving the stability assertion.

## 3. Finite affine samples

We give concrete parameters for the lower bound. Suppose $\log n\ge240m$, and put $k=\lfloor\log n/(60m)\rfloor\ge4$. For each prime $p\le m$ set
$$
 L_p=\lceil k\log m/\log p\rceil,\qquad
 H=\prod_{p\le m}p^{L_p},\qquad B=2H.
$$
For a nonnegative integer offset $z$ form a finite set of real numbers
$$
 U_z=\left\{v\left(\sqrt2+z+\frac jB\right):
   v=\pm\prod_{p\le m}p^{f_p},\quad 0\le f_p<L_p,\quad 0\le j< k m^2 B\right\},
$$
where exponents and $j$ are integers. Use offsets $z$ that are distinct multiples of $k m^2$. Equality of two entries requires equality of the nonzero signed coefficients of $\sqrt2$, and then equality of offsets and indices by the disjoint half-open ranges. Every entry is irrational.

For any integer $a$ with $1\le |a|<m$, put $F_a(u)=au+a^2/2$. At least a $1-2/k$ fraction of $U_z$ is carried back into $U_z$ by this map. Indeed replacing $v$ by $v'=av$ loses at most the fraction
$$
             \sum_{p\le m}\frac{\operatorname{ord}_p(|a|)}{L_p}
                \le\frac{\log |a|}{k\log m}\le\frac1k .
$$
For surviving coefficients the required replacement is $j'=j+Ba^2/(2v')$. It is integral because $|v'|$ divides $H$, and its shift in either direction has absolute value at most $Bm^2/2$, losing at most another $1/(2k)$ fraction per coefficient. This proves the claim, also for any finite union $U$ of the disjoint copies.

Their common individual size $L$ is at most $\sqrt n$. To check this, write $\vartheta(m)=\sum_{p\le m}\log p$. In each dyadic interval $(2^{j-1},2^j]$ with $j\ge1$ the product of its primes divides $\binom{2^j}{2^{j-1}}$. Summing the log bounds through the first power of two at least $m$ gives $\vartheta(m)\le4m\log2$. Splitting at $\sqrt m$ gives $\pi(m)\log m\le \sqrt m\log m+2\vartheta(m)\le8m$, where $\pi(m)$ counts primes. Thus $\log H\le k\pi(m)\log m+\vartheta(m)\le 11km$. Since $\prod L_p\le H$,
$$
          L=2\left(\prod L_p\right)km^2B\le4km^2 H^2
           \le \exp(26km)\le\sqrt n .
$$

## 4. Exact profile coincidences and all integer sizes

Place the pins at $(i,0)$ for $1\le i\le m$. Take $U$ to be the union of
$\lfloor(n-M)/(2mL)\rfloor$ copies above. In the stated range this is positive. Choose $T$ sufficiently large, for instance greater than $2m+2\max_{u\in U}|u|$. Include in $Q$ all intersections of pairs of $T$-circles, exactly $M$ points: their horizontal coordinates are pin midpoints, the two intersections per pair are distinct, and no target can be equidistant from three collinear pins. Include also
$$
               (i+u,\ \pm\sqrt{T^2-u^2})\quad(1\le i\le m,\ u\in U).
$$
These points have irrational horizontal coordinates, so none are among the intersections; each lies on just one $T$-circle, and they are distinct within each circle. Pad to exactly $n$ targets by arbitrary additional distinct points on the first $T$-circle avoiding pins, intersections and previous choices. This gives $r_T=n+M$ and $P\cap Q=\varnothing$.

For a point in the displayed list and another pin $j$, set $a=i-j$. Its squared distance to that pin is exactly $T^2+2F_a(u)$. Consider the $|U|$ different positive lengths $\sqrt{T^2+2w}$ for $w\in U$, none equal to $T$. By §3, each ordered pair of different pins supplies at least $2(1-2/k)|U|$ incidences in these bins, counting both signs. Thus Cauchy's inequality gives
$$
 E(P,Q)\ \ge\ (n+M)^2+4M^2(1-2/k)^2 |U|,
 \qquad 2m|U|> n-M-2m\sqrt n .
$$
In the range $m=o(\log n)$ we have $k\to\infty$, $M+2m\sqrt n=o(n)$, and the upper threshold in §1 eventually holds. The two leading corrections in the lower bound sum to $(2M+2M^2/m)n=2mM n$ before the relative $o(1)$ loss. Together with (2) this proves (1). $\square$