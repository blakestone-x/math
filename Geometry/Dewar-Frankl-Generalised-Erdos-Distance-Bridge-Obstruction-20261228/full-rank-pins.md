# Many radii at every pin from one full-rank projection

**27 December 2026 · Research draft for review.** This elementary extension of [the unequal-side argument](pinned-604-additive-sets/anisotropic.md) uses neither recent distance preprint. It permits growing rank, varying generators and sets of vanishing density. The main requirement is a rational independence test on the generators.

## Statement

Let $b_1,\dots,b_d\in\mathbb C$ be linearly independent over $\mathbb Q$. Set $V=\sum_i\mathbb Q b_i$. Assume there is a single $u_0\in V$ such that
$$
      \operatorname{Re}(\overline{u_0} b_1),\dots,
      \operatorname{Re}(\overline{u_0} b_d)
      \quad\text{are linearly independent over }\mathbb Q.        \tag{1}
$$
Equivalently $V$ has some nonzero vector with no nonzero perpendicular in $V$. For integers $r_i\ge1$ take the box
$$
 B=\{\textstyle\sum_i m_i b_i:m_i\in\mathbb Z,\ |m_i|\le r_i\}.
$$
Write $R_i=4r_i$, $R_*=\min R_i$, $J=\lfloor\log_2\max R_i\rfloor$, $N=|B|$ and
$$
                 E=\frac{4d\,24^d (J+1)N}{R_*}.
$$
For every subset $P$ of a translate of $B$, $n=|P|\ge2$, **every** $x\in P$ has at least
$$
                        D_x(P)\ge (n-1-E)/4                              \tag{2}
$$
distinct positive distances. If no pair of perpendicular lines through zero splits $V$ as the direct sum of its intersections with those lines, replace $4$ by $2$ in (2). Another bound, useful when $E$ is larger, is
$$
                      D_x(P)\ge \frac{(n-1)^2}{4(n-1)+E}.                \tag{3}
$$
In particular $E=O(n)$ suffices for linear growth, and $E=O(n\sqrt{\log(2n)})$ suffices for the conjectured strong pin scale. The conclusions for the aggregate persist when just a fixed positive fraction meets these tests. For fixed rank and equal widths $r$, $n\gg_d r^{d-1}\log(2r)$ suffices for linear growth under (1).

If $E=O(n)$, every fixed connected graph on $v$ vertices gives $\gg n^{v-1}$ labeled edge-length records even with one specified vertex pinned. Extend along a rooted spanning tree. Every step offers $\gg n$ lengths after excluding the bounded number of used points. Choose one witness per partial record and length. A first differing choice distinguishes the resulting full records. When the hypothesis only holds on a fraction, the specified pin must belong to that fraction.

For example take $b_1=1,b_2=i\sqrt2,b_3=\sqrt3+i\sqrt5$. The projections for $u_0=b_3$ are $\sqrt3,\sqrt{10},8$, rationally independent by the distinct square classes. Here $V$ does contain perpendicular vectors, such as $b_1,b_2$. Any $V$ closed under multiplication by $i$ fails (1), including the rational square grid span.

## 1. A polynomial and the exceptional directions

We can translate $P$ into $B$. Use any rational basis of the span of the finitely many reals $\operatorname{Re}(\overline b_j b_i)$. The columns representing $\operatorname{Re}(\bar u b_i)$ in this basis for $u=\sum_j a_jb_j$ have rational linear entries in $a$. By (1) a $d$-row minor $f(a)$ is a nonzero homogeneous polynomial of degree $d$. Every $u\in V$ with a nonzero perpendicular vector in $V$ has $f(a)=0$.

For a real line $\ell$ through zero put $a_\ell=\dim_\mathbb Q(V\cap\ell)$. Then $a_\ell+a_{\ell^\perp}\le d$, and equality implies that reflection in $\ell$ preserves $V$ by the two-summand decomposition. At most one **unordered** orthogonal pair can give equality. Otherwise composing reflections produces a rotation preserving $V$ with nonreal multiplier $\lambda$. Multiplication by $\lambda-\lambda^{-1}$ would produce a nonzero perpendicular in $V$ for every nonzero $u\in V$, contradicting (1).

