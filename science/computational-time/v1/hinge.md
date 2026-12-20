# Supplement. The sharp polynomial exponent for all comparable pairs

**Theorem.** Fix $k\ge3$. Order $n$ independent uniform points of $(0,1)^k$ by strict increase in every coordinate. Let $h(p,q)$ be the maximal number of links from $p$ to $q$. Consider any map $f$ into flat Minkowski space with one time coordinate and any finite number of spatial coordinates. For some $s>0$, $D\ge1$, require every $p<q$ to map to a forward timelike pair with
$$
s h(p,q)\le \tau(f(p),f(q))\le Ds h(p,q).
$$
No constraint is placed on incomparable pairs. Let $D_*$ be the infimum over all such choices, which may depend on the sample. With probability tending to one,
$$
 c_k\,\frac{n^{1/k}}{(\log n)^{1+1/k}}\le D_*\le C_k n^{1/k}
$$
for constants $c_k,C_k>0$. In particular $\log D_*/\log n\to 1/k$ in probability. The logarithmic gap remains open in this argument.

The proof uses a pair of short, overlapping time intervals inside a longer interval. With two distinct transverse directions, a long step in a third direction can be arranged inside such an overlap. A sequence of these steps controls a whole inner diamond, with a contraction repeated across nested diamonds.

## 1. Lorentzian inequality

Use the inner product with signature $(+,-,\ldots,-)$ and write $|V|=\sqrt{V\cdot V}$ for timelike vectors. In this section letters stand for image points. Suppose
$$
 A\ll P\ll R\ll Q\ll S\ll Z,\qquad
 \tau(P,Q),\tau(R,S)\le W,\qquad \tau(P,S)\ge U>0.
$$
Set $O=Z-A$, $Y=S-P$, $E=Q-R$. The time component in the rest frame of $O$ is $t_O(V)=O\cdot V/|O|$. Expanding squares gives
$$
 2Y\cdot E
 =\tau(P,Q)^2-\tau(P,R)^2+\tau(R,S)^2-\tau(Q,S)^2\le 2W^2 .
$$
In the rest frame of $Y$, each spatial norm of $O,E$ is at most the corresponding positive time component. Hence
$$
 O\cdot E\le 2\frac{(O\cdot Y)(Y\cdot E)}{|Y|^2}.
$$
Since $O-Y$ is future timelike, $O\cdot Y\le |O|^2$. It follows that
$$
 t_O(E)\le 2|O|(W/U)^2. \tag{H1}
$$
The bound is independent of target dimension and of how large a boost relates the two rest frames.

## 2. Nested boxes and the direction of the comparisons

All letters now denote sampled points, and all inequalities between points are strict in every coordinate. Use natural logarithms and put
$$
 L=\lceil\log n\rceil,\quad B=10k+20,\quad
 \delta=(10BL)^{-1},\quad x_d=0.1+dB\delta,\quad y_d=0.9-dB\delta
$$
for $0\le d\le L$. Choose $A_d,Z_d$ in cubes of side $\delta/10$ with lower corners $x_d\mathbf1,y_d\mathbf1$, respectively. Each inner interval lies strictly inside the preceding one.

For each $d<L$ write $x=x_d,y=y_d$. We need $k$ groups of four points satisfying
$$
 A_d<P_i<R_i<Q_i<S_i<Z_d\qquad(1\le i\le k),
$$
and
$$
 R_1<A_{d+1},\qquad R_{i+1}<Q_i\quad(1\le i<k),\qquad Z_{d+1}<Q_k. \tag{H2}
$$
Indices $d$ on the groups are suppressed. The middle comparisons in (H2) run **backwards** between successive steps. This is essential because it allows neighboring steps to be selected separately.

Here is a deterministic placement rule. Set
$$
 l_i=x+(4k+8-4i)\delta,\qquad u_i=y-(4i+4)\delta.
$$
For each coordinate $a$, the allowed intervals for $R_i,Q_i$ have length $\delta$ and the following lower endpoints.

| Coordinate | $R_i$ | $Q_i$ |
|---|---|---|
| $a<i$ | $u_i$ | $u_i$ |
| $a=i$ | $l_i$ | $u_i$ |
| $a>i$ | $l_i$ | $l_i$ |

Both sequences of bases decrease by $4\delta$ per step. In each coordinate, the base of $Q_i$ exceeds that of $R_{i+1}$ by $4\delta$. All coordinates of $R_1$ are below $x+B\delta$ and all coordinates of $Q_k$ are above $y-B\delta+\delta/10$. This proves (H2).

