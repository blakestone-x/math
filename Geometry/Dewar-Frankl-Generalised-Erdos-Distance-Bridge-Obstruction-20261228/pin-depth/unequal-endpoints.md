# Unequal endpoints on the square lattice

**27 December 2026 · Proposed proof for independent review**

We sharpen the unequal-length case of [the square-grid convolution, §2.1](../Every-Fixed-Graph-Exact-Square-Grid-Law.md) from $O(m^{3/2})$ to **$O(m\log(2m))$**, with an example attaining this order. The key is to transfer a common divisor from one vector to the other, so the vector we sum over is always short and primitive. We then give a direct rooted graph argument on subsets of a square of side $m\le n^{1-\delta}$. This does not need a general weak pinned-distance theorem or the distance claims in the recent preprints.

## 1. A bilinear count

Use the sup norm $\|\cdot\|$ for heights. For a nonzero integer vector its primitive part is the vector divided by the positive gcd of its coordinates. For a rational direction $v$ let $h(v)$ be the sup norm of a primitive vector in that direction. Put $h(v)=\infty$ for an irrational direction.

Let $D$ be an invertible real two by two matrix, $c\ne0$ real and $X\ge2$. Count integer pairs $a,b\ne0$ such that
$$
  a\ \text{primitive},\qquad \|a\|\|b\|\le X,\qquad a^{\mathsf T}Db=c .
$$
The count is $O(X\log(2X))$ with an absolute constant.

If $\|a\|\le\sqrt X$, keep $a$ as the short primitive vector. Otherwise write $b=t b_0$ with $t$ its positive coordinate gcd. Use $b_0$ as the short primitive vector and $ta$ as the other. The transfer is injective on this second case since the gcd of $ta$ is $t$. The product of heights and the equation are preserved, transposing the matrix when exchanging roles.

In each case fix the short primitive vector $v$ and let $F$ be the appropriate one of $D,D^{\mathsf T}$. For the other vector $w$ the equation is $w\cdot Fv=c$. If $Fv$ has irrational direction there is at most one solution. Otherwise the lattice spacing along this line in sup norm is $h(Fv)$, since a perpendicular primitive vector is a quarter-turn of the primitive normal. Thus the count for this $v$ is at most
$$
                            1+\frac{2X}{\|v\|h(Fv)} .
$$
For $r\le\|v\|<2r$ there are $O(r^2)$ choices, and every image direction occurs at most twice by invertibility and primitivity. Hence $\sum_v 1/h(Fv)\ll r$ on this shell. Indeed the directions of height $j\le r$ number $O(j)$, and higher ones contribute at most $O(r^2)/r$. The shell costs $O(r^2+X)=O(X)$, proving the claim by summation over dyadic $r$.

## 2. Two equalities of lengths

Let $A,B\in\mathbb R^2$ with $|A|\ne |B|$ in Euclidean norm. The number of $x,y\in[-m,m]^2\cap\mathbb Z^2$ with
$$
                   |x|=|y|,\qquad |A-x|=|B-y|                              \tag{1}
$$
is $O(m\log(2m))$ for $m\ge2$, uniformly even in the real endpoints. The convolution count $S_m(A,B)$ further restricts the second pair of displacements to the same square.

Write $d=x-y$, $s=x+y$, $J(u,v)=(-v,u)$ and $C=|A|^2-|B|^2$. Then $d\cdot s=0$ and
$$
                      (A+B)\cdot d+(A-B)\cdot s=C .
$$
If $d=0$ or $s=0$ this is a genuine line condition on the other variable, costing $O(m)$. Otherwise write $d=k a$, $s=lJa$ with $a$ primitive in a fixed choice of sign and $k,l$ nonzero integers. Then $\|a\|\|(k,l)\|\le2m$. Take $D$ with columns $A+B,J^{\mathsf T}(A-B)$, so $\det D=-C\ne0$. Apply §1 with $b=(k,l)$ and $c=C$. Omitting the parity restriction only increases the upper bound.

### Sharpness even with nonzero fixed endpoints

Take $A=(3,0)$ and $B=(1,0)$. For positive primitive $a=(u,v)$ set
$$
              x=ka+lJa,\qquad y=-ka+lJa,\qquad 2uk-vl=2 .
$$
These satisfy (1) since $3x_1-y_1=4$. With $r=\|a\|$, the last equation has solutions since $\gcd(2u,v)\mid2$, with step $(v,2u)/\gcd(2u,v)$ along the line. One can choose a solution of norm $O(r)$ by reducing $k$ modulo $v/\gcd(2u,v)$ and solving for $l$. For $r\le c_0\sqrt m$ with $c_0>0$ sufficiently small, there are $\gg m/r^2$ solutions with $|k|,|l|\le m/(8r)$ even after excluding zero coordinates. Both displacement pairs then lie in the required square for large $m$. The ordered solutions are distinct since $x-y$ recovers the positive primitive direction and $k$, then $x+y$ recovers $l$.

