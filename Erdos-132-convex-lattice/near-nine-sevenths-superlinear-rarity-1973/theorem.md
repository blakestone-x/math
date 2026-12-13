# Superlinearly many rare distances near the simultaneous 9/7 optimum

For $n$ distinct planar sites let $M$ be the multiplicity of their shortest distance, $N$ that of the second-largest distinct distance, $L$ the number of distinct positive distances and $\mathcal R$ the number of those realized by at most $n$ unordered pairs. Put
$$
            \Delta=\sqrt n+(9n/7-\min(M,N))_+,\qquad T=n/\Delta .
$$

**Theorem A.** Along every sequence with $n\to\infty$ and $\Delta=o(n)$,
$$
                    \mathcal R=\Omega\big(n T^{1/3}\big).              \tag{1}
$$
In particular $\mathcal R/n\to\infty$. For deficit $O(\sqrt n)$ this gives $\Omega(n^{7/6})$ rare distances. The proof here is independent of the [stronger short-arc estimate](arcboost.md). There is no hypothesis on the scale of the minimum separation.

The [9/7 benchmark](../joint-shortest-second-longest-multiplicities-1872/theorem.md) concerns [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). The conclusion here, related to [Erdős–Pach #132](https://www.erdosproblems.com/132), is for sets close to **that** benchmark, not arbitrary planar sets. Unlike long-prefix results, it counts all the rare lengths without locating them in the list.

## 1. Two populations

Normalize the second-largest distance to one. Write $D,m$ for the diameter and minimum separation, $A$ for the diameter endpoints and $U$ for sites incident with neither a diameter nor a unit edge. Use $a=|A|$, $u=|U|$. From [1954](../near-nine-sevenths-rare-rank-1954/locking.md) we have $a=3n/7+O(\Delta)$, $u=n/7+O(\Delta)$ and $m=O(1/n)$. In cyclic order on $A$, all but $O(\Delta)$ gaps are locked: consecutive locked gaps trace circular arcs of radius $R=D/2$ in angular steps $2\theta$ with
$$
           \theta=\arctan\sqrt{4m^2-m^4}\sim 2m,\qquad
                         2R\sin\theta=\sqrt{4m^2-m^4}<2m .
$$
At every such vertex the radial unit vector is the normal away from its unique diameter mate. This direction exposes the vertex strictly, since the disk of radius $D$ centered at its mate contains all sites.

We also need dispersion in $U$. For the number $M_U$ of shortest edges internal to $U$, [1969 (2)](../nine-sevenths-square-root-deficit-1969/theorem.md) implies
$$
                     J=3u-M_U=O(\Delta),                            \tag{2}
$$
since $9n-4N-3M\le7\Delta$. Thus $U$ has linearly many sites, but any **one** circle contains only $O(\Delta)$ of them.

To justify the last statement, scale the separation to one temporarily and consider each connected component of the shortest graph induced on $U$ separately. A component with $b$ sites and $e$ edges has $j=3b-e$. A singleton has $j=3$. For $b\ge2$ let $P$ be the exterior facial walk length in its own plane drawing, counting bridges twice. The drawing is plane since two unit segments crossing properly would give diagonals totaling two in a convex quadrilateral with all four sides at least one, contrary to the strict triangle inequalities through their crossing. Every bounded face has at least three edges. Euler's formula gives $j\ge P+3$. Two sites realizing the component diameter $d$ are on the exterior face by strict exposure, so $P\ge2d$. At least three sites of the component on any one circle form a convex polygon of perimeter at most $\pi d$, by integrating projection widths. Since its edges are at least one, the number of these sites is at most $\pi j/2$. Counts zero, one or two satisfy the same bound directly. Summing over components proves the assertion for every circle, with no restriction on its radius or center.

## 2. A cap dichotomy

Let $k\to\infty$ be an integer with $k\le cT$ for a sufficiently small absolute $c>0$. In particular $k=O(\sqrt n)$ and $k m=o(1)$. There are disjoint consecutive blocks of $k$ active sites each, with every internal gap locked, covering $\Omega(n)$ sites. Indeed the cuts at the unlocked gaps, with one extra cut if necessary, cost fewer than $k$ leftover sites per run when cutting into full blocks; the total loss is $O(k\Delta)$.

Group the blocks by the first normal direction in a fixed partition of the circle into arcs of length at most $0.01$. One group covers $\Omega(n)$ vertices. All its normals are within angle $0.02$ of one direction $\nu$, since a block turns by at most $2k\theta=o(1)$. Fix a perpendicular unit vector $v$ and use coordinate $x(P)=v\cdot P$. For any two distinct retained vertices $P,Q$ in this group,
$$
     |\nu\cdot(Q-P)|\le0.02|Q-P|,\qquad
           |x(Q)-x(P)|\ge0.99|Q-P|\ge0.99m .                          \tag{3}
$$
Indeed the exposing normals at $P,Q$ give opposite weak signs on $Q-P$. This is a same-side cap bound, not a lower bound on a radial slope at an arbitrary interior site.

Take left blocks in the lowest quarter of the resulting ordered vertex list and right blocks in the highest quarter, using only blocks entirely in the specified quarter. A block has diameter below $2km$. Those straddling a quartile cut have all their vertices in a coordinate interval of length $4km$, hence lose only $O(k)$ sites by (3). Each group still covers $\Omega(n)$ sites. Every left-to-right coordinate difference is at least $c_0nm$ for an absolute $c_0>0$ by (3) applied to the intervening sites.

Fix one left block, its first point $P$ and its circle center $O$. We have one of the following:

1. **Common circle.** A fixed positive fraction of all sites lie on the circle centered at $O$ of radius $R$.
2. **Separated windows.** There are $\Omega(n/k)$ right blocks with centers different from $O$, for which the intervals containing their respective distances to the fixed left block are pairwise disjoint.

In fact if at least half the right blocks have center $O$, we have case 1. Otherwise consider the other right blocks. For their first points $Q,Q'$ with $x(Q)<x(Q')$, the unit vector $(Q-P)/|Q-P|$ and $Q'-Q$ make an angle of cosine at least $0.95$, by (3) and the common ordering of the signs of their $v$-coordinates. Hence
$$
             |Q'-P|-|Q-P|\ge0.95|Q'-Q|.
