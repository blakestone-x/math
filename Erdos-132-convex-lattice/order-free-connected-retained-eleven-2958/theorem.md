# Order-free closure of the connected retained-eleven-and-longer diameter tree (2958)

Let \(S\) be \(n\ge21\) distinct planar sites with at most ten distinct positive distances. A realized distance is rare when at most \(n\) original unordered pairs realize it. Normalize the top two distances to \(D>1\) and one. Suppose the original diameter graph, apart from isolates, is one tree, and its extreme-mate reduction retains a path of at least eleven vertices. Only strictly intermediate original true leaf mates are suppressed in describing the retained path; there is no deletion of original sites from any incidence or inequality below. A cut is an actual unit pair between diameter-isolates.

**Theorem.** There are two different rare distances, with or without actual cuts. There is no restriction on the original minimum, omitted leaves or pins.

**Order-21 and order-22 corollaries.** At either order the at-most-ten premise is unnecessary in this original connected retained-order-at-least-eleven class. Nothing here covers unrestricted order 21 or 22, multiple original diameter components, smaller retained paths or more than ten labels at arbitrary order.

## 1. Original scale and an occupied wrap

Assume a failure. The original diameter tree supplies a rare diameter, so every original nondiameter label has multiplicity at least \(n+1\). Apply [2689][seam21] at \(n=21\), and [2949][seam22] at \(n\ge22\). There is an actual selected internal seam and \(m<w\), where \(m\) is the original minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A selected seam is an original isolate unit from two original extreme mates of an actual pivot. By the exact-ten transfer [2946 §5][transfer], precisely ten lengths occur and each actual displacement \(q\) from a selected site to its actual pivot satisfies \(q>1/13\), even in the short-minimum band. Thus \(D>1.0673\). The geometric part of [2946] gives retained order at most eleven, so that we need only eleven original retained vertices \(P_0,\ldots,P_{10}\).

Write
\[
 \tau=\arccos\frac{D+1}{2D},\qquad \psi=\arccos\frac1D.
\]
The nine true positive full turns between ordered retained diameters obey the consecutive product bound in [2946 §2][transfer]: each adjacent pair has product at least \(\tau^2\). Its odd/even weights give total retained turns at least \(\sqrt{80}\tau\). The wrap costs at least \(2\psi\). These assertions concern the actual retained extreme spokes and include all of the original raw angles making up one full turn.

If there is an actual cut, we can charge a stronger wrap, without requiring that it be the only cut. The strict two-row order relative to an original cut in [1960 §1][cut] places every original cut in the paired gaps of the unique connected jump. Fix just one actual cut and orient it with its initial endpoint in the first of these gaps and its terminal endpoint in the facing gap. The cyclic order of the two rows inserts this oriented unit vector into the forward half-period immediately after the last retained oriented diameter and before the negative of the first retained oriented diameter. In detail, the two chains separated by the line of the chosen cut carry the two monotone coordinate lists of retained ends; appending the chosen cut as a vector from the next initial boundary gap to the next terminal gap preserves the lifted order of both lists. The next diameter is the first with its ends interchanged. Convexity and the proper crossings (the cut and both retained end diameters are disjoint as site pairs) make the two indicated turns positive. Other actual cuts can be ignored: they may lie in the same wrap, but neither increases the total angle used here beyond the original half-period. This is the one-cut comparison in the strict order proof of [2249 §1][normals], not a use of its nineteen-point claim.

For either wrap gap between a directed actual diameter of length \(D\) and the directed cut of length one, exchange the heads of these two vectors. Each new segment joins a diameter-active site to an isolate and is therefore at most one. Their sum is unchanged. If \(\omega\) is the respective positive angular gap,
\[
          D^2+1+2D\cos\omega\le4,\qquad
          \omega\ge\gamma=\arccos\frac{3-D^2}{2D}.
\]
Both gap charges thus use actual endpoints, with no additional unobserved pairing and no sum counted twice. Since \(D>1.0673\), the elementary exact guards give \(\tau>.2517\), \(\gamma>.50\). Here both inverse cosine quantities increase with \(D\), as their cosine arguments decrease. Hence the half-period would satisfy
\[
 \pi\ge\sqrt{80}\tau+2\gamma
       > 8.9442(.2517)+1>\frac{22}{7}>\pi.
\]
This rules out all occupied wraps in the stated scope.

