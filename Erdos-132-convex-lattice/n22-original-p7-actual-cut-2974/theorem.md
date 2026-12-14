# The original connected retained seven-path with an actual cut at order 22 (2974)

**Theorem.** Let \(S\) be 22 distinct planar sites, with its two largest distinct distances normalized to \(D>1\) and one. Suppose the original diameter graph, apart from isolates, is one tree, and suppressing only its strictly intermediate true leaf mates in each fan leaves a path on seven vertices. Suppose there is a real unit pair of diameter-isolates. Then two distinct realized distances each occur on at most 22 original unordered pairs.

The unit pair is a cut in the original set. A pin is an original diameter-isolate with no unit partner. Neither a palette premise nor a bound on the original number of pins, cuts or omitted leaves is assumed. This is the original retained-seven actual-cut sector, including the bare path. It makes no assertion about a different retained order or unrestricted order 22.

## 1. Original ledger and the angular ceiling

Suppose fewer than two distances are rare. The diameter graph is a forest by [2199]; \(D\) is rare, all other lengths have at least 23 pairs, and the original third length \(d\) satisfies \(d^2>1-p\), where \(p=D^2-1\). With six retained diameters, eleven or more lengths require \(6+10\cdot23>231\), so there are at most ten. Put
\[
 \sigma=D-1,\quad w=\sqrt{D^2-1/4}-\sqrt3/2,\quad
 p=w^2+\sqrt3w,\quad m=\min\{\lvert AB\rvert:A,B\in S,\ A\ne B\}.
\]

Let \(u\) count original suppressed true leaves, \(i\) original pins, \(g\ge1\) components of the true cut graph, and \(k\) missing original switch marks plus missing outer occupied arms. Write \(j\) for the number of original noncut isolates with two active unit supports. The one connected nonstar has one ordinary jump, occupied. The five retained fan turns are the groups of alternating steps, with each intermediate mate an actual leaf, so the straight-step defect in [1867] and [1960] is \(u\), and there are four original active switch candidates, none at the ordinary closing jump. Each switch uses original bordering flank spokes, not a retained substitute. The original unit identity of [1960] is
\[
              \mu(1)-22=j+1-g-i-k-u .                      \tag{1}
\]

For completeness, the retained positive turns \(x_1,\ldots,x_5\) lie in \((0,\pi/3)\) because the same-shore mate spans are less than one. On a retained three-edge subpath the endpoint square is \(D^2-H(x,y)\) for
\[
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2).
\]
It is not a diameter by the original tree, so \(H(x,y)\ge p\). On this domain \(H\) increases in either variable. More specifically \(H(x,y)\le H(\sqrt{xy},\sqrt{xy})\), using the decreasing cosine and the concavity of \(\log\sin t\) in \(\log t\). Thus \(xy\ge\tau^2\), where \(\tau=\arccos((D+1)/(2D))\) solves \(H(\tau,\tau)=p\). The product of the odd and even turn sums has four adjacent terms at least \(\tau^2\) and the two other terms have product at least \(\tau^4\), so the turn sum is at least \(2\sqrt6\,\tau\).

Choose any actual cut. In its half-period, exchanging the heads of the cut vector and each actual terminal diameter bounds their sum's norm by two, charging at least \(\gamma=\arccos((3-D^2)/(2D))\) at each end. The retained turns and these two charges fit in a half-turn. This is the local angular argument of [2254 §1], not its fixed-order conclusion. It gives
\[
                \Theta+2\gamma\le\pi,\quad
                2\sqrt6\,\tau+2\gamma\le\pi,\quad
                D<1.14,\quad w<.160.
\]
The rational comparisons in [scales.py](scales.py) verify the strict endpoints. In particular \(D(D-1)<1\), which is sufficient for the positive arc argument below.

Here \(j\) is exactly the number of original selected retained pivots. To justify the true supports, any isolate's unit disk contains the two actual extreme mates on their pivot's \(D\)-circle and contains their intervening open short arc strictly. An intermediate mate can therefore never be the unit support of an isolate. In the intersection of the seven retained unit disks there is strict interior (take the midpoint of two distinct isolates), and each of the retained disks has a positive outside-witness arc by the local proof in [2249 §1]. A two-support noncut isolate uses consecutive retained centers. An actual cut has the two ends of either ordinary gap on opposite sides; a noncut double's two disjoint unit pairs both cross the cut, so cannot use either ordinary support pair. All remaining pairs of consecutive same-shore centers are the two mates of one of the five retained pivots. Such a span \(z\) is strictly between zero and one by the cut lens of [1960]; the only admissible selecting site is the near circle intersection at displacement
\[
         q=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\in(\sigma,w).
\]
It lies strictly inside the angle between the two spokes, so a segment incident to it cannot properly cross both spokes and cannot be a cut. Distinct seams give distinct selecting sites by the original two-support bound. Thus
\[
      5\ge j\ge g+i+k+u,\qquad i+u\le4,\qquad j\ge1.        \tag{2}
\]
Consequently \(m<w\) and [2946] gives exactly ten ranks and every original selector shift \(q>1/13\).

