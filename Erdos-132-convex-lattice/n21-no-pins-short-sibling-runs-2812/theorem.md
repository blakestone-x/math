# No-pin order-21 two-component forests with short sibling runs (2812)

On twenty-one distinct planar sites, normalize the two largest distances to \(D>1\) and one; call a realized positive distance **rare** if it occurs on at most twenty-one unordered pairs. A site is **active** if incident to a diameter edge and an **isolate** otherwise. An isolate is **supported** if it has a unit partner, whether active or not; other isolates are **pins**. A **true leaf** has degree one in the original diameter graph. For each site \(T\), list its true leaf mates around its short diameter fan arc, and join consecutive ones when their chord realizes the original minimum \(m\). A **sibling run** is a component of this graph on that fan, including an isolated leaf. A **matched leaf** is a true leaf with an isolate at distance \(m\).

**Theorem.** Suppose the diameter graph has exactly two nontrivial components, there are no pins, and every sibling run has at most three leaves. Then there are two distinct rare distances. More generally the same conclusion holds if every pair of successive matched leaves in any sibling run are separated by at most two steps in that run. In particular the theorem applies if each original fan has at most three true leaves. Unit cuts are unrestricted.

No claim is made for arbitrary pins, larger separations between matched leaves, a connected diameter graph, or unrestricted order twenty-one. We use the original set throughout.

## 1. The original scale

Assume failure. Write \(\sigma=D-1,\ p=D^2-1\) and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). By [2795][seam] and [2803][span], there is a selected seam \((U,L,R,Y)\), meaning \(UL=UR=D,\ YL=YR=1\) and \(Y\) an isolate, with \(UY=m\). All selected seams have the same span \(\ell=LR\), and
\[
 \sigma<m<w<\ell<1,\qquad
 m=\sqrt{D^2-\ell^2/4}-\sqrt{1-\ell^2/4}.
\]
The diameter graph is a forest and every nondiameter rank is rich. The original ten-rank radial-band argument in [2788, §1][equal] (which uses no minimum equality there) gives \(m>1/13\) and \(D>16/15\). By [2797][matching], mixed minimum pairs between actives and supported isolates form a matching. All isolates are supported here. In particular a matched leaf's unit partner is its unique diameter mate.

We also have \(D<7/6\). The original diameter direction word in [1964, §§1, 3][word] has two ordinary component jumps. To see the angular budget directly (compare the original directions in [2718, §1][twoangles]), orient each diameter along a rotating projection direction, taking a half-turn started in an open component gap. At that diameter direction its two endpoints are the unique extreme projected sites: equality of projection with either endpoint at any other site would violate that endpoint's mate disk. On the strictly convex active polygon the two extreme indices advance monotonically, since the support cones occur in cyclic polygon order. Consequently the oriented diameter angles follow the lifted word, each unordered edge occurs once, and the total turn with the end swap is exactly \(\pi\). All diameters at any fixed pivot occur consecutively. The fan intervals of two neighboring pivots share only their central diameter, not any open angular interval.

Each component jump costs at least \(2\psi\) with \(\psi=\arccos(1/D)\): the sum of the two oriented diameter vectors is the sum of the exchanged two cross-component legs, both of length at most one. This holds whether the jump is occupied by cuts. For an actual three-edge diameter path its two successive internal fan angles \(\alpha,\gamma\) satisfy \(\alpha\gamma\ge s_0^2=1-1/D\), because the outer diameters cross and Ptolemy gives the product of the mate spans at least \(D(D-1)\). The endpoint chord of that path is at most one since another diameter would close a cycle. Each angle dominates the corresponding chord divided by \(D\).

Both original components cannot be stars by [2215][stars], where a single edge counts as a star and every cut occupancy is covered. If both components are nonstars, their combined internal cost is at least \(4s_0\). If only one is a nonstar, its original graph diameter is at least four: at diameter three the middle edge of a longest path separates two pivot stars, so it is either a bare four-vertex path or a true double star. The bare path plus a star is [2244(3)][small]; the true double star plus a star is [2228][ds0], [2223][ds1] or [2217][ds2] according to the number of occupied jumps. Their original second rank is rich and \(1-d^2<D^2-1\) for the third rank \(d\) by [2199][forest].

