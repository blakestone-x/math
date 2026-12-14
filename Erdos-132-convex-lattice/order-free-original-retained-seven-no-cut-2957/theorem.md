# All-order original retained seven without a cut, with at most ten distances (2957)

Let \(S\) be \(n\ge21\) distinct planar sites. Its original diameter graph, apart from isolates, is assumed to be one tree. The extreme-mate reduction retains a seven-vertex path \(P_0,\ldots,P_6\); strictly intermediate original true leaves are suppressed only in this description. Suppose no original unit pair joins two diameter-isolates after the two largest realized distances are normalized to \(D>1\) and one. A pin is an original diameter-isolate without an original unit partner. Write \(u\) for the original omitted leaf count, \(i\) for the original pin count, and call a realized distance rare if it occurs on at most \(n\) original unordered pairs.

**Theorem.** If at most ten distinct positive distances are realized, then two distinct realized distances are rare. There is no extra restriction on \(u,i\), the minimum, or the selected seam spans.

**Original order-21 and order-22 corollaries.** At \(n=21\) and at \(n=22\), the same conclusion holds without a palette hypothesis in this retained-seven, one-tree, no-cut stratum. This is not an unrestricted theorem at either order and does not assert the result at all palettes for \(n\ge23\).

## 1. Public original reductions

Assume a failure. The original tree gives a rare diameter, and every nondiameter label has at least \(n+1\) original pairs. By [2689][seam21] at \(n=21\) and [2949][seam22] at \(n\ge22\), an actual selected internal seam is present and \(m<w\), where \(m\) is the minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A selected seam is an actual isolate unit from both original extreme mates of a pivot; its displacement \(q\) is its length to that pivot. Use the original exact-ten transfer [2946 §5][transfer]: there are exactly ten actual lengths, each actual displacement exceeds \(1/13\) in **both** minimum bands, and if \(m\ge w/\sqrt2\) all those displacements equal \(m\). In this latter band [2946] gives \(u+i\le2\) specifically for a no-cut retained seven. No count from a point-deleted subset is invoked. The original scale [2854 §1][scale] gives \(D<1.194\) and \(w<.219\); the actual selector lower bound gives \(D>1.0673>16/15\).

By [2265 §§1–2][word], the original no-cut incidence is
\[
 n+1\le\mu(1)=e+(n-7-u-i)+J,\qquad
 e\le6,\qquad J\le b+2\le7. \tag{1}
\]
Here \(e\) counts the four actual original switch marks plus two actual closing marks, \(b\) counts actual selected internal seams, and \(J\) counts all actual original doubles. There are only two ordinary double roles, on \(P_0,P_5\) or \(P_1,P_6\). The omitted mates remain actual actives with their actual pairs, but impose strict inequalities on the supported disk intersection and thus do not create extra unit support slots. Consequently \(e+J\ge8+u+i\) and \(u+i\le5\). In the common band \(b\le4\) by [2835][four], since four consecutive common selections above \(1/13\) force at most fourteen sites.

## 2. Short minimum: transfer only the verified local charts

If \(m\le w/\sqrt2\), then \(m<D-1\) by \(w<2(D-1)/\sqrt3\). Apply [2900][small] when \(i\le3\); the additional \(D+3m<\sqrt3\) guard there for \(i=3\) is automatic in this band. If \(i\ge4\), (1) leaves only \(u=0\) or \((u,i)=(1,4)\). The actual eight low ranks up to unit have ratios at most two by [1319][ratio], so \(m\ge2^{-8}\). Together with [2946] the actual bounds for \(D,w\) and every \(q>1/13\) are exactly the short-chart scale inputs.