For dyadic integers $r_0$ the shell $r_0/2<\|a\|\le r_0$ contains $\gg r_0^2$ positive primitive points. The square loses at most $r_0^2\sum_{j\ge2} j^{-2}$ nonprimitive points by a union bound and at most $r_0^2/4$ more in the smaller square. Their sum is strictly less than $r_0^2$, since $\sum_{j\ge2} j^{-2}<1/4+\int_2^\infty t^{-2}dt=3/4$. Thus each of order $\log m$ shells contributes $\gg m$. The upper bound is sharp.

## 3. A rooted consequence

Fix $\delta>0$ and $P\subset[0,m)^2\cap\mathbb Z^2$ of size $n$, with $m\le n^{1-\delta}$. Let $G$ be any fixed connected simple bridgeless graph on $v$ vertices, including the singleton, with one specified root. For any fixed $\eta>0$ and integer $b\ge0$, all but at most $\eta n$ roots in $P$ admit
$$
                              \gg_{G,\eta,b,\delta} n^{v-1}                  \tag{2}
$$
distinct labeled edge-length vectors of injective drawings, even after excluding any $b$ points other than the root. We work for sufficiently large $n$. The exceptional roots can be fixed before the excluded points are given.

We use the elementary rotation lemma and the assembly idea of [the planar manuscript, §§3 and 6](../arbitrary-plane/paper.tex). We supply details to separate the inputs from that manuscript's general pinned theorem. Every line has $O(m)$ points in the square, by projection on a nonconstant coordinate. Every circle centered at a point of $P$ has at most $n^{o(1)}$ points of $P$. Indeed for a nonzero squared radius $t\le 2m^2$ with any such points, the Gaussian integers of norm $t$ divide $t$. By Gaussian unique factorization their number is at most $4\prod_{p^e\Vert t}(2e+1)^2\le4\tau(t)^4$, with $\tau$ the usual divisor function. For every fixed $\epsilon>0$, $e+1\le p^{\epsilon e}$ for sufficiently large primes, and the finitely many remaining primes each cost a bounded factor depending on $\epsilon$. This gives the required subpower bound. All path and cycle lengths below are fixed.

### Open paths

For a path of $j$ edges, all but $o(n^{j+1})$ injective tuples are uniquely determined among injective tuples by the two endpoints and the edge lengths in order. Induct from $j=1$. Exclude extensions of exceptional original prefixes of $j-1$ edges. For each original prefix there are $n^{o(1)}$ candidate prefixes with the same start and lengths, by the circle bound at each step. If the two penultimate vertices differ, the common final point lies on their bisector. Excluding such original extensions costs at most $n^j n^{o(1)}O(m)=o(n^{j+1})$. Equal penultimate vertices give the same prefix by induction.

### Triangles

Given $\xi>0$, retain all but at most $\xi n^2$ ordered pairs $(a,x)$ of distinct points so that
$$
                       \sum_{a,g} m_a(g)^2\ll_\xi n^3,\qquad
          m_a(g)=\#\{x:(a,x)\text{ retained},\ gx\in P\},                     \tag{3}