For each step choose distinct coordinates $j,\ell$ different from $i$. At intermediate steps $1<i<k$ choose $j>i$ and $\ell<i$. At the two end steps either ordering of two available transverse coordinates works. In these two transverse directions $R_i,Q_i$ share the same allowed intervals. Let
$$
 w=C(\log n)^k/n,
$$
where the constant $C$ will be sufficiently large depending on $k$. Within each of these two allowed intervals form $\lfloor\delta/w\rfloor$ disjoint bins of length $w$, ignoring any unused end. Choose a bin in each direction. In each bin place the corresponding coordinate of $R_i$ in the second quarter and of $Q_i$ in the third quarter. In every remaining direction except $i$ restrict $R_i$ to the lower third and $Q_i$ to the upper third of the common interval. Coordinate $i$ needs no restriction beyond the table.

Put every coordinate of $P_i$ in $(x+\delta,x+2\delta)$ except its $j$ coordinate, which belongs to the first quarter of the chosen $j$ bin. Put every coordinate of $S_i$ in $(y-2\delta,y-\delta)$ except its $\ell$ coordinate, which belongs to the last quarter of the chosen $\ell$ bin. The resulting strict order is $A_d<P_i<R_i<Q_i<S_i<Z_d$. All coordinate gaps from $P_i$ to $S_i$ exceed $\delta$, since the two exceptions are on distinct axes, $l_i\ge x+8\delta$ and $u_i+\delta\le y-7\delta$. In fact at least $k-1$ gaps exceed $1/2$ for large $n$. Ordinary coordinates run from near $x$ to near $y$, with $y-x\ge 0.6$. At an intermediate step the exceptional $j$ coordinate of $P_i$ is also low and the exceptional $\ell$ coordinate of $S_i$ is high. At the first step only the exceptionally low $\ell$ coordinate of $S_i$ can cause a short gap. At the last step only the high $j$ coordinate of $P_i$ can do so. Yet $P_i,Q_i$ lie in one common $j$ strip of width $w$ and $R_i,S_i$ in one common $\ell$ strip of width $w$. Open intervals suffice throughout since boundary ties have probability zero.

## 3. Simultaneous existence and height estimates

Take a homogeneous Poisson sample of intensity $n$ on the unit cube and later condition its size to equal $n$. All failure estimates below can be made $o(n^{-1/2})$ in total. Constants may depend on fixed $k$. Independence across levels is unnecessary.

**Corner points and matching bins.** Each corner cube has empty probability $\exp[-n(\delta/10)^k]$. For a fixed level and step, a given pair of bins specifies disjoint $R_i,Q_i$ boxes, each of volume
$$
 v=(w/4)^2\,\delta\,(\delta/3)^{k-3}.
