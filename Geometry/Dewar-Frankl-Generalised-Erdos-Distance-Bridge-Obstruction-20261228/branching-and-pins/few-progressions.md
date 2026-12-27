# Exterior pins and dense graph drawings on few progressions

27 December 2026 · Proposed proof for independent review

Let $P$ consist of $n$ planar points covered by $R$ arithmetic progressions

$$
             a_i+t b_i,\qquad 0\le t<M_i,\quad t\in\mathbb Z,
$$

where $a_i,b_i\in\mathbb R^2$, $b_i\ne0$, and $M_i\le n^C$ for fixed $C$. All origins, steps and directions can vary independently, without a height or separation bound. The progressions can overlap. There is no density requirement inside them.

**Exterior-pin theorem.** Suppose $R\le n^{1/2-\delta}$ for fixed $\delta>0$. There is a set $E$ of at most $2(R-1)^2$ points in the **entire plane** such that for every $x\notin E$, for all sufficiently large $n$,

$$
   \sum_{r\ge0}m_x(r)^2\le 7n,\qquad
   D_x(P)\ge n/8,\qquad
   m_x(r)=\#\{y\in P: |x-y|=r\}.
   \tag{1}
$$

Here $D_x(P)$ counts distinct positive radii and only nonempty classes contribute. The same conclusion holds if $R\le\sqrt n\exp(-C_0\log n/\log\log n)$ for a sufficiently large constant $C_0=C_0(C)$. The proof uses elementary conic geometry and the standard unique factorization of nonzero ideals in a number field. It is independent of the hinge, compression and bridgeless manuscripts.

**Graph consequence.** Fix a connected simple graph on $v$ vertices and $\eta>0$. Any family of at least $\eta n^v$ injective drawings into $P$ has $\gg_{G,\eta} n^{v-1}$ distinct labeled edge-length lists. The same bound holds for at least $\eta n^{v-1}$ injective drawings with one prescribed vertex at any fixed $x\notin E$ and all other vertices in $P$. This has no logarithmic loss, including for trees. The exponent $1/2$ in the restriction on $R$ cannot be included without some saving in the number of progressions. The square grid has $R=\sqrt n$ rows and only $O(n/\sqrt{\log n})$ distinct distances by the classical Landau–Ramanujan theorem.

## 1. Two progressions at different perpendicular distances

Fix any pin $x$ and two progressions with distinct distances from $x$ to their supporting lines. The number of ordered index pairs $(t,u)$ giving the same distance to $x$ is at most

$$
                       \exp\big(O_C(\log n/\log\log n)\big).         \tag{2}
$$

By orthogonal projection the equality has the form

$$
                 A(t-s)^2-B(u-w)^2=H,\qquad A,B>0,\quad H\ne0,
$$

where $H$ is the difference of the squared perpendicular distances. Initially all coefficients are arbitrary reals. If there are at least five distinct solutions, the rows $(t^2,u^2,t,u,1)$ for any five of them have rank four. In fact the conic is irreducible over $\mathbb C$, since its homogenized quadratic form has rank three. A second independent quadratic vanishing there would contradict Bézout's theorem. Equivalently, eliminate the $u^2$ term from two independent equations. The resulting nonzero equation either restricts $t$ to at most two values, or expresses $u$ as a polynomial of degree at most two in $t$. Substitution in the first equation gives at most four roots, since an identity would factor the conic.

The signed four-by-four minors of four independent rows now determine integer coefficients up to scale with magnitudes $n^{O_C(1)}$. Completing the squares and clearing denominators gives

$$
                  a T^2-b U^2=c
$$

with positive integers $a,b$, a nonzero integer $c$ and integral affine transforms $T,U$ of $t,u$ with nonzero slopes. All five quantities have magnitude $n^{O_C(1)}$. Factor

$$
              (aT+\sqrt{ab}\,U)(aT-\sqrt{ab}\,U)=ac.
$$