* For \(u=0\), (1) gives \(e+J\ge12\). The nine short bare rows of [2798 §§1–2][small-bare] and its [literal short checker][small-bare-code] depend on this exact original mask score, not on the total original population. In effect they reconstruct seven actual retained sites and just their measured actual double junctions, use the true candidate mark incidences and each actual \(q\) independently, then exceed the eight-low palette. All geometric inequalities, labels and root windows required by that code were derived above for the original \(n\). Neither the normal optional-site atlas nor the order-21 theorem statement is being applied at larger order.
* For \((u,i)=(1,4)\), (1) gives \(e+J\ge13\), forcing all six real marks and all seven real doubles. The three original single-split short rows of [2895 §2][small-decorated] and the [literal short checker][small-decorated-code] use only these measured positions, including the one actual hidden leaf, each actual individual seam displacement, and the same fixed eight-low palette bound. The original \(\mu(1)\) threshold has already supplied the identical geometry. None of those checks uses an auxiliary or optional-site count.

Thus the entire short band is covered, including equality.

## 3. Common minimum when there is an omitted leaf, or no pin

For \(m>w/\sqrt2\), the only positive-omission possibilities are \((u,i)=(1,0),(2,0),(1,1)\). For zero pins every isolate is supported. One retained true leaf per original pivot is the maximum: the two retained endpoints have distinct original pivots. Thus the largest true-leaf fan has at most \(u+1\) leaves. For \(u=1\), apply the first geometric conclusion of [2942][pinfree]; for \(u=2\), (1) gives \(e+J\ge10\), hence \(b\ge2\). An actual selected pivot is therefore noncentral, and the second geometric conclusion of [2942] applies. For \((1,1)\), the actual whole-order result [2950][oneone] applies. For a bare path with \(i=0\), there are no sibling leaves, the scale gives \(D<5/4\), and \(m<w\). The all-order full-support short-seam case 1 of [2106][full] makes \(m\) rare. Its third realized rank exists by the strict actual retained mate spans below one.

The remaining original branch is a bare path with either one or two pins, since \(u+i\le2\).

## 4. Transfer the local 2950 engines only with their actual measured roles

For a bare path each switch seat is the original chord \(P_kP_{k+3}\), \(k=0,\ldots,3\). The closing marks are \(P_0P_6\) and \(P_1P_5\). The numerical stage of [2950 §§2–5][oneone] measures only \(P_0,\ldots,P_6\), named actual selected sites and named actual ordinary double sites. Its four-selector engine imposes no real marks; its both-closing three-selector engine requires one named ordinary but no switches. These two require no changed input.

Its one-closing three-selector engine and its generic non-15 two-selector engine used an original auxiliary index \(h\) to define a **union** of consequences: an equality is required only for switch \(k\notin\{h-1,h\}\), and no coordinate of any omitted leaf enters the checker. If a bare path has at least three actual switch marks, choose an integer \(h\in\{0,\ldots,4\}\) with any unmarked switch in \(\{h-1,h\}\). If no switch is unmarked, any \(h\) works. Thus all required switch constraints hold on this original bare set; the index is a logical label in the enclosing union, not a fabricated omitted site. The original marked closing roles, selected sites and actual ordinary roles are still explicitly required exactly as in the corresponding stage.

For the two-selector mask 15, the original bare path with at least three true switches contains either both switches \(k=0,1\) or both \(k=2,3\). Unit-mark monotonicity forces the common half-turn also at position 3, because either pair of adjacent switch equalities makes its two exterior turns equal. Thus the [2950] reduced middle-common outer-mask checker applies, again with an \(h\) that covers any unmarked switch. The entirely different analytic central-omission case of [2950 §4][oneone] is **not** used on a bare path.

For \(i=2\), (1) gives \(e+J\ge10\). With \(b=4\) use the four-selector engine. If \(b=3,J=4\) then \(e=6\), so both true closings and an ordinary. If \(b=3,J=5\) then \(e\ge5\), so either two actual closings, or one actual closing and all four switches; both ordinary doubles occur. For \(b=2\) one has \(J=4,e=6\), all four true switches, two actual closings and both ordinary doubles. Smaller \(b\) is impossible. The preceding exact local stages therefore exclude all bare-two-pin normal cases.

## 5. Original bare one-pin normal budget and saturation