The suppression in [1964, §§1, 3][word] omits precisely the strictly intermediate original fan mates; each is a true leaf with a unique pivot. Every nonleaf and both its extreme mates survive, and the resulting connected retained component has maximum degree two, so is a path \(P_1,\ldots,P_t\). A suppressed leaf attaches at an interior index \(j\), and its distance in the diameter graph to a retained site is at most \(1+\max(j-1,t-j)\le t-1\); two suppressed leaves at indices \(j,k\) are at distance at most \(2+|j-k|\le t-1\). Thus the original graph diameter is the retained endpoint distance \(t-1\) (also the componentwise bound used in [2774, step 4][frontier]). All retained edges are original diameters. Take an actual retained five-vertex path. Its three turns \(\alpha,\beta,\gamma\) have adjacent products at least \(s_0^2\), so their sum is at least \(\beta+2s_0^2/\beta\ge2\sqrt2\,s_0\). In either case, the original half-turn budget gives
\[
                 4\psi+2\sqrt2\,s_0\le\pi.
\]
At \(D=7/6\), \(\psi=\arctan(\sqrt{13}/6)>\arctan(3/5)>53/100\) by the alternating polynomial through degree seven, and \(2\sqrt{2/7}>53/50\). Both terms increase with \(D\), so the budget and \(\pi<22/7<159/50\) yield \(D<7/6\).

In particular \(m<w<1/5\), by substituting \(1/5\) in \(w^2+\sqrt3 w=p\); when \(D<9/8\) likewise \(m<w<1/6\). All lengths here are in original unit normalization. Since \(D+m<\sqrt3\), the outward-normal argument of [2803, §3][span] shows that every inactive minimum pair is a side of the polygon of the supported isolates. Briefly, choose any unit support for each endpoint. Its outward normal strictly exposes it among all isolates, and the difference of the two normals has norm at most \(D+m<\sqrt3\). The shorter normal arc has width less than \(2\pi/3\), so an intervening vertex would give opposite angle greater than \(\pi/3\), impossible for a shortest chord. The isolates are all strictly exposed in their polygon. Under the exact-ten reduction there are at least seven isolates; the same counting assertion is immediate with at most two.

## 2. A strict quantitative span margin

Choose an exterior diameter \(AB\) in the component different from \(U\)'s. It crosses both \(UL\) and \(UR\) properly. The sides \(AB\) and \(LR\) are opposite in their strict quadrilateral; its two diagonals are cross-component and at most one, so \(\ell+D<2\). At the diagonal intersection \(O\), relabel within the two pairs if required and write
\[
 A=O+a e,\quad L=O-c e,\quad B=O+b f,\quad R=O-d f
\]
with \(a,b,c,d>0\), \(a+c\le1,\ b+d\le1\), unit \(e,f\), and angle \(\omega\) between them. Set \(\tau=2-D-\ell\). Then
\[
 \tau\ge a+b-D
 =\frac{2ab(1+\cos\omega)}{a+b+D}
 \ge\frac{(D-1)\sin^2\omega}{4}.
\]
Indeed \(a,b\le1\) give \(ab\ge a+b-1\ge D-1\), the denominator is at most four, and \(\sin^2\omega\le2(1+\cos\omega)\).

Let \(H_0\) be the perpendicular height of the midpoint \(M_{AB}\) above \(LR\) toward \(U\). Since \(UA,UB\le1\), the midpoint identity gives \(|U-M_{AB}|\le\sqrt{1-D^2/4}\). Thus
\[
 H_0\ge\sqrt{D^2-\ell^2/4}-\sqrt{1-D^2/4}>1/10.
\]
For the strict bound use \(D>16/15,\ell<14/15\): the first root is greater than \(19/20\), the second less than \(17/20\). If \(D\ge9/8\), then \(\ell<7/8\) and the roots are respectively greater than one and less than \(5/6\), so \(H_0>1/6\). The cross product of \(R-L\) and \(M_{AB}-L\) gives
\[
 H_0\ell=(cb/2+da/2+dc)|\sin\omega|\le|\sin\omega|,
\]
because \(cb+da+2dc\le c+d\le2\). For \(\ell\ge4/5\) these bounds give \(\tau>1/9375\) when \(D<9/8\), and \(\tau>1/1800\) when \(D\ge9/8\). For \(\ell<4/5\) we have directly \(\tau>1/30\).

