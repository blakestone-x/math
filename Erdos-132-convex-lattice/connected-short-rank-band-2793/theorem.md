# A connected diameter tree on 21 sites: the short-rank band and equal-minimum seam criterion

Normalize the two largest distinct distances on 21 planar sites to $D>1$ and $1$. Put $m$ for the minimum length, $\sigma=D-1$, and $w=\sqrt{D^2-1/4}-\sqrt3/2$. A distance is rare if it occurs on at most 21 unordered pairs. A **selected seam** consists of an original diameter-isolate $Y$ unit from two original diameter mates of one pivot $U$; its displacement is $q=UY$. A **unit cut** is a unit pair of diameter-isolates.

**Theorem.** Suppose there is one nontrivial component in the original diameter graph. If $w/\sqrt2\le m\le\sigma$, then two distinct distances are rare, with no assumption on the palette or cuts. More generally, in any such original connected order-21 failure, there is no unit cut, there is a selected seam, and every selected-seam displacement $q$ satisfies either $q=m$ or $q\ge\sqrt2m$. In particular if $m\ge w/\sqrt2$ all selected-seam displacements equal $m>\sigma$. This criterion does not exclude the general case $m>\sigma$ or all connected configurations with $m<w/\sqrt2$.

## 1. Use only the original counts

Assume failure. The unit-cut case is the pinned [2763][cutcase]. By [2199][forest] the original diameter graph is a forest and has third rank $d$ with $1-d^2<D^2-1$. Its diameter is rare and every other original rank has at least 22 pairs, so the 210 pairs allow at most ten actual ranks. The seam-free case is [2689][noseam]. At most nine actual ranks are already excluded by [2541][nine] once there is a selected seam, padding only the allowed comparison list. There are therefore exactly ten actual ranks. If $a$ is the number of original diameter endpoints, the diameter has $a-1$ pairs, so $a-1\le210-9\cdot22=12$. There are $I=21-a\ge8$ original isolates.

By [2244][small] the tree has graph diameter at least five edges. Use the original connected path word and arc description of [2265, §§1–2][path] **before** its later $m\ge w$ assumption: omitting $u$ strictly intermediate fan mates gives a retained path on $A=a-u\ge6$ vertices and changes no counted pair. There are at most $A-2$ internal seam junctions and two ordinary junctions. Each selected noncut double uses one distinct such junction, with no triple at a junction; omitted mates are strict in the retained disk intersection and provide no additional support. The original active unit count $e$ is at most $A-1$ (the $A-3$ internal switch slots and the two crossed legs). The support description uses strict feasibility, which is also given by the midpoint of any two distinct original isolates.

Let $i$ count pins, the original isolates with no unit support. Write $B=I-i$ for the number of supported isolates and $j$ for the number of actual double-support isolates. As there is no cut, all isolate unit contacts are with active sites. Hence
$$N:=\mu(1)=e+B+j,\qquad j\le A,\qquad j\le B.$$
The first upper bound on $j$ and $N\ge22$ imply $a\ge2u+i+2$. The second, together with $j\ge a+i+1-e\ge u+i+2$, gives $a+u+2i\le19$. Combining,
$$3(u+i)\le17,\qquad u+i\le5. \tag{1}$$

At any selected seam, $U$ is an actual retained pivot and the two supports are its extreme original mates $L,R$. The cited arc description puts $x=LR$ strictly between zero and one: the seam chord is a side of the retained polygon, so a path diameter disjoint from the pivot and these mates does not cross it; a unit seam chord would then force a diameter cycle by strict diagonal sums. An extra diameter between the mates would already be a triangle. The actual displacement is the near intersection
$$q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.$$
The far unit intersection is beyond the unit disk of $U$. The displayed difference strictly increases with $x$, so $\sigma<q<w$. On the unchanged original ten ranks, [1319][ratio] and [2199][forest] supply the ratio and low-deficit premises of [2695][radial] and [2715][band]. For **every** selected seam they give $q>1/13$, with no minimum-regime assumption.

## 2. Count pairs no longer than the chosen displacement

Fix a selected seam with $q<\sqrt2m$ and put $p=D^2-1=w^2+\sqrt3w$. We will bound the number of pairs of length at most $q$ by 43.

We prove the local geometry here without any minimum-bound or cut theorem. Suppose two active sites $P,Q$ are at distance $\ell\le w$, and place them at $(0,0),(\ell,0)$. A diameter mate $C$ of $P$ that is not a diameter mate of $Q$ satisfies $QC\le1$ and hence $C_x\ge\ell/2+p/(2\ell)$. A mate exclusive to $Q$ similarly has horizontal coordinate at most $\ell/2-p/(2\ell)$. These exclusive mates cannot coexist, since $p/\ell\ge w+\sqrt3>D$. The nonempty mate sets are therefore nested and share some $T$.

If $P$ has an exclusive mate $C$ in addition to $T$, both $T,C$ lie on the radius-$D$ circle about $P$. The horizontal coordinate of $T$ is $\ell/2$, while $C_x\ge\ell/2+p/(2\ell)$. The first coordinate increases with $\ell$ and the second lower bound decreases up to $w<\sqrt p$. Therefore their minor angular separation is at least the comparison angle at $\ell=w$. This follows directly from the difference of their arccosines on the nonnegative horizontal half-circle; opposite vertical signs only increase the angle. If the coordinate bound exceeds $D$ there is no such $C$. At $\ell=w$ the two comparison radius vectors are
$$\bigl(w/2,1+\sqrt3 w/2\bigr),\qquad \bigl(w+\sqrt3/2,1/2\bigr).$$
Both have squared norm $D^2$ and their dot product is $D^2/2$, so $TC\ge D$. The only permitted equality gives a diameter triangle, contradicting the forest. By symmetry there is no exclusive mate on either side. Two common mates would form a diameter four-cycle. Thus $P,Q$ are two true leaves with the same unique mate.

