# A bridgeless component rooted at any point of the plane

Research draft for review · 27 December 2026

Suppose $U$ is a dense arithmetic core as in [(1) of the inverse note](inverse-upgrade.md). Thus $|U|\ge c n$, $U\subset\mathcal O_K$ in a fixed conjugation-stable nonreal number field $K$ of degree $d$, and every conjugate has modulus at most $AB$ with $B=n^{1/d}$. Constants may depend on $c,A,K$ and the fixed graphs. Uniformity over a finite list of fields follows immediately.

**Claim.** If $J$ is a fixed connected simple bridgeless graph with $w$ vertices, prescribe the position of one marked vertex at **any** $z\in\mathbb C$. There are $\gg n^{w-1}$ different labeled length lists of injective drawings with all the other vertices in $U$. Any bounded number of positions may be forbidden to the other vertices. The constants are uniform in $z$.

This statement concerns a normalized arithmetic core. Its application in §5 to a general point set is conditional on obtaining such a core. It is useful because a bound for almost every root alone can miss the endpoints of a length realized by very few pairs.

## 1. Counting elements of bounded degree

We use two elementary observations, also for fields of degree at most $2d$ varying with the choice of points.

* A nonzero algebraic integer of absolute norm $\le n^{O(1)}$ has $n^{o(1)}$ ideal divisors in its field. Indeed over each rational prime $p$ the prime exponents in its ideal are at most the exponent of $p$ in the absolute norm, and there are at most $2d$ primes above $p$. Apply the ordinary divisor bound raised to a bounded power.
* Each principal ideal has at most $(1+\log n)^{O_d(1)}$ generators with all conjugates bounded by $n^{O(1)}$. Nonzero generators then have each modulus at least $n^{-O(1)}$ by the norm. Partition the logarithms of the moduli into unit intervals. In one product of intervals the ratio to any one generator is an algebraic unit of bounded degree with all conjugates of modulus at most $e$. There are boundedly many such numbers by bounding the integer coefficients of the minimal polynomial.

Consequently each circle about any $z$ contains $n^{o(1)}$ points of $U$, uniformly. If it contains at least three, the bisector determinant argument after (3) of the inverse note puts $z$ in $K$ with an integer denominator $b\le n^{O(1)}$ and conjugates $n^{O(1)}$. On the circle the nonzero integers $b(x-z)$ of $K$ divide the fixed algebraic integer $b^2(x-z)\overline{(x-z)}$, where the bar is complex conjugation. Apply the two observations. With at most two targets the assertion is immediate.

## 2. A change of chord is rare

Fix $a,c',b,d'\in U$, with $a\ne c'$, $b\ne d'$, and $|a-c'|\ne |b-d'|$. The number of $x\in U$ for which some $y\in U$ satisfies

$$
              |x-a|=|y-b|,\qquad |x-c'|=|y-d'|
$$

is at most $n^{1-1/d+o(1)}$, uniformly in these four points.

Write $u=c'-a$, $v=d'-b$, $t=x-a$, $s=y-b$, $N(t)=t\bar t$. Subtract the two squared equations and put $W=s\bar v-\bar s v$. Necessarily

$$
 W^2=(t\bar u+\bar t u+N(v)-N(u))^2-4N(v)t\bar t.                   \tag{1}
$$

The homogeneous quadratic part on the real plane is nondegenerate. In orthonormal coordinates along $u$ and perpendicular to $u$, its eigenvalues are $4(N(u)-N(v))$ and $-4N(v)$. An integral basis of $\mathcal O_K$ spans the real plane under the distinguished embedding. The quadratic form on the $d$ integral coefficients therefore has rank two over the reals.

Choose a coordinate direction on which the quadratic part is nonzero, allowing a sum of two basis vectors if necessary by polarization. Each of this finite list of primitive vectors extends to a fixed unimodular basis. In these coordinates the candidates for $t$ lie in an integer cube of side $O(B)$. Keep the other $d-1$ coordinates fixed and vary the chosen coefficient $j$. Equation (1) becomes

$$
              W^2=A_0 j^2+A_1 j+A_2,\qquad A_0\ne0.
$$

Each $A_i$ is integral in $K$ with all conjugates $n^{O(1)}$, and the same bound holds for $W$ at a solution coming from $U$. The discriminant $A_1^2-4A_0A_2$ is a nonzero polynomial of degree at most two in the other coordinates. Otherwise the full quadratic part would have rank at most one by completing the square. By the polynomial grid bound, only $O(B^{d-2})$ lines have zero discriminant. Allow all $O(B)$ points on each of these.

On any other line factor in $K(\sqrt{A_0})$,

$$
 (2A_0j+A_1-2\sqrt{A_0}W)(2A_0j+A_1+2\sqrt{A_0}W)
                     =A_1^2-4A_0A_2\ne0.
$$

