# A cut-free matched boundary charge: one pin, sole retained nonstar of order six through eight at 22 sites (2989)

Normalize the largest two positive realized distances of a set of distinct planar sites to \(D>1\) and one. A site with a diameter mate is **active**; among the remaining diameter-isolates, a site with any unit partner is **supported**, and one with none is a **pin**. A cut is a unit pair of diameter-isolates. A positive distance is **rare** at order 22 if at most 22 original unordered pairs realize it. Retention suppresses only strictly intermediate original true leaf mates, preserving the original extreme mates and all original counts.

**Theorem.** On 22 distinct planar sites suppose the original diameter graph is a forest with exactly two components containing edges, exactly one a nonstar. Suppose the nonstar's retained path has \(t\in\{6,7,8\}\) vertices. If there are no cuts and exactly one pin, then there are two distinct rare distances.

The other component can be a single edge or a multiedge star. There is no restriction on the original selected span; equality at \(x^2=D(D-1)\), either strict side, and arbitrary true leaf decorations are included. More than one pin, actual cuts, other retained orders, and unrestricted order 22 are outside this packet. The new argument is that supported matches preserve the full cyclic landmark order even **without** a true cut; this is not an application of the true-cut boundary theorem of [2897].

## 1. Original normalization and exact weight domain

Assume failure. By [2965] every nondiameter original rank is rich (at least 23 original pairs), there are exactly ten distinct lengths, and
\[
 16/15<D<7/6,\qquad \sigma=D-1<m<w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
There is an actual original selected seam: an isolate unit from two original extreme diameter mates of one pivot. There is only one realized distance at most \(w\), namely \(m\); every selected seam has this shift and the same span \(x\) with \(w<x<2-D\). Thus
\[
 m=q(D,x):=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 D^2-1=m^2+2m\sqrt{1-x^2/4}.                                  \tag{1}
\]
Every actual mate span (not just a selected one) is strictly below \(2-D\): any exterior diameter crosses both of its spokes, and its two exchanged cross-component diagonals have lengths at most one. This gives the strict diagonal-sum bound on the opposite pair of sides, as in [2965, §1][2965].

Let \(\psi=\arccos(1/D)\), \(\tau=\arccos((D+1)/(2D))\). Each original exterior jump costs at least \(2\psi\), by [2870, §1][2870] or directly by the exchanged-head vector sum; none needs an occupied cut. In any original three-edge path, the two outer diameters cross and its opposite end chord is at most one (otherwise the forest acquires a cycle). Thus Ptolemy gives \(z_1z_2\ge D(D-1)\) for the two mate spans. Applied to neighboring full retained turns \(A_1,A_2\), it says \(\sin(A_1/2)\sin(A_2/2)\ge\sin^2(\tau/2)\). Concavity of \(\log\sin(e^y)\) on this range (differentiate \(v\cot v\)) yields \(A_1 A_2\ge\tau^2\). Pair any first four consecutive home turns in two disjoint pairs, which exist for \(t\ge6\). These full fan turns are disjoint from the exterior jumps in the original half-period. Therefore \(4\psi+4\tau\le\pi\).

The enclosed rational comparisons in `verify.py` give \(D<1.117\): at \(D=1.117\) the two angles exceed \(.4617,.3250\) by the cosine lower polynomial through degree six, with four times their sum exceeding \(22/7>\pi\). In this scale \(m<.137\), \(D-m>.98\), \(2m<D\) and \(D+3m<\sqrt3\). For the \(D-m\) bound compare the positive quantity \(D-.98\) to \(w\) in \(w^2+\sqrt3w=D^2-1\); the comparison is linear in \(D\) after cancellation with \(\sqrt3>1.732\). In addition the checker verifies the following strict inequalities throughout \(16/15\le D\le1.117,\ x\le2-D,\ m=q(D,x)>0\):
\[
 17m<2D,\qquad
 \frac{2(D-2m)\sin\psi}{m}-\frac{2x}{D}>4,\qquad
 L\,U<D(D-1),                                                  \tag{2}
\]
where
\[
                 C=\frac1m-\frac1D,\quad
                 L=\frac{1+x/D}{C},\quad U=\frac{2+x/D}{C}.
\]
These are closed-bin rational bounds, not sample values. In each closed bin \([d,e]\), bound \(x\) by \(X=2-d\) and \(m\) by \(M=\overline{\sqrt{e^2-X^2/4}}-\underline{\sqrt{1-X^2/4}}\), using monotonicity of \(q\) in both arguments. Bound the left minus right of the first inequality below by \(2d-17M\), the jump expression below by \(2(d-2M)\underline{\sqrt{1-d^{-2}}}/M-2X/d\), and the last product above by \((1+X/d)(2+X/d)/(1/M-1/d)^2\). The denominators are positive in each bin, and the checker prints strict rational slack floors for all three tests. Integer square roots, with exact outward rounding at \(10^{11}\), suffice.

## 2. The unique pin consumes at most three minimum edges

Let \(P\) be the unique pin. By [2809], since \(m<w\) and \(2m<D\), if it has two active minimum neighbors they are original true leaves \(X_1,X_2\) at different unique mates \(T_1,T_2\) joined by an actual diameter. Put \(r_j=PT_j\). We have \(.98<D-m\le r_j\le1\) and
\[
 D^2=(r_1-r_2)^2+4r_1r_2\sin^2(\angle T_1PT_2/2),
\]
so \(\angle T_1PT_2<1.25\), by the exact check at \(D=1.117\). The angle of the vector \(P-X_j\) from \(T_j-P\) has cosine at least \((D^2-1-m^2)/(2m)>\sqrt3/2\). The original diameter vector \(T_j-X_j\) therefore differs in bearing from \(T_j-P\) by an acute angle of sine at most \(m/(2D)<\sin(.077)\). In the rolling lift of the original three-edge path \(X_1,T_1,T_2,X_2\), its outer edges have directions \(T_1-X_1\) and the **negative** of \(T_2-X_2\), up to a simultaneous reversal. Consecutive spokes at their shared pivot follow the same inward or outward bearing convention; this is true of omitted original spokes too. The bearing separation is greater than \(\pi-1.25-2(.077)\) in that component. But the two original exterior jumps already cost at least \(4\psi>4(.355)>1.25+2(.077)\). This contradiction does not require a cut. Hence the pin has at most one active minimum neighbor.

If there is none, the supported normal-cell bound of [2249, §2][2249] gives at most three supported minimum neighbors, since \(D+3m<\sqrt3\). If \(PX=m\) for one active \(X\), take an actual diameter mate \(T\), \(r=PT\) and \(e_0=(T-P)/r\). Every supported minimum ray \(v\) from \(P\) satisfies
\[
 e_0\cdot v\ge\frac{r^2+m^2-1}{2rm}
 \ge\frac{D^2-1-2Dm+2m^2}{2(D-m)m}>-1/6 .
\]
The first function increases in \(r\), and the last sign follows from \(D^2-1>m^2+\sqrt3 m,\ D<1+m,\ D-m>.98\). The rays lie in the open angular interval \((-120^\circ,120^\circ)\) about \(e_0\). For a supported neighbor \(Z\) with actual unit partner \(R\), the outward normal \(N_Z=Z-R\) satisfies
\[
 |r e_0+N_Z|\le D+m,\qquad N_Z\cdot e_0\le(4Dm-1)/(2r)<0.
\]
If there were three such rays, consecutive rays in this lift are separated by at least \(60^\circ\), and each of the two differences is less than \(180^\circ\) because their total is less than \(240^\circ\). The middle ray's normal strictly prefers its own radius vector to the other two, by the unit disk at its actual support. Its open angular cell is between the bisectors of the middle ray and its two neighbors, contained in \((-90^\circ,90^\circ)\) about \(e_0\). This contradicts the displayed sign. Thus there are at most two supported contacts in this case. We have proved
\[
            P_m:=\#\{\text{actual minimum edges at }P\}\le3.    \tag{3}
\]
These are the pointwise parts of the contact geometry in [2897, §3][2897], with all numerical and angular premises supplied here and no true-cut step.

## 3. Count the free breaks of the actual supported boundary

Let \(s=0\) for an exterior single edge and \(s=1\) for a multiedge star; let \(u\) count all original omitted leaves. Let \(a=t+2+s+u\) be the number of actual actives and \(B=21-a\) the number of actual supported isolates. The original count \(u+1\le t-2\) of [2965] gives \(B\ge5\). All supported isolates are strictly exposed by their actual unit disks, and a minimum between supported sites is one of their convex hull sides by the local [2249, §2][2249], since \(D+m<\sqrt3\).

Use only supported **mixed** matches in allocating the other minimum edges; every minimum at the pin is counted separately in (3). Supported mixed pairs form a matching, and every actual unit support of such an isolate is a diameter mate of its partner, by [2797] and \(m<w\). All active–active minimum pairs are consecutive true siblings in their original fan by [2787 A][2787]. Divide the original true leaves at each pivot into runs of consecutive minimum sibling steps, allowing singletons. If a run has \(f\) leaves and \(l\) supported matches, its leaf–leaf and supported mixed pairs number \(f-1+l\). For each pair of successive supported matches charge one distinct missing supported hull minimum side inside their partner interval. This local use of [2819, §§1–4][2819] is independent of the existence of our pin: the intervening original leaf sequence and the actual arc of **supported** sites have the original offset formula. The shortest all-minimum chain would produce the one- and two-step contradictions of [2812] or nine distinct actual subunit lengths, by [2819], with \(D<7/6,m<1/5\), (1) and the actual exterior mate-span bound checked above. Same-fan partner intervals have disjoint interiors, and different pivot circles cannot have two common isolates because, at \(D<7/6\), their two unit-circle intersections are separated by more than one. Thus public distinct-side charging applies without counting any edge at the pin.

For a charged side inside a partner interval of \(k\) successive original sibling steps, its length is less than \((k+1)m\). Indeed write \(\delta=2\arcsin(m/(2D))\); the interval of partner rays has width at most \(k\delta+2\theta<(k+1)\delta\), where \(\sin\theta=x\sin(\delta/2)<\sin(\delta/2)\). Its chord is less than \((k+1)m\) by the angular order and sine concavity (the original fan has width at most \(\pi/3\), so \((k+1)\delta<\pi\)). An intermediate side inside this interval is no longer than the enclosing chord. Give the charged side integer cost \(k+1\), and a minimum side cost one. The \(k\) sibling step ranges of these charges are disjoint in the original fans. Their total is at most \(u+s\): at a nonstar pivot at most one true leaf is retained; at the multiedge star precisely two are retained; the single edge has no sibling-step run of length two. If a fan has no retained true leaf it spends only \(f-1\) for \(f\) true leaves, also no more than its number suppressed.

Let \(F\) count all nonminimum supported sides that remain **uncharged**, let \(K\) count original nonleaf actives lacking a supported mixed match, and \(R_0\) the number of true-leaf runs lacking any supported match. They are distinct debit sources. A run pays \(f-1+l-(l-1)_+=f-\mathbf1_{l=0}\) after its missing-side charges. Other actives pay at most one, with the \(K\) omitted slots. Originally there are only \(B\) supported hull sides. Subtract the used charges once and \(F\) once. With (3) we obtain
\[
            23\le\mu(m)\le a+B+3-F-K-R_0
                          =24-F-K-R_0 .
\]
Hence \(F+K+R_0\le1\).

If \(F=0\), the entire supported perimeter is at most \((B+u+s)m=(19-t)m\). Among four consecutive internal home pivots there are two disjoint original diameter edges; at most one of the four nonleaves can be unmatched because \(K\le1\). Some fully supported matched diameter thus supplies two supported sites at separation at least \(D-2m\). The perimeter of their supported convex polygon is at least twice that separation. This contradicts \(17m<2D\) from (2), since \(t\ge6\). Consequently \(F=1\) and \(K=R_0=0\). There is exactly one free break; every nonleaf is supported matched and every original leaf run has at least one supported match.

Choose a fully supported matched original home path on \(t\) vertices: retain its original internal vertices and replace either terminal true leaf, only if necessary, by a supported-matched true leaf of its actual terminal pivot. Choose also a supported matched exterior diameter. If it is a single-edge component, both leaves have singleton runs and are matched; for a multiedge star choose its matched center and one matched original leaf. These are \(k=t+2\) different original actives with distinct supported partners. Their induced original diameter forest is exactly the chosen path and exterior edge: all chosen leaves are true leaves in \(S\), and any further path diameter would close a cycle. No original multiplicity or support is replaced when counting.

## 4. Cyclic order of supported landmarks in the absence of a cut

For every active \(X\) with a chosen supported mixed partner \(Y_X\), choose an actual unit support \(T_X\) of \(Y_X\), which is an actual diameter mate of \(X\). The unit normal \(Y_X-T_X\) is an outward supporting direction of the actual supported hull, and the vector \(X-T_X\) is an outward supporting direction of the original active convex hull. By the two circle radii \(D,1\), the bearing offset is \(\pm\theta\), \(\sin\theta=xm/(2D)\), with \(0<\theta<\delta/2\). Both exposures are strict by their respective disks. We claim the order of the outward directions is not changed at the antipodal wrap.

Use the **full** oriented original diameter list, not just the ultimately chosen path. The strict convex active polygon of [1964, §1][1964] gives lexicographically ordered cells \((a,b)\) and all simultaneous translates, with \(a<b<a+\#\text{actives}\), and both coordinates nondecreasing. This orders the diameter bearings over one full turn: within either a repeated endpoint block the triangle orientation gives their strict order; for disjoint consecutive edges the endpoints alternate in convex order and their oriented determinant is positive. The directions at a given vertex are in its strict outward normal cone (allowing both sign lifts via the reversed cells). For two consecutive directed diameter vectors that share an endpoint, the bearing gap is at least \(\delta\) by the actual minimum separation of their other endpoints on the common \(D\)-circle. If they are disjoint, their exchanged-head lengths are at most one: either exchanged diameter would itself be a cell strictly between them. Their bearing gap is then at least \(2\psi>\delta\) by the vector sum, since \(w^2<D^2-1\) and \(m<w\). This reasoning includes the consecutive cell before the periodic wrap, and the list after endpoint swap is the same signed list one half-turn later [1964].

Thus orientations \(X-T_X\) for different chosen \(X\) come from a periodically separated list of bearings, with a gap at least \(\delta\) between any successive retained directions even across the chosen origin. Perturbing each by at most \(\theta<\delta/2\) preserves every consecutive angular inequality in the lifted periodic sequence. The order of these perturbed normals is the order of their strictly exposed supported sites. Since the original normals induce the order of their strictly exposed active sites, the marked supported sites \(Y_X\) occur in the exact original active cyclic order. No cut is needed to anchor an origin or separate two shores.

## 5. A pure two-jump weighted charge

Apply the original rolling list now to the **chosen induced** diameter path and exterior edge, using their original cyclic order. The lift has exactly two ordinary jumps (the two transitions between the two components), and the \(t-2\) home turns occur successively inside its path block. This follows from the cell order: a maximal shared-end block is connected, the cells incident to any of the chosen vertices form a consecutive interval in its respective coordinate, and the induced components therefore occupy separate blocks [1964], [2870]. Only this order is taken from the rolling geometry: no new second-largest normalization or multiplicity is assigned to the chosen subset. The chosen path's two terminal leaf replacements preserve this induced path property; no angular gap in the original *proof of the scale* was recalculated on replacement. Here the jumps are between chosen diameters, so their exchanged chords are original cross-component pairs at most one, regardless of actual cuts.

For this chosen list, follow a half-period from \((a,b)\) to \((b,a+k)\) in its own cyclic indices. The two nondecreasing coordinates run through complementary parts of one full perimeter of the \(k\) marked active sites. Under the now-preserved marked supported order, whenever a coordinate changes it traverses exactly the corresponding positive boundary interval between consecutive marked supported vertices. Together the changes visit each of the \(k\) intervals once. A stationary coordinate does not spend a side. A transition may change one or both coordinates, and is called broken if one of its intervals contains the single free break. At most one transition is broken.

For a transition of actual angle \(\phi\) between two original directed diameter vectors, project their difference onto the perpendicular to their angular bisector, toward the later direction. Its projection is \(2D\sin(\phi/2)\). Now replace both original endpoints with their supported partners. The displacement from any active to its partner has size \(m\) and angle at most \(\arcsin(x/(2D))\) from the vector toward any of its original diameter mates. This follows by the cosine law through that mate, using its distance at most one to the isolate and the identity (1). Hence a changed endpoint loses at most \(m(\sin(\phi/2)+x/(2D))\) of projected difference. At a shared endpoint the identical partner is subtracted twice with opposite signs and contributes zero error. For each changed coordinate two endpoints are involved, with two such error bounds. The remaining projected difference is at most the sum of the straight-line lengths of the changing partner intervals.

For a jump two coordinates change and \(\phi\ge2\psi\), so that sum divided by \(m\) is at least \(2(D-2m)\sin\psi/m-2x/D\). For a home turn one coordinate changes and \(z=2D\sin(\phi/2)\) is the actual mate span of the chosen path at that pivot; the one length divided by \(m\) is at least \(Cz-x/D\). This is the same projection accounting as [2897, §1][2897] after establishing our own cyclic order; there is no cut endpoint or cut transition.

On an unbroken transition, each changing interval's length is bounded above by the sum of its link costs times \(m\), with link costs as in §3. Charge a baseline of one per changing interval, including broken intervals; every interval contains a boundary side. The available total surplus on the unbroken intervals is at most \(B-k+u+s=17-2t\): the sum of their numbers of extra sides beyond the interval baselines is bounded by the total \(B-k\), and charged-side extras over all intervals are at most \(u+s\). Each unbroken jump requires surplus at least three by (2), taking its ceiling and subtracting the two changed ends. An unbroken home turn requires surplus at least \(\max(0,\lceil Cz-x/D\rceil-1)\). Two consecutive home turns, if both unbroken, require at least two surplus units together. If both weights are positive this is automatic. If one weight vanishes, its span is at most \(L\); the original three-edge path Ptolemy bound and \(LU<D(D-1)\) force the other span to exceed \(U\), giving weight at least two. All ceilings and endpoint equalities are retained.

If the free break is on a home transition, both exterior jumps are unbroken and already demand at least six surplus units. If it lies at a jump, the other jump demands at least three and two disjoint adjacent pairs of the first four home turns require at least four more. These demands exceed \(17-2t\le5\) in either case, a contradiction. This concludes the original one-pin case. It does not classify remaining multiple-pin rows.

## Reproduction and attribution

Run `sha256sum -c 2989.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The verifier is an exact rational check only, not a search over configurations and not a substitute for the cyclic-order proof. All published inputs are pinned in `antecedents.tsv`. Compared with [2897], the boundary proof is genuinely cut-free: it transfers signed strict support-normal orders on the full original diameter cycle and charges only the two original-component jumps of an induced matched list. The conclusion here is for the separate original order-22 sole-nonstar, no-cut, one-pin sector.

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2812]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[2819]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2897]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
