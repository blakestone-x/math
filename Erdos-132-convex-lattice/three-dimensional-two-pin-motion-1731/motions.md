# A rectangular motion bound from skew inverse classes

Let $P$ be an ordered set of $m$ planar sites. Let $B\ge1$ and assume any fixed displacement occurs on $O(B)$ ordered pairs of $P$ whose index gap is at least $2B+2$. Let $h_i$, $1\le i\le a\le m$, be distinct direct plane isometries with $p_i=h_i^{-1}(0)\in P$. Repeated owners $p_i$ are allowed. An inverse class $(w,v)$ consists of the indices with $h_i^{-1}(w)=v$. Assume every such class has size at most $R$.

**Lemma.** If $A_i\subseteq h_i(P)$ have total size at least $dam$, $0<d\le1$, and union of size at most $Em$, $E\ge1$, then, with $\lambda_a=\log(2a)$,
$$
1\ll d^{-4}E^2
\left(
 \frac Ba+\sqrt{\frac Bm}+
 \left(\frac Ba\right)^{3/4}+
 \frac{\sqrt{\lambda_a}}{a^{1/4}}+
 \frac{R^2}{a^2}+\frac{m^{1/6}\sqrt R}{a}
\right).
\tag{M}
$$
The implicit constant can depend on the one in the displacement hypothesis. The change from [the earlier rectangular estimate](../rare-distance-forty-one-over-102-growth-1712/motions.md) is in small-source rotations. Count short output gaps against surviving inputs separately at each target multiplicity. The skew lines below then control how often a large number of classes at that multiplicity can occur at one center.

## 1. Basic class counts

Write $c_{wv}$ for inverse class sizes. Two different direct frames cannot agree at two different points; hence there are finitely many nonsingleton classes, each ordered distinct pair is in at most one such class, and any two such classes share at most one index. Call a class large if $c_{wv}>2\sqrt a$. Let $W_w$ be the total membership of large classes at $w$; let $S_w$ be the number of ordered distinct pairs in common small (not large) classes at $w$. Then
$$
\sum_w W_w\le2a,\quad \sum_w S_w\le a^2,\quad
\sum_w S_w^{3/2}\ll a^{5/2},\quad
\sum_w S_w^2\ll a^3\lambda_a .
\tag{1}
$$
For the first, if $c$ large classes have total membership $M$, Cauchy–Schwarz on membership per index gives $M^2/a\le M+c^2$, and $c\le M/(2\sqrt a)$. The second is the pair count.