$$
All distances between the left block and the block at $Q$ lie within $4km$ of $|P-Q|$. Greedily retain first points with $x$-separation at least $10km$. At most a constant number of blocks are lost at each choice: all their vertices lie within $12km$ in coordinate of the chosen first point, and (3) bounds the number of such vertices by $O(k)$, with $k$ per disjoint block. This proves case 2. The factor $m$ cancels from each packing count even if $nm$ tends to zero.

## 3. An incidence estimate for the common circle

**Lemma.** If $\Omega(n)$ sites lie on one circle and $U$ of size $\Omega(n)$ meets every circle concentric with it in $O(\Delta)$ sites, then for any fixed $0<\epsilon<1/4$ the number of distinct positive distances satisfies
$$
              L=\Omega_\epsilon\big(n\min(T,n^{1/4-\epsilon})\big).   \tag{4}
$$
We use this for the active points of case 1 and the disjoint set $U$ from §1. The proof also allows overlapping populations by omitting the at most $n$ zero-length pairs from the lower energy count.

Translate and scale to the unit circle. Write $X$ for the circle population and $Y$ for $U$ with the origin removed if present. Count ordered equalities
$$
                  |a-p|=|b-q|,\qquad a,b\in X,\quad p,q\in Y .
$$
By Cauchy–Schwarz the count is $\Omega(n^4/L)$. For $|p|=|q|$, there are $O(n\Delta)$ ordered choices of $p,q$, and at most $2|X|$ pairs $a,b$ per choice since $q\ne0$. This contributes $O(n^2\Delta)$.