$$
where $g$ ranges over rotations about $a$ of positive multiplicity. Here is the argument of the rotation lemma with the small-multiplicity part simplified for the lattice. The [Szemerédi–Trotter theorem](https://mathworld.wolfram.com/Szemeredi-TrotterTheorem.html) gives $O(n^2/t^3+n/t)$ lines with at least $t\ge2$ points, with $O(n^2/t^2+n)$ incidences. Discard pairs on lines with more than $K$ points. Dyadic summation up to $O(m)$ costs $O(n^2/K+nm)$, acceptable for large fixed $K$.

For each dyadic $1\le R\le\sqrt n$ use threshold $t_R=\lceil D R^{3/4}\rceil$ with $D$ fixed and large. Discard all pairs from pins on more than $A R^{1/8} n/t_R^2$ lines of occupancy at least $t_R$. Since $t_R\le\sqrt n$ eventually, at most $O(n/A)$ pins are lost across all scales. Choose $A$ large in terms of $\xi$ and then $D^2>4KA$.

For a nonidentity rotation with $n/(2R)<m_a(g)\le n/R$, the perpendicular bisector of $x,gx$ is the line $ax$ turned by half the rotation angle about $a$. For fixed $a,g$ it accounts for at most $K$ retained $x$. At most $KA R^{1/8}n/t_R^2<n/(4R)$ images use bisectors with at least $t_R$ pins. Each remaining ordered image pair determines at most $t_R$ choices of pin and then a unique rotation. Thus the sum of multiplicities at this scale is at most $2t_R n^2$, so its squared sum is $O_D(n^3 R^{-1/4})$. This sums. Multiplicities at most $\sqrt n$ have first moment at most $n^{2+o(1)}$ by the circle bound. Identities contribute at most $n^3$ to the squared sum. This proves (3).

For triangles require both pairs at the root to be retained. Discard collinear tuples at cost $O(n^2m)$. Compare triangles with the same root, lengths and orientation sign. A rotation maps one to the other, so (3) bounds the number of ordered comparisons. Combining the two signs costs at most a factor two by Cauchy–Schwarz.

### Longer cycles

For every fixed $j\ge3$ and $\tau>0$ we can retain at least $(1-\tau)n^j$ injective ordered $j$-cycles, with at most $O_{j,\tau}(n^j)$ ordered pairs of retained cycles agreeing in root and ordered lengths. The preceding argument gives the base. For $j\ge4$, require the prefix of $j-1$ vertices, with a temporary edge back to the root, to be retained at tolerance $\tau/2$. Noninjective tuples cost $O_j(n^{j-1})$.

Translate the common root to zero. Let $A,B$ be the final vertices of the two prefixes, and $x,y$ the last vertices of the cycles. If $|A|=|B|$, the temporary edges agree. There are $O_{j,\tau}(n^{j-1})$ such prefix comparisons by induction. For each $x$ there are at most two $y$ by the two circles, since $B\ne0$. If $|A|\ne|B|$, there are at most $n^{j-1+o(1)}$ prefix comparisons by the circle bound on the path from the root. Equation (1) bounds the total contribution by
$$
                         O(n^{j-1+o(1)}m\log(2m))=o(n^j).
$$
We used the temporary edge only to organize the first case. The counted record contains just the original cycle edges.

### Assembly and exclusions

Start with the root. At each step choose a component of the unplaced vertices. Since $G$ is connected and bridgeless, at least two edges join it to the placed vertices. Connect the two attachment points inside the component by a simple path, possibly a single vertex. With the attaching edges this adds an open path between distinct old vertices, or a cycle at one old vertex. In the latter case simplicity forces length at least three. We need distinguish only the edges added in these steps.

Choose a common small tolerance $\tau$. For a closed step adding $t$ vertices, call a pin exceptional if the number of retained comparisons there exceeds $C_{t+1,\tau}n^t/\tau$ using the preceding bound. At most $\tau n$ pins are exceptional. At an open step use the unique tuples above, losing at most $\tau$ of all local tuples for large $n$.

Mark all final injective assignments viable and proceed backwards. An injective old assignment is viable if its pin is nonexceptional at a closed step and it has at least $n^t/2$ extensions that are both good on this step and viable at the next stage. If the next-stage nonviable fraction among all assignments is $f$, the old one is at most
$$
                         2(f+\tau)+\tau+O_G(1/n).
$$
Indeed the fraction of full tuples bad on the step is at most $\tau$ even when all other coordinates are unrestricted, and failure of the extension threshold requires at least half the extensions to fail. Initially the final nonviable fraction is $O_G(1/n)$. Taking $\tau$ sufficiently small leaves at least $(1-\eta)n$ viable roots.

From such a root work forwards. At each viable assignment avoid the prescribed forbidden set, losing at most $bt n^{t-1}$ possible extensions. At least $n^t/3$ remain eventually. Open steps give that many records directly. Closed steps give $\gg_{G,\tau} n^t$ records by Cauchy–Schwarz and the nonexceptional comparison bound. Choose one viable extension per new record. Distinct old records remain distinct. Multiplying proves (2), with the singleton immediate.

## 4. Where bridges enter

For any fixed positive fraction $S$ of such a $P$, the side length condition persists with $\delta/2$ in place of $\delta$. Thus [the bridge assembly](../pin-scales/graphs.md) now uses the direct estimate (2). If each such fraction has $\sum_{x\in S}D_x(S)\gg |S|^2 g/\sqrt{\log(2n)}$ with constants allowed to depend on the fraction, it gives
$$
            |\mathcal D_G(P)|\gg n^{v-1}
                       \left(\frac{g}{\sqrt{\log(2n)}}\right)^h
$$
for each fixed connected simple graph with $h$ bridges. This applies with $g=\sqrt{M/\log M}$ in [the block example](block-entropy.md) §7 and with $g=1$ in [the projection criterion](profile-cover.md) **when the additional side length restriction here holds**. The two-vertex graph with a bridge still needs the distance input. There is no implication from the unequal-endpoint count to the strong pinned conjecture on arbitrary sets.

[Finite checks](check_unequal_endpoints.py) · [Recorded output](unequal-endpoints-results.txt)