The two observations in §1 allow $n^{o(1)}$ first factors, since all conjugates of both factors and of the right side have polynomial size. The second is then determined, and their sum determines $j$. Summing over $O(B^{d-1})$ lines proves the asserted bound.

## 3. Anchored triangles

Fix any root $z$. In triangles $(z,x,y)$ with $x,y\in U$ retain only distinct placements with $|\sigma(x-y)|\gg B$ at every embedding $\sigma$. This leaves $\gg n^2$ ordered pairs. Indeed for fixed $x$ the restriction $|\sigma(x-y)|<rB$ excludes $O(rn+B^{d-1})$ candidates in the coefficient cube, by fixing all but one coefficient on which this embedding is nonzero. Take $r$ sufficiently small. Boundedly many forbidden positions also cost $O(n)$ pairs.

Two retained triangles with the same record are related by an isometry fixing $z$, with linear part $t\mapsto u t$ or $t\mapsto u\bar t$. Subtracting the two free vertices shows $u\in K$, $u\bar u=1$ and $|\sigma u|\asymp1$ uniformly at every embedding. The isometry is determined by its type, $u$ and $z$.

Let $\mathfrak b=\{a\in\mathcal O_K:au\in\mathcal O_K\}$ and $b=N_{K/\mathbb Q}\mathfrak b$. For one such isometry all points of $U$ that it maps into $U$ lie in a single coset of $\mathfrak b$, or of $\overline{\mathfrak b}$ in the reversing case, by taking differences. A nonzero difference in that ideal has some conjugate of modulus at least $b^{1/d}$. If there are two or more points then $b\ll n$, and packing in the real $d$-dimensional embedding space bounds their number by $O(n/b)$.

The number of possible $u$ with $b\le t$ is $O(t^{3/2})$ for $t\ge1$. For each ideal $\mathfrak b$ the principal fractional ideal of $u$ is $\overline{\mathfrak b}/\mathfrak b$ by $u\bar u=1$. The archimedean bounds leave only a bounded number of generators, by the bounded unit argument. There are $O(t^{3/2})$ ideals of norm at most $t$ by convergence of $\sum_{\mathfrak b}(N\mathfrak b)^{-3/2}$, bounded by $\zeta(3/2)^d$ via its Euler product.

Thus isometries with $t\le b<2t$ contribute at most $O(t^{3/2}(n/t)^2)$ ordered pairs of equal-record triangles. Sum over dyadic $t\ge 1$ to obtain $O(n^2)$ comparisons. Cauchy–Schwarz gives $\gg n^2$ triangle records at the prescribed root.

## 4. Paths, cycles and ears

We prove two assertions with uniform constants, allowing any bounded forbidden set for free vertices.

* A simple path of $k$ edges with distinct fixed endpoints, the first arbitrary and the last in $U$, has $\gg n^{k-1}$ records with the internal vertices in $U$.
* A simple cycle of $k$ edges pinned at an arbitrary first vertex has $\gg n^{k-1}$ records with the free vertices in $U$.

The first statement for $k=1$ is immediate. For $k=2$ each record has at most two realizations by circle intersection. The second statement for $k=3$ is §3.

In a longer path or cycle write the ordered vertices as $x_0,\ldots,x_k$ with $x_k=x_0$ in the cycle case. Delete $x_2$ and substitute the chord $x_1x_3$. Both neighbors of $x_2$ are in $U$. For each record on the shorter graph choose one injective placement, then insert $x_2$ in $\gg n$ ways. Thus the number of candidates is $\gg n^{k-1}$ by induction.

Only $o(n^{k-1})$ assignments have a competitor $y$ with the same full list but a different chord length. To see this fix all original positions other than $x_2$. The competitor has the prescribed endpoints or root. Its positions other than $y_2$ can be chosen in $n^{o(1)}$ ways by following the edge from the start to $y_1$ and the reversed tail from $y_k$ to $y_3$, using the uniform circle estimate of §1. These edge lengths are independent of $x_2$. If the chord lengths differ, §2 bounds the possibilities for $x_2$ by $n^{1-1/d+o(1)}$. There are $O(n^{k-2})$ original partial assignments. Multiplying proves the loss estimate.

Among the remaining candidates a full list fixes the shorter record, hence its chosen placement. The inserted position has at most two choices by intersecting circles about $x_1,x_3$. This completes both inductions.

Finally start at the prescribed root of $J$ and add paths with new internal vertices and both ends already placed, allowing the ends to coincide to form a cycle. Such a path exists whenever some vertices remain. A connected component of the unused vertices has at least two edges to the placed vertices by bridgelessness. Join their unused ends by a simple path inside this component, possibly of length zero. If the placed ends are distinct at least one is in $U$, so orient the path accordingly. At each step forbid all previously used positions except the required endpoints, choose one realization per new record and continue. The records on different added paths use disjoint edges. Multiplication gives $\gg n^{w-1}$ lists and all additional edges can only distinguish more lists. A singleton has one empty record. This proves the claim.