Fix $x\in P$. For distinct $y,z$ equidistant from $x$, put $u=y-z$, $v=y+z-2x$. They are perpendicular, the pair determines $y,z$ at this pin, and both lie in the coefficient box of widths $R_i$. If $v=0$, $z$ is the antipode of $y$. If $u$ lies on either of the two exceptional axes, $z$ is the reflection of $y$ in the perpendicular axis through $x$. Thus for a given $y\ne x$, at most three distinct $z\ne y$ come from these cases, or just one if the exceptional pair is absent.

## 2. Counting all remaining ordered collisions

Write $B(t)$ for the box of widths $t R_i$, $M_j=\prod_i\max(1,2^{-j}R_i)$ for $j\ge0$, and $s_j=\#\{i:R_i\ge2^j\}$. Define
$$
 N_\ell=|\ell\cap B(1)|-1,\qquad
 a_\ell(t)=\dim_\mathbb Q\operatorname{span}_\mathbb Q(\ell\cap B(t)).
$$
For each remaining ordered line pair $(\ell,\ell^\perp)$ with both counts positive let $j$ be the largest integer such that one of the two lines meets $B(2^{-j})$ in a nonzero point. Thus $0\le j\le J$. As in the unequal-side argument,
$$
   N_\ell N_{\ell^\perp}
       \le 4^d (M_0/M_j)\,2^{-\min(j,H)},\qquad H=\lfloor\log_2 R_*\rfloor. \tag{4}
$$
Indeed sort the coefficient vectors on a line in $B(1)$ into classes modulo $2^k$. Subtract a representative within each class and divide by $2^k$. The resulting vectors map into that line in $B(2^{1-k})$. Their rank modulo two is at most their rational rank by minors. Thus there are at most $2^{a_\ell(2^{1-k})}$ children per class at the next level. Multiply for both lines until every point is distinguished. The two levels $k=0,1$ contribute at most $4^d$ since the spans on perpendicular lines are disjoint. At $h=k-1\ge1$ the sum of ranks is at most $s_h$ by the support of the coefficient vectors and at most $d-1$ by exclusion of the exceptional axes. This saves one dimension for each $h\le\min(j,H)$. All ranks vanish after $h>j$, and $M_{h-1}/M_h\ge 2^{s_h}$, proving (4).

At a given $j$ a witness on either axis determines the ordered pair up to two choices. There are at most $3^d M_j$ coefficient vectors to try. For $j\le H$, every witness must lie on $f=0$, since there is a nonzero perpendicular. On the rectangular integer grid the fraction of zeros is at most $d\,2^j/R_*$ by the polynomial grid bound. Indeed one may induct on the number of variables, bounding the exceptional fibers by the degree of the leading coefficient in the other variables and using the one-variable root bound elsewhere. The smallest side cardinality is at least $2^{-j} R_*$.

Multiplying by (4), for $j\le H$ the factor $2^j$ cancels. For $j>H$ use the whole grid and $2^{-H}\le2/R_*$. Thus every scale costs at most $4d\,12^d M_0/R_*$. As $M_0\le2^d N$, the sum over all scales is at most $E$. This counts all ordered collisions still in question since $u$ and $v$ were both nonzero.

## 3. Passing to radii

Delete from the targets at $x$ every first entry of one of the at most $E$ remaining ordered collisions. On the surviving targets each radius has at most four representatives, or two without the exceptional axes. This gives (2). Alternatively the sum of squares of the multiplicities of positive radii is at most $4(n-1)+E$, counting diagonal pairs as well. Cauchy–Schwarz proves (3).

The [finite check](check_full_rank.py) and [output](full-rank-results.txt) use $1,t,i,it^3$ with $t=2^{1/7}$. Taking $u_0=1+t+i(1+t^3)$, the four projection columns on the rows $t,t^2,t^3,t^6$ have determinant one. The basis is valid by Eisenstein at two. This model has a splitting axis pair and further perpendicular directions. The tests count antipodal, exceptional-axis and other collisions separately and exercise (4) on the ordinary square subbox. The result is restricted to the stated projection and size conditions.