For the other choices we adapt the circle incidence construction in [Sheffer–Zahl–de Zeeuw, §4](https://arxiv.org/pdf/1308.5620#page=8), using a rational chart and the later [Sharir–Zahl incidence bound, Theorem 1.3, §§3.1–3.2](https://arxiv.org/pdf/1604.07877#page=14). Rotate so all of $X$ is parametrized by finite real parameters in
$$
              z(t)=\big((1-t^2)/(1+t^2),\,2t/(1+t^2)\big).
$$
The equality gives one incidence between the parameter point of $(a,b)$ and the curve
$$
  p\cdot z(x)-q\cdot z(y)=c_{pq},\qquad
                  c_{pq}=(|p|^2-|q|^2)/2\ne0,                        \tag{5}
$$
after clearing denominators. These polynomials have degree at most four in two variables and lie in a fixed projective linear family of dimension four: the two coordinates of $z(x)$, the two of $z(y)$ and the constant, all multiplied by $(1+x^2)(1+y^2)$, are linearly independent, by varying the two parameters separately. Thus the family has complexity one in the sense of Sharir–Zahl.

We give the component check. Over $\mathbb C$ the cleared polynomial has no factor on a pole line, since at $x=\pm i$ it becomes $2(p_1\pm i p_2)(1+y^2)$ with $p$ real nonzero, and similarly at a pole in $y$. Elsewhere the parametrization is injective and maps into the complex circle $a\cdot a=1$, with the bilinear dot product. Consider a second ordered pair $p',q'$.

* If $p,p'$ are linearly independent, solve the two equations for $a=Ab+d$ with $A$ a nonzero real matrix and $d\ne0$ since both right sides are nonzero. Substituting in $a\cdot a=1$ gives only finitely many points on $b\cdot b=1$. An identity would require $A^{\mathsf T}A$ scalar and $A^{\mathsf T}d=0$, by comparing first and second harmonics on the real circle. Since $A$ is real and nonzero, this would force invertibility and then $d=0$. A nonidentity has finitely many roots by the rational chart. Interchanging the roles works when $q,q'$ are independent.
* Otherwise $p'=\lambda p,\ q'=\mu q$ with real nonzero factors. If $\lambda\ne\mu$ the two equations fix $p\cdot a$ and $q\cdot b$, giving finitely many solutions. If $\lambda=\mu$, the left side scales by $\lambda$ and the nonzero right side by $\lambda^2$, so a common solution requires $\lambda=1$ and the ordered pairs are identical.

Thus distinct pairs have no common irreducible component. The degree-four curves may be counted by their defining projective polynomials; they are distinct, since proportionality would force the same scaling just ruled out. In particular with at most $n^2$ points and at most $n^2$ curves, the bound for the four-dimensional family is
$$
 O_\epsilon\left((n^2)^{1/2}(n^2)^{7/8+\epsilon/2}
                              +(n^2)^{4/3}+n^2\right)
            =O_\epsilon(n^{11/4+\epsilon}).
$$
Combining both cases and rearranging $n^4/L=O_\epsilon(n^2\Delta+n^{11/4+\epsilon})$ proves (4).

## 4. A first superlinear bound

Take $k=\lfloor cT\rfloor$. In case 2 apply [Pach–de Zeeuw, Theorem 1.2](https://arxiv.org/pdf/1308.0177#page=2) to the two blocks in each window. The curves are two irreducible circles of degree two with distinct centers, excluding all the exceptional curve pairs in that theorem. With $k$ sites on each the lower bound is a positive constant times $\min(k^{4/3},k^2,k^2)=k^{4/3}$; the constant depends only on the degree, not on how close the centers are. The disjoint windows therefore give $L=\Omega(n k^{1/3})$. In case 1, (4) with $\epsilon=1/12$ suffices since $T\le\sqrt n$ and hence $T^{1/3}\le n^{1/6}$.

Finally at most $\binom n2/(n+1)$ distinct lengths can be nonrare, as their unordered pair sets are disjoint. Since $T\to\infty$, subtracting this from the lower bound for $L$ proves (1).

Run **python3 -IB verify.py** and compare **replay.txt** for finite diagnostics. Neither they nor [the optional stronger estimate](arcboost.md) are required for Theorem A. No priority claim is made.
