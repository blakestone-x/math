# The original no-cut sole nonstar at order 22: retained six through eight, strict selected span (2984)

Let \(S\) consist of 22 distinct planar sites. A positive realized distance is **rare** if it occurs on at most 22 unordered pairs. Normalize the two greatest realized distances to \(D>1\) and one, put \(\sigma=D-1\), and let \(m\) be the minimum. An active site is incident to an original diameter. A cut is an actual unit pair of diameter-isolates, and a pin is a diameter-isolate with no unit partner. A selected seam is an actual diameter-isolate unit from two original extreme diameter mates of one pivot; its span \(x\) is the distance between those mates.

**Theorem.** Suppose the original diameter graph is a forest with exactly two components containing edges, exactly one of which is a nonstar. Suppose the nonstar retains a path on \(t\in\{6,7,8\}\) vertices and there are no cuts. If some actual selected seam has span \(x\) with \(x^2<D\sigma\), then \(S\) has two distinct rare distances.

Here the other component may be a single edge or a multiedge star. Retention suppresses only strictly intermediate original true leaf mates; it never changes any population or multiplicity. The theorem does not cover span equality, larger spans, other retained orders, configurations with cuts, or unrestricted order 22.

## 1. Original normalization and the two-jump ledger

Assume failure. By [2965] the diameter is rare, all other actual ranks have at least 23 pairs, and the original set has exactly ten distinct positive distances. There is a nonstar selection, and there is just one realized distance through \(w=\sqrt{D^2-1/4}-\sqrt3/2\). That distance is \(m\). Every actual selection has shift \(m>\max(\sigma,1/13)\), common actual span \(w<x<2-D\), and
\[
 m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 16/15<D<7/6 .
\]
There is at least one pin. These are original order-22 conclusions; no rank is required to be rich on a subset.

Let \(s=0\) for an exterior single edge, \(s=1\) for a multiedge star, \(i\) the number of original pins, \(u\) the number of omitted true leaves in both components, and \(j_H\) the number of original selections at home (the nonstar). At most \(s\) selections are exterior. Put \(j\) for the total original selections, \(J\) for actual ordinary doubles, \(M\) for missing original ordinary crossed legs, and \(L_0\) for missing original internal switches. With no cuts, the original identity (1) and the two per-vacancy bounds from [2965, §1][2965] give
\[
 N-22=j+J-M-(1+s)-u-i-L_0,\qquad J-M\le2,\qquad N=\mu(1).
\]
Each vacancy individually contributes at most one to \(J-M\). In particular
\[
                         u+i+L_0\le j-s\le j_H.                 \tag{1}
\]
Everything here is counted once on the original site set, including both distinct original vacancies and any selected star pivot.

Write \(P_0,\ldots,P_{t-1}\) for the retained home path. Each pair of adjacent internal pivots with spans \(a,b\) satisfies \(ab\ge D(D-1)\). Indeed, the two outer diameters of its original three-edge retained subpath cross, and Ptolemy applied to their four actual endpoints gives \(D^2\le ab+DE\), where the short joining end chord \(E\) is at most one: an additional diameter would close a cycle in the original forest. Hence actual selected home pivots are independent in the linear pivot order. In particular \(j_H\le\lceil(t-2)/2\rceil\).

We also use that any actual home pivot incident to a mixed minimum has extreme span at most \(x\), independently of whether its isolate partner is a pin. Let \(A\) be that active site and \(Y\) its minimum isolate; for any original mate \(T\), the inequality \(YT\le1\) gives
\[
 \cos\angle YAT\ge\frac{D^2+m^2-1}{2Dm}
 =\frac{\sqrt{D^2-x^2/4}}{D}.
\]
The equality follows by the seam identity above. Both extreme rays therefore lie in an angular wedge of width at most \(2\arcsin(x/(2D))<\pi\), which gives the desired chord bound. The same adjacent-product inequality says adjacent internal home pivots cannot both have a mixed minimum. If \(K\) is the number of internal home pivots which have **no** mixed minimum, then
\[
                           K\ge\lfloor(t-2)/2\rfloor\ge2.       \tag{2}
\]
They are genuine nonleaves of the original graph.

