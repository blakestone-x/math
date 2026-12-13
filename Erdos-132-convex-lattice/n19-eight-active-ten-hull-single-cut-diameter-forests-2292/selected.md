# Minimum paths and a missing adjacency

Use [the main note](theorem.md) and suppose there is a selected seam. Its occupied junction lies at distance
$$
    F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
$$
from its pivot, where $z<1$ is the span of its two supports: the other unit intersection would be farther than one from the pivot. Hence $m\le F(z)<w$. We first give the minimum comparisons used below.

## 1. One short label

By the local proof of [2106](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) §1 only sibling pairs can be at most $w$ apart within $A$. Indeed the no-common-mate argument gives separation at least $p/D>w$ and the common-mate argument for a pair not both leaves gives separation greater than $w$. In a short mate fan, minimum edges among leaves must be consecutive. For a path retained after pruning, each terminal fan with $t$ omitted leaves has $t+1$ leaves, and an interior fan with $t>0$ omitted leaves has $t$. Thus the number $\varepsilon$ of active minimum edges is at most $u$ in the connected case. It is at most one for the remaining two-component graphs, allowing the two leaves of a $P_3$.

For $Z\in B$ take any unit support $U$. Then $N_Z=Z-U$ satisfies
$$
 N_Z\cdot(Z-W)\ge |Z-W|^2/2 \qquad(W\in B\cup I).
$$
In particular $B$ is strictly convexly positioned. Its minimum edges are consecutive in cyclic order by the argument of [2249](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md) §2: if sites are skipped on both sides of a minimum chord, their angles subtended by it are at most $60^\circ$. Strict exposure then requires each of the two arcs between the endpoint normals to exceed $120^\circ$, whereas the normal difference is at most $D+m<\sqrt3$. There is no full cycle since the cut has length one and each of the two routes around it would require at least six steps by $5m<1$, while $b\le11$. Thus there are $k\ge1$ paths, counting isolates, $b-k$ edges and exactly $k$ nonminimum cyclic adjacencies.

Each site of $I$ has at most three minimum neighbors in $B$. This is the pure boundary test in 2249 §2: their normals differ pairwise by at most $D+2m<\sqrt3$, fitting an arc of width below $120^\circ$. Indeed unwrap about a member; a span below $240^\circ$ cannot use the long way around. Each normal strictly prefers its own ray at the pin by the displayed inequality. Four such rays would require traversing two full angular nearest-ray cells of width at least $60^\circ$ each, since gaps between minimum rays are at least $60^\circ$.

If $m<\sigma$ a triangle through a diameter mate forbids every active–inactive minimum edge. Then $\mu(m)\le2+10+3i+\binom i2\le19$. So suppose $m\ge\sigma$. For an active $P$ and an inactive site $X$ with $PX=l\le w$, any mate $U$ gives
$$
      \cos\angle UPX\ge\frac{p+l^2}{2Dl}\ge
           \frac{\sqrt3+2w}{2D}>\sqrt3/2,                    \tag{3}
$$
since the fraction decreases up to $w$, and $w>\sigma$. Hence at most one minimum neighbor is inactive. There are at most two inactive neighbors within $w$: three would give two rays at angle at most $30^\circ$, with squared separation at most $(w-m)^2+4w^2\sin^2(15^\circ)<m^2$ since $w<2m/\sqrt3$.

There are at most two active pairs within $w$: use the same sibling count as before, since two steps in a single fan subtend a chord at least $2m\sqrt{1-m^2/(4D^2)}>w$. Among the eleven inactive sites the edges of length at most $w$ are planar. No edge contains a third site; two crossing edges would be diagonals of a quadrilateral with some angle at least $90^\circ$, so one would have length at least $\sqrt2m$. Triangulating gives at most $30-b=19+i$ edges as every member of $B$ is strictly exposed among the eleven. Hence in total at most $2+16+19+i\le39$ pairs have length at most $w$. Two such labels would need forty pairs.

Therefore **every selected seam gives a minimum pair with its pivot**. Strict increase of $F$ gives a common selected span $z$ and turn $\lambda$, with
$$
 m=F(z)>\sigma,\qquad z=2D\sin(\lambda/2),\qquad
 p+m^2=2Dm\cos(\lambda/2)=m\sqrt{4D^2-z^2}.                  \tag{4}
$$

## 2. Supports and displacements

Call an active $P$ **attached** if it is at distance $m$ from a site $Y_P\in B$, its image. By (3) the image is unique. Write $8-\alpha$ for the count of attached actives.