$$
Distinct bin pairs give disjoint boxes, including between types because coordinate $i$ separates their ranges. Thus the events of finding both points are independent across bin pairs. Since $nv\to0$, each probability is $(1-e^{-nv})^2\ge(nv)^2/4$ for large $n$. The failure probability for the step is at most
$$
 \exp[-c\,(\delta/w)^2(nv)^2]
 \le \exp[-c' n^2 w^2\delta^{2k-2}]
 \le \exp[-c''(\log n)^2].
$$
Each candidate $j$ bin requires one $P_i$ box of volume $(w/4)\delta^{k-1}$, and each candidate $\ell$ bin one such $S_i$ box. The mean count is at least $c_k' C\log n$ since $L\le2\log n$ for large $n$. Take $C$ so this exceeds $6\log n$. There are at most $2kL\delta/w=O(n)$ candidate boxes over all levels and steps. With failure probability $O(n^{-5})$ every one is occupied. This argument permits any successful bin pair to be used without conditioning on its selection.

**Short intervals.** For any fixed axis-aligned box of volume $V$, the expected number of chains of $r$ points is
$$
 \frac{(nV)^r}{(r!)^k}\le\left(\frac{e^k nV}{r^k}\right)^r .
$$
Indeed the expected number of $r$-subsets is $(nV)^r/r!$, and after sorting the first coordinate the remaining $k-1$ independent rankings must all agree with it. Apply this to every candidate width-$w$ strip extended across the full cube in the other coordinates. For $r=\lceil M\log n\rceil$ and $M$ sufficiently large given $k,C$, each bound is at most $n^{-6}$. There are $O(n)$ strips. Every point between endpoints in a single strip also lies in it. Thus simultaneously
$$
 h(P_i,Q_i),h(R_i,S_i)\le C_1\log n. \tag{H3}
$$
The same first-moment bound for $V=1$ and $r=\lceil C_2 n^{1/k}\rceil$ bounds the full height by $C_2 n^{1/k}$ up to rounding, with exponentially small failure probability.

**Long intervals.** Any open box with one side at least $\delta$ and all others at least $1/2$ contains a grid rectangle with one side $\delta/4$ and all others $1/8$ on the respective meshes. Allow all $k$ orientations, giving $O_k(1/\delta)$ rectangles to check. Each has volume $V=\delta/(4\cdot 8^{k-1})$. In each subdivide every axis into $r=\lfloor (nV)^{1/k}\rfloor$ equal parts. Take the $r$ diagonal subrectangles, using equal part indices on all axes. Their independent counts have means at least one. With failure probability at most $\exp(-c r)$, at least $(1-e^{-1})r/2$ are occupied by the binomial lower-tail bound. A point from each occupied subrectangle gives an increasing chain. This proves simultaneously, for a constant $c_1>0$,
$$
 h(P_i,S_i)\ge c_1 (n\delta)^{1/k},\qquad
 h(A_L,Z_L)\ge c_1 (n\delta)^{1/k}. \tag{H4}
$$
Only a grid of predetermined rectangles was used, even though the endpoints are selected from the sample.

The union of all failure events has probability $o(n^{-1/2})$. The Poisson total equals $n$ with probability asymptotic to $(2\pi n)^{-1/2}$ by Stirling's formula. Conditioning therefore gives all the stated properties with probability tending to one for the required fixed sample size.

## 4. Telescoping in the outer rest frame

Fix any successful sample and any admissible map. Put $T_d=\tau(f(A_d),f(Z_d))$. In the rest frame of the $d$-th outer pair, let $t(X)$ denote the time coordinate of $f(X)$. This coordinate increases strictly along every comparable pair. For each step (H1), (H3) and (H4) give
$$
 t(Q_i)-t(R_i)\le 2 T_d\left(\frac{D C_1\log n}{c_1 (n\delta)^{1/k}}\right)^2 .
$$
All terms in the next display use this **same** rest frame. By (H2),
$$
\begin{aligned}
 \sum_{i=1}^k [t(Q_i)-t(R_i)]
 &=t(Q_k)-t(R_1)+\sum_{i=1}^{k-1}[t(Q_i)-t(R_{i+1})]\\
 &\ge t(Z_{d+1})-t(A_{d+1})\ge T_{d+1}.
\end{aligned}
$$
The last inequality holds because a forward timelike vector's time coordinate bounds its proper duration from above in every inertial frame. Hence $T_{d+1}\le\alpha T_d$ where
$$
 \alpha=2k\left(\frac{D C_1\log n}{c_1 (n\delta)^{1/k}}\right)^2.
$$
If $D\le c_0 n^{1/k}/(\log n)^{1+1/k}$ with $c_0$ sufficiently small depending only on $k$, then $\alpha\le e^{-3}$. Iterating gives $T_L\le n^{-3}T_0$. But $T_0\le Ds n$ and $T_L\ge s$ because $A_L<Z_L$. This would imply $1\le D/n^2$, a contradiction for large $n$. The sample conditions were chosen before the map, so the conclusion is simultaneous over all dimensions, scales and maps.

For the upper bound let $r(p)$ be the maximum number of links on a chain ending at $p$. Concatenating chains gives $r(q)-r(p)\ge h(p,q)$ whenever $p<q$. Map $p$ to $(r(p),\mathbf0)$. Its separation from $q$ is at most the full height, which is $O_k(n^{1/k})$ with high probability. Since $h(p,q)\ge1$, this proves the claimed upper bound with $s=1$. This particular map deliberately allows incomparable events to be timelike or coincident.

**Scope.** The obstruction uses the quantitative durations of all comparable pairs and the common flat target. It assumes neither a continuous extension of the map nor preservation of spacelike separation. It requires $k\ge3$ to choose two distinct transverse coordinates. It gives no upper bound for faithful order embeddings, no uniform curvature estimate and no counting bound on the fraction of pairs that must fail. The latter question requires a separate macroscopic argument.
