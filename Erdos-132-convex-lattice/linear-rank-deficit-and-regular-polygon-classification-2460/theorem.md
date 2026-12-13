# A linear rank deficit, or a regular odd polygon with holes

Let a finite set $\mathcal P$ of $n$ distinct planar sites realize $K$ different positive distances. Normalize the two largest to $D>1$ and one. The **actives** $A$ are the diameter endpoints; a **cut** is a unit pair of nonactives, and $C$ consists of all cut endpoints. Put
$$
       \mathcal H=A\cup C,\qquad M=|\mathcal H|,\qquad S=2K-M.
$$
A distance is **rare** if its unordered multiplicity is at most $n$.

**Classification.** Suppose a cut exists and some diameter component is not a star. Then $S\ge2$. If
$$
                              K\ge52S,                              \tag{1}
$$
all sites are vertices of a regular **odd** $q$-gon except for an optional center. Writing $\eta\in\{0,1\}$ for the presence of the center, we have
$$
            q=2(K-\eta)+1,\qquad q-(n-\eta)\le S+1-2\eta .
$$
Thus at most $S+1$ of the polygon's vertices are missing.

**Rarity.** Under (1) **every** realized distance is rare. In particular, with the cut and nonstar hypotheses, a single rich distance forces
$$
                 M<\frac{103}{52}K.
$$
If there are not two different rare distances, then more than $n/104$ sites lie outside $A\cup C$. This concerns membership in the two incidence sets, not necessarily membership in the interior of the convex hull.