## 2. One pin: charge supported sides, not deleted sites

By (1), \(u\le j_H-1\le2\). Write \(B\) for the number of original supported isolates, \(a\) for the number of original actives. Here \(a=t+2+s+u\le13\), so \(B=21-a\ge8\). Every supported minimum chord is a side of their strict convex hull by the pointwise normal argument [2249, §2][2249]. The needed local estimate \(D+3m<\sqrt3\) follows from the strict span: putting \(f=\sqrt{1-x^2/4}\), \(h=\sqrt{D^2-x^2/4}\), we have \(f>.97,h>1,x^2<7/36\) and
\[
 0<m-\sigma=\frac{x^2(\sigma+m)}{4(1+f)(D+h)}<m/40.
\]
Thus \(m<20/117<.172\), \(D+3m<\sqrt3\), and \(2m<D\). The same normal argument shows that the pin has at most three supported minimum neighbors; write \(C\) for its actual number.

An original active–active minimum is a consecutive true sibling pair on its original fan arc by [2787 A][2787]. At each active there is at most one mixed minimum by [2809] (also [2797]); its isolate partner, when supported, is unit from that active's original diameter mate. Partition each pivot's true leaves into runs of consecutive sibling minimum chords, admitting singletons. In a run with \(f_0\) leaves let \(l\) count the leaves matched at \(m\) to supported isolates and let \(p_0\) count leaves matched at \(m\) to the unique pin. We have \(p_0\in\{0,1\}\): the pin cannot match two leaves with the same original mate when \(m<w\), by [2809], part 1. By [2797], the \(l\) supported matches have distinct partners.

For each consecutive pair among the \(l\) supported matches in a run, charge one distinct missing supported hull minimum side. This is precisely the local interval argument of [2819, §§1–4][2819], not its pin-free rarity theorem. For clarity, the intervening original true leaves are at successive angular increments \(\delta=2\arcsin(m/(2D))\); supported partners on their pivot unit circle are shifted by \(\pm\theta\), where \(\sin\theta=x\sin(\delta/2)\) and \(0<\theta<\delta/2\). The unit-circle minimum step is \(\eta=2\arcsin(m/2)\). The short pivot arc between the partners lies in the intersection of the original unit disks, and every intervening **supported** hull vertex coincides with the arc point of its support normal. This uses all original isolates' membership in those disks, not that the pin is supported. Were there no missing side, the endpoints and intermediate sites would therefore give the all-minimum chain of [2819, §1][2819], of \(k-1\) supported steps across \(k\) actual leaf steps. That alternative is excluded by the local one- and two-step comparisons of [2812] or the nine actual subunit ranks of [2819, §§2–3][2819]. Every comparison uses the displayed original common-span and \(D<7/6,\ m<1/5\) bounds, and the real span of any actual mate pair is below \(2-D\) by the exterior diameter's two-crossing comparison [2965, §1][2965]. No pin needs to be placed on the arc. In one fan the intervals have disjoint interiors; two different pivots cannot share a charged side because their two unit-circle intersections would be farther apart than one under \(D<7/6\).

Consequently the cost of this run, including leaf–leaf and mixed minima but subtracting these missing supported sides, is at most
\[
 (f_0-1)+l+p_0-(l-1)_+\le f_0+\mathbf{1}_{l>0,\ p_0=1}.
\]
Let \(E\) count the runs with both kinds of matches. All nonleaf actives cost at most one mixed edge per site, except the \(K\) sites in (2) which cost zero. This is disjoint from all the leaf charges. With the supported-side budget \(B\) and the pin–supported count \(C\), the original count satisfies
\[
                         \mu(m)\le a+B+C+E-K=21+C+E-K.         \tag{3}
\]
There is no other pin, and no extra short active–active type.