At each pivot the true leaf rays belong to a common arc of width at most $\pi/3$: lift them around one chosen ray and use all same-radius chords at most $D$. If a pair of true leaves skips another true leaf, its chord is at least $2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m>q$ (each constituent gap is at least $2\arcsin(m/(2D))$). Thus each short pair pays one consecutive true-sibling slot. Every pivot in this nonstar tree has at most one retained true leaf mate, since two retained true leaf mates would make its whole component a star. All other true leaf mates there were omitted. The total active-active short count is at most $u$.

The graph of short pairs among the $I$ original isolates is straight planar. A proper crossing would give a quadrilateral with a corner angle at least $\pi/2$, whose opposite diagonal then has squared length at least $2m^2>q^2$. Collinear overlap or an intermediate site would require length at least $2m$. Each supported isolate is strictly exposed among all isolates by tangency to a unit disk about its support. When these sites are noncollinear, extend the straight graph to a triangulation; Euler's bound is $3I-3-B=2I-3+i$. For collinear sites, $I-1$ is a valid and smaller cap because $B\le2$.

For an active site $X$ and any of its actual diameter partners $T$, a short neighbor $W$ that is an isolate has radius $z=XW\in[m,q]$ and $TW\le1$. Its direction at $X$ is within angular radius
$$\rho=\arcsin(1/(2D))<\pi/6$$
of the ray $XT$: the cosine is at least $(p+z^2)/(2Dz)\ge(p+w^2)/(2Dw)=\sqrt{1-1/(4D^2)}$ since the fraction decreases up to $w<\sqrt p$. The separation between directions to two distinct short neighbors is more than $.719$ radians. Indeed their mutual distance is at least $m$, so their angular cosine is at most $(z^2+z'^2-m^2)/(2zz')\le1-m^2/(2q^2)<3/4$. Both derivatives in the radius variables are nonnegative on $[m,q]$ because $q<\sqrt2m$, and $\cos(.719)>3/4$. Two such separations cannot fit in a single arc shorter than $\pi/3$. Thus every active site has at most two short mixed neighbors.

At one pivot there is at most one. If $D\ge107/100$, take an actual three-edge diameter path. Its two end diameters properly cross and its three-step chord is at most one (no diameter four-cycle). Ptolemy gives the product of its two intermediate spanning chords at least $D(D-1)$. Their two pivot angles consequently have product at least $1-1/D$ (each chord is at most $D$ times its angle). One pivot angle $\theta$ is at least $\sqrt{7/107}>.255$. Since $\sin(.487)>1/(2\cdot1.07)$, its two actual mate cones intersect in an arc of width less than $.974-.255=.719$, or have empty intersection; central separation is at most $\pi/3$ by the diameter bound. If $D\le107/100$, use the chosen seam itself. The angle $\theta$ of its actual mate rays satisfies
$$\cos(\theta/2)=\frac{D^2-1+q^2}{2Dq}<\frac{(107/100)^2-1+(1/13)^2}{2(107/100)(1/13)}<.917<\cos(.4).$$
Here the fraction is increasing in $D$ at fixed $q<1$, and decreasing in $q$ when $q^2<D^2-1$ (as holds up to $w$); first increase $D$ and then decrease $q$. Therefore $\theta>.8$ and the intersection width is at most $\pi/3-\theta<.719$, if nonempty. All scalar decimals are rational guards: $\sin(.487)\ge .487-.487^3/6$, $\cos(.719)\ge1-.719^2/2+.719^4/24-.719^6/720$, and $\cos(.4)\ge1-.4^2/2$ suffice. Hence in both cases the total short mixed count is at most $2a-1$.

The complete short count is at most
$$u+(2I-3+i)+(2a-1)=2\cdot21-4+u+i\le43$$
by (1). If $q>m$, these two distinct actual nondiameter labels supply at least 44 short pairs, contradiction. Since $q\ge m$, the only possibility for any selected $q<\sqrt2 m$ is $q=m$. If $m\ge w/\sqrt2$, they all satisfy this strict comparison with $\sqrt2m$ because $q<w$. The existence of an actual selected seam then gives $m=q>\sigma$, proving the claimed band closure, including both endpoints. Indeed $w<2\sigma/\sqrt3<\sqrt2\sigma$ by substituting $2\sigma/\sqrt3$ in $w^2+\sqrt3w=2\sigma+\sigma^2$, so equality $m=\sigma$ always falls in the band.

The proof is analytic and uses the original pair multiplicities throughout; [antecedents.tsv](antecedents.tsv) pins its sources. It asserts neither a full order-21 result nor a closure of the remaining common-displacement branch above $\sigma$.

[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[noseam]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[band]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[small]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[path]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[cutcase]: https://github.com/blakestone-x/math/blob/d40dd50749719953b6e6e0693689b542e16849c4/Erdos-132-convex-lattice/connected-cut-n21-synthesis-2763/theorem.md