If $ab$ is square, count signed divisors of $ac$. Otherwise the factors are algebraic integers of the real quadratic field $K=\mathbb Q(\sqrt{ab})$. Their conjugates have magnitude $n^{O_C(1)}$. The first principal ideal divides $(ac)$, so there are at most $\tau(|ac|^2)^2$ possibilities for it, where $\tau$ is the positive divisor count. Indeed at most two prime ideals lie above each rational prime and each exponent is bounded by the corresponding exponent in the absolute norm $|ac|^2$.

For a fixed ideal the possible generators in this count are bounded below in absolute value by $n^{-O_C(1)}$ at both embeddings, by the nonzero integral norm. Partition the logarithm of the absolute value at the first embedding into unit intervals. Within any one interval the quotient of two generators is a unit with both absolute values at most $e$, since their product in absolute value is one. Only boundedly many algebraic integers of degree at most two have this property, by the coefficient bounds on their monic minimal polynomials. Thus there are $O_C(\log n)$ generators per ideal. The other factor and then the two indices are fixed by the first factor.

For $1\le M\le n^{O_C(1)}$, the bound $\log\tau(M)\ll_C\log n/\log\log n$ follows by splitting at $\sqrt{\log n}$. The small primes contribute $O_C(\sqrt{\log n}\log\log n)$ and the total exponent of the larger primes is $O_C(\log n/\log\log n)$. This proves (2) uniformly in the actual progressions and the pin.

## 2. Equal perpendicular distances and the exceptional pins

Assign each point to one covering progression and combine the assigned points on identical supporting lines. Write $\ell_i$ for the remaining distinct lines, $m_i$ for the corresponding positive group sizes, and $s\le R$ for their number. Their sizes sum to $n$.

For each unordered pair $\ell_i,\ell_j$ the locus of pins equidistant from the lines consists of one or two bisector lines. Give each such line weight $\min(m_i,m_j)$, adding weights on coincident bisectors. For any bisector line $B$ with combined weight $w_B$,

$$
               \sum_B w_B\le (s-1)n,\qquad w_B\le n/2.
$$

The first inequality uses $2\min(m_i,m_j)\le m_i+m_j$. For the second, reflection in $B$ exchanges each contributing pair of lines. These pairs are disjoint since the reflected partner is unique.

Put $W(x)=\sum_{B\ni x} w_B$ and take $E=\{x:W(x)\ge n\}$. At such a point the total ordered weight of distinct incident bisectors is

$$
       W(x)^2-\sum_{B\ni x} w_B^2
       \ge W(x)^2-(n/2)W(x)\ge n^2/2 .
$$

Two different bisectors meet at most once, so $|E|\le 2(s-1)^2$.

For every $x$, same-group ordered pairs at equal radii cost at most $2n$ since a circle meets a line at most twice. Across distinct groups at equal perpendicular distance the cost is at most $4W(x)$, by taking the smaller group first and allowing both orders. At different perpendicular distances sum (2) over the original ordered progression pairs. This yields the uniform inequality

$$
          \sum_{r\ge0}m_x(r)^2
             \le 2n+4W(x)+R^2\exp\big(O_C(\log n/\log\log n)\big).
$$

The last term is $o(n)$ under either hypothesis. Thus outside $E$ the sum is at most $7n$. Cauchy–Schwarz gives $D_x(P)\ge n/7-1$, proving (1).

## 3. Arbitrary dense drawing families

Orient a spanning tree away from the root. First consider the fixed-root statement. Forbid any free position in $E$, at cost $o(n^{v-1})$ assignments since $|E|=o(n)$. For each directed edge from a parent at $y$ to a child at $z$, forbid $m_y(|y-z|)>T$. For each fixed allowed parent, including the prescribed root, (1) excludes at most $7n/T$ choices for the child. Hence the additional loss is at most $7(v-1)n^{v-1}/T$. Take $T$ sufficiently large depending on $v,\eta$ to retain at least $\eta n^{v-1}/2$ drawings. Given a full length list, place successive children. Each placement has at most $T$ possibilities, so at most $T^{v-1}$ retained drawings give that list.

For a free root the identical count has an extra factor $n$ in both the number of assignments and the multiplicity bound. This proves both assertions, including graphs with additional edges. The constants may be chosen independently of $C,\delta$ after taking $n$ sufficiently large in terms of all fixed parameters.