For two components use [2221](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md), mixed theorem (a), since $D<1.114$. The same proof applies to connected $r\ge7$, where $D<1.136$. Here is the required replacement of its component hypothesis. For every diameter $UV$ choose another diameter whose endpoints are each within one of both $U,V$. Indeed, when $UV$ is a retained edge, discard its two path indices and their immediate path neighbors. At most four consecutive indices are discarded, leaving at least three indices in at most two intervals, hence a path edge. For a pruned edge just discard its pivot and the pivot's immediate retained neighbors. These endpoints are also within one of any two inactive sites. Thus the weighted contraction proving (1) of 2221 holds at every diameter with exactly the same hypotheses on the witness endpoints. The rest of the mixed proof uses the component hypothesis only through that comparison.

In both settings the mixed theorem gives the following:

* Active–inactive minimum edges form a matching. Every support of $Y_P$ is a diameter mate of $P$. In particular $Y_P$ cannot be a cut site or an ordinary double.
* The minimum edges touching $I$ total at most $3i$, because the minimum edges from $I$ to $A\cup B$ number at most $3i$ minus the cover number on $I$, and $i\le2$.

Consequently
$$
 8-\alpha\le b-2-o,\qquad
 20\le\varepsilon+8-\alpha+b-k+3i,\qquad
                   \alpha+k\le 2i+\varepsilon-1.                \tag{5}
$$
A retained unselected pivot that is attached must have turn strictly less than $\lambda$: both extreme mate rays lie within $\lambda/2$ of the image ray by (3)–(4); equality in the full turn gives two unit supports, hence selection since the image is not a cut endpoint.

### Two angles at a mate

We use the following local observations also where stated separately for $r=6$. Put
$$
        \Delta=2\arcsin(m/(2D)),\qquad \sin\kappa=mz/(2D),
           \quad 0<\kappa<\Delta/2.
$$
If $UP=D$ and $P$ is attached, then $\angle PUY_P\le\kappa$, with equality if $UY_P=1$. Indeed the cosine is $(D^2+h^2-m^2)/(2Dh)$, decreasing up to $h=1$ for $D-m\le h=UY_P\le1$ because $D^2-m^2>1$. At equality the sine follows from (4). Distinct mate rays at $U$ are separated by at least $\Delta$. In particular if images share this support, their order on its unit arc is the order of their attached mates viewed from $U$: the errors are strictly below half a gap and the original fan has width below $\pi/3$, so the short order cannot reverse.

**Sibling debit.** Suppose $P,Q$ are leaves sharing $U$, with $PQ=m$ and $UY_P=UY_Q=1$. Suppose $z>m$. The parent rays at $U$ differ by $\Delta$, and each image ray has offset $\pm\kappa$. Equal signs give separation $m/D<m$, inward offsets even less, so only opposite outward offsets are possible. The angular gap is $\psi=\Delta+2\kappa<2\Delta$. The chord $2\sin(\psi/2)$ is strictly greater than $m$: expanding the sine with $2D\cos\kappa=D^2+1-m^2$ makes this equivalent to
$$
 z\sqrt{4D^2-m^2}>p+m^2=m\sqrt{4D^2-z^2},
$$
which holds exactly for $z>m$.

The images are consecutive in $B$, not just a nonminimum pair. In the unit disk at $U$, the cap on the arc side of the chord has radii $r_0\in[h_0,1]$ with $h_0=\cos(\psi/2)$. Any inactive site there has angular distance at most $\psi/2$ to the nearer endpoint, hence squared separation at most
$$
 1+r_0^2-2r_0 h_0\le2-2h_0<4\sin^2(\Delta/2)=(m/D)^2,
$$
impossible for a distinct site. Thus the image pair costs a missing adjacency. Also two consecutive such sibling edges cannot share an attached leaf, as its two required offsets would have opposite signs.

### Connected paths with all positions accounted for

For $r\ge7$ consider the case that all of $B$ consists of the two full-arm cut sites and the images of attached actives. Their cyclic order is obtained by following the supporting arcs of $K$. In fact each image is supported by one or both of its retained mates. A removed mate cannot support a site of $K$ by [2255](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md). On a shared arc use the preceding order comparison. A full-arm cut site lies at the indicated transition. Explicit lists are given below.