If \(E\ge2\), the unique pin matches two different original true leaves in charged runs at two distinct pivots. By [2809] and \(2m<D\), their pivots are adjacent by an original diameter edge. The two pivots cannot be in different components, and an exterior star has at most one pivot with two true leaves, so both pivots lie in the home path. Any pivot with two true leaves is retained, since no nonleaf is suppressed. At most one of this adjacent pair can be next to a retained endpoint (the indices \(1,t-2\) are nonadjacent for \(t\ge6\)). Both charged runs have at least two true leaves. Of their at least four leaves, at most one is an original retained endpoint leaf, so at least three distinct original leaves are omitted. This contradicts \(u\le2\). Thus \(E\le1\).

If \(E=1\), the pin touches a true leaf at \(m\), and hence \(C\le2\) by the pointwise true-leaf cone of [2852, §2][2852]. The \(D<11/10\) part there comes from [2836, §3][2836], which uses only this real true-leaf contact, its actual unique mate, the strict span and the stated scalar bounds. In the larger \(D\) part, the only graph input for the case where another support \(R'\) is itself a diameter mate of the true leaf's mate is a second original diameter component: its diameter crosses both spokes, giving the actual span \(XR'<2-D\). That holds whether the pivot here is in the nonstar or the star. Both pointwise proofs allow equality on the cone boundary and put every supported neighbor in one of two open \(60^\circ\) wings, each too narrow for two minimum rays. Neither proof imports the old blocked-pivot count, retained-order-five saturation, or an order-21 population. So \(C+E\le3\) in both the \(E=0\) and \(E=1\) cases. By (2)–(3), \(\mu(m)\le22\).

## 3. Multiple pins: local certificates applied to original sites

Assume \(i\ge2\). If \(t=6\), (1) is saturated, forcing two original home selections, \(i=2,u=L_0=0\), \(j=2+s\), and \(J-M=2\). Indeed, the upper and lower bounds on \(N-22\) are both one and equality in the per-vacancy bound is necessary at each vacancy. Per positive vacancy, either there is one ordinary double and both crossed legs are marked, or two doubles and at least one crossed leg is marked; in the latter case exactly one crossed leg is marked. Thus an actual cross-component unit leg \(KT=1\) exists from a facing home endpoint to an endpoint of an actual facing exterior diameter \(TQ=D\). The three home switches are genuine original three-edge end chords. With all marks present, the four turns alternate a uniquely determined pair \(\alpha,v\); independent common-span selections are \(\{1,3\}\) or \(\{2,4\}\), exchanged by original path reversal. These are precisely the local shape and eight home anchors plus actual exterior pair of [2862, §§1–3][2862]. The local chart already treats all four facing \(K\) choices, upper and lower \(T\), and both signs in its unit parametrization. The exchanged-head margin uses the actual exterior diameter between the original home block and its half-period reverse. It uses no occupied-cut improvement and no chosen ordinary-double coordinates.

If \(t=7\) or \(8\), (1) and \(j_H\le3\) force at least two home selections and \(u+L_0\le1\). Any single home defect requires exactly three selections. If a sole defect is outside home, the home word is still bare with all original home switches marked. To identify the local data, write \(\alpha=2\arcsin(x/(2D))\). For consecutive actual atomic turns \(A,B\) incident to a marked switch, their two actual mate spans \(a_1,b_1\) satisfy
\[
 D^2-1=2a_1 b_1\cos((A+B)/2).
\]
The switch uses the bordering original spokes, not the suppressed-fan substitute [1964]. The equation is symmetric and strictly increasing in the partner angle on the actual \(0<A,B<\pi/3\) domain, as is seen by rewriting it as a sine of \(B+A/2<\pi/2\). Thus a marked block anchored at an unsplit selection alternates \(\alpha,v\) with \(v>\alpha\), by actual three-edge Ptolemy as above. A split fan has two strictly positive atoms; its bordering marks, where present, use the actual omitted leaf spoke.

For \(t=7\), the four exact local cases of [2867, §§2–3][2867] apply. Without a home omission, whole alternating blocks supply an actual selected pair at \(1,3\), \(1,5\), or \(2,4\) up to reversal. If one home switch is absent, the three selections are \(1,3,5\); each even pivot still has a marked contact to a selected odd neighbor and therefore has turn \(v\). If a home fan is split, selections again lie at \(1,3,5\) and all switches are present. A split at an odd pivot is impossible because a neighboring even pivot connects to another unchanged odd selection, making the split atom \(\alpha\) already. An even split is at 2 up to reversal, with both original atoms \(v\), and produces the fourth chart including the actual omitted leaf.

For \(t=8\), the exact roster of [2873, §2][2873] uses only the same independent selection bound and these three original mark/omission possibilities. Its 58 role rows consist of 12 impossible selected splits, 12 impossible opposite-parity anchored marked blocks, 22 localized seven-vertex windows with an actual pair of selected pivots, and 12 further rows all of whose atomic angles are fixed. In the 22 windows, any free boundary atom is outside the measured window and the exterior margin cannot shrink. Reversal pairs the remaining 12 to six full charts with actual extra leaf roles at pivots 2, 4, 4, 5, or missing original switches at boundaries 3, 4, respectively. The full output of the pinned roster lists the words, including the \(VA\) versus \(AV\) ordering at the two different split positions. These are the three local windows and six full tests of [2873, §3][2873].

In all three retained orders, the arithmetic input is solely the actual original measured coordinates in the stated roles, upper metric bounds from the original diameter forest, lower subunit bounds from the unique short original rank and original true-sibling/support classification [2787, 2797][2797], and **at most ten distinct original labels**. The actual companion chord differs strictly from the selected span by \(x^2<D\sigma\) and Ptolemy, justifying the two-span weight even when their interval images overlap. The closed test domain \(16/15\le D\le7/6\), \(3/40\le x\le9/20\) contains the original strict domain since \(x>w>m>1/13\) and \(x^2<7/36\). There is no subset population threshold, optional-site count, assumed richness of a local label, order-21 multiplicity, or inferred presence of a virtual seam in any boards used here. All charts close, which excludes the multiple-pin alternative.

## Reproduction

The included `checks.py` checks the rational margins and the original independent-pivot/defect and hidden-usage count; `replay.txt` is its exact output. It does not replace the pointwise proofs. The unchanged local numerical sources and expected output are the authenticated immutable inputs in `antecedents.tsv`; run their published standalone commands in the indicated source directories:

* 2862: `node verify.js` (67,083 nodes, zero open).
* 2867: concatenate `node verify.js CASE` in order `bare13 bare15 bare24 omitted2` (10,430 nodes total, zero open).
* 2873: `python3 -IB roster.py`; separately concatenate `node verify.js CASE` in order `win13 win15 win24 0 1 2 3 4 5` (11,047 nodes total, zero open).
* If desired, independently replay the original pointwise true-leaf margin checks `python3 -IB verify.py` in 2836 and `python3 -IB guards.py` in 2852, without using their numerical path tests.

Run `sha256sum -c 2984.sha256` and `python3 -IB checks.py | diff -u replay.txt -`. Compare each unchanged local run against its pinned expected stdout. No unpublished or approval-held input is an antecedent.

[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2812]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[2819]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[2836]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
[2852]: https://github.com/blakestone-x/math/blob/596e78d1ea254567f0c336e797626caebe75b96d/Erdos-132-convex-lattice/p5-one-pin-no-cut-small-span-2852/theorem.md
[2862]: https://github.com/blakestone-x/math/blob/a7751b3ba5e1a8893a2f2dd7fb73716f4266d99c/Erdos-132-convex-lattice/p6-two-pins-small-span-2862/theorem.md
[2867]: https://github.com/blakestone-x/math/blob/8c44f95b99ba88066ec2c78cb867b82605df0237/Erdos-132-convex-lattice/p7-multiple-pins-small-span-2867/theorem.md
[2873]: https://github.com/blakestone-x/math/blob/0f209a1a6213fa26582c523ca21f73e8eafcec16/Erdos-132-convex-lattice/p8-multiple-pins-small-span-2873/theorem.md