For $u\ge2$ the number of classes of size at least $u$ is
$$
O(a^2/u^3+a/u).
\tag{2}
$$
This is [1712, motions §1](../rare-distance-forty-one-over-102-growth-1712/motions.md#1-inverse-class-estimates): the complex inverse graphs $v=\beta_i w+\gamma_i$, $|\beta_i|=1$, project to real lines after rotating the common output coordinate to avoid slope $-1$ and using coordinates $v+w,-\mathrm i(v-w)$. In those coordinates the slopes are real. A common generic real-linear functional on both coordinates preserves all incidences, separates parallel intercepts and separates distinct pairwise intersections, by avoiding finitely many directions. Apply the ordinary planar rich-line bound.

For $p=3/2,2$, weighted Hölder gives
$$
S_w^p\le a^{p-1}\sum_{v:\,2\le c_{wv}\le 2\sqrt a} c_{wv}^{p+1}.
$$
On summing the inner powers over all centers, one dyadic scale $u\le 2\sqrt a$ costs $O(a^2u^{p-2}+a u^p)$ by (2). The sums are respectively $O(a^2)$ and $O(a^2\lambda_a)$, which proves (1).

## 2. Dense centers and skew lines

For a dyadic integer $u$ let $g_w(u)$ count indices at $w$ in classes of size in $[u,2u)$. For $2\le u\le a^{1/4}$ we claim
$$
\sum_{w:\ g_w(u)\ge u^2} g_w(u)\ll a^2/u^3 .
\tag{3}
$$
This improves the $O(a^2/u^2)$ membership bound from (2) at centers supporting many such classes.

In the complex notation above rotate the common output coordinate to avoid slope $-1$. Use the rotated labels $v$ and coefficients $\beta_i,\gamma_i$ in this paragraph. Write
$$
\beta_i=\frac{1+\mathrm i t_i}{1-\mathrm i t_i},\qquad
b_i=(1-\mathrm i t_i)\gamma_i,\qquad t_i\in\mathbb R .
$$
The frames give $a$ distinct points $(t_i,b_i)\in\mathbb R\times\mathbb C=\mathbb R^3$. Class $(w,v)$ corresponds exactly to incidences on the real line
$$
b=v-w-\mathrm i t(v+w),\qquad t\in\mathbb R.
\tag{4}
$$
The intercept and slope recover both labels. Lines at one $w$ and different $v$ are pairwise skew: their directions are different and equality at a real $t$ would require $(1-\mathrm i t)(v-v')=0$. Thus any plane contains at most one line for that $w$, including when $w=0$.

Take all the lines in (3), i.e. the scale-$u$ classes at the indicated centers. If there are $N$ lines, each such center has at least $u/2$ lines, so at most $2N/u$ lines lie in any plane. If $N<a$, the left side of (3) is at most $2uN<2ua\le 2a^2/u^3$ by $u^4\le a$. **No spatial incidence theorem is needed when there are more points than lines.**

For $N\ge a$ use Sharir and Solomon, *Incidences between Points and Lines in Three Dimensions*, [SoCG 2015, Theorem 2, equations (2)–(3), p. 554](https://drops.dagstuhl.de/storage/00lipics/lipics-vol034-socg2015/LIPIcs.SOCG.2015.553/LIPIcs.SOCG.2015.553.pdf#page=2) ([arXiv:1501.02544v1, p. 2](https://arxiv.org/pdf/1501.02544v1#page=2)). For $a$ distinct points and $N$ distinct lines in real three-space, with at most $s_0\le N$ lines in each plane, this gives in our range
$$
I\ll a^{1/2}N^{3/4}+a^{2/3}N^{1/3}s_0^{1/3}+a+N.
$$
Indeed in their $a\le N^{3/2}$ branch the coefficient on the first and third terms is $O(b^{\log(a^2 N)/\log(N^3/a^2)})$ for fixed $b>1$; the exponent is at most $3$ for $2\le a\le N$. Their Theorem 2 does not require a regulus cap. Here $s_0=2N/u\le N$ works (or use the integer number of represented centers). Since $I\ge uN$,
$$
uN\ll a^{1/2}N^{3/4}+a^{2/3}N^{2/3}u^{-1/3}+N.
$$
For sufficiently large $u$ absorb the last term. Either remaining term gives $N\ll a^2/u^4$. For bounded $u\ge2$ this holds by counting pairs with a larger absolute constant. Each line has fewer than $2u$ points of the frame set, proving (3).

## 3. The rectangular count

For $y\in P$ and an index $k$ let $N_{yk}$ count $i$ with $h_i y\in A_i\cap A_k$. Cauchy–Schwarz on the union, and then on the $ma$ entries, gives
$$
\sum_{y,k}N_{yk}=\sum_{i,k}|A_i\cap A_k|\ge d^2 a^2m/E,\qquad
S=\sum_{y,k} N_{yk}^2\ge d^4a^3 m/E^2.
\tag{5}
$$
A contribution for $i,j,y,k$ requires the input $h_k^{-1}h_j y\in P$ to be taken into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$. The input determines $y$ for fixed $i,j,k$.

**Translations.** Write $h_i(y)=U_i(y-p_i)$ with $U_i$ a rotation matrix. For a subset $D\subseteq P$ the ordered displacement multiplicities $r_D$ satisfy $\sum_v r_D(v)^2\ll B|D|^2$: the long gaps have multiplicity $O(B)$ for each displacement, and the short gaps total $O(B|D|)$ pairs each counted at multiplicity at most $|D|$. The gap is in $P$. At fixed $U_i=U_j=U$ the owners form a set $D_U$ without repetition. The conjugate translation is by $U_k^{-1}U(p_j-p_i)$. At fixed $U,k$ Cauchy–Schwarz on displacement counts of $P,D_U$ gives $O(Bm|D_U|)$ contributions. Summing costs $O(Bma^2)$ as $\sum_U|D_U|=a$. This includes identities.

**Rotations.** For $U_i\ne U_j$ the motion $h_i h_j^{-1}$ is a nonidentity rotation of matrix $U=U_i U_j^{-1}$ centered at the unique $w$ with $h_i^{-1}w=h_j^{-1}w$. Its conjugate has the same rotation matrix about $v_k=h_k^{-1}w$. For this fixed source pair $i,j$, let $F_k$ consist of all inputs $x\in P$ for which
$$
Ux+(I-U)v_k\in P.
$$
Thus $\sum_k |F_k|$ is an upper bound for the contribution of the pair. We need no assumption about how the points of $F_k$ arose.

## 4. Small-source rotations

For the $S_w$ source pairs in small classes at $w$ first allow targets $k$ with class size in $[u,2u)$ for a dyadic $u<a^{1/4}$. Include $u=1$ for singletons. At this $w$ and source pair put $g=g_w(u)$ and $Z=\sum_{k\ \mathrm{in\ this\ scale}} |F_k|$. Then
$$
Z^2/m\le\sum_{k,l\ \mathrm{in\ this\ scale}} |F_k\cap F_l|
\ll B g^2+B u Z .
\tag{6}
$$
For common inputs with long-gap outputs the output displacement is fixed for each pair $k,l$, and the first output determines the input. This gives $O(Bg^2)$. For a short gap, **fix a surviving input and one index $k$ giving an output**. It has $O(B)$ possible neighboring outputs, including itself. Each such output determines $v_l$ because $I-U$ is invertible, and there are fewer than $2u$ eligible $l$ with that value. This charges against $Z$, not $mg$.

Solving (6) and also using $Z\le mg$ yields
$$
Z\ll g\sqrt{mB}+m\min(g,Bu).
\tag{7}
$$
The first term summed over scales and source pairs costs $O(a^3\sqrt{mB})$, since the scales partition a subset of the target indices and $\sum S_w\le a^2$.

For the second term omit its factor $m$ temporarily. At $u=1$ the cost is at most $a^2 B$. At $u\ge2$, centers with $g<u^2$ cost at most $a^2u^2$, totaling $O(a^{5/2})$ over these scales. On the other centers use both (1) and (3):
$$
\begin{aligned}
\sum_{w:\ g_w(u)\ge u^2} S_w\min(g_w(u),Bu)
&\ll \min\left\{a^2 B u,\;
  (a^{5/2})^{2/3}
  \left((Bu)^2 a^2/u^3\right)^{1/3}\right\}\\
&=\min\left\{a^2 B u,\; a^{7/3}B^{2/3}u^{-1/3}\right\}
\quad\text{up to a constant.}
\end{aligned}
$$
For the second bound apply Hölder with exponents $3/2,3$ and $\min(g,Bu)^3\le (Bu)^2g$. The dyadic sum is $O(a^{9/4} B^{3/4})$: use the increasing bound through $u=(a/B)^{1/4}$ and the decreasing one thereafter. This remains an upper bound if the splitting point is outside the range.

Finally combine all remaining target scales $u\ge a^{1/4}$, **including large classes**, writing $G_w$ for their total membership at $w$. We can assume $a\ge2$, since $a=1$ is immediate in (M). By (2), summing the dyadic bounds $O(a^2/u^2+a)$ gives $\sum_w G_w\ll a^{3/2}$, and $G_w\le a$. Trivially these targets cost at most
$$
m\sum_w S_w G_w
\le m\left(\sum_w S_w^2\sum_w G_w^2\right)^{1/2}
\ll m a^{11/4}\sqrt{\lambda_a}.
$$
All sums with singletons above are only over centers of a nonsingleton source pair.

## 5. Large-source rotations

For completeness, this part does not require the skew-line argument. At a fixed $w$ let $D_w$ count ordered distinct pairs in common large classes; $D_w\le R W_w$. For each such source pair set $Z_{ij}=\sum_k|F_k|$ with all targets allowed. As in (6) but separating equal centers,
$$
Z_{ij}^2/m\le R Z_{ij}+
 \sum_{k,l:\ v_k\ne v_l} r_P((I-U)(v_k-v_l)).
$$
At equal centers one has at most $R$ choices of $l$ per $k$. For a fixed nonzero vector $v_k-v_l=b$, the vectors $(I-U)b$ for different rotation matrices $U$ are distinct points on a circle of radius $|b|$ centered at $b$. The sum of $r_P$ on this circle is $O(m^{4/3})$: use the equal-radius incidence bound for the $m$ circles centered at $x+b$, $x\in P$, and the sites of $P$ (e.g. [batch 1703, §6, (20)](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf)). Among these source pairs at $w$, one rotation occurs at most $W_w$ times since that motion and $i$ determine $j$.

Let $Z_w$ sum $Z_{ij}$ over the $D_w>0$ indicated pairs. Cauchy–Schwarz gives
$$
Z_w^2/(m D_w)\ll R Z_w+a^2 W_w m^{4/3},\qquad
Z_w\ll mR^2 W_w+m^{7/6}a\sqrt R\,W_w.
$$
Thus the total large-source contribution is $O(mR^2 a +m^{7/6}a^2\sqrt R)$ by (1).

Combining §§3–5, absorbing the $ma^{5/2}$ cost into $ma^{11/4}\sqrt{\lambda_a}$, and comparing with (5) proves (M). The chart (4) is used only at dense small-target scales; all exceptional and larger target scales are charged independently.
