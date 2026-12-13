# A sharp spectrum of minimum separations at the relative-gap optimum

Let $S$ consist of $n$ distinct planar sites. Normalize the second-largest distinct distance to one. Write $D$ for the diameter, $m$ for the minimum separation, $N,M$ for the respective multiplicities of one and $m$ (unordered pairs), and set
$$
       \tau=(D^2-1)/m,\qquad \Delta=\sqrt n+(9n/8-\min(N,M))_+ .
$$
Assume throughout that $n\to\infty$, $n\tau\to\infty$ and $\Delta=o(n)$. Write $A$ for the diameter endpoints, $B$ for all other endpoints of unit pairs, and $a=|A|$.

**Theorem.** The possible limits of $n^2m$ are precisely
$$
                      \left[0,\left(\frac{8\pi}{3}\right)^2\right].    \tag{1}
$$
The upper bound is quantitative:
$$
          n^2m\le (8\pi/3)^2+O(\Delta/n).
$$
Every limit in (1) is achievable even with $\Delta=O(\sqrt n)$, on every sufficiently large cardinality. There is **no** lower separation rate: for any positive sequence $\epsilon_n$ one can additionally arrange $m\le\epsilon_n$ in the zero-limit example.

More precisely, for every such near-optimal sequence there is an angle $\omega>0$ with
$$
  \cos\omega=\frac{1+D^{-1}}2,\qquad
  R=\frac1{2\cos(3\omega/2)},\qquad
  m=R(1+\cos\omega)-\sqrt{1-R^2\sin^2\omega}                           \tag{2}
$$
eventually, and $a\omega\le\pi+O(\Delta/n)$. In particular the possible limiting triples
$$
      \left(n^2m,\ n^2(\tau-2),\ n^4(m-D+1)\right)
          \quad\text{are precisely}\quad
      (q,\ 3q/4,\ q^2/8),\qquad 0\le q\le(8\pi/3)^2 .                 \tag{3}
$$

**Endpoint rigidity.** Put $\eta=|\pi-a\omega|+\Delta/n$. At the top endpoint of (1), $\eta\to0$. In cyclic order all points of $A$ are within $O(\eta)$ of the corresponding vertices of a **single** regular $a$-gon of circumradius $1/2$. The whole set lies in the concentric disk of radius $1/2+O(\eta)$, and every site of $B$ is at radius $1/2+O(\eta)$. Both $A$ and $B$ are within Hausdorff distance $O(\eta)$ of the circle. After centering, both empirical probability measures converge weakly to uniform circular measure. We make no assertion of uniformity for the remaining sites.

These are restricted near-equality statements for the [relative-gap optimum 1920](../sharp-relative-gap-nine-eighths-1920/theorem.md), not the unrestricted optimization in [Clemen–Dumitrescu–Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3).

## 1. A common local parameter

Use [1935, §§1–2](../near-nine-eighths-third-rank-1935/theorem.md), independently of any growing-prefix result. In particular
$$
   a=3n/8+O(\Delta),\quad |B|=3n/8+O(\Delta),\quad
   \omega=O(1/n),\quad m=O(n^{-2}).
$$
There is a set $G$ of $a-O(\Delta)$ active sites with regular radius-eight neighborhoods. These sites have distinct matched points in $B$ at distance $m$. At each $i\in G$ the local arc has outer radius $R$, inner radius $r=R-m$, and mate rays separated by angle $\omega$ at $i$. In particular $D=2R\cos(\omega/2)$, $1=2R\cos(3\omega/2)$ and
$$
                         1=R^2+r^2+2Rr\cos\omega .
$$
Thus $D=1/(2\cos\omega-1)$ and solving for the positive $r$ gives (2). The identities hold even when $\omega$ is much smaller than $1/n$. At any such $i$ its two neighbors in the strictly convex polygon on $A$ are at angular offsets $\pm2\omega$ from it in this local circle. Thus its exterior turn is exactly $2\omega$, and its outgoing polygon edge has length $2R\sin\omega$. This reasoning imposes no common center on different local arcs.

Since all turns are positive with sum $2\pi$, $|G|\omega\le\pi$. Hence $a\omega\le\pi+O(\Delta/n)$ and $n\omega\le 8\pi/3+O(\Delta/n)$. For the expansions, (2) first gives
$$
  R=\tfrac12+\tfrac9{16}\omega^2+O(\omega^4),\quad
  r=\tfrac12-\tfrac7{16}\omega^2+O(\omega^4),\quad
  m=\omega^2+O(\omega^4).
$$
Then $D^2-1=m(R+r+2R\cos\omega)$ gives $\tau=2+3\omega^2/4+O(\omega^4)$. Finally the mixed unit contact gives the exact identity
$$
        (m-D+1)(1+D-m)=2Dm(1-\cos(\omega/2)),
$$
so $m-D+1=\omega^4/8+O(\omega^6)$. This proves the necessary parts of (1)–(3).

## 2. From the upper endpoint to a common circle

Write $\beta_i$ for the exterior turns and $l_i$ for the outgoing side lengths in counterclockwise order. The perimeter is at most $\pi D$: in any projection direction the sum of the absolute edge projections is twice the width by convexity, hence at most $2D$. Integrating over a half-turn gives twice the perimeter on the left.

In particular the exceptional sites have total turn and total outgoing length bounded as follows:
$$
 \begin{aligned}
       \sum_{i\notin G}\beta_i
            &=2\pi-2|G|\omega=O(\eta),\\
       \sum_{i\notin G}l_i
            &\le\pi D-2|G|R\sin\omega=O(\eta).
 \end{aligned}                                                       \tag{4}
