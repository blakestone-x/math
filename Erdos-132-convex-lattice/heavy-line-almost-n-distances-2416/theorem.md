# A heavy line forces at least $(1-o(1))n$ distinct distances

Let $S$ be a set of $n$ distinct points in the Euclidean plane. Let $D$ count the **distinct positive distances** determined by $S$, not its diameter. Write $\mu(d)$ for the number of unordered pairs of $S$ at distance $d$, and let
$$
                      K=\#\{d:1\le\mu(d)\le n\}.
$$

**Theorem.** Fix $0<\epsilon\le1/16$. If **one real line** contains at least $n^{13/16+\epsilon}$ points of $S$, then
$$
 \boxed{\displaystyle D\ge n-O_\epsilon(n^{1-2\epsilon/7}),\qquad
             K\ge \frac n2-O_\epsilon(n^{1-2\epsilon/7}).}       \tag{1}
$$
The other points are arbitrary. In particular every fixed budget $D\le(1-\delta)n$, $\delta>0$, rules out this line once $n$ is sufficiently large depending on $\epsilon,\delta$. The first leading coefficient is sharp. Even with half the set on a line, an absolute additive error in the bound for $D$ is impossible (§5).

This strengthens the **distance-budget hypothesis**, not the collinearity exponent, in the following comparison. [Raz, Roche-Newton and Sharir, Theorem 1](https://arxiv.org/pdf/1410.1654#page=2) proved an $O(n^{43/52}\operatorname{polylog}n)$ line bound at $D\le n/5$. [Das, Pohoata and Sheffer (DPS), Corollary 1.17](https://arxiv.org/pdf/2410.20618v1#page=6) give $O_\eta(n^{13/16+\eta})$ there for every $\eta>0$. We use their expansion and unequal-height incidence method. To recover the leading constant one, we use multiple horizontal anchor rows at geometrically spaced population levels. Their vertical gaps are pooled using truncated counts, so a distance appearing with low multiplicity in many lists need not be discarded in all of them.

For related work, [Das and Sheffer, Theorems 1.1–1.2](https://arxiv.org/pdf/2504.04594v1#page=3) control distances from a line to spaced sets in transverse strips or suitable nonlinear strips. We assume neither a strip nor spacing. The bounds here are conditional on a heavy line, not a solution of the general [Erdős–Pach problem](https://www.erdosproblems.com/132). They make no priority claim. The citations and comparison were checked on 2026-12-13.

## 1. An unequal-height estimate uniform over pairs of shifted copies

We can suppose $D\le n$, since otherwise the first bound in (1) is immediate. Throughout the proof we may include zero alongside the squared distances, giving $D+1\le n+1$ possible values. Rotate the given line to be horizontal, take the most populated **actual** horizontal row of $S$ and translate it to height zero. Its size is $m\ge n^{13/16+\epsilon}$. Let $\nu$ be the maximum number of points of $S$ on any vertical line.

We need the following estimate. Take any $A\subset\mathbb R$ with $|A|\le2m$, and any finite $T\subset\mathbb R^2$ with $|T|\le2n$ and at most $2\nu$ sites per vertical line. Count
$$
 Q_2(A,T)=\#\{(a,b,p,q)\in A^2\times T^2:
 (a-p_x)^2+p_y^2=(b-q_x)^2+q_y^2,\quad p_y^2\ne q_y^2\}.
$$
Then
$$
                       Q_2(A,T)\ll_\epsilon m^2 n^{1-2\epsilon}. \tag{2}
$$
The constant is independent of $A,T$ and, in particular, of any vertical translations used to make $T$. **No distance budget on a translated union** is assumed.

Here is the derivation, to specify which parts of [DPS §9.2](https://arxiv.org/pdf/2410.20618v1#page=26) apply. Put $\eta=\epsilon/100$. First use the heaviest row and a vertical column of size $\nu$ in the original set. Their supporting lines are perpendicular. The row determines at most $n+1\le m^{5/4}$ distances including zero for sufficiently large $n$, since $(13/16)(5/4)>1$. Thus [DPS Corollary 1.14](https://arxiv.org/pdf/2410.20618v1#page=6) gives
$$
 n+1\gg_\eta \min\left\{
 \frac{m^{28/13-\eta}\nu^{4/13-\eta}}{(n+1)^{12/13}},
 m^2,\ m\nu\right\}.
$$
The $m^2$ branch is impossible eventually. Bounding $m^\eta\nu^\eta\le n^{2\eta}$ in the first branch gives
$$
 \nu\ll_\epsilon n^{25/4+8\eta}m^{-7}+n/m
     \ll_\epsilon n^{9/16-7\epsilon+8\eta},                       \tag{3}
$$
where the last inequality uses $\epsilon\le1/16$ to cover $n/m$.

For (2) use the grid $A^2$ and one curve
$$
                     (x-p_x)^2-(y-q_x)^2=q_y^2-p_y^2
$$
per ordered pair of targets with unequal squared heights. They are irreducible hyperbolas: after an invertible affine change of coordinates the equation is $uv=c\ne0$. Their normalized equations belong to the three-dimensional family $x^2-y^2+a x+b y+c=0$, with three free coefficients. Distinct curves share no irreducible component. Each repeated curve determines $p_x,q_x$ and the difference of squared heights, so there are at most $2\nu$ choices of $p$ and then at most two of $q$.

On each dyadic multiplicity class $[j,2j)$ there are $O(n^2/j)$ distinct curves. Apply [Sharir–Zahl, Theorem 1.3](https://arxiv.org/pdf/1604.07877#page=5), dimension three, with exponent loss $\eta$ to these distinct curves, then multiply by $2j$. This uses the point and curve exponents $6/11$ and $9/11+\eta$, together with the $2/3,2/3$ term and both linear terms. The positive powers $j^{2/11-\eta}, j^{1/3}, j$ sum geometrically up to $4\nu$; for the linear curve term use total multiplicity $O(n^2)$. Hence
$$
 Q_2(A,T)\ll_\epsilon
 \nu^{2/11}m^{12/11}n^{18/11+2\eta}
 +\nu^{1/3}m^{4/3}n^{4/3}
 +\nu m^2+n^2 .
$$
Dividing by $m^2 n$ and using (3), the four exponents of $n$ in these upper bounds are at most
$$
 -\frac{24}{11}\epsilon+\frac{38}{11}\eta,\qquad
 -\frac1{48}-3\epsilon+\frac83\eta,\qquad
 -\frac7{16}-7\epsilon+8\eta,\qquad
 -\frac58-2\epsilon.
$$
All are at most $-2\epsilon$, proving (2).

## 2. Most points belong to sizable parallel rows

Put $L=\lceil n^{2\epsilon/7}\rceil$. Call a horizontal row heavy when its size is at least $m/L$. Let $B$ consist of the $r$ sites of $S$ on all other rows. For the set $X$ of horizontal coordinates in the row at height zero, the $mr$ ordered pairs from $X$ to $B$ determine at most $n+1$ squared distances. Cauchy–Schwarz and (2) give
$$
             \frac{m^2r^2}{n+1}\le
                    \frac{4m^2 r}{L}+O_\epsilon(m^2 n^{1-2\epsilon}).
\tag{4}
$$
Indeed for the terms of equal absolute height there are $r$ choices of $p\in B$, fewer than $2m/L$ choices of $q\in B$ at height $\pm p_y$, $m$ choices of $a\in X$, and at most two choices of $b\in X$ by the distance equation. The other terms are exactly $Q_2(X,B)$. Thus
$$
            r\ll_\epsilon n/L+n^{1-\epsilon}\ll_\epsilon n/L .
\tag{5}
$$
This uses the positive-root bound for the quadratic in $r$ (or separates the larger of the two right-hand terms).

## 3. Selecting different gaps and counting their popular lengths

For each occupied height $y$ put $X_y=\{x:(x,y)\in S\}$ and $m_y=|X_y|$. There are $k\ge1$ heavy rows. Consider levels
$$
 u_j=(m/L)(1+1/L)^j,\qquad j=0,1,\dots,\quad u_j\le m .
$$
At level $j$ choose as anchor $a_j$ the **lowest height** of a row with $m_y\ge u_j$. Join its row to every row of size at least $u_j$, including itself. The gaps $g=y-a_j$ at this level are nonnegative and distinct. For each gap across all levels retain its **highest** producing level $j(g)$ and the corresponding ordered row pair. Keep only the $k$ gaps of largest retained level, breaking ties arbitrarily; there are at least $k$ gaps from level zero.

Let $G$ be the chosen set of gaps. If the heavy row sizes in decreasing order are $b_1,\dots,b_k$, then the $i$-th largest retained level value is at least $b_i/(1+1/L)$. Indeed the largest level not exceeding $b_i$ simultaneously produces at least $i$ different gaps, each of which can only improve its retained level. Hence
$$
                   \sum_{g\in G}u_{j(g)}\ge\frac{n-r}{1+1/L}.
\tag{6}
$$
This comparison does not require independent target rows at different levels.

For $g\in G$ write $j=j(g)$, $P=X_{a_j}$ and $Q=X_{a_j+g}$. Let
$$
             M_g(d)=\#\{(x,y)\in P\times Q:(x-y)^2+g^2=d\},
$$
where $d$ now denotes a squared distance, possibly zero. These auxiliary counts are **ordered**, also at gap zero. For $s_j=\lfloor u_j/L\rfloor$, put
$$
                  z_g(d)=\frac{M_g(d)}{2s_j}.
$$
For sufficiently large $n$ we have $m/L^2\to\infty$ because $13/16+\epsilon-4\epsilon/7>0$. In particular $1\le s_j\le\min(|P|,|Q|)$ and $s_j\ge u_j/(2L)$ uniformly over the levels.

We use the elementary truncated difference inequality
$$
 \sum_t\min(r_{P-Q}(t),s)\ge s(|P|+|Q|-s),\qquad
                         1\le s\le\min(|P|,|Q|),                  \tag{7}
$$
where $r_{P-Q}$ counts ordered representations. Order $P$ and $-Q$ increasingly and form the $|P|$ by $|Q|$ sum matrix, indexed from one. For $i=1,\ldots,s$ use row $i$ through column $|Q|-i+1$, then continue down that column to the last row. These paths are pairwise disjoint, each strictly increasing along the path, and their sizes sum to $\sum_i(|P|+|Q|-2i+1)=s(|P|+|Q|-s)$. Each value is used at most $s$ times, proving (7).

At most two signed differences map to one $d$ at fixed gap. The sum of their counts truncated individually at $s_j$ is at most the merged count truncated at $2s_j$. Therefore
$$
 \sum_d\min(z_g(d),1)
 \ge (|P|+|Q|-s_j)/2
 \ge (1-1/(2L))u_j.                                              \tag{8}
$$
By (5), (6) and (8), the total over $g\in G$ is at least $n-O_\epsilon(n/L)$.

## 4. Controlling cross-gap coincidences

Every $d$ in §3 comes from the original $S$. For nonnegative $x,y$,
$$
             \min(x,1)+\min(y,1)-\min(x+y,1)\le xy
$$
(by $(1-x)(1-y)\ge0$ when both are at most one, and directly otherwise). Iterating and summing gives
$$
 D+1\ \ge\ \sum_{g,d}\min(z_g(d),1)
                -\sum_{g<g'}\sum_d z_g(d)z_{g'}(d).              \tag{9}
$$

Consider any fixed ordered pair of levels $j,j'$, allowing equality. For all chosen gap pairs $g<g'$ assigned respectively to these levels,
$$
              \sum_{g,g'}\sum_d M_g(d)M_{g'}(d)
                        \ll_\epsilon m^2 n^{1-2\epsilon}.          \tag{10}
$$
To see this, take $A=X_{a_j}\cup X_{a_{j'}}$ and let $T$ be the union of the copies of $S$ shifted vertically by $-a_j$ and $-a_{j'}$. These sets meet the size and column conditions of (2). The ordered quadruple for a common squared distance maps to
$$
          (x,x',(y,g),(y',g'))\in A^2\times T^2 .
$$
Its heights have unequal squares because the gaps are nonnegative and different. The map is injective **for this pair of levels**: the output recovers the two gaps, and each level and gap specify one ordered row pair. Thus coinciding projections of anchors or coinciding points of shifted copies do not invalidate (10). We never use a curve bound on the union of an unbounded number of translates.

Finally
$$
                \sum_j 1/s_j
                 \le \frac{2L^2}{m}\sum_{j\ge0}(1+1/L)^{-j}
                 =\frac{2L^2(L+1)}m\le\frac{4L^3}m.
$$
Divide (10) by $4s_js_{j'}$ and sum over ordered level pairs. The loss in (9) is
$$
       O_\epsilon\left(m^2 n^{1-2\epsilon}(\sum_j 1/s_j)^2\right)
                           =O_\epsilon(L^6 n^{1-2\epsilon}).
$$
This is uniform as $L$ grows. Combining the estimates,
$$
                D+1\ge n-O_\epsilon(n/L+L^6 n^{1-2\epsilon})
                    = n-O_\epsilon(n^{1-2\epsilon/7}).
$$
This proves the first part of (1), and in particular implies the weaker exponent saving $\epsilon/6$.

Return to **unordered** pairs of distinct original sites. Every positive length not counted by $K$ costs at least $n+1$ such pairs. Hence
$$
                        D-K\le\binom n2/(n+1)<n/2 .
$$
The bound on $K$ follows from the one on $D$, including when $D>n$. No rarity computed solely on chosen rows has been promoted to whole-set rarity.

## 5. A two-row obstruction to a bounded error

A collinear arithmetic progression shows the coefficient one for $D$ cannot increase. There is also an unbounded deficit even with exactly two parallel rows of equal size. Take $N$ a product of $t\ge1$ different odd primes, $m=N+1$, and
$$
                   S=\{0,\ldots,m-1\}\times\{0,\sqrt N\}.
$$
Now $n=2m$. The two squared-distance lists are $i^2$ for $1\le i\le N$ and $N+j^2$ for $0\le j\le N$. Their intersection has $2^{t-1}$ values: the factorizations $ab=N$ with $a<b$ correspond exactly to $i=(b+a)/2$, $j=(b-a)/2$. These are integers in the required ranges with $j>0$, and recover the factors uniquely. Thus $D=n-1-2^{t-1}$. Every common length is rich: it has $2(m-i)+2(m-j)=4m-2b>n$ pairs. No length in a single list alone is rich, so $K=n-1-2^t$ here. This illustrates real cross-list contamination, not sharpness of the error exponent or of the coefficient for $K$.

**Diagnostics.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The finite checks exercise the exponents, paths, level selection, shifted-copy injections and the two-row family. They do not replace the proof.
