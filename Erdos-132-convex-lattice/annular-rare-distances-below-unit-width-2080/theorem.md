# A growing family of rare distances below unit radial width

Normalize the minimum distance between $n\ge19$ distinct planar points to one. Given any point $O$, possibly one of the sites, let $N$ be the number of noncentral sites and let $w$ be the difference between their largest and smallest radii about $O$. A realized length is **rare** if it occurs on at most $n$ unordered pairs, including any pairs involving $O$.

**Theorem.** Suppose
$$
                              n(1-w^2)\ge18 .
$$
Then at least two distinct lengths are rare. Moreover, when $n\ge72$, put
$$
                 b=\min\{1/2,\sqrt{1-w^2}\}.
$$
There are **more than $Nb/22$** distinct rare lengths, all witnessed from a single noncentral site. For each of these lengths the whole graph has degree at most two, and no center edges.

Thus one can take $w$ as large as $\sqrt{1-18/n}$, with a growing number of rare lengths even at this boundary. At any fixed $w<1$ the count is linear for all sufficiently large $n$. The result concerns [Erdős #132](https://www.erdosproblems.com/132); it does not require a rare length among the first two ranks.

For $19\le n<72$ the width hypothesis gives $w<\sqrt3/2$, so [2073](../thin-annulus-all-radii-2073/theorem.md) applies. The rest of the proof, including the quantitative conclusion, is independent of 2073.

## 1. A window of rare lengths

Let the noncentral radii lie in $[r,r+W]$, where $r>0$ and $0\le W<1$, and put
$$
                 a=\big((r+W)^2-r^2\big)/2 .
$$
We claim that any realized $1\le L<r$ satisfying
$$
                 (L^2-a)^2 < (r^2-a^2)(4L^2-1)                   \tag{1}
$$
is rare, and more precisely has at most one outgoing and at most one incoming edge at each point, orienting the minor polar arcs counterclockwise. Indeed, $L<r$ precludes center edges and opposite rays; $L>W$ excludes coincident rays.

To see this fix a pin of radius $x$. On either angular side, the possible $L$-vectors make angles to the inward radial vector in an interval $[\alpha,\beta]\subset(0,\pi)$ with
$$
  \cos\alpha=\frac{x^2+L^2-r^2}{2xL},\qquad
  \cos\beta=\frac{x^2+L^2-(r+W)^2}{2xL}.
$$
These bounds are real because $W<L<r$. Two targets on that side would force $\beta-\alpha\ge2\zeta$, where $\sin\zeta=1/(2L)$ and $0<\zeta<\pi/2$. It follows that
$$
 \frac{(\cos\alpha-\cos\beta)^2}{4\sin^2\zeta}
 +\frac{(\cos\alpha+\cos\beta)^2}{4\cos^2\zeta}\ \ge\ 1 .
$$
Indeed the excess over one is
$(\sin^2((\beta-\alpha)/2)-\sin^2\zeta)(\sin^2((\beta+\alpha)/2)-\sin^2\zeta)/(\sin^2\zeta\cos^2\zeta)$,
nonnegative by the angle bounds. Substitution and multiplication by $x^2$ give
$$
                  a^2+\frac{(x^2+L^2-r^2-a)^2}{4L^2-1}-x^2\ge0.
$$
The left side is convex in $x^2$. Its value at $r^2$ is negative by (1), and its value at $(r+W)^2$ is smaller by $2a(2L^2-1)/(4L^2-1)$ (equal if $a=0$). This contradiction proves the claim on both sides.

## 2. Packing and scalar margins

Assume now $n\ge72$. Put
$$
 s=b^2,\quad W=\sqrt{1-s}\ge w,\quad r=\min_{X\ne O}|OX|,
 \quad R=r+W,\quad u=\frac1{rs}.
$$
Here and below the minimum is over sites. We have $0<s\le1/4$ and $ns\ge18$. Split the sites other than $O$ into two radial bands of width at most $W/2$, assigning boundary points once. In either band, the shorter polar angle $\theta$ of two points satisfies
$$
                 1\le (W/2)^2+R^2\theta^2 .
$$
Thus gaps between successive rays in each band are at least $\sqrt3/(2R)$, and each band contains at most $4\pi R/\sqrt3$ sites. This also holds for a singleton since $R\ge W\ge\sqrt3/2$. Consequently
$$
 rs\ge \frac{\sqrt3}{8\pi}(18-s)-sW
       > k(18-s)-sW,\qquad k=\frac{1.732}{8(22/7)}.              \tag{2}
$$

Set
$$
 f=.70-.34s,\quad g=1.40+.90s,\quad c=1.28,\qquad
 A=f/b,\quad B=g r b .
$$
We will use the following strict scalar inequalities, verified below:
$$
\begin{gathered}
  1\le A<B<r,\qquad (1)\text{ holds at }L=A,B,                 \tag{3}\\
  W^2+c^2 b^2 R^2 <B^2,                                       \tag{4}\\
  \frac{2 A(R/r)}{(\sqrt3/2)\sqrt{1-A^2/(4r^2)}}<\frac{1.8}{b}.\tag{5}
\end{gathered}
$$
The difference of the left and right sides in (1) is convex in $L^2$, so (3) and §1 apply throughout $[A,B]$.

## 3. A common pin for many different lengths

An angular window of width $cb$ contains at least $Ncb/(2\pi)$ sites other than $O$, by averaging over its starting direction. Order them by angle from the start of the window, taking the first as pin. Since $cb<\pi$, every other site in the window is on its outgoing side. Every pair there is at distance at most $\sqrt{W^2+c^2b^2R^2}<B$ by (4).

All window sites at distance below $A$ from the pin (including the pin itself) have angular offset at most
$$
               2\arcsin(A/(2r))\le \frac{A/r}{\sqrt{1-A^2/(4r^2)}} .
$$
Use the two radial bands from §2 on this subinterval, allowing one initial point in each and using the gap bound. By (5) the number below $A$ is less than $2+1.8/b$. All remaining sites yield lengths in $[A,B]$, **distinct** by the one-sided uniqueness in §1. Their number exceeds
$$
                \frac{Ncb}{2\pi}-2-\frac{1.8}{b}
                      > \frac{Nb}{22}.
$$
Indeed $Nb^2\ge18-s\ge17.75$, $2b\le1$ and $(7c/44-1/22)\cdot17.75>2.8$. Since $Nb\ge35.5$, the integer count is at least two. No exclusion of a possible diameter label from the count is needed.

## 4. Exact check of the scalar bounds

The accompanying `verify.py` uses only rational arithmetic and integer square roots. All decimals in the proof are exact. Here are details of the reduction and of the coverage.

Write
$$
 z=a/r=W+W^2su/2,\qquad Q=(1-z^2)/s=1-W^3u-W^4s u^2/4.
$$
Since $f\ge.615$ and $b\le1/2$, $A>1$. For the rest of (3), check $fu<g$, $g^2s<1$, $Q>0$ and
$$
   (z-f^2u)^2<Q(4f^2-s),\qquad
   (g^2-zu)^2<Q(4g^2-su^2).
$$
These are (1) after dividing by $r^2$ at $A$ and $r^2/u^2$ at $B$. Likewise (4) and (5) are
$$
\begin{aligned}
   c^2(1+Wsu)^2+W^2s u^2&<g^2,\\
   (2f(1+Wsu))^2&<1.8^2(3/4)(1-f^2s u^2/4).
\end{aligned}
$$

Partition $[0,1/4]$ into 100 equal closed intervals $[l,h]$. Enclose $W$ on each using lower and upper square roots of $1-h,1-l$ respectively rounded out to precision $10^{-10}$. If $W_+$ denotes the upper bound, use
$$
                    0\le u\le U=1/(k(18-h)-hW_+)
$$
by (2), with positive denominator ($k\cdot17.75>1$ and $hW_+\le.251$). Check the size and sector bounds directly with the worst endpoints on this interval. For $Q$ and the two inequalities involving $z$ subdivide $[0,U]$ into 100 equal closed intervals and bound each nonnegative factor from its corresponding endpoints. A squared difference is bounded above by the larger square of its two interval endpoints. Thus all 10,000 rectangles together check the full continuous region, including $s=1/4$ and the parameter boundary $ns=18$; no point arrangements are sampled.

Run `python3 -IB verify.py` with assertions enabled and compare with `replay.txt`.