When $z<.619$, two attached **nonleaves** $P,Q$ with common mate $U$ have images more than $m$ apart. Choose additional mates $R,S$ respectively; the tree makes $RS,PS,QR\le1$, so Ptolemy gives $PQ\ge p$. If the images had separation $m$, their radii at $U$ would be at least $D-m$. By the cosine law their angular separation would be at most $2\arcsin(m/(2(D-m)))$. Adding the two errors and using $\sin(a+b)\le\sin a+\sin b$ in this small range gives
$$
     PQ/m\le z+D/(D-m)<\sqrt3+m<p/m .
$$
Indeed $D-m>.97$ by $m-\sigma<.134m$ and $m<.155$, so $z+D/(D-m)<.619+1+m/.97$. This contradiction proves the claim.

## 3. The connected six-letter core

At $r=6$ we do **not** assume (5) or the cap witness for the central diameter.

If $i=0$, counting minimum pairs via (3) yields $20\le\varepsilon+8+11-k$, hence $\varepsilon=2,k=1$ and every active is attached. Both sibling edges are in terminal fans. In fact there are only two omitted leaves, and a fan with $t>0$ omissions contributes at most $t$ such edges at a terminal pivot but at most $t-1$ at an internal one.

For any leaf $P$ on such an edge, write $U$ for its terminal pivot. Every support $R$ of $Y_P$ must be $U$. Here are the details for this restricted assertion. If $R\ne U$, then $PR\le1$. With $h=UY_P\in[D-m,1]$, (3) and the cosine law at $Y_P$ give
$$
 \cos\angle UY_{P}P\le(m^2-p)/(2m)<-\sqrt3/2.
