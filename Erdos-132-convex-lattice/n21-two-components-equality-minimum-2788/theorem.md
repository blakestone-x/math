# Two-component diameter forests at twenty-one sites: equality of the minimum and diameter gap

A realized positive distance on 21 distinct planar sites is **rare** if at most 21 unordered pairs realize it. Normalize the two greatest distinct distances to $D>1$ and $1$, and let $m$ be the minimum distance.

**Theorem.** If the original diameter graph has exactly two components containing edges and $m=D-1$, then there are two distinct rare distances. This is the equality case, with no assumed palette or cut restriction. It does not address $m>D-1$, other component counts, or the unrestricted order-21 problem.

## 1. Original word and the population bound

Assume failure and set $n=21$, $\sigma=D-1$, $p=D^2-1$, and $w=\sqrt{D^2-1/4}-\sqrt3/2$, so $p=w^2+\sqrt3 w$. By [2199][forest] the diameter graph is a forest, the third rank $d$ exists, and $1-d^2<p$. Every nondiameter rank has at least 22 pairs. Consequently there are at most ten actual ranks. If $a$ is the number of active sites (original diameter endpoints), its two active tree components give $\mu(D)=a-2$.

The case with no selected seam is [2689][noseam]. Here an actual selected seam consists of a diameter-isolate $Y$ whose two unit supports $L,R$ are diameter mates of some $U$. Each exterior diameter properly crosses both $UL$ and $UR$; its endpoints and $L,R$ form a strict quadrilateral with $LR$ and that exterior diameter as opposite sides, while its two cross-component diagonals are at most one. The strict diagonal-sum inequality gives $0<x=LR<1$. With the two mates placed symmetrically on a horizontal line and $U$ above it, the lower unit-circle intersection is farther than one from $U$ and is impossible for an isolate. The actual near displacement is
$$q=UY=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.$$
The difference strictly increases with $x$ (rationalize it), so $\sigma<q<w$. The nine-slot [2541][nine] excludes a seam with at most nine actual ranks, allowing padding only in its comparison list. Thus there are exactly ten actual ranks, and $a-2\le210-9\cdot22=12$. The low-deficit seed from [2199][forest] and the original rich-rank gaps of [1319][ratio] allow [2695][radial] and [2715][band] on these same sites. Hence $q>1/13$. Using $D^2=1+2q\sqrt{1-x^2/4}+q^2$, we get $D>16/15$: use $\sqrt3>173/100$ and $1+173/1300+1/169>(16/15)^2$.

Write $\beta\in\{1,2\}$ for the number of multiedge diameter components, $s$ for the number of original stars on at least three vertices, $u$ for the number of strictly intermediate omitted fan mates, and $i$ for the number of isolates with no unit neighbor (pins). An edge counts as a star for [2215][stars], which excludes two stars in the putative failure. Thus there is a nonstar and $s\le\beta-1$. There are $I=n-a$ isolates, of which $B=I-i$ have a unit support. The number of retained endpoints after suppressing intermediate mates is $A=a-u$.

Use the original half-turn word in [1964][word] and the original unit ledger in [1960][cuts], exactly as reconstructed in [2782, §1][strict]. That section's word, original-population bounds and vacant-jump argument do not use its strict minimum assumption. There are two ordinary jumps, of which $r$ are occupied by one or more actual cuts (an actual cut is a unit pair of isolates). Put $j_s$ for the number of actual selected internal seams and $J$ for the number of noncut double-support sites at vacant jumps. These counts refer to distinct sites by [2255, §2][arcs], using strict feasibility from the midpoint of two distinct isolates in the active unit disks. There are at least seven isolates (the exact-ten count just proved), and there are $A-4$ retained internal advances, so $j_s\le A-4$. The original count is
$$N-n=j_s+J-M+r-K_0-\beta-u-i-L_0-(g-r),$$
where $N=\mu(1)$, $M$ counts missing crossed active legs of vacant jumps, $K_0$ missing cut arms, $L_0$ missing internal switches, and $g$ nontrivial components of the isolate cut graph. All subtracted quantities except the displayed $g-r$ are individually nonnegative, and $g\ge r$; without cuts take $K_0=g=r=0$, in which case the formula is the direct original unit count in [2782, §1][strict].