Now \(u=0,i=1\). The supported set has \(B=n-8\) sites. No active pair is minimum by [2787 A][siblings], because a bare seven-vertex path has no true sibling leaves. By the original matching theorem [2854][scale] all active–isolate minimum pairs form a matching; this includes any active-to-pin pair. The original support normal arguments [2249 §2][normals] give at most \(B\) supported–supported minima and at most three pin-to-supported minima (there is one pin), because
\[
                 D+2m<1.194+2(.219)<\sqrt3.
\]
Thus if \(M\) counts the original mixed minima, \(n+1\le B+3+M\) gives \(M\ge6\). At least four of the five actual internal pivots must therefore have a mixed minimum partner.

If the half-turn \(a_j\) of an internal pivot exceeds the common selected value \(a\), no isolate at distance \(m\) from it can be within unit of both of its extreme mates. Indeed, the smaller of its two directional projections on their unit rays is at most \(\cos a_j\): the mean projection is at most half the norm of the sum of those rays. The selected equation is \(D^2+m^2-2Dm\cos a=1\). If \(a_j=a\) and a minimum isolate exists, both constraints force equality in the same bound, so the isolate is the unique inward unit intersection and the pivot is actually selected. Thus an unselected pivot with \(a_j\ge a\) cannot have a mixed minimum.

By (1), \(e+J\ge9\). Deal with \(b=4\) by the four-selector local engine of §4. Otherwise \(1\le b\le3\). First suppose \(e=6\). All four genuine switches and both closing legs are unit. If \(x,y\) are adjacent retained half-turns, their normalized marked equation is
\[
          8\sin x\sin y\cos(x+y)=1-D^{-2}.
\]
The left side strictly increases in either variable on \((0,\pi/6)^2\) (for the derivative in \(y\), use \(\cos(x+2y)>0\)). The symmetric equation is a complementary involution, so the actual list is \((c,a,c,a,c)\) for the moment with no ordering. Put \(s=1/D\) and \(T=3c+2a\). In normalized coordinates
\[
 U=e^{-\mathrm iT}(P_5-P_1)=4\mathrm i\sin a\cos(a+c),
 \qquad e^{-\mathrm iT}(P_6-P_0)=U-2\mathrm i\sin T .
\]
These are the signed-spoke sums; both actual closing squares are \(s^2\). Their equality and positivity give \(U=\mathrm i\sin T\) and \(\sin T=s\), with \(0<T<\pi/2\). The true switch equation then gives \(\sin c=(1-s^2)/(2s)\). Since \(D<1.194\), one has \(\sin c<.179<\sin(.18)\), whereas \(\sin T=s>500/597>\sin(.9)\). Thus \(c<.18,\ T>.9\), and \(a\le c\) is impossible. So the only permissible selected angle is the larger angle \(a\), at positions 2 and 4: otherwise at most three actual interior pivots could have a mixed minimum, by the preceding cone argument. All-equal turns are already excluded by the same strict angular inequality.

If exactly one of 2 and 4 is selected, reverse to position 2. Then \(J=3\) is necessary from \(e+J\ge9\), so both real ordinary doubles are present. If both even pivots are selected there is no need to name an ordinary double. In these two fixed cases [the saturated checker](verify-saturated.js) uses only the scalar \(s\), the formulas for \(\sin c\) and \(\sin T\) just proved, and
\[
       e^{2\mathrm ia}=(\sqrt{1-s^2}+\mathrm i s)\,
                       (\cos c-\mathrm i\sin c)^3 .
\]
The physical positive half-angle is recovered by a square root. Both true closing and four true switch equalities are tested outward. It measures exactly the seven actual retained positions and one or both actual selected positions; for one selector it also retains both original ordinary roles and either inward sign. The exact runs have 35 and 47 visited boxes respectively, no unresolved.

## 6. Original bare one-pin nonsaturated branches

Assume \(e\le5\) and \(b\le3\). If \(b=1\), then \(e+J\le5+3<9\). If \(b=2\), equality in \(e+J\le5+4\) is necessary, so \(e=5\) and both ordinary doubles occur. If both actual closing legs are marked, there are exactly three true switches and the two-selector 2950 stages of §4 apply. Otherwise exactly one actual closing and all four true switches are marked; this is the alternating checker below.