The selected displacement also gives \(D>1.0673\), since it exceeds \(1/13\) and is below \(w\).

## 2. Minimum band and the new fourteen-vertex boundary guard

Only true sibling leaves can be active pairs of length at most \(w\) by [2106 §1]. Their minimum gaps are consecutive in the short fan arc and there are at most \(u\) such gaps because a retained seven-path pivot has at most one retained leaf mate. For an active and any neighboring isolate of length at most \(w\), expansion through a diameter mate bounds the angle to that mate by a strict \(30^\circ\). In particular at most one isolate can be at minimum from the active. If \(u=0,i=0\) there are at most 15 minimum supported-boundary edges and seven mixed minimum pairs, already at most 22, and no active minimum. Hence bare rows have \(i\ge1\) by [2106] (or this count). With (2), either \(j\ge2\) in a bare row or \(j\ge u+1\ge2\) in a decorated row.

The bare exceptional roster \(i=4\) has \(j=5,\ g=1,\ k=0\), so all five seams are selected and all four original switches are marked. The separate measured-only alternating-angle chart of [2735 §§2–4] rules it out. Its parameters are a full real turn and its marked complement; it does not require any sameness of the five shifts, and invokes no optional-site population or minimum lower bound. All five measured shifts are actual and exceed \(1/13\) by [2946]. Every true mate chord also exceeds \(w>1/13\) by [2106 §1], because this bare path has no sibling leaves; thus the special raw-angle lower bracket needs no assumption on \(m\). This same special chart can still absorb the entire fully marked/all-selected bare roster even if fewer than four pins are present.

For every other row \(i\le3\) by (2). Suppose \(m<\sigma\). There are no mixed minima by the triangle inequality through a diameter mate. Put \(B=15-u-i\) for the original supported isolates. Any support (even only an isolate via a cut) strictly exposes its supported site among the isolates. By the local [2249 §2] normal argument, supported–supported minima are polygon sides, a pin has at most three supported minimum neighbors, and pins attaining three are independent in the graph of minimum pairs among the pins. Here \(D+3m<1.62<\sqrt3\). It follows that pin-incident minimum pairs total at most \(G_i=(0,3,6,10)_i\): for two pins their mutual edge costs one and removes at least one third contact; for three pins with \(e\) mutual edges, at least \(\max(0,e-1)\) vertices lose a third contact. Thus
\[
    \mu(m)\le u+B+G_i=15-i+G_i\le22 .
\]
This is a contradiction. Thus \(m\ge\sigma>w/\sqrt2\), and [2946] makes every selected displacement the actual \(q=m>\sigma\). In particular all selected turns coincide. Equality at \(m=\sigma\) is excluded by the strict displacement, not rounded away. The order-neutral short count also checks this equality of shifts in the original set: with \(w<2m/\sqrt3\), the isolate short graph is planar, with at most \(2(15-u)-3+i\) edges according to the number of exposed supported vertices. Each active has at most two short isolate contacts by the open cone and \((w-m)^2+4w^2\sin^2(15^\circ)<m^2\); short sibling pairs are consecutive since skipping a leaf yields chord at least \(2m\sqrt{1-m^2/(4D^2)}>w\). Summing at most \(u\) siblings and the mixed contacts gives \(41+u+i\le45<46\), insufficient for two short rich ranks.

We need an original boundary statement for \(B\le14\) in this common-minimum regime. Suppose the supported convex boundary contains only minimum sides. Both actual cut ends are on it. At each supported vertex its unit support disk contains the two neighbors at distance \(m\), so the exterior turn is at least \(\alpha=2\arcsin(m/2)\). On the shorter boundary route between the cut ends there are \(s\le7\) links. Two oriented edges \(r\) positions apart on it have smaller angle at least \(r\alpha\), since both arcs of their full direction cycle contain at least \(r\) turns. Therefore the squared norm of the route's sum vector is at most
\[
 m^2\{s+2\textstyle\sum_{r=1}^{s-1}(s-r)\cos(r\alpha)\}
                   =4\sin^2(s\alpha/2).
\]
This is the finite consecutive-rotation geometric sum. If \(m<2\sin(\pi/42)\), it would be strictly below one; hence \(q=m\ge2\sin(\pi/42)>.149\).

This latter possibility contradicts the original turn budget even with only two selections. For any selected turn \(x\), let
\[
             f=\frac{p-q^2}{2q}=\sqrt{1-z^2/4},\qquad
             \sin(x/2)=\frac{\sqrt{1-f^2}}{D}.
\]
Here \(f>0\); it increases in \(D\) at fixed \(q\) and decreases in \(q\) at fixed \(D\). Thus at \(q>.149\), an upper bound on \(D\) gives a lower bound on \(x\) by evaluating the displayed sine at that upper bound and \(q=.149\). Also \(D>1.131\) from \(p=q^2+2fq>q^2+\sqrt3q\). Each of the other three turn angles is greater than \(.130\), since its actual mate chord is at least \(m>.149\) and its angle at least \(m/D\). The following exact lower bounds suffice, with the endpoints deliberately overlapping:
 