## 2. Order-neutral angular and count stages without a cut

Assume now no cut. Use only the original angle estimates of [2760 §§1 and 3][base] and its immutable [angular check][base-angular]. The guard \(\sqrt{80}\tau+2\psi\le\pi\) gives \(D<1.0761\) and \(w<.087\). For any single actual selected turn \(x\), with its own actual \(q>1/13\), \(q<w<\sqrt{D^2-1}\) gives
\[
       \cos(x/2)=\frac{D^2-1+q^2}{2Dq}
                    \le\frac{D^2-1+(1/13)^2}{2D(1/13)} .
\]
The right side increases with \(D\); the left expression before replacing \(q\) decreases on the stated \(q\)-range. The AM–GM lower budget using a forced odd or even turn is precisely
\[
    x+9\left(\frac{[(4/5)\tau^2]^5}{x}\right)^{1/9}+2\psi
     \quad\hbox{or}\quad
    x+7\left(\frac{[(5/4)\tau^2]^4}{x}\right)^{1/7}+2\psi .
\]
The pinned angular comparisons exclude all odd turns as actual selections and exclude an even selection at \(D\le1.074\). This stage uses no population and no common \(q\): it fixes one actual selected turn at a time. Thus it is valid in both original minimum regimes. There are at most four actual internal selectors, all on \(2,4,6,8\).

Let \(u,i\) be the original omitted mate and pin counts. Without cuts, the number of original supported isolates is \(B=n-11-u-i\). By [2265 §§1–2][word], the eight original switches and two genuine closing legs permit \(e\le10\) true active unit pairs, and the four internal and two ordinary selected sites permit \(J\le6\) actual doubles. Every original unit pair belongs to the same original equation \(\mu(1)=e+B+J\). The strict richness condition is therefore
\[
                   e+J\ge12+u+i,\qquad u+i\le4. \tag{1}
\]
In particular at the original minimum \(m\le w/\sqrt2<D-1\), the order-free [2900][small] applies at retained order eleven with at most four pins, and the failure is impossible.

In the other band, [2946] now gives the same actual displacement \(q=m>1/13\) for every actual selection. To use the independent no-ornament step of [2760 §3][base], a raw turn in a multiply split fan has a real mate chord at least \(m\). Its turn is therefore more than \(2\arcsin(1/(26D))>.071\). Subtract .071 from each full turn with at least two actual raw turns. The reduced full turn still dominates either raw boundary turn used by a neighboring true switch. Hence the reduced full turns retain the same adjacent product constraints, by applying the three-edge inequality to the original raw pair. If any mate were omitted, at least .071 would have to be added back to the total. But at \(D>1.074\) the pinned rational test gives \(\sqrt{80}\tau+2\psi+.071>\pi\). Thus \(u=0\), with no \(\le21\) condition. When \(i=0\), the full-support case of [2106][full] gives \(\mu(m)\le n\) for the bare path with no true siblings and \(m<w<1\). A third rank exists by the strictly subunit true mate spans. We may assume \(1\le i\le4\).

## 3. Local finite exhaustion with a lower population bound only

The verified [2760 §§4–5][base] charts cover exactly the nonempty subsets of the four actual internal selectors, both ordinary roles and the eight true switches and two closing marks. The reflection sends pivot \(j\) to \(10-j\), swaps the two ordinary roles, reverses the eight switches and fixes each actual closing mark. For each such roster (1) gives the safe bound \(I=e+J-12\) on the original pin count. The old count included the separate cap \(10-J\). That cap is redundant on these charts, because \(J\le6\) and \(e\le10\), whence \(e+J-12\le4\le10-J\). Thus removing it changes no roster. The signed equality/complement parity, the half-sine enclosure, each actual unit-leg gate, one designated true selected pivot/isolate anchor and all original measured local positions are unchanged. The independent integer roster reproduces the 140 original charts and dimensions \(53,73,14\) in dimensions two, three and four.