Let \(\delta=2\arcsin(m/(2D))\) and \(\beta=2\arcsin(m/2)\) be the consecutive minimum angles on the diameter and unit circles. By [2797][matching] and the exact seam equation, the angular offset \(\theta\) of a matched leaf's partner about its pivot satisfies
\[
 0<\theta<\delta/2,\qquad \sin\theta=\ell\sin(\delta/2),\qquad \delta<\beta.
\]
For the sine identity, use \(\cos\theta=(D^2+1-m^2)/(2D)\) and \(p=m^2+2m\sqrt{1-\ell^2/4}\). Positivity follows from \(m>\sigma\). Put \(z_1=m/(2D),\,z_2=m/2\), and
\[
 L_*=\frac{\sin(\delta-\beta/2)}{\sin(\delta/2)}
     =2\cos(\delta/2)\cos(\beta/2)-D\cos\delta .
\]
Rationalizing gives
\[
 2-D-L_*=
 \frac{2(z_1-z_2)^2}{1-z_1z_2+\sqrt{(1-z_1^2)(1-z_2^2)}}.
\]
For \(D<9/8\), \(m<1/6\) gives \(|z_1-z_2|<1/108\) and denominator greater than \(143/72\). This expression is less than \(144/(143\cdot11664)<1/9375\). Globally \(D<7/6,m<1/5\) give \(|z_1-z_2|<1/70\) and denominator greater than \(99/50\), so the expression is less than \(1/4851<1/1800\). The latter bound also handles \(\ell<4/5\) by \(\tau>1/30\). Thus \(L_*>\ell\), and comparison of the sines in the preceding display gives
\[
                         2\delta-2\theta>\beta.                \tag{1}
\]
Here \(\delta-\beta/2\) lies in \((-\pi/2,\pi/2)\) from \(m<1/5\); its sine is positive because \(L_*>\ell>0\).

## 3. Distinct missing supported sides

An active-active minimum pair consists of true siblings by [2787 A][siblings], and is consecutive in their short fan arc. For two successive matched leaves in a run, their isolate partners are both on the unit circle about the unique pivot. If their active positions differ by one step, [2803, §4][span] applies: the partner sites are consecutive in the supported hull, and their chord is greater than \(m\).

If their active positions differ by two, the shorter angular interval of their partners has length between \(2\delta-2\theta>\beta\) and \(2\delta+2\theta<3\delta<3\beta\). The same convex-normal argument of [2803, §4][span] places all intervening supported hull vertices on that pivot's unit arc. Explicitly, the intersection of all original unit disks contains every isolate and the shorter pivot unit arc between the endpoints: any other distinct center cuts the pivot's unit circle in an arc of width less than \(\pi\) containing both endpoints. The unit-circle point on an intervening outward normal maximizes its projection in the pivot disk and lies in the intersection, and the supported vertex with that normal maximizes the same projection by its own supporting disk. Uniqueness of the maximizing point in the pivot disk gives coincidence. Thus the supported hull sides in the interval, in angular order, have chord length \(m\) exactly when their angular gap is \(\beta\). If every one were minimum, there would be exactly two sides. Their combined angle \(2\beta>2\delta\) forces the two partner shifts to be \(-\theta,+\theta\), so the intervening isolate would be on exactly the middle true leaf's ray. Its radial separation from that leaf is \(D-1=\sigma<m\), impossible. This successor interval therefore contains at least one nonminimum supported hull side.

Successor intervals within a fan have disjoint interiors since all leaf directions are at least \(\delta\) apart and \(\theta<\delta/2\). Different fan centers cannot charge the same supported side: its two endpoints would be simultaneous unit partners of distinct active \(T,T'\). The two intersections of their unit circles have mutual distance \(2\sqrt{1-TT'^2/4}>1\), since \(TT'\le D<7/6\); this is impossible for two isolates. Thus all charged missing supported sides are distinct.

In a run on \(f\) true leaves, there are \(f-1\) sibling minimum edges. If \(l\ge1\) leaves are matched, the \(l-1\) successor intervals supply \(l-1\) distinct missing sides; for \(l=0\) none is needed. Hence the number of sibling edges and leaf mixed edges minus the charged missing sides is at most \(f\). Sum over the original disjoint true-leaf rosters; each true leaf belongs to precisely its sole mate. Every remaining active contributes at most one mixed minimum pair, and none of the active-active minimum pairs were missed. With \(a\) active sites and \(I\) isolates, all inactive minimum pairs lie among the \(I\) supported hull sides, and the charged sides are removed once from that bound. Therefore \(\mu(m)\le a+I=21\), contradiction.

## Reproduction

The proof is analytic; [verify.py](verify.py) checks the exact scalar margins and a real coordinate control with both diameter components, a selected seam, and the two-step matched-leaf gap. The control has eleven sites, not a purported order-twenty-one counterexample. Named equalities are supported by the formulas in [controls.md](controls.md); interval overlap in the script is not used as a proof of equality. Run `sha256sum -c 2812.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. No other research packet after 2803 is an input.

[seam]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[equal]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[small]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[twoangles]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/two-nonstar-both-cuts-analytic-seam-2718/theorem.md
[frontier]: https://github.com/blakestone-x/math/blob/a11b9872f61147abb3e0c94baaea0ba2adee16ab/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[ds0]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/two-components-double-star-star-no-cuts-2228/theorem.md
[ds1]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/two-components-double-star-star-one-jump-2223/theorem.md
[ds2]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/two-components-double-star-star-both-jumps-2217/theorem.md