$$
If $UR\le1$, the angle $UY_PR$ is at most $\arccos(h/2)\le\pi/3+.08m$ by the derivative and $1-h\le m-\sigma<.134m$. This contradicts $\angle PY_{P}R\le\arccos(m/2)\le\pi/2-m/2$. If $UR=D$, its endpoints admit a disjoint witness as in §2: for terminal pivot of path index two take the last edge of the six-letter path, and reflect at the other end. This works also when $R$ is another leaf. To see the exclusion directly, put $U,R=(\pm D/2,0)$ and $J=(0,H)$ for $H=\sqrt{1-D^2/4}>.8$, reflecting so $Y_P=(a,b')$ has $b'\ge0$. Both distances to $U,R$ are in $[1-\xi,1]$, where $\xi=m-\sigma<.155\sigma<.027$. Thus $|a|\le\xi/D$ and $H^2\ge(b')^2\ge H^2-2\xi$ by averaging squares. Hence $b'>.76$, $H-b'<1.3\xi$ and $JY_P<1.65\xi<\sigma$. Contract the disjoint witness endpoints about $J$ by the factor $1/(1+JY_P)$. They remain within one of $U,R$ by convexity and are now within one of $J$ by the triangle inequality through $Y_P$. Their separation is still greater than one, contrary to the three-disk cap of [2120](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md) §1 ($1<D<5/4$). Thus each such image has the sole support $U$.

The common selected span $z>w$ because every retained seam has a nonleaf among its ends. The sibling debit now excludes a shared leaf; if the two pairs are disjoint their image pairs are distinct (different terminal pivots have different sole supports, and the angle comparison separates images within one fan). Thus $k\ge2$, impossible.

For $i=1$ the ledger gives four consecutive selected turns, all $\lambda$. We apply the local equal-turn argument of [2226](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-h9-connected-high-occupancy-strict-2226/theorem.md) §3.1, spelling out the few interfaces. Renumber the retained letters $0,\ldots,5$ in path order. Their forward edge vectors rotate by $\pi+\lambda$ up to reflection, giving a circle of radius $R=D/(2\cos(\lambda/2))$; positions $1,2,3,4$ are projected radially inward by $m$ to actual sites. Put
$$
 y=2\sin(\lambda/2),\quad L=D(1-y^2),\quad W=(2-y^2)z,\quad
 t=1-m/R,\quad G(q)=\sqrt{m^2+tq^2}.
$$
Thus $z,L,W$ are chords of path differences two, three and four. $L<1$ by the main note's actual [1838](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/theorem.md) reading $(0,2,4,1,3,5)$ with the first three occupied seams; $W<1$ since its ends are in one row. The six letters are in the required cyclic order or its reverse, and omitting one cut end retains all the measured sites. We have the seven-low list, $D<1.20$, (4), $W<1$, and all four projected sites, exactly the local inputs to 2226 §3.1. That calculation gives
$$
 m<tz<G(z)<z<tL<G(L)<L
$$
and excludes $W\ne L$ using the actual chord and its one-end projection at positions 1 and 5. For clarity, $W>L$ adds an eighth low; when $W<L$ its only possible fit requires $G(W)=tL,\ W=G(L)$, inconsistent with $G(G(L))^2=t^2L^2+(1+t)m^2$. If $W=L$, the same formulas force $\lambda=\pi/7$. Replace the longer-path step of 2226 by $4\lambda+2\gamma\le\pi$, implying $D<1.16$ since $\gamma>.70$ at $1.16$. Now $y>.445$, $z<.619$ and $m\le\sigma/\sqrt{1-z^2/4}<1.06\sigma$, giving $tz/m=y(D/m-2\cos(\lambda/2))>2$ as there. This violates the first ratio of the exhausted seven-low list.

## 4. Two components

We have $\varepsilon\le1$. Thus $i=0$ is impossible by (5). For $i=1$, $\alpha+k\le2$. If $k=1$, at most one active is unattached. The retained graph has three disjoint diameters; at least two still have both ends attached. In the ten-site minimum path on $B$, their two image pairs have index spans at least seven by $D>8m$, and the cut has span at least eight by $7m<1$, using the scale table. But the three pairs are disjoint and $7+7+8>21$, the maximum sum $(9+8+7)-(0+1+2)$.

If $k=2$ then $\alpha=0$ and $o=0$ by (5), with $\varepsilon=1$. And if $i=2$, the incidence screen forces $o=1$. In either of these two situations the three possible words are $XYYXB,XYXBX,XYXBY$. In the first no siblings occur: the split is internal with only one pruned leaf. In each of the others the only siblings are the leaves of the $P_3$; their span equals that of a selected $P_5$ seam since both are selected. The latter exceeds $w$ by the nonleaf comparison. Thus in all three words $\varepsilon=0$, already excluding $i=1,k=2$.

For $i=2$ now $\alpha\ge2$ since $b=9,o=1$, and $\alpha+k\le3$. Hence $k=1,\alpha=2$. Of three disjoint diameters at least one has both ends attached. In the nine-site path the cut uses the extreme positions since its span is at least eight. An image pair spanning at least seven cannot fit in the remaining positions, a contradiction.

## 5. The longer connected trees

For $r=7,8$, (5) gives $i\ge1$. With $i=1$ and $\varepsilon=0$ we have $\alpha=0,k=1$. Three disjoint diameter image pairs each span at least six positions because $D>7m$, and the cut spans at least seven because $6m<1$. On ten positions $3\cdot6+7>24$, the maximum sum for four disjoint pairs.

### 5.1. A terminal split

For $i=1,\varepsilon=1$ the ledger forces $XXYXYX$, with retained path
$$
                     1,6,3,7,4,8,5
$$
and omitted leaf 2 at pivot 6. The sibling edge is $12$, all arms occur, and the first seam (pivot 6) is selected. If $k=1$ at least seven actives are attached by (5). Each attached nonleaf has an attached mate, since at most one active is missing. Leaves 1 and 2 have the attached mate 6, while leaf 5 has an arm to a cut site. Thus each image requires a partner on the path at least six positions away ($D>7m$ for a diameter, $1>6m$ for an arm). So do the two cut sites from one another. These are at least nine distinct positions; only eight positions $0,1,2,3,6,7,8,9$ on a ten-site path have such a partner.

It remains that $k=2$ and all eight actives are attached. The five selection strings in the main note use pivot order $63748$. String $11001$ is impossible: turns 2 and 5 equal $\lambda$, and all hinges are marked. The hinges between turns 2 and 3 and between turns 3 and 4 are unsplit, so (2) gives turn 4 equal to turn 2, despite pivot 4 being unselected and attached. Each remaining string has two selected positions at difference two, with intervening turn $v\le\lambda$.

The two corresponding equal active chords, each of length $z$, concatenate to a four-step chord of length
$$
               2z\cos((\lambda+v)/2)<1 .                     \tag{6}
$$
This follows by adding the two two-step chords whose directions differ by $\lambda+v$; the ends are on the same row. Thus $2z\cos\lambda<1$. In particular $\lambda<\pi/5$, for otherwise $2\lambda$ lies between $\pi/2-\lambda/2$ and $\pi/2+\lambda/2$ and $2z\cos\lambda=D\sin(2\lambda)/\cos(\lambda/2)\ge D$. Hence $z<1/(2\cos(\pi/5))<.619$.

Write $C_{ab}$ for the actual cut end supported at $a,b$. The full cyclic $B$ order is
$$
       Y_6,Y_7,Y_8,C_{56},Y_1,Y_2,Y_3,Y_4,Y_5,C_{18}.
$$
Indeed the reduced supporting centers occur as $1345678$; the first three images use respectively the neighboring pairs $13,34,45$ or a single center of that pair, the next five use $6,6,67,78,8$ in the same sense. The shared-center order was proved in §2. Thus $Y_6Y_7$ and $Y_3Y_4$ are cyclic gaps between images of nonleaves sharing a mate. Neither is minimum by §2. The sibling pair $Y_1Y_2$ costs a third gap by the debit there, since $z>w$. This contradicts $k=2$.

### 5.2. The interior split

For $r=7,i=2$ the sole word $XYXYYX$ has retained path $1,5,2,6,3,8,4$, with leaf 7 at pivot 3. The final three turns (pivots $6,3,8$) are selected. The two actual hinges $27,47$ are marked and the neighboring pivots 6 and 8 have no split. This is the central split of [2226](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-h9-connected-high-occupancy-strict-2226/theorem.md) §3.2. Explicitly the two subturns of pivot 3 both equal $\lambda/2$ by (2) and symmetry of $H$, so $p=H(\lambda,\lambda/2)$. The retained chord $L$ of difference three in this five-letter run is low by strict shortening in (2), and $W<1$ by the row order. With the definitions of §3 above, $q=2D\sin(\lambda/4)>w$ by the nonleaf comparison at either extreme mate of 3 against leaf 7. All local hypotheses of that calculation now hold, including $D<1.20$ and (4). Its eight-low chain is
$$
               m<q<tz<G(z)<z<G(L)<tD<L<1 .
$$
Here $q=67=78$; the $z$ levels use pivots 6 and 8 with neither, one or both projected; the $L$ levels use 6 and 4 with or without 6 projected; $tD$ uses the two projections at 6 and 3. Thus this is a contradiction on actual sites.

### 5.3. A bare eight-vertex path

Only $r=8,i=2$ remains. Here $\varepsilon=0$ and (5) gives $\alpha\ge1,\ \alpha+k\le3$. With one path at least two of the four disjoint diameters still have both ends attached; the same nine-position cut argument as §4 applies, since $D>8m$ and $7m<1$. Thus $k=2,\alpha=1$, and the seven images and two full-arm cut ends exhaust $B$.

The path is $1,5,2,6,3,7,4,8$ and its pivots have order $526374$. The five hinges in order are $16,35,27,46,38$. For each of the three masks with one missing hinge, the omitted mark occurs between two selected turns and all other hinges are marked; hence $H(\lambda,\lambda)>p$ and $\lambda>\tau$. Every unselected turn borders a selected one across a marked hinge, and so all such turns equal the same $\rho<\lambda$. For the all-marked masks the turns alternate by (2). Uniform turns would require every unselected pivot to be unattached, impossible since three are unselected. Thus the selected pivots are one parity class, the others again all $\rho<\lambda$ since at least one is attached. Here too $\lambda>\tau$.

In every remaining string some three consecutive turns are $\lambda,\rho,\lambda$, so (6) again gives $z<.619$. Since $z\ge2D\sin(\tau/2)=\sqrt{D\sigma}$, (4) and integration of the derivative in $D$ at fixed $z$ give
$$
   z/m\ge\sqrt{(D/\sigma)(1-z^2/4)}>3
$$
by $D<1.107$.

As before, the cyclic list of images and cut ends is
$$
          Y_5,Y_6,Y_7,Y_8,C_{45},Y_1,Y_2,Y_3,Y_4,C_{18},
$$
omitting the unique unattached image. Indeed the image supports come from $12,23,34,4$ and $5,56,67,78$ respectively. The two groups $Y_5,Y_6,Y_7$ and $Y_2,Y_3,Y_4$ give four nonleaf adjacencies before omission, each sharing a mate. Every surviving such adjacency is nonminimum by §2. At least three survive unless the omission is $Y_6$ or $Y_3$. In either exception the omitted pivot is unselected with its neighbors selected, as seen from the strings above. Hence the new adjacency spanning the omission comes from a four-step chord of length $2z\cos((\lambda+\rho)/2)>3m$ by (6) and $z>3m$. The two displacements cost at most $2m$, so the new gap is nonminimum too. This again requires $k\ge3$, impossible. $\square$