Each vacant jump contributes at most one to $J-M$. For completeness, read a nonstar block into that vacancy. Its actual terminal diameter cells and the facing cell are $(Z,R),(W,R),(N_0,S_0)$, in the order $W,N_0,R,S_0,Z$ on the strict cycle. The ordinary sides $WN_0,RS_0$ and $WZ$ are low. In the cut case this follows from lying in a common chain of an actual cut; in the no-cut case the ordinary sides are neither crossed legs here nor at the other jump (the nonstar's end cells are disjoint). The same-pivot side $WZ$ is also disjoint and noncrossing with any exterior diameter, so if it were unit the strict diagonal sum would exceed $D+1$ despite both cross-component diagonals being at most one. The optional pairs $ZN_0,ZS_0$ are at most one. Two crossed active legs and two selected ordinary doubles would therefore give the actual seven anchor sites of [2598][f2]: each double has only its named two unit partners, and their mutual distance is low. That local test admits all eight original low labels and does not require absence of seams elsewhere. As there are at most two ordinary double slots at the jump, this excludes precisely the only way to contribute two. Each occupied jump contributes at most one through $r-K_0$. Since $N-n\ge1$,
$$i\le j_s+1-\beta-u\le a-2u-3-\beta. \tag{1}$$

Conversely the same exact ledger gives $j_s+J\ge\beta+u+i+1-r$. Each occupied jump contains at least two original cut endpoints, distinct from all the noncut doubles and from the cut endpoints at the other jump: [1960, §1][cuts] assigns each active gap to its unique step, and both endpoints of a cut are in the corresponding pair of gaps. Thus $B\ge j_s+J+2r$, and
$$a+u+2i+\beta+r\le20. \tag{2}$$
Combining (1) and (2) yields $3(u+i)\le17-2\beta-r$. If $\beta=1$, then $u+i\le5$ and $s=0$; if $\beta=2$, then $u+i\le4$ and $s\le1$. In either case
$$u+i+s\le5. \tag{3}$$

## 2. Short active chords are sibling chords

We prove the local geometry here without any minimum-bound or cut theorem. Suppose two active sites $P,Q$ are at distance $\ell\le w$, and place them at $(0,0),(\ell,0)$. A diameter mate $C$ of $P$ that is not a diameter mate of $Q$ satisfies $QC\le1$ and hence $C_x\ge\ell/2+p/(2\ell)$. A mate exclusive to $Q$ similarly has horizontal coordinate at most $\ell/2-p/(2\ell)$. These exclusive mates cannot coexist, since $p/\ell\ge w+\sqrt3>D$. The nonempty mate sets are therefore nested and share some $T$.

If $P$ has an exclusive mate $C$ in addition to $T$, both $T,C$ lie on the radius-$D$ circle about $P$. The horizontal coordinate of $T$ is $\ell/2$, while $C_x\ge\ell/2+p/(2\ell)$. The first coordinate increases with $\ell$ and the second lower bound decreases up to $w<\sqrt p$. Therefore their minor angular separation is at least the comparison angle at $\ell=w$. This follows directly from the difference of their arccosines on the nonnegative horizontal half-circle; opposite vertical signs only increase the angle. If the coordinate bound exceeds $D$ there is no such $C$. At $\ell=w$ the two comparison radius vectors are
$$\bigl(w/2,1+\sqrt3 w/2\bigr),\qquad \bigl(w+\sqrt3/2,1/2\bigr).$$
Both have squared norm $D^2$ and their dot product is $D^2/2$, so $TC\ge D$. The only permitted equality gives a diameter triangle, contradicting the forest. By symmetry there is no exclusive mate on either side. Two common mates would form a diameter four-cycle. Thus $P,Q$ are two true leaves with the same unique mate.

From $p=2\sigma+\sigma^2$ we have $w<2\sigma/\sqrt3<\sqrt2 m$: substitute $2\sigma/\sqrt3$ into $w^2+\sqrt3w$ and use $m=\sigma$. Around any same-mate radius-$D$ fan all directions lie in a common arc of width at most $\pi/3$, since every mutual chord is at most $D$; lift all directions about one ray to $[-\pi/3,\pi/3]$ and compare the extreme rays. If a pair of true leaves skips an intermediate true leaf in this order, its chord is at least $2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m>w$. Indeed each gap is at least $2\arcsin(m/(2D))$, and the chord function increases on the containing short arc. Thus a chord of length at most $w$ only joins consecutive true leaves. At a given pivot every original nonextreme mate is an omitted leaf, and both extremes can be true leaves only if the entire component is a multiedge star. A single-edge component contributes no sibling pair. The total number of active-active chords of length at most $w$ is therefore at most $u+s$.

## 3. At most 43 original pairs of length at most w

On the $I$ isolates form the straight graph consisting of the pairs of length at most $w$. It has no proper crossing: if two such diagonals of a strict quadrilateral crossed, some interior angle is at least $\pi/2$, and the opposite diagonal has squared length at least $2m^2>w^2$ by the cosine rule at that angle. An edge contains no third site since $w<2m$; collinear overlaps other than a common endpoint are excluded by the same strict inequality.

Each of the $B$ supported isolates lies strictly exposed on the convex hull of the isolates: the closed unit disk about any of its unit supports contains all isolates (they have no diameter pairs), and its tangent line at the supported site has no other point of that disk. This also holds when the support is an isolate. For a noncollinear set, extend the planar graph to a straight triangulation of the isolates, which keeps these $B$ vertices on the outer face; the usual Euler bound is $3I-3-B=2I-3+i$. For collinear isolates use at most $I-1$ edges and $B\le2$, which implies the same bound.

Finally fix any active site $X$ and a diameter mate $U$. For any isolate $V$ at distance $t\in[m,w]$ from $X$, the pair $UV$ is nondiameter and $UV\le1$. The cosine of its direction at $X$ from $XU$ is at least
$$\frac{p+t^2}{2Dt}\ge\frac{p+w^2}{2Dw}=\sqrt{1-\frac1{4D^2}}>\frac{\sqrt3}{2}.$$
The fraction decreases up to $w<\sqrt p$. Thus all such directions belong to an arc of width less than $\pi/3$. Any two distinct short neighbors of $X$ with radii $t,t'\in[m,w]$ are at distance at least $m$. Their angular cosine is at most $(t^2+t'^2-m^2)/(2tt')\le1-m^2/(2w^2)<5/8$; the fraction is increasing separately in $t,t'$ on this interval because $w<\sqrt2m$. So any two directions are separated by more than $4/5$ radians, using $\cos(4/5)\ge17/25>5/8$. At most two short mixed pairs can use any given active site.

There is a pivot at which at most one can do so. The nonstar contains an actual three-edge diameter path $P_0P_1P_2P_3$. The first and third diameter segments cross properly, and $P_0P_3\le1$ since the diameter graph has no four-cycle. Ptolemy gives
$$|P_0P_2|\ |P_1P_3|\ge D^2-D.$$
The two angles at $P_1,P_2$ between their corresponding diameter rays have product at least $1-1/D$ (each spanning chord is at most $D$ times its angle). One angle is therefore at least $\sqrt{1-1/D}>1/4$. The two open $30^\circ$ cones from its two actual mates intersect in a single arc of width less than $\pi/3-1/4<4/5$, or their intersection is empty; their central separation is at most $\pi/3$ because the mutual mate chord is at most $D$. This pivot has at most one short mixed pair. The total mixed count is at most $2a-1$.

Adding the three disjoint pair types and using (3), the number of original pairs of length at most $w$ is at most
$$(u+s)+(2I-3+i)+(2a-1)=2n-4+u+i+s\le43.$$
But the two actual nondiameter labels $m=\sigma$ and $q\in(\sigma,w)$ are distinct, hence supply at least $22+22=44$ such pairs in the assumed failure. This proves the theorem.

The proof is analytic; the file [antecedents.tsv](antecedents.tsv) pins its original sources. In particular no result about $m>D-1$, no roster of strict-minimum contacts, and no pending sibling-chord paper is required. The matching of original single supports was also independently noticed by the local research lane.

[strict]: https://github.com/blakestone-x/math/blob/d4914dfbd782ce7a1956a72d98ab90e5cf8ee081/Erdos-132-convex-lattice/n21-two-components-short-minimum-2782/theorem.md#1-original-graph-and-occupied-word
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[noseam]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[band]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[f2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