| Diameter band | Each of two selected turns | Each chosen cut charge |
|---|---:|---:|
| \(D\le1.139\) | \(>.687\) | \(>.705\) |
| \(D\ge1.139\) and \(D<1.14\) | \(>.652\) | \(>.726\) |

The selected column uses the decreasing-\(D\) sine bound, the cut column the increasing function \(\gamma(D)\). The [rational verifier](scales.py) checks the sine/cosine polynomials and \(\pi\) bounds. In either band twice the selected lower bound plus \(3(.130)\) plus twice the cut lower bound is \(>22/7\), contradicting \(\Theta+2\gamma\le\pi\). Thus at least one supported boundary side is missing as a minimum also when \(B=14\). No artificial support or geometric deletion is used.

## 3. Original chart membership at order 22

**Bare.** Use the original bare roster of [2735 §§3–4]: \(2\le j\le5\), up to \(j-2\) missing switches, up to reversal, and the fully marked all-five-selector special above. When exactly \(j-2\) switches miss, (2) and the no-zero-pins result force \(i=1\), with \(B=14\). The new boundary guard gives at most 13 supported minimum sides. The one pin has at most three supported contacts (and its possible mixed minimum, if any, is counted in the active incidence bound). There are no sibling minima, so \(\mu(m)\le r+13+3\) with \(r\le7\) actual mixed contacts. Richness requires \(r=7\), including any possible active–pin contact. This restores exactly the seven-active minimum-coverage filter of the 70-chart certificate.

**Decorated.** Use the original decorated groups and marks of [2743 §§2–4]. With \(u\ge1\), choose every composition of \(5+u\) into the five positive raw turn groups, the actual \(j\) selector positions, and the actual \(\ell\) marked original switches. The original formula gives
\[
             i\le I_{\max}=j+\ell-5-u .
\]
If \(I_{\max}=0\), then \(B=15-u\le14\) and at most \(B-1\) supported minimum pairs occur. With at most \(7+u\) mixed minima and no pins this requires at least two true consecutive sibling gaps equal to \(q\). In particular there is no \(u=1,I_{\max}=0\) roster. In the remaining zero-pin rows choose every actual eligible pair of sibling gaps, with two true leaf endpoints apiece; they need not be in different fans. All this is exactly the original 485-row roster, including reversal and the original half-sine complement bounds. In a split fan, the active original switch uses the last raw full-angle turn of its first group and the first raw full-angle turn of the next, not the retained sum.

Both published predecessor proofs give the local coordinate and directed-interval derivations used here. We transfer the original chart roles, not the smaller-order conclusions. The first selected pivot and its measured near site determine an original radial pair. For each unmeasured isolate \(W\), \(UW>YW\) by the local identity [2695 §1] (its two contacts to the mates of \(U\) are at most one), while \(UW-YW\le q\). Since a selected measured isolate is noncut, \(YW<1\); all actual remaining choices are therefore captured by signed two-circle intersections once eight distinct measured low ranks pin the original palette. The code counts original extra vertices with \(N=22-\#\text{measured}\), keeps actual compatible cliques and a potential true cut, and bounds each non-diameter rank with measured pair counts and the same conservative proper-color-class bounds. Its floor is 23 original pairs. The ratio contractions depend on [1319] only through the original rich-rank inequality. If eight low ranks are not yet pinned, optional-position tests are not assumed. Exact depth/size caps can only report open, never exclude a box.

## 4. Replay and scope

The functional source delta from public [2735 §§3–4] and [2743 §§2–4] changes exactly the true original population and rich-rank floor; the first-line scope headers now say order 22. See [source-delta.diff](source-delta.diff) and [antecedents.tsv](antecedents.tsv). With the new boundary guard, no old chart membership condition is weakened or imposed without proof. Fresh exact runs close all 70 bare and 485 decorated charts, 113,476 and 74,269 visited boxes respectively, with zero open.

~~~sh
set -o pipefail
python3 -B scales.py | diff -u scales.txt -
node verify-bare.js | diff -u replay-bare.txt -
node verify-decorated.js | diff -u replay-decorated.txt -
~~~

The theorem concerns exactly the original retained-seven, actual-cut order-22 sector. No smaller-order quota, no theorem without a cut, and no pending or approval-held result is an antecedent.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2106]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2106 §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249 §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2249 §2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2254 §1]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/n19-seven-vertex-diameter-path-with-cuts-2254/theorem.md
[2695 §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2735 §§2–4]: https://github.com/blakestone-x/math/blob/054925aaf510c773b38a375fa606c0d5c349e5a9/Erdos-132-convex-lattice/bare-p7-actual-cut-2735/theorem.md
[2735 §§3–4]: https://github.com/blakestone-x/math/blob/054925aaf510c773b38a375fa606c0d5c349e5a9/Erdos-132-convex-lattice/bare-p7-actual-cut-2735/theorem.md
[2743 §§2–4]: https://github.com/blakestone-x/math/blob/0bd105a26ccf9546cd7b42e04d772715486353fc/Erdos-132-convex-lattice/decorated-p7-cut-2743/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