For the original supported boundary and mixed minimum bounds, put \(G_i=(0,3,6,10,15)_i\) as in the pointwise support-normal argument of [2760 §2][base]; it is independent of \(n\). The supported sites are original and \(B=n-11-i\). There are no true sibling minima for a bare path, and an active vertex contributes at most one mixed minimum. If \(R\) is the number of mixed minima and \(t\) the number of missing minimum sides of the supported boundary cycle, the original count gives
\[
                  R\ge12+i-G_i,\qquad t\le G_i-i-1 .
\]
These use the full original threshold \(n+1\) against the full original \(B\), with exact cancellation of \(n\). Replacing \(i\) by \(I\) weakens both restrictions: \(12+i-G_i\) decreases and \(G_i-i-1\) increases. The support-normal degree and contact argument uses only the actual local scale and the one-to-four original pins, not the typical shape of an arbitrary hull.

In the [literal new checker](verify.js), let \(P\) be the set of all eleven measured original active sites plus every measured selected double. These are distinct actual sites. For each parameter box the fixed chart roster gives the same measured count \(|P|\) at every order. The number \(N_{\rm true}=n-|P|\) of remaining actual original sites obeys
\[
                     N_{\rm true}\ge N_0=21-|P|.
\]
Here \(N_0\) is only a lower requirement, **not** an assertion that \(n=21\) and not a size of a point subset inheriting original richness. Every remaining original isolate lies in the same signed two-circle atlas over the original ten labels, anchored at the actual first selected pivot and its own actual selected isolate. All actual ordered radial pairs and their signs survive. Any two distinct actual shapes in that atlas are compatible. Therefore each of the following is a necessary inequality:

* At least \(N_0\) compatible optional slots exist. Every actual clique survives degree peeling at \(N_0-1\); a greedy proper coloring of the compatibility graph bounds its possible size, and if used, a bounded recursive search only asks for a clique of size \(N_0\). Exhausted fuel retains uncertainty.
* A possible mixed minimum remains for at least \(12+I-G_I\) original actives. This follows from the original minimum count above, not from any count on \(N_0\) sites.
* The possible minimum component graph may merge but cannot split each actual supported-minimum component. At most \(\max(1,G_I-I-1)\) actual supported components are needed in the chart. At least \(N_{\rm true}-I\ge N_0-I\) of the optional sites are supported; the necessary independent-class capacity estimate therefore needs to reach only \(N_0-I\). The same graph also contains every named measured supported site, as in [2760]. No new component constraint is imposed merely by considering a lower population.

In contrast, the old per-label quota of 22 possible pairs depended on the fixed original population. It is removed **entirely** here. We neither keep a 22-pair surrogate nor substitute \(N_0\) into a conditional multiplicity count. All other geometric checks concern actual measured sites, true outward palette brackets or true local minimum contacts. The [exact old-to-new source diff](source.diff) records the deleted quota, the redundant pin cap, the explicit naming of the lower count and the fixed CLI. It changes no original circle, angle, rank, parity or edge-role mathematics.

The literal quota-free run closes all 140 charts in 229,866 boxes, maximum depth 24, zero unresolved. The author replay has the same ordered full-chart SHA-256 as the prior exact run, but now comes from the standalone weaker checker. Every width, depth or resource cap still marks unresolved, never exclusion. There is no claimed application of a theorem on 21 arbitrarily chosen original sites.

## 4. Original order-21 and order-22 pair budget

At least eleven vertices of the true diameter tree occur on a retained path, so there are at least ten distinct original diameter pairs. At \(n=21\) or \(22\), eleven distinct labels in a failure would give at least \(10+10(n+1)>\binom n2\) original pairs. Thus the at-most-ten premise is automatic in this stratum at each of these orders. No separate promise for all larger palettes is made.

Reproduce the new arithmetic/roster and quota-free certificate:

    sha256sum -c 2958.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    node verify.js | diff -u replay.txt -

The independent exact angular proof stage is the pinned public [angular.py][base-angular]; its raw digest is in the antecedents.

[seam21]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[seam22]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[normals]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[base]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/retained-p11-no-cut-2760/theorem.md
[base-angular]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/retained-p11-no-cut-2760/angular.py
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[small]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[full]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