$$
Here $D=1+O(n^{-2})$, $2R\sin\omega=\omega+O(\omega^3)$ and $a-|G|=O(\Delta)$. It would not suffice merely to count exceptional vertices. Comparing on $G$ with the turn $2\pi/a$ and side length $\sin(\pi/a)$ of a regular polygon of radius $1/2$, then using (4) on its complement, gives
$$
   \sum_i|\beta_i-2\pi/a|+\sum_i|l_i-\sin(\pi/a)|=O(\eta).
$$
For instance the side-length sum on $G$ is at most $|a\omega-\pi|+O(n^{-2})$.

Align the initial vertex and first directed side with those of the regular polygon, preserving cyclic orientation. The absolute direction errors of all sides are bounded by the total turn error. The sum of the norms of the side-vector errors is at most the total length error plus the regular perimeter times the maximum direction error. Taking partial sums proves the stated uniform vertex bound. At the top endpoint $\eta\to0$ by the expansion of $m$ and the estimate on $a$.

Write $o$ for the center of this regular polygon. Given $Y\in S$, an active vertex lies within $O(\eta+1/a)=O(\eta)$ of the point on the circle opposite the ray from $o$ to $Y$ (the case $Y=o$ is immediate). Its distance to $Y$ is at most $D$, so $|Y-o|\le1/2+O(\eta)$. If $Y\in B$, an incident unit pair gives the reverse bound by the triangle inequality. The matched points at sites in $G$ differ by $m$ from their corresponding active vertices. At most $O(\Delta)$ consecutive regular polygon positions can be missed by these matches, a gap of arc length $O(\Delta/a)=O(\eta)$; this proves both Hausdorff claims. The regular polygon empirical measures converge to uniform circular measure. The vertex errors tend uniformly to zero, and at most $O(\Delta)$ of the $A$ and $B$ sites are outside the matching, proving weak convergence as well.

## 3. Arbitrarily truncated arcs

Take $a=2\lfloor3n/16\rfloor$, $f=a/2$, and choose **any**
$$
                         0<\omega\le\frac{\pi}{a+1}.                 \tag{5}
$$
Use the radii $R,r$ above. On each circle about the origin place the $a$ points with angles
$$
       2j\omega,\qquad \pi+(2j+1)\omega,\qquad 0\le j<f .
$$
The same-block angles span $(a-2)\omega\le\pi-3\omega$, and all consecutive gaps between directions are at least $2\omega$ (the joining gaps are $\pi-(a-3)\omega$ and $\pi-(a-1)\omega$). For opposite blocks the minor angular separation is
$$
                  \pi-|2(k-j)+1|\omega,\qquad 0\le j,k<f.
$$
The absolute odd multiplier is at most $a-1$, so all these expressions are positive. On the outer circle the maximum distance $D=2R\cos(\omega/2)>1$ occurs at multiplier one, on exactly $f+(f-1)=a-1$ pairs. Every direction has a mate. The next distance is one, at multiplier three on $(f-1)+(f-2)=a-3$ pairs, plus the two same-block end pairs **only** if equality holds in (5). No other outer chord exceeds one.

A mixed pair is at most one since its angular separation is at most $\pi-\omega$, with equality exactly for the two lifts of each multiplier-one pair. Every inner chord is at most $2r<1$. Thus precisely the outer points are active, all the inner points are in $B$, and the total unit count on the circles is $3a-5+2\,1_{\{\omega=\pi/(a+1)\}}$. Distinct angles give same-circle distances at least $2r\sin\omega>m$, and the mixed minimum $m=R-r$ occurs on exactly the $a$ shared rays.

Add $u=n-2a$ sites in a triangular patch of mesh $m$ about the origin, as in [1920's construction](../sharp-relative-gap-nine-eighths-1920/lower.md). Explicitly use the block of points $m(i+j/2,\sqrt3\,j/2)$ with $0\le i,j<h=\lfloor\sqrt u\rfloor$ and complete to $u$ points within the next larger block. Nonzero differences have squared length at least $m^2$ by the positive integral form $i^2+ij+j^2$, and the first block contributes $2h(h-1)+(h-1)^2=3u-O(\sqrt u)$ shortest edges. The whole patch is in radius $O(m\sqrt n)=o(1)$, so every patch-to-circle distance is strictly between $m$ and one and its own diameter is below one. Consequently
$$
              N=9n/8+O(1),\qquad M\ge a+3u-O(\sqrt u)
                                     =9n/8-O(\sqrt n).
$$
All estimates hold uniformly under (5), including arbitrarily tiny positive angles. For $0<q\le(8\pi/3)^2$ choose $\omega=(3\sqrt q/(8\pi))\,\pi/(a+1)$; then $n\omega\to\sqrt q$. For $q=0$ take $\omega=\min(n^{-2},\sqrt{\epsilon_n/2})$, using $m\le2\omega^2$ eventually. These choices prove all the attainability claims.

The construction uses the classical idea of outer sites with inward junctions, compare [Vesztergombi, 1987](https://doi.org/10.1016/0012-365X(87)90027-6). The angle parameter here need not close a whole polygon. No historical priority is claimed. The [rare-distance problem](https://www.erdosproblems.com/132) on arbitrary sets is separate.

Run **python3 -IB verify.py** for finite exact diagnostics and compare **replay.txt**. The theorem, in particular its asymptotic and uniform statements, is proved analytically.