## 5. A consequence for two bridges

Let $P$ be an $n$-point set containing $U$ as above and $R=n/\sqrt{\log(2n)}$. Use the notation of [the two-bridge argument](two-bridges.md), with middle component $J$ of size $w$, end components of sizes $w_1,w_2$, and $v=w+w_1+w_2$.

If the two bridges attach to **different** vertices of $J$, then

$$
              |\mathcal D_G(P)|\gg D(P)\,n^{v-3} R.                 \tag{2}
$$

Indeed there is a subset $U_*\subset U$ of size $\gg n$ on which every $z$ has $D_z(U)\gg R$. This uses just the first-family sieve of [the inverse note, §3](inverse-upgrade.md), applied to prospective bad pins inside $U$. To spell out the hypotheses, after the fixed homothety these pins have $Q=1$ and $h=O(1)$. If there are at least $n/M$ bad pins inside $U$ for one sufficiently large constant $M$, take them as the first family, without any use of (5) there. The sieve gives a contradiction. Choose $1/M<c/2$. Thus neither a global hinge bound nor the height theorem is needed here.

For each distinct positive distance of $P$ fix a witnessing pair $(x,y)$ and use it as the first bridge with $x$ on the middle component. Draw $J$ rooted at $x$ with all its other vertices in $U_*$, forbidding $y$. The claim applies to this smaller dense core. For each of the $\gg n^{w-1}$ records take one placement. The other attachment belongs to $U_*$ and supplies $\gg R$ choices of distinct lengths to $U$ for the second bridge, avoiding the boundedly many used positions. Now draw the two end components in turn rooted at $y$ and at the new point, avoiding all other used positions. Their record counts multiply to $\gg n^{w_1+w_2-2}$. All choices have been counted on disjoint edge lists, giving (2). Thus a graph upper bound $O(n^{v-1}/\log(2n))$ forces **$D(P)=O(R)$ on the entire set**.

If the attachments coincide, **any** injective hinge in $P$ can instead be extended by rooting all three components at its three prescribed positions, using free points of $U$ and avoiding previously used positions. Therefore

$$
              |\mathcal D_G(P)|\gg H(P)\,n^{v-3}.                   \tag{3}
$$

Here the same graph upper bound implies $H(P)=O(R^2)$ on the entire set, giving all the conclusions of [the inverse note](inverse-upgrade.md).

In both cases a normalized core for a general near-minimal set is an additional hypothesis. It is the proposed bounded-box output of the two-bridge argument, followed by Goel's Lemma 4.8. No claim that this input has been independently established is implicit in (2) or (3).


## 6. Finite checks

[Exact checks](check_core_root.py) and [recorded output](core-root-results.txt) verify the quadratic and factorization identities for 6,912 ordered unequal-chord comparisons on the $3\times3$ square grid. They also check the bound of two for the final retained multiplicity after contraction in rooted cycles of lengths four through six at two roots on the grid and one outside it. These checks do not test the asymptotic bounds.


## 7. A whole connected group of bridges

There is a more general statement behind (2) and (3). For a fixed connected graph with $b\ge1$ bridges, take **only the bridge edges**, retaining their actual endpoints and without contracting any other edges. Let $F$ be any nontrivial connected component of this forest, with $f$ edges. Under (1) of the inverse note we have

$$
       |\mathcal D_G(P)|\gg |\mathcal D_F(P)|\,n^{v-1-b}R^{b-f}.       \tag{4}
$$

In particular a single isolated bridge in this forest makes a sharp-order upper bound for $G$ imply $D(P)=O(R)$, regardless of the other components, provided the normalized core is available.

To prove (4), prepare nested dense cores $U=U_0\supseteq\cdots\supseteq U_b$ so every point of $U_i$ sees $\gg R$ radii into $U_{i-1}$ for $1\le i\le b$. Iterate the fixed-density pin argument of §5 on the current core, retaining at least half at each step.

For each record of $F$ fix one placement in $P$. The vertices of $F$ belong to distinct components of the graph left after deleting bridges. Otherwise at least one of the intervening bridges could be bypassed. At each placed vertex draw its component using $U_b$ for all free vertices. The anchored assertion applies at arbitrary prescribed positions. Every attachment for a remaining bridge at one of these components now lies in $U_b$, since a bridge meeting a vertex of $F$ would itself belong to $F$.

Contracting the bridgeless components gives a tree. Work outwards from the already drawn subtree. From an attachment in $U_i$ select a length into $U_{i-1}$ and fix one endpoint for it, then draw the new component using $U_{i-1}$ for its free positions. This also allows several later bridges to share that endpoint. There are enough levels since at most $b$ bridges are traversed. All steps avoid the boundedly many occupied positions. The product of local record counts gives $n^{\sum (w_j-1)}=n^{v-1-b}$ up to a constant, and the new bridges give $R^{b-f}$, proving (4). No assertion about obtaining a core for graphs with many bridges is used here.