If \(b=3\), there is at least one actual ordinary double, since \(e+J\ge9\), \(e\le5\), and \(J\le b+2\). For two marked closing legs apply the three-selector both-closing local stage of §4. For one marked closing leg, the same count gives \(e\ge4\), hence at least three true switches, so the three-selector one-closing local stage applies. If no closing leg is marked, then \(e\le4\), and saturation of \(e+J\ge9\) gives all four switches and both ordinary doubles. This is the other alternating-checker scope.

In both alternating-checker cases the four true switches again give only two physical half-turns, odd and even. With at most three actual selections and at least four mixed-match internal pivots, the selected angle must strictly exceed the other one: otherwise only the at most three selected pivots could match by the cone criterion. For two selections their reversal representatives are 24, 13, and 15, with the first mask even and the others odd. They have at least one actual closing marked. For three selectors both ordinary are present and no closing equality is required; their mask is 135. Let \(v,z\) be the two actual half-turns at odd and even indices. The directed [alternating checker](verify-alternating.js) uses the independent variables \(\sin v,\sin z\), with actual normalized unit square
\[
            d=1-8\sin v\sin z\cos(v+z)
\]
from one of the genuine switches. It computes the two actual closing norms (both at most the unit, and at least one equal whenever required), the actual selected sites and both ordinary doubles, trying both circle-intersection signs. The fixed roster gives 4,419, 2,715, 2,673 and 2,423 visited boxes respectively, no unresolved. Thus no original bare one-pin failure remains.

## 7. Exact measurement convention and original order budgets

The two new checkers use fixed-point directed \(2^{-23}\) intervals, integer endpoint correction and exact integer or BigInt multiplication; shared child endpoints are retained. The normalized inward reconstruction at a selector uses
\[
 \frac{q}{D}=\cos a-\sqrt{d-\sin^2 a},\qquad
 P_j+\frac{q/D}{2\cos a}(P_{j-1}+P_{j+1}-2P_j).
\]
For an ordinary support pair with normalized chord vector \(V\), the two squared-radius solutions are its midpoint plus or minus \(\sqrt{d/|V|^2-1/4}\,\mathrm iV\). If interval separation is inconclusive the chart subdivides. A box can be rejected only on an actual comparison, or when strictly separated outward squared brackets require at least eleven actual labels. Every measured site is among the original sites. At true numerical limits an unresolved case is not a certificate. The exact new transcripts have 12,312 boxes total and zero unresolved. No optional population atlas is used in these new proofs.

For \(n=21\) or \(22\), a failure in the stated original retained-seven class has at least six actual diameter edges, all other ranks rich, and
\[
           6+10(n+1)>\binom n2 .
\]
Thus no such failure has eleven or more labels. This local pair budget does not require an already selected seam before using [2949]. The general theorem then applies separately at each order. The total set is never replaced by a point-deleted subset.

Run:
    
    sha256sum -c 2957.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    node verify-saturated.js | diff -u saturated.replay.txt -
    node verify-alternating.js | diff -u alternating.replay.txt -

[seam21]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[seam22]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[small]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[small-bare]: https://github.com/blakestone-x/math/blob/ed6a9ef743f8b63880020cff09493b916fe32c83/Erdos-132-convex-lattice/n21-bare-p7-no-cut-2798/theorem.md
[small-bare-code]: https://github.com/blakestone-x/math/blob/ed6a9ef743f8b63880020cff09493b916fe32c83/Erdos-132-convex-lattice/n21-bare-p7-no-cut-2798/verify-small.js
[small-decorated]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p7-one-omission-four-pins-2895/theorem.md
[small-decorated-code]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/n21-retained-p7-one-omission-four-pins-2895/verify-small.js
[pinfree]: https://github.com/blakestone-x/math/blob/94fe116c3443f69b1b68fb5a6205fb50db292554/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[oneone]: https://github.com/blakestone-x/math/blob/03612b71862bc51c8725ac51879adcc55bc3c1df/Erdos-132-convex-lattice/n21-n22-original-p7-one-omission-one-pin-2950/theorem.md
[full]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[normals]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
