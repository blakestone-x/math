# Two concentric circles with prescribed populations: a minimum formula and a change of grid

Fix two **distinct positive radii** about one center, and populations $a\ge b\ge1$ on the two circles, respectively. The more numerous shell need not be the outer one. Optionally include the center; let $\epsilon$ indicate its presence and $n=a+b+\epsilon$. Let $D$ count the distinct positive distances and $K$ those occurring on at most $n$ unordered pairs of the **whole** set.

For a positive integer $h$, define
$$
 f_h=h\big(2\lceil a/h\rceil+2\lceil b/h\rceil-1\big),\qquad
 F=\min_{h\ge1}f_h,\qquad m=\lfloor F/2\rfloor .
 \tag{1}
$$
It suffices to take $h\le a$, since $h>a$ gives $3h>f_a$.

**Theorem 1 (three lists).** For every $a,b$, let $S$ be the sum of the cardinalities of the three lists of **distinct positive** distances, within each shell and between them. A length present in two lists contributes twice. The minimum of $S$ is exactly $m$. At the level of angular supports, for sets $A,B$ of sizes $a,b$ in the circle group $\mathbb T=\mathbb R/(2\pi\mathbb Z)$, the minimum of
$$
 Y=|A-A|+|B-B|+|A-B|
$$
is exactly $F$. Both minima have a common construction. Center pairs do not enter $S$ or $Y$.

**Theorem 2 (global counts).** For $a\ge10^{30}$, uniformly over $1\le b\le a$, the two radii and the choice of center, every such configuration satisfies
$$
               K\ge m-70-2\epsilon,\qquad D\ge m-35.
 \tag{2}
$$
For every $a,b$ there is a configuration with $K\le D\le m+2\epsilon$. If the radius ratio is transcendental and the center is absent, **both global minima are exactly $m$** for $a\ge10^{30}$. The cutoff is a conservative sufficient bound, not a prediction about the first valid order.

**Theorem 3 (stability).** For $a\ge10^{30}$ assume $K\le m+a/25$. There is a rotation and a subgroup $\mathcal H$ of $\mathbb T$ of order $H$ with
$$
 A\subseteq\mathcal H=A-A,\qquad B\subseteq\beta+\mathcal H,\qquad
 2\beta\in\mathcal H .
 \tag{3}
$$
These are aligned or half-step grids. Put $E=K-m+70+2\epsilon$. Then
$$
 0\le W:=2H+|B-B|-F\le 6(E+1).
 \tag{4}
$$
If $b>2(E+1)$ then $A-B=-\beta+\mathcal H$ and $W\le 2(E+1)$. The four nonnegative losses comprising $W$ are given in (9) below. Conversely, (3) alone gives
$$
                 D\le\lfloor(F+W)/2\rfloor+1+2\epsilon.
 \tag{5}
$$
Thus for sequences $a\to\infty$, proximity to $m$ to within $O(1)$, or to within $o(a)$, is equivalent for $K$, for $D$, and for containment as in (3) with $W$ of that order.

For example, when $b\le a<2b$ we have $F=\min(3a,5b)$. Below the ratio $5/3$ a common grid of order $a$ is optimal for the three lists; above it a grid of order $2b$ with the smaller shell on a grid of order $b$ is optimal, with offsets as in the construction. At $a=5u,b=3u$ one obtains $m=\lfloor15u/2\rfloor$, exceeding the elementary separate-list scale $a+b/2$ by $u+O(1)$. Section 5 gives the general transition law and a converse for comparable populations.

These are restricted-geometry results. See [sources and scope](sources.md) for earlier concentric-shell results and the ingredients used here.

## 1. The joint angular minimum

We first record two bounds:
$$
 2a+b\le F\le \min(2a+2b-1,\ 12a/5+b).
 \tag{6}
$$
The lower bound follows termwise, with equality for $F$ exactly when $b$ divides $a$: equality needs $\lceil b/h\rceil=1$, $h=b$ and $h\mid a$. The first upper bound uses $h=1$. For the second, if $b\le 2a/5$ take $h=1$; if $b\ge3a/5$ take $h=a$. For $a/2\le b\le3a/5$ take $h=b$, giving at most $5b$. In the remaining interval $2a/5<b<a/2$, use $h=1$ when $a\le10$ since $b-1\le2a/5$, and otherwise take $h=\lceil a/2\rceil$, giving at most $5(a+1)/2\le12a/5+b$.