The key point is a rigidity result for a strictly convex chain with nearly as many edges as distance ranks. No gap between successive distances is prescribed. For context on exact minimal distance counts of convex polygons see [Fishburn (1995)](https://doi.org/10.1016/0925-7721(94)00020-V); the sets here need not be convex. The proof below uses the order of the two cut arcs and controls the other sites as well. The linear constant is not asserted optimal.

**Related work (checked 2026-12-13).** [Cinna Davis, *Fishburn’s regular-polygon threshold*](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/) ([written proof](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/); [project repository](https://github.com/1337isnot1337/solved-conjectures)) states that for all sufficiently large $n$ the least distance count in convex position without regular containment is $\lfloor3\lceil n/2\rceil/2\rfloor-1$. Its inverse theorem, for each fixed $c>0$ and sufficiently large $n$, assumes $K\le cn$ and at least $n^{1-1/4096}$ points in convex position, and gives boundedly many concentric circles $r=O_c(1)$ with possible center, a linear bound on the angular difference set, and $K\ge(r+1)(n-1)/4-O_c(n^{2/3})$. That work also uses triple profiles and rigid motions. Its page labels it self-reviewed, not externally refereed. We cite it for context, not as a premise or a claim of priority. The criterion here has explicit constants for **all** orders under the particular cut and nonstar assumptions; it does not give the general convex-polygon threshold.

## 1. Radius competition on one chain

**Chain lemma.** Let $X_0,\ldots,X_N$ be distinct points listed in strict convex order. Suppose their distances have increasing integer ranks in $\{1,\ldots,N+s\}$, with $s\ge0$ integral; unused ranks are permitted. Thus equality of ranks means equality of distances and conversely. Assume the rank strictly increases under every proper inclusion of nondegenerate index intervals. If
$$
                            N\ge51s+10,                             \tag{2}
$$
then all sites of this chain lie on a circle.

### Almost all steps are carried by one rotation

Write $r_{ij}$ for the rank of $X_iX_j$, $i<j$. The integer
$$
                      e_{ij}=r_{ij}-(j-i)
$$
is nondecreasing under inclusion and belongs to $[0,s]$: extend any interval one step at a time from span one through it to span $N$. A pair of source indices $i<j<N$ is bad if its distance changes when both indices are shifted forward by one. The count of such pairs is at most
$$
 \begin{aligned}
 \sum_{i<j<N}|e_{ij}-e_{i+1,j+1}|
 &\le\sum_{i<j<N}\big[(e_{i,j+1}-e_{ij})+
                          (e_{i,j+1}-e_{i+1,j+1})\big]\\
 &\le 2(N-1)s.                                                     \tag{3}
 \end{aligned}
$$
This telescopes along the rows and columns.

One source index has bad degree at most $4s$. Among its at least $N-1-4s$ good neighbors, one has bad degree at most $4(N-1)s/(N-1-4s)\le5s$. Their good pair determines a unique direct isometry $T$ taking both sites to their successors. Each index good to both is also carried to its successor: two distances and the side of the line through the two image sites specify the point uniquely. The side is fixed since strict convex order gives each ordered triple and its shifted triple the same nonzero orientation sign.

Call a step **broken** if $T(X_i)\ne X_{i+1}$, and write $b$ for their number. So $b\le9s$. Each broken step's index is good to at most one of the $N-b$ unbroken indices, by the same two-anchor argument. Hence
$$
           b(N-b-1)\le2(N-1)s .
$$
As $N-1\ge27s$, first $b\le3s$ by the initial bound, then $b\le9s/4$ by substitution. Two consecutive unbroken steps exist by (2), so $T$ is a rotation, not a translation. Write $O$ for its center and $\beta$ for its angle. We have $\sin\beta\ne0$, since those three consecutive sites are distinct and noncollinear. Separate runs of unbroken steps are **not** presumed to have the same radius.

### The information in three successive ranks

Suppose a pin $X$ sees three consecutive chain sites at the successive ranks $r-1,r,r+1$ in either order, with both intervening steps unbroken. Call this an observation of key $r$. The three sites have a common radius $v$ about $O$. Let $u=OX$, and let $d_-,d_0,d_+$ be the three **squared** distances in increasing rank order. We recover the unordered pair of radii $\{u,v\}$ including multiplicities from this key:
$$
 \begin{aligned}
 B&=\frac{d_-+d_+-2\cos\beta\,d_0}{2(1-\cos\beta)}
       =u^2+v^2,\\
 (B-d_0)^2+\frac{(d_--d_+)^2}{4\sin^2\beta}
       &=4u^2v^2.                                                 \tag{4}
 \end{aligned}
$$
Indeed the angle differences at $O$ give cosine terms with arguments $\psi-\beta,\psi,\psi+\beta$ or their reversal. If the pin were $O$ the three distances would not be distinct. Formula (4) determines the sum and product of $u^2,v^2$. The key uses **actual ranks in one common list**, so any two observations of it for this rotation give the same unordered pair, even for pins off the chain.

### Adjacent pins cannot have different radii

Put $R=\lfloor N/2\rfloor$. At any chain site considered as a pin, the list of all sites in one direction from it, say of length $l$, has strictly increasing distances. Its last rank is at most $l+s$, so when $l\ge R$ at most $s$ of the ranks $1,\dots,R$ are absent. We seek observations for the $R-2$ keys $2,\ldots,R-1$. At most $3s$ keys lose one of their three ranks. When none is lost the three sites are consecutive in the directed list, by strict increase and integrality. The middle site of such a triple determines its key, and each broken step can spoil at most two such middle sites.

Now use two adjacent pins, with indices $i,i+1$. Look from each in the **same** direction toward the longer common side: there are $i$ sites strictly to the left of both and $N-i-1$ strictly to the right of both, with the maximum at least $R$. Use the full list from each pin in that direction, including the other pin when encountered. For each list the possible middle sites occur among its first $R-1$ sites, since the position cannot exceed the rank. The two initial segments of $R-1$ sites are offset by one, so their union has size $R$.

Let $d$ be the number of sites in this union incident to at least one broken step, so $d\le2b$. At most $3s+d$ keys per pin fail the observation test, even when broken steps are consecutive or at an end. Thus at least $R-2-6s-2d$ keys work for both. If the pin radii differ, (4) implies that for **every** common key the first pin's middle site has the second pin's radius and vice versa. These two sets of middle sites must be disjoint, even across different keys. Within each list their sites are distinct. They avoid the $d$ spoiled sites, so
$$
      2(R-2-6s-2d)\le R-d,\qquad
      R\le4+12s+3d\le4+12s+6b\le4+51s/2 .
$$
But (2) gives $R>4+51s/2$. Thus adjacent pin radii agree throughout, proving the chain lemma.

**Transfer rule.** Keep this rotation and call the common radius $v$. Fix the chain's first site as reference pin. Among $2,\ldots,R-1$ it misses at most $3s+2b$ keys, and every key it observes gives the unordered pair $\{v,v\}$. An arbitrary pin observing even one of these same keys on this chain must therefore have radius $v$. When counting keys for that pin, any increasing list of consecutive chain sites, forward or backward, with at most $z$ missing ranks in $1,\ldots,R$ loses at most $3z+2b$ keys. The reference and new pin need not use the same three sites.

## 2. The two cut arcs have the same circle

Return to $\mathcal P$ and use the [cut-arc theorem 2444][m2444] with the cut order of [1960 §1][m1960]. The list $\mathcal H$ is strictly convex. Fix a cut $UV$. Each open arc between its ends contains at least two actives and at most $K-2$ sites in all. Hence $S\ge2$.

Assume (1). In the forward order from $U$ to $V$ write one open arc as $P_1,\ldots,P_a$. The opposite arc uses the forward order from $V$ to $U$. Put
$$
              s=K-1-a,\qquad N=a-1=K-2-s.
$$
The opposite slack is $S-s$, so $1\le s\le S-1$. In either arc internal chords have ranks at most $K-2=N+s$ and satisfy the strict inclusion rule of §1 by [2444 §1][m2444]. For use on both arcs set
$$
                R_*=\left\lfloor (K-S-1)/2\right\rfloor.
$$
We have $N\ge K-S-1\ge51S-1\ge51s+10$ and
$$
       R_*-2\ge (51S-6)/2,\qquad
       R_*\le\lfloor N/2\rfloor .
$$
Apply §1 to each arc, using the actual ranks of $\mathcal P$. Each lies on a circle for a rotation with at most $9s/4$ broken steps, using that arc's slack. Their centers, angles and radii may so far differ. Use keys $2,\ldots,R_*-1$ below.

The distances from $U$ to $P_1,\ldots,P_a$ are an increasing low prefix followed by unit contacts, where low means below one. Two active sites on this arc have different distances to $U$. These are the comparisons of [2444 §1][m2444]. Thus there are at most two units: three would put the entire arc on the unit circle about $U$. The low prefix has at least $a-2$ different ranks in $1,\ldots,K-2$, missing at most $s+1$ there. Reversal gives the corresponding list at $V$.

For any increasing list of consecutive sites of this arc missing at most $s+4$ ranks in $1,\ldots,R_*$, the corresponding pin lies on its circle. Indeed the transfer rule gives at most
$$
        (3s+2b)+(3(s+4)+2b)\le15s+12<R_*-2
$$
combined failures with the reference pin. This proves that $U,V$ lie on each of the two circles. We next exhibit a third shared site, to avoid assuming they are the same circle just from their two common endpoints.

For a site of $\mathcal H$, call its diameter partners its **mates** if active, and its cut partners its mates otherwise. A mate pair is a farthest pair from **either** of its ends. Disjoint mate pairs cross. Thus mates of two open-arc sites, if different, are ordered the same way in the opposite arc, allowing $V$ at the start and $U$ at the end.

Take a mate $Y$ of $P_3$. The two prefix bounds at $U,V$ give $UP_3,VP_3<1$; thus $Y$ lies on the opposite open arc. It cannot be the center of the first circle. If so, $P_3Y=D$ would give $UY=D$ although $U$ is not active. If $P_3Y$ were a cut, then $UY=VY=1$ would give a triangle of cuts, impossible by the cut-forest property of [1960 §1][m1960].

For $i\ge5$ every mate of $P_i$ therefore lies strictly after $Y$ in the opposite order: earlier is impossible by crossing, and equality would force a mate of $P_4$ also to be $Y$ by comparison on both sides. Then $P_3,P_4,P_i$ would be equidistant from $Y$, making it the excluded center. For $5\le i<j\le a$ take a mate $Z$ of $P_i$. The convex order $P_i,P_j,Y,Z$ gives
$$
       P_iY+P_jZ>P_iZ+P_jY,\qquad P_jZ\le P_iZ .
$$
Thus from $Y$ the list $P_a,\ldots,P_5$ has strictly increasing distances, all below $D$ since $Y$ is not a mate of these sites. This uses $a-4$ ranks in $1,\ldots,K-1$, with at most $s+4$ missing. The transfer rule puts $Y$ on the first circle too. The two circles now coincide through $U,V,Y$.

## 3. All sites lie on this circle or at its center

Let $W\notin\mathcal H$ be any site different from the common center $O$. Starting from the direction $OW$, one of the two closed semicircles contains at least $\lceil M/2\rceil$ sites of $\mathcal H$. Read it in increasing angular offset from that direction. With radius $v$ the squared distance to a site at offset $\psi$ equals
$$
                  OW^2+v^2-2v\,OW\cos\psi .
$$
It strictly increases on $[0,\pi]$ whether $W$ is inside or outside the disk. Ties with sites on the other semicircle do not matter. This list misses at most $K-\lceil M/2\rceil\le S$ ranks in $1,\ldots,K$.

Count its keys $2,\ldots,R_*-1$. At most $3S$ keys miss a rank. The other triples are consecutive in the cyclic order on $\mathcal H$; discard at most six containing $U$ or $V$. Each remaining triple lies in one open arc. If $s_1+s_2=S$ are the two slacks and $b_1,b_2$ the two broken-step counts, discard at most $2(b_1+b_2)$ keys for a broken step and at most $3S+2(b_1+b_2)$ missing at either of the two reference pins. Total exclusions are at most
$$
                  6S+6+4(b_1+b_2)\le15S+6<R_*-2
$$
by $S\ge2$. A surviving key compares $W$ to the reference for **the arc containing that triple**, using that particular rotation in (4). This proves $OW=v$ without any hypothesis about the unexposed sites.

## 4. Polygon classification and multiplicities

Let $X$ be the angles of all sites on the circle, as elements of $\mathbb R/(2\pi\mathbb Z)$. Each positive distance accounts for at most two differences of angles, so
$$
               |X-X|\le2K+1<\tfrac32 M\le\tfrac32 |X|,
$$
where the strict inequality follows from (1) and $S\ge2$.

Here is the elementary small-difference argument. Write $G=X-X$. For $x=b-a\in G$ with $a,b\in X$, the sets $X-a$ and $X-b$ both lie in $G$, so
$$
                |X\cap(X+x)|\ge 2|X|-|G|>|X|/2 .
$$
For $x,y\in G$ some $z$ therefore belongs to $X\cap(X+x)\cap(X+y)$. Thus $x-y=(z-y)-(z-x)\in G$. This proves $G$ is a subgroup. It is finite of order $q$ and consists of the multiples of $2\pi/q$: the smallest positive representative generates it by division with remainder, and the same division of $2\pi$ leaves zero remainder. Consequently $X$ lies in a translate of this group. All steps $1,\ldots,\lfloor q/2\rfloor$ occur because $G$ consists of actual differences.

We have $q\ge M\ge7$, so the longest circular chord exceeds the radius and is the diameter. If $q$ were even, the diameter edges would form a matching of antipodal pairs, against the nonstar hypothesis. For odd $q$ the radius does not equal a chord length: a step $j$ with $1\le j\le q/2$ would require $2\sin(\pi j/q)=1$, or $6j=q$. Thus
$$
          K=(q-1)/2+\eta,\qquad q-|X|\le q-M=S+1-2\eta.
$$
Each chord length has degree at most two at each polygon vertex, and a center, if present, contributes a separate distance with exactly $|X|$ pairs. All realized distances are therefore rare.

Finally if the conclusion of two distinct rare distances fails, the diameter is rare by the forest property and all $K-1$ other distances are rich. The nonstar supplies at least three diameters. Hence
$$
           K\le 1+\frac{\binom n2-3}{n+1}<n/2 .
$$
Together with $M<103K/52$ this gives $n-M>n/104$, as asserted. $\square$

## Reproduction

The proof is analytic. Run **python3 -B verify.py** and compare with [replay.txt](replay.txt) for supplementary exact checks. These finite examples are not the basis of the all-order claim.

[m1960]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[m2444]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
