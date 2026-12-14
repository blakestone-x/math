# A seam-column compensation and the first negative retained surplus in multiedge diameter forests

Let $S$ be a set of $n$ distinct planar sites, with unordered distance multiplicities $\mu$. The nontrivial components of its diameter graph are $k\ge3$ **trees, each with at least two edges**. Diameter isolates are unrestricted, including unit pairs between them. Normalize the three largest distinct distances as $D>1>d$; their existence in this setting follows from [2602 §1][2602]. Write
$$
  m=\min_{X\ne Y}XY,\quad p=D^2-1,\quad \sigma=D-1,\quad
  \delta=1-d^2,\qquad w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
A selected seam is an isolate at unit distance from two distinct diameter mates of a common pivot. Let $j_s$ count these sites, $r=\mu(1)-n$ and $r'=r-j_s$.

**Theorem.** There are at least two distinct distances occurring on at most $n$ pairs each if
$$
                 r'\ge-1.
$$
More generally, in the band $\delta\le p/\sqrt3$, **without any sign condition** on $r'$, the explicit nonnegative saving $\Omega$ of [2602 (3)][2602] satisfies
$$
       \boxed{\mu(d)\le n-2r'-\Omega-j_s=n-2r+j_s-\Omega.}       \tag{1}
$$
Consequently the two-distance conclusion holds even for $r'=-2$ in that band. The theorem does not claim a universal third-rank witness.

The diameter itself is rare by acyclicity. We prove (1) first, then a minimum-distance lemma for a single unsupported isolate, then combine these with the exact residual alternatives at $r'=-1$.

## 1. Accounting and a restored-contact saving

We use [2602 §§1–4][2602] with its original scales, including after removing selected seam sites. Here is the notation needed. Active sites are diameter endpoints. In the active order the strictly intermediate mates of each diameter fan are hidden leaves; write $u$ for their total, $h_O$ for their number at a pivot $O$, and $H_*$ for the number of pivots with $h_O>0$. The remaining $t$ actives form $k$ paths of at least three vertices; $a$ components are stars, exactly those reducing to three vertices. At a fan, $e_O$ is the number of its two extreme mates that are nonleaves. Each selected seam uses the two extreme mates of a single pivot, and there is at most one per pivot. In particular $j_s\le t-2k$.

A cut is a unit pair between isolates. Of the $k$ jumps in the diameter order, $q$ carry cuts and $v=k-q$ are vacant. At each occupied jump $g$ let $w_g$ count missing arms out of four and write $w=\sum w_g$; $\ell$ counts simultaneous cut-staircase steps. At each vacancy let $f_g$ count sides without a noncut double, that is, without an actual noncut isolate at unit distance from its two centers, and $b_g$ the missing legs out of two. Set $f=\sum f_g$, $b_{\rm leg}=\sum b_g$, $b=b_{\rm leg}+b_{\rm sw}$, where $b_{\rm sw}$ counts missing original switch marks. A switch in the unsuppressed diameter order is two consecutive unlike single-coordinate advances; its mark is the fourth corner of that two-step passage. Write $i$ for the number of pins, meaning isolates with **no** unit partner. Thus
$$
 r'=v-f-b-u-i-w-\ell,\quad D\le2/\sqrt3,                        \tag{2}
$$
and
$$
 \begin{aligned}
 B_*&=\sum_{g\ {\rm vacant}} f_g{\bf1}_{\{i>0,\ b_g=2\}},\\
 \Delta_*&=2(u-H_*)+\sum_{O:h_O>0}(h_O-e_O)_+,\\
 \Omega&=k-a+b_{\rm sw}+b_{\rm leg}-B_*+2\ell+
           \sum_{g\ {\rm occupied}}|w_g-2|+\Delta_* .
 \end{aligned}                                                       \tag{3}
$$
These are the exact original counts, with $b_{\rm leg}\ge B_*$. By [2602 §2][2602], any vacancy with both ordinary junctions selected forces $\delta<p/\sqrt3$, without requiring marked legs.

For $\delta\le2p/3$ the incoming estimate [2602 (1)][2602] is
$$
                  \mu(d)\le n-2r'-\Omega-Z,                      \tag{4}
$$
where $Z$ counts selected seams without a $d$-neighbor outside the hidden leaves, and $Z=j_s$ if $\delta\le\sigma$. The hidden-target allowance is already pooled across the original configuration. We improve (4) in the band $\delta\le p/\sqrt3$ by finding a different **empty retained column** for each of the $j_s-Z$ seam sites that can restore a nonhidden contact. This is a saving in the nonhidden column count, not a second charge against hidden leaves.

### 1.1. The transverse ratio

Assume $\sigma<\delta\le p/\sqrt3$. Consider a selected seam $Y$ at $O$ with nonhidden $d$-neighbor $V$. By [2602 §3][2602] there is at most one such $V$, and $OV=1$, $LV,RV\le1$ at the two extreme mates $L,R$. In fact
$$
                              LV,RV\le d .                       \tag{5}
$$
If $V$ is an isolate, simultaneous unit supports at $O,L$ would have to be consecutive retained centers by [2602 §1][2602], impossible since $OL=D$ and all retained sides are below one. If $V$ is active and $LV=1$, take a diameter in a component containing none of $O,L,V$ (there are at most two represented components). Each edge of triangle $OLV$ would have to cross this segment properly: all these sites are strict active vertices and every cross-component distance is at most one, so noncrossing gives two exchange diagonals of sum at most two against a strict lower bound of at least $1+D$. A line cannot separate the endpoints of all three triangle edges. The same proof works for $R$.

Put $x=LR<1$, $F=\sqrt{1-x^2/4}$, $H=\sqrt{D^2-x^2/4}$ and $\rho=H-F$. Take the coordinates
$$
 L=(-x/2,0),\quad R=(x/2,0),\quad O=(0,H),\quad Y=(0,F),\quad
 V=(z,H-c)
$$
with $z\ge0$ by reflection. The notation $z$ here is the transverse displacement, not the retained population $t$. From $OV=1$, $YV=d$,
$$
       c=\frac{\delta/\rho+\rho}{2},\qquad z^2=1-c^2 .
$$
We have $\sigma<\rho\le w_*<p/\sqrt3$, $\rho^2<\sigma$ by [2612 (2)][2612] applied to the upper bound $w_*$ (or directly $w_*<3\sqrt3\,\sigma/4$, $\sigma<1/4$). Hence $c>\rho$. The function $(\delta/y+y)/2$ decreases on $[\sigma,\rho]$, so
$$
       c<\tfrac12\big((D+1)/\sqrt3+\sigma\big)<71/100 ,
$$
using $D\le2/\sqrt3<7/6$. Thus $z>7/10$ and $0<h:=H-c<F$. Also $\rho(H+F)=p$ implies
$$
       h\ge \tfrac12(H+F)(1-1/\sqrt3).
$$
Since $LV\le d=YV$, subtraction gives
$$
 \begin{aligned}
  0&\ge LV^2-YV^2=xz+x^2/2-1+2Fh\\
   &>xz+\frac{x^2}{2\sqrt3}+1-\frac2{\sqrt3}
                      + F\sigma(1-1/\sqrt3).
 \end{aligned}                                                     \tag{6}
$$
For $D\le10/9$ the above bound on $c$ is below $2/3$ since $19<11\sqrt3$, hence $z>37/50$. At $x\ge1/5$ the right side of (6) exceeds $1+37/250-99/(50\sqrt3)>0$. For $D>10/9$, $F>4/5$ and $1-1/\sqrt3>2/5$ give the final term $>8/225$. Already $x\ge9/50$ would give more than $1+63/500+8/225-2/\sqrt3>0$. We have proved
$$
                              z/x>37/10 .                        \tag{7}
$$

### 1.2. The forced blank column

First $R$ is a leaf. Otherwise take a different diameter mate $Q$ of $R$. We have $LQ\le1$ because two distinct common diameter mates would make a four-cycle. Write $Q=(-A,y)$, where $2Ax=RQ^2-LQ^2\ge p$. Since $F^2-y^2\ge A^2-Ax$, we have $2h(F-y)>-Ax$: this is immediate if $y\le F$; otherwise divide by $F+y>2h$. Therefore
$$
 QV^2-d^2=p-Ax+2Az+2h(F-y)
            >p+2A(z-x)>p+\delta
$$
by (7) and $\delta\le p/\sqrt3$. This exceeds the diameter bound.

Next no $Q\ne Y$ can satisfy $RQ=1$, $LQ\le1$. Indeed $LQ=1$ would make $Q,Y$ the two unit intersections separated by $2F>D$. Hence $LQ\le d$. Now $2Ax\ge\delta$ in the same notation and $F^2-y^2=A^2+Ax>0$. This time
$$
  QV^2-1=-\delta-Ax+2Az+2h(F-y)
         >\delta(z/x-3/2)>p ,
$$
since $\delta/p>1/(D+1)>6/13$ and $(37/10-3/2)(6/13)>1$. This too is impossible.

We detail the accounting consequence. The selected seam is removed for the retained estimate. Its right support $R$ is one of the **retained terminal leaves**, as it is an extreme mate and has just been proved a leaf. Every inactive unit partner other than $Y$ would satisfy $LQ\le1$. Thus there are no singles there, no ordinary double using $R$, and no cut exit charged there: an exit needs a cut site unit to $R$ through a filled arm. An active fallback charged to $R$ in [2594 §3][2594], as used in [2602 §4][2602], requires a unit partner across the vacant leg of its own jump. That partner is in a different diameter component and so also has $LQ\le1$. This excludes the fallback even if its target in the original fan was hidden. These exhaust the retained leaf's column uses; a switch partner with $LQ=D$ is not a vacant-leg fallback. The separate mark allowance, hidden-target allowance, and pivot savings have not been decreased.

Explicitly, in [2602 (7)][2602] the leaf had a budget $1+s_R-{\bf1}_{s_R\ge2}$ with $s_R$ its number of singles. This is one, now unused. It supplies no multiple-single allowance in the supported-pair count. Distinct such restored seam **sites** force distinct blank columns: if two chose the same leaf, its unique diameter mate would give the same pivot, which has only one selected seam. The charge is by seam site, not by orientation of a restored pair; even a pair incident with two seams is counted at most once in the actual multiplicity. Thus the retained bound is lower by $j_s-Z$ and (4) becomes (1). The same calculation applies without any surviving unit or $d$ rank by [2602 §4][2602]. Alternatively if all $d$-pairs disappear, their number is at most $2H_*+j_s-Z$ by the shared hidden allowance and the one nonhidden contact bound. The last display of [2602 §4][2602] gives $n-j_s-2r'-\Omega\ge 2H_*+t-k+a\ge 2H_*+j_s$, using $t-2k\ge j_s$, at least two cut endpoints per occupied jump and $2w_g-|w_g-2|\ge-2$. This directly gives (1). For $\delta\le\sigma$ we already had (1) from $Z=j_s$.

## 2. One unsupported isolate and a marked switch

Here is an independent minimum criterion. It does not assume a retained-surplus bound, a cut pattern, or a prescribed number of components.

**Lemma.** Let the diameter graph be a forest with $1<D\le2/\sqrt3$, $m\le w_*$, and
$$
                         s-m>D,\qquad s=\delta/m.                \tag{8}
$$
Suppose precisely one diameter isolate has no unit partner. Assume at most one minimum pair of sibling leaves at each pivot. Suppose there is a four-vertex path $L,O,P,R$ of diameter edges, with both $O,P$ of degree two and $LR=1$. Then $\mu(m)\le n$.

**Proof.** Write $A$ for the active sites, $B$ for the isolates with unit partners, and $I$ for the one pin. We will save two incidences in the bound $|A|+|B|$ for minimum pairs on $A\cup B$, and prove that $I$ has at most three minimum neighbors.

### 2.1. The pin cone

No active has a minimum neighbor at $I$. More generally if an active $X$ has an inactive minimum neighbor $Y$, every diameter mate of $X$ must be a unit partner of $Y$, since
$$
                 D-d=\sigma+\delta/(1+d)>m .
$$
Here $\sigma>2m/3$ by $m\le w_*<3\sigma/2$, and $\delta>m$ by (8). In particular $Y\in B$.

Put $I$ at zero. Write its minimum neighbors as $m e_j$ with unit vectors $e_j$. For each take a unit support $T_j$, possibly itself inactive, with $r_j=|T_j|$. Since $I$ is a pin, $1-m\le r_j\le d$. Then
$$
           -e_j\cdot T_j=\frac{1-m^2-r_j^2}{2m}
                         \ge \frac{s-m}{2}>\frac D2 .
$$
Let $\alpha_j=\arcsin(D/(2r_j))$. Each $r_j>D/\sqrt3$, since $m\le w_*<.28$ and $D/\sqrt3\le2/3$. Thus $\alpha_j<\pi/3$ and the direction $e_j$ differs from $-T_j$ by less than $\pi/2-\alpha_j$.

The angle between $T_j,T_l$ is at most $\alpha_j+\alpha_l$. Indeed at this angle the squared distance would be
$$
           D^2+\big(\sqrt{r_j^2-D^2/4}-\sqrt{r_l^2-D^2/4}\big)^2,
$$
and larger angles up to $\pi$ increase it. The support directions all lie on one unwrapped arc of span $<2\pi/3$: express them within $(-2\pi/3,2\pi/3)$ relative to one ray; a span at least $2\pi/3$ and strictly below $4\pi/3$ would violate their pairwise bound. Use the corresponding unwrapping for $-T_j$ and place $e_j$ within its stated angular error. Every resulting pairwise difference is strictly less than
$$
           \alpha_j+\alpha_l+(\pi/2-\alpha_j)+(\pi/2-\alpha_l)=\pi.
$$
All $e_j$ therefore lie in an open semicircle. Distinct ones have gaps at least $\pi/3$ by minimality, proving the bound of three (trivial if there are no neighbors).

### 2.2. Support geometry at a pivot

By the local facts of [2106 §§1–2][2106], minimum pairs among actives must be siblings, every active has at most one inactive minimum neighbor, and the minimum graph in $B$ has maximum degree two. The last test uses only that a unit partner sees all of $B$ within one. Since $s>D$, any two $B$-neighbors at $m$ share a unit support: otherwise projecting two supports along their chord separates the supports by at least $s$, as in [2612 §3][2612]. The same section's boundary observation applies to $K'$, the intersection of **all** site-centered unit disks: a boundary point outside $B$ tight at two distinct centers precludes a cycle of minimum edges in $B$. Indeed $B$ is on this boundary, and every minimum edge in $B$ runs between consecutive points on a short common-support arc, strictly inside every other disk on its open part. With at least three points in $B$, a cycle would cover the boundary by these arcs. The sole pin is also a disk center; it sees all sites within $d$ and cannot interfere with the short-arc proof.

For any degree-two pivot $X$ with mates $U,V$ of span $x=UV\le1$, take
$$
    U,V=(\mp x/2,0),\quad X=(0,H(x)),\quad Y_X=(0,F(x)),\qquad
    H(x)=\sqrt{D^2-x^2/4},\quad F(x)=\sqrt{1-x^2/4}.
$$
The point $Y_X$ lies on $\partial K'$ with **exactly** $U,V$ tight, even without assuming it is a site. For a different site $T=(u,v)$ other than $U,V$, if $v\le F(x)$ then $TY_X<TX\le1$ since $X$ has just those two mates. If $v>F(x)$ then $u^2+v^2\le D^2$ by averaging the two diameter bounds from $U,V$, so
$$
                     TY_X^2\le D^2-2vF(x)+F(x)^2
                                 <D^2-F(x)^2<1 .
$$
Also any inactive minimum neighbor of $X$ must be this $Y_X$, since it is unit at both mates and the other intersection is farther than $m$. This requires $Y_X\in B$ and $m=H(x)-F(x)$, a strictly increasing function of $x$.

When $x\le D/2$ and $Y_X\in B$, this vertex is isolated in the minimum graph of $B$. A minimum neighbor there would share a unit support, say $U$. Subtracting the squared distances to $V$ and $U$ as in [2612 §2][2612] shows its squared distance to $V$ differs from one by at most $2xm\le Dm<\delta$. This forces a second common unit support, impossible since $2F(x)>m$.

### 2.3. The two savings

For each minimum sibling pair use one unused active-to-inactive incidence at its pivot if available. Otherwise that pivot has exactly two mates (all mates are common unit partners of its inactive minimum neighbor), with span $m<D/2$. Charge the isolated $Y_X$ from §2.2 instead. Different such witnesses are distinct by their exact support pairs and the forest condition. Write $C$ for the set of charged isolated vertices. There is at most one such charge per pivot by hypothesis. The two path pivots $O,P$ cannot be charged for an internal sibling pair, since each has a nonleaf mate.

Let $x=LP,\ y=OR$ for the path in the lemma, taking $x\le y$ by reversal. The disjoint diameters $LO,PR$ cross and the active sites are strict vertices, by the usual strict diagonal sum and the diameter disks. Thus $L,R$ lie on the same side of $PO$. Put $P=(0,0)$, $O=(D,0)$, $L=D(1-\cos\alpha,\sin\alpha)$ and $R=D(\cos\beta,\sin\beta)$, with $x=2D\sin(\alpha/2)$, $y=2D\sin(\beta/2)$. Since $x,y\le1$, $0<\alpha,\beta<\pi/3$. By $LR=1$,
$$
           p=2xy\cos((\alpha+\beta)/2)>xy .
$$
But $p\le D^2/4$, so $x<D/2$.

* If $Y_O\in B$, it is isolated, and is not in $C$ since its two supports include a nonleaf. This is the first saving. If $O$ lacks an inactive minimum neighbor that is another. Otherwise $m=H(x)-F(x)$. For $y>x$, $P$ then has no inactive minimum neighbor; for $y=x$ either $P$ has none or its own isolated $Y_P$ gives the second saving. That point has support pair $\{O,R\}$, distinct from $\{L,P\}$ and from all charged leaf pairs.
* If $Y_O\notin B$, $O$ has no inactive minimum neighbor, giving one saving. The minimum graph on $B$ is a forest by the omitted tight point $Y_O$. If $B\setminus C$ is nonempty it therefore has at most $|B|-|C|-1$ edges, giving the second saving. If $B=C$, $P$ has no inactive minimum neighbor: such a neighbor would be unit at $O$, a nonleaf, but every member of $C$ has only leaf supports.

Explicitly, let $U_0$ be the number of actives without an inactive minimum neighbor and $e_A$ the count of minimum pairs in $A$. We charged exactly $e_A-|C|$ of those $U_0$ actives. The remaining unused incidences plus the savings below $|B|-|C|$ internal pairs of $B$ total at least two. Thus
$$
     e_A+(|A|-U_0)+\#\{YZ\subset B:YZ=m\}\le |A|+|B|-2 .
$$
Adding at most three pin pairs gives $\mu(m)\le n$, proving the lemma.

## 3. Completing the first negative retained surplus

Return to the setting of §1. If $r\le0$, the unit length itself is rare. If all components are stars, the two rare distances are supplied by [2086][2086] for $k\ge4$ and [2183, all-deficit corollary][2183] for $k=3$, including arbitrary cuts and isolates. Thus take $r\ge1$ and $k-a\ge1$, so $\Omega\ge1$. With $\delta\le p/\sqrt3$ and $r'\ge-2$, (1) gives $\mu(d)\le n-r-r'-\Omega\le n$. For $r'\ge0$ at every scale the conclusion is [2602, part 1 of the theorem][2602].

It remains to take $r'=-1$, $\delta>p/\sqrt3$. In particular $j_s=r+1\ge2$, so $m\le w_*$. No vacancy has two actual junctions, by (2) and the two-junction comparison quoted there, so $f\ge v$. The residual equation becomes
$$
                (f-v)+b+u+i+w+\ell=1 .                          \tag{9}
$$
All terms are nonnegative integers. We consider the two numerical bands separately.

### 3.1. Intermediate deficit: $p/\sqrt3<\delta\le2p/3$

By (4) we are done unless $\Omega=1$ and $Z=0$. In that exception (3) gives $k-a=1$, $b_{\rm sw}=0$, $b_{\rm leg}=B_*$, $\ell=0$, $\Delta_*=0$ and $w_g=2$ at every occupied jump. Thus $w=2q$ and (9) forces $q=w=0$. We also have $b=0$, since $b_{\rm leg}=B_*$ with $b_{\rm leg}\le1$ precludes any positive term (which requires two missing legs).

If $i=0$, apply [2612, core theorem][2612]. All isolates have unit partners and $\delta>p/\sqrt3>\sigma$. Indeed $\Delta_*=0$ gives $h_O=1$ and $e_O\ge1$ whenever a fan has a hidden leaf. Such a pivot therefore has at most two leaf mates, as does every other pivot. There is at most one sibling minimum pair per pivot. The minimum is rare.

If $i=1$, (9) forces $f=v$ and $u=0$. In the pin account of [2602 §4][2602], all vacancy target sets are empty: insertion requires both legs to be missing, whereas every leg is present. There are no occupied jumps. The count $i+\sum_g |T_g|$ for contacts within the pins and their supported targets in the retained set can therefore be replaced by **zero**. There is only one pin and no target, and this saves a unit besides the bounds on its active contacts; no restored contact is charged to this pool. Thus (4) improves by one, giving $\mu(d)\le n+2-1-1=n$.

### 3.2. High deficit: $\delta>2p/3$

We have
$$
                 \delta/m>D,\qquad \delta>\sigma
$$
because $m\le w_*<p/\sqrt3$ and $D\le2/\sqrt3$. If $i=0$, (9) permits at most one hidden leaf. All pivots have at most two leaf mates except possibly one with three, which would then be the center of a three-leaf star component. The ordered three leaves have at most two minimum pairs by [2612 §3][2612]. Hence the core or the three-leaf extension of [2612][2612] proves rarity of $m$.

Suppose $i=1$. Then $u=0$ and $b=0$ by (9), so the components are paths and every switch is marked. There is a nonstar path, hence a block of four consecutive diameter-path vertices $L,O,P,R$. In the unsuppressed order consecutive edges of a path are consecutive cells of its component chain: the incidence chain is a trail through the path, since each consecutive pair shares a mate and no vertex has a third edge. In particular the two advances through $LO,OP,PR$ share first one pivot and then the other; they are unlike single-coordinate steps. The fourth corner is $LR$, which therefore has length one by $b_{\rm sw}=0$ and [2594 §1][2594]. There are no hidden runs here. Both inner pivots have degree two.

For the remaining scale test choose the two disjoint end diameters $LO,PR$ and one diameter from each of the other $k-1$ components. Their $k+1$ projective directions are distinct by proper crossing. For each consecutive gap $\theta$ on the circle of length $\pi$, orient the two diameter vectors to form angle $\theta$. Their sum has norm $2D\cos(\theta/2)$ and, by exchanging heads, at most two for different components. For the one possible same-component gap it is at most $D+1$ since among cross pairs of these four path sites only $OP$ is a diameter. Thus with $\gamma=\arccos(1/D)$ every ordinary gap is at least $2\gamma$ and the possible exceptional gap is at least $2\arccos((D+1)/(2D))>\gamma$ (compare cosines by $D^2>1$). It follows that $\pi>(2k+1)\gamma$, so $D<\sec(\pi/7)<10/9$. For the last comparison use the alternating lower bound for cosine through degree six at $22/49>\pi/7$.

Now $p<19/81$, giving $w_*<13/100$ by $w_*(\sqrt3+w_*)=p$. Consequently
$$
 \frac{\delta}{m}-m>
     \frac{2p}{3w_*}-w_*=\frac2{\sqrt3}-\frac{w_*}{3}
     >\frac2{\sqrt3}-\frac{13}{300}>\frac{10}9>D.
$$
This verifies (8), so §2 applies with no unsupported isolate left uncounted. This finishes all profiles of (9).

## Reproduction and limits

Run `python3 -IB verify.py` for the exact scalar comparisons, squared-distance identities and finite one-debit residual table. The geometric proof is not inferred from a finite set of configurations. In particular, (1) need not yield rarity for arbitrary negative $r'$. We do not include single-edge components, arbitrary negative retained surplus at all scales, or the full planar conjecture.

[2086]: https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[2106]: https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2594]: https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[2602]: https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[2612]: https://github.com/blakestone-x/math/blob/db535641ad9136ab3eecf57f5230ff76c955128b/Erdos-132-convex-lattice/minimum-sibling-pairs-by-isolated-unit-supports-2612/theorem.md