We use [Kneser's theorem](https://arxiv.org/pdf/1303.3539#page=1): for nonempty finite sets $X,Z$ in an abelian group and $\mathcal J$ the stabilizer of $X-Z$ under translation,
$$
 |X-Z|\ge |X+\mathcal J|+|Z+\mathcal J|-|\mathcal J|.
 \tag{7}
$$
The stabilizer is finite, since it acts freely on a nonempty finite set. In particular $|X-X|<3|X|/2$ forces $X-X$ to be a subgroup. Indeed, if $X$ meets $r\ge2$ cosets of the stabilizer of $X-X$, (7) gives at least $(2r-1)|\mathcal J|\ge3|X|/2$ differences. If $r=1$, the difference set lies in $\mathcal J$ and is invariant by it, hence equals it.

Consider $Y<F+a/10$; otherwise the desired angular lower bound is immediate. Since the three summands in $Y$ are at least $a,b,a$, respectively, (6) gives both $|A-A|<3a/2$ and $|A-B|<3a/2$. Thus $\mathcal H=A-A$ is a subgroup of order $H$; rotating puts $A\subseteq\mathcal H$. If $B$ met two cosets of $\mathcal H$, two disjoint translates of $A$ would lie in $A-B$, impossible. Write $B\subseteq\beta+\mathcal H$; we do **not** yet assume that $2\beta\in\mathcal H$.

There are two cases.

* If $|A-B|=H$, let $h$ be the order of the stabilizer of $B-B$. It divides $H$, since $0\in B-B\subseteq\mathcal H$ puts this stabilizer in $\mathcal H$. By (7),
$$
 Y=2H+|B-B|\ge 2h\lceil a/h\rceil+h(2\lceil b/h\rceil-1)=f_h\ge F.
$$
* If $|A-B|<H$, use instead the stabilizer of $A-B$, of order $h$. It too lies in $\mathcal H$ because $A-B$ is contained in one coset. The missing part of that coset contains a whole stabilizer coset. Hence
$$
 H+|A-B|\ \ge\ 2|A-B|+h
 \ \ge\ h(2\lceil a/h\rceil+2\lceil b/h\rceil-1)\ \ge\ F
 \tag{8}
$$
by (7). In this case $Y\ge F+b$.

This proves $Y\ge F$; the lower bound worked in any abelian group. For later use, whenever $A-A=\mathcal H$ and $B$ is in one coset, let $\mathcal J$ now always mean the stabilizer of $B-B$, $h=|\mathcal J|$, and $r=|B+\mathcal J|/h$. Then
$$
\begin{aligned}
 W={}&(f_h-F)+2(H-h\lceil a/h\rceil)\\
     &+2h(r-\lceil b/h\rceil)
       +\big(|B-B|-(2r-1)h\big).
\end{aligned}
 \tag{9}
$$
Every term is nonnegative by definition, divisibility, capacity and (7), respectively.

## 2. Folding by cosine and the construction

For a fixed pair of positive radii, a distance specifies the cosine of the angular difference. On the circle the fibers are precisely the orbits of negation. A self-difference set is symmetric and contains zero; deleting the zero distance, its list has size exactly the floor of half the difference-set size. Indeed zero is fixed and the only possible other fixed point is $\pi$. The mixed list has size at least $\lceil |A-B|/2\rceil$, and has no zero distance. Thus $Y\le 2S+2$. If $Y\ge F+1$ this gives $S\ge\lceil(F-1)/2\rceil=m$. If $Y=F$, Section 1 gives $|A-A|=|A-B|=H$, so the two corresponding lists together have at least $H$ entries, and the third has $\lfloor(F-2H)/2\rfloor$.

To attain both bounds take $h$ minimizing (1), $u=\lceil a/h\rceil$, $v=\lceil b/h\rceil$, $H=uh$. In the cyclic subgroup $\mathcal H$ of order $H$ take any $a$ angles for $A$. Its subgroup $\mathcal J$ of order $h$ has $u$ cosets. Take $b$ angles from $v\le u$ consecutive cosets in the cyclic quotient and add an offset $\beta$ to obtain $B$. Choose $\beta=0$ if $H$ is odd, and $\beta=\pi/H$ if $H$ is even. We have
$$
   |A-A|\le H,\quad |A-B|\le H,\quad |B-B|\le(2v-1)h.
$$
The last inequality counts the possible differences of the consecutive coset indices, allowing repetitions upon wrapping. Their sum is at most $f_h=F$. Moreover the entire mixed coset $-\beta+\mathcal H$ is symmetric with one fixed point for odd $H$ and none for even $H$. Thus the first two lists cost at most $\lfloor H/2\rfloor+\lceil H/2\rceil=H$, and the third at most $\lfloor(2v-1)h/2\rfloor$. This proves Theorem 1 and the upper bound of Theorem 2, since the center adds at most two lengths.

## 3. Forcing a common grid without a population-balance hypothesis

Let $\Delta_{11},\Delta_{12},\Delta_{22}$ be the three lists **with zero included for the two self-lists**. Let $P$ be the sum of the sizes of the three pairwise intersections restricted to positive lengths. Then
$$
              S-P\le D\le S+2\epsilon,\qquad
              D-K\le P+2\epsilon .
 \tag{10}
$$
The first lower bound subtracts pairwise overlaps, possibly overcorrecting at a triple overlap. On one shell any positive chord graph has degree at most two; on two shells a mixed length occurs on at most $2b\le n$ pairs by pinning on the smaller one. Thus a nonrare length must either occur in an intersection or be a center length. This counts multiplicities on the original set, not after deleting one shell.

Assume $a\ge10^{30}$ and $K\le m+a/25$. Counting the pairs used by nonrare lengths gives $D-K<n/2$. Then (6) gives
$$
 D+1\le 12a/10+b/2+a/25+(a+b+1)/2+1\le 3a.
$$
By the full-support overlap argument of [1799, §3](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md), the intersections are $O(a^{2/3})$ uniformly. Here is an explicit version for the stated cutoff.

Write $A_1=A,A_2=B$ and $V=-(A\cup B)$ in $\mathbb T$. Each $|A_i-A_j|\le2(D+1)$, so $|A+V|\le12a$. The [Plünnecke–Ruzsa inequality, Petridis Theorem 1.2](https://arxiv.org/pdf/1101.3507#page=2), with first set $A$, second set $V$ and indices $2,1$, gives
$$
                         |2V-V|\le12^3a .
$$
Here $2V$ is a sumset. Represent original angles in $[0,2\pi)$ and form their real differences. Subtracting one more representative from $A$ gives a real value in $(-4\pi,2\pi)$ whose residue lies in $2V-V$. Hence each coordinate after such a shift has at most $Ma$ possible values, with $M=3\cdot12^3$.

For each common distance in two different lists, choose one realizing real difference from each, say $x,y\in[-2\pi,2\pi]$. Distinct common distances give distinct points. These points lie on a graph locus
$$
                    \cos y=c+d\cos x,\qquad d>0,\quad(c,d)\ne(0,1).
$$
Indeed the product and the sum of squares determine an unordered pair of positive radii including repetitions. Translate the points and locus together by the $a^2$ distinct pairs of negative representatives from $A$. The translated points lie among at most $M^2a^2$ test points. Each shift contributes as many incidences as the intersection size $T$, even if the same point is reached from several shifts. By the [translated-locus bound, 2698, §1, (4)](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/concentric-circles-rare-distances-2698/theorem.md), valid on the closed square including tangencies,
$$
 T\le128\left(1+M^2+M^{4/3}a^{2/3}\right)<a/750 .
$$
For the last inequality, $M^4\le10^{15}$ and $a^{1/3}\ge10^{10}$. Thus $P\le3a/750$, and (10) implies
$$
 S\le K+6a/750+2\epsilon,\qquad
 Y\le 2S+2\le F+2a/25+12a/750+6<F+a/10 .
$$
Section 1 gives $A-A=\mathcal H$, $A\subseteq\mathcal H$ after rotation, and $B\subseteq\beta+\mathcal H$. If $2\beta\notin\mathcal H$, the mixed coset and its negative are disjoint, so cosine is injective on the mixed coset. This would give $S\ge (a-1)/2+(b-1)/2+a$, contradicting $S\le 12a/10+b/2+a/25+6a/750+2$. This proves (3), even if $b=1$.

## 4. Global minima and stability

Under (3) every angular difference is a rational multiple of $\pi$. The [torsion overlap bound, 1801, §2](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md) gives at most 12 common distances, **including zero**, for each two different lists. It applies to arbitrary positive radii with different unordered radius pairs. The two self-lists already share zero, so $P\le 11+12+12=35$. By (10),
$$
             D\ge S-35,\qquad K\ge S-70-2\epsilon .
 \tag{11}
$$
Since $S\ge m$, this proves (2) in the range of Section 3. Outside that range $D\ge K>m$, so (2) is unconditional for the stated orders.

When the radius ratio $\rho$ is transcendental there are no common **positive** entries under (3). Scale the two radii to $1,\rho$. A common positive entry would equate two squared lengths from different types
$$
   2-2\cos x,\qquad \rho^2(2-2\cos y),\qquad
   1+\rho^2-2\rho\cos z .
$$
The cosines are algebraic; every such equality yields a nonzero polynomial of degree at most two in $\rho$ (compare the leading or constant coefficient). Thus $P=0$, and without the center $K=D=S$ by (10). Outside the range of Section 3 the lower bound $m$ holds already. The construction proves the exact minima claimed.

The qualification on the radii matters. For $a=b$ a multiple of six, take aligned regular $a$-gons of radii 1 and 2 with no center. Then $m=3a/2$ and $S=m+1$. Length $2$ occurs at angle $\pi$ on the unit shell and $\pi/3$ on the other. Length $\sqrt3$ occurs at $2\pi/3$ on the unit shell and $\pi/3$ between shells. Hence $D\le m-1$, and $\sqrt3$ has at least $a+2a>n$ realizations, so $K\le m-2$.

For the quantitative statement put $\delta=Y-F$ and $q=H-|A-B|$. Under the hypothesis of Theorem 3, (11) gives $0\le\delta\le2S+2-F\le2(E+1)$. We have $W=\delta+q$. If $q>0$, inequality (8) gives $\delta\ge b$. Moreover
$$
 F+\delta=H+|A-B|+|B-B|\ge 2a+q+b .
$$
By (6), $q\le\delta+b-1\le2\delta-1$. Thus $W\le3\delta$ in all cases, and $q=0$ whenever $b>2(E+1)$, giving (4) and its strengthening. Conversely (3) puts the mixed list inside the orbits of a symmetric coset of size $H$ with at most two fixed points. The two self-lists have sizes $\lfloor H/2\rfloor$ and $\lfloor |B-B|/2\rfloor$. Adding at most $H/2+1$ mixed lengths and the center lengths proves (5). The equivalences follow from (2), (4), (5) and $K\le D$.

## 5. A population-dependent transition

Put $t=\lfloor a/b\rfloor$ and
$$
       G=\min\{(2+1/t)a,\ (2t+3)b\}.
$$
Then
$$
             0\le F-G\le\min(2t+1,2b).
 \tag{12}
$$
When $t=1$ in fact $F=G$.

For the upper estimates, $h=b$ gives at most $(2t+3)b$ and $h=\lceil a/t\rceil$ gives at most $(2t+1)\lceil a/t\rceil$, with no rounding for $t=1$. Also $(2t+3)b-(2+1/t)a\le2b$ since $a\ge tb$.

For the lower estimate take any $h$, $u=\lceil a/h\rceil$, $v=\lceil b/h\rceil$. When $v=1$, either $u\le t$ and $f_h\ge 2a+a/t$, or $u\ge t+1$ and $f_h\ge(2t+3)b$. Otherwise $f_h\ge 2a+(2-1/v)b$. The maximum of $\min(a/t,(2t+3)b-2a)$ over real $a$ is attained at the intersection and equals $(1+2/(2t+1))b$. Thus the last lower bound suffices for $t\ge2$ or $v\ge3$. If $t=1,v=2$, then $2\le u\le4$. For $u=2,3$, $(2u+3)h\ge3a$; for $u=4$, $11h\ge11b/2$. This proves (12).

**Comparable-population inverse statement.** Along any sequence with $a\to\infty$ and $a/b$ bounded, $K=m+o(b)$ (equivalently $D=m+o(b)$) holds if and only if, eventually and after a rotation, there are nested cyclic subgroups $\mathcal J\subseteq\mathcal H$ of orders $h,H$ such that
$$
 \begin{gathered}
 A\subseteq\mathcal H,\qquad B\subseteq\beta+\mathcal J,\qquad
 2\beta\in\mathcal H,\\
 H=sh,\qquad s\in\{t,t+1\},\qquad (2s+1)h=G+o(b).
 \end{gathered}
 \tag{13}
$$
In the necessary direction the groups can be taken to be $A-A$ and $B-B$ (respectively $\mathcal H$ and $\mathcal J$).

Indeed $b\to\infty$, $t=O(1)$, and (3), (4), (12) give $2H+|B-B|=G+o(b)$. When $t\ge2$ the intersection estimate above gives $G-2a\le7b/5$, so $|B-B|<3b/2$ eventually. For $t=1$, if $H<2b$, the set $B$ occupies more than half its coset and $B-B=\mathcal H$ by intersection of translates. If $H\ge2b$, then $G\le5b$ gives $|B-B|\le b+o(b)$. In all cases $B-B$ is a subgroup $\mathcal J$ by (7) or the full-coset conclusion; $B$ is in one of its cosets, with any representative in $B$ still satisfying the offset condition in (3).

Write $s=H/h$. Then $sh\ge a$ and $h\ge b$. If $s<t$, we have $t\ge2$ and $(2s+1)h\ge(2+1/(t-1))a$, exceeding $G$ by at least $a/[t(t-1)]$. If $s>t+1$, the excess is at least $2b$. Both are impossible eventually. This proves necessity. Conversely (13) bounds the two self-lists by $H/2,h/2$ and the mixed list by $H/2+1$. Use (10), (2) and (12) to conclude.

The switch between the two possible indices in (13) is at
$$
             a/b=t+\frac{2t}{2t+1}.
$$
On any subsequence a fixed positive distance below this switch the index must be $t$, and above it the index must be $t+1$, by comparing $(2+1/t)a$ and $(2t+3)b$. The exact integer formula (1), not continuous rounding of $G$, is used for arbitrary unbalanced populations. No claim of uniqueness of angular subsets, or of the exact global minimum at every algebraic ratio, is made.
