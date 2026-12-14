# One occupied jump with one original nonstar at order 22 (2968)

Let \(S\) be 22 distinct planar sites with the largest two distinct distances normalized to \(D>1\) and one. A distance is rare when it occurs on at most 22 original unordered pairs. Suppose the original diameter graph is a forest with two components containing edges, exactly one an original nonstar tree and the other an original star (possibly a single edge). A cut is an actual unit pair of original diameter-isolates. An ordinary jump is occupied when a cut joins its paired original gaps [1960 §1][cut].

**Theorem.** If exactly one ordinary jump is occupied, there are two distinct rare distances. This includes every number of cuts at that jump, all original pins and true leaf ornaments, and all selected-span regimes. This is not an assertion about two occupied jumps, no cuts, two original nonstars, or unrestricted order 22.

The proof transfers local witnesses from the published order-21 [2897][lists], [2903][six] and [2908][arm] using the new original [2965][normal] normal form. The extra original site changes boundary availability and creates a genuine equality row; it is not discarded.

## 1. Original half-slots, true masses and local conditions

Assume failure. The original [2965][normal] gives ten actual original ranks, all nondiameter ranks rich with at least 23 pairs, and at least one actual selector on the nonstar. The common shift and span are
\[
    16/15<D<7/6,\quad 1/13<m<w<1/5,\quad D-1<m,\quad
    w<x<2-D,\qquad m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
The upper diameter bound follows from the original \(t\ge5\) turn estimate of that proof, with \(t\) the retained nonstar order. Its authentic original order ceiling here is \(t\le7\). Every selected inward site is distinct and on its pivot's side of any fixed actual cut: it has just its two actual unit partners, both actual diameter mates of the pivot, by [2797][matching]; its two original unit contacts cross that fixed cut. It cannot be a cut endpoint. The actual squared rich-minimum ratio is \(\lambda_2^2\le(2+\sqrt3)m^2\), with original first nonminimum \(\lambda_2\). In particular all local low-rank hypotheses below are about this original palette.

Use [2863 §§1–4][halfrank], [2878 §§1–5][bothcontacts] and [2889][ordinary] through their **local half-block proofs**, not their fixed-order statements. The endpoint limits and computations in 2863 are only on blocks of actual actives and their inward partners around the one real cut. Its original rank compression needs the ten-rank list, sole short label, the common strict span and radial normalization above, and the actual rich-minimum ratio. The paired block exclusions use transport and exact cubic Gram identities; the only unpaired comparison invoking richness uses that same first ratio. The seven-weight two-contact exclusions of 2878 are likewise local transports, Gram and circular chains, with an actual nonstar on the original opposite side offering a pivot with two mates. The 2889 proof adds the actual ordinary double singleton and its two noncommon-mate supports; after the same local order it uses the rank and Gram exclusions, and actual opposite mate pair in the unpaired case. These proofs impose no population of unmeasured sites, no per-label pair quota, and no proof on a smaller counterexample. An ordinary double is noncut and cannot be on the cut line (the line's unit lens and strict convexity of squared distance make each interior base point strictly below one from any active). Thus for the original shore counts relative to one actual cut,
\[
 a_\pm+s_\pm+J_\pm\le6,\qquad a+s+J\le12 .
\]
Here \(s\) counts actual selectors, \(J\) actual ordinary doubles and \(a\) original actives, and plus/minus denotes their membership in the two cut shores. Distinct original sites are counted; the inward site of a selector is not an ordinary double.

Use [2897 §2][lists]'s original bookkeeping with \(T=\mu(1)-22\ge1\). Write \(b=0\) for an exterior single edge and \(b=1\) for a multiedge star, \(\beta=1+b,\ u\) for all original omitted mates, \(i\) for original pins, and \(a=t+2+b+u\). Let \(M,K,L\) be missing real vacant legs, occupied arms and internal switches, and \(g\) the number of nontrivial actual cut-graph components. There is exactly one occupied jump, so the actual unit ledger is
\[
  s+J=T+\beta+u+i-1+M+K+L+(g-1),\quad J-M\le1,\quad g\ge1.
\]
The inequality \(J-M\le1\) is the original vacant nonstar-facing local F2 already established at the present order in [2965][normal]. Combining with the actual half-slots gives
\[
 b+u+i\le s\le t+b-2,\qquad
 t+2b+2u+i+(T-1)+M+K+L+(g-1)\le9.                 \tag{1}
\]
Indeed the upper bound on \(s\) is the total number of retained internal turns in the two components, and the second inequality substitutes the exact \(s+J\) into \(a+s+J\le12\). These imply \(b+u\le1,\ 1\le i\le3\), with \(i\ge1\) by [2965][normal]. At \(t=7\) we have \(b=u=0,\ i\le2\), and at \(t=6,\ i\ge2\) we have \(b=u=0\).

From the actual turn charge [2870][angular] and [2897 §3][lists] we have the following original local scale and weights. That calculation only sees one real cut insertion and real retained turns, not \(n\). Their exact check is [public 2897 verify.py][code-2897].
\[
 \begin{array}{c|cc}
 t&D<&m<w<\\ \hline
 5&1.114&.130\\
 6&1.090&.103\\
 7&1.076&.087
 \end{array}
\]
Use [2897 §1][lists]'s order-free supported boundary inequality with weights before truncation as defined there. For the safe lower tests below, the two actual cut transitions have weight at least three throughout \(D<1.114\); an internal disjoint transition with both exchanged lengths at most one has weight at least three on that range and at least four when \(D<1.090\). In the latter range a shared-end transition with mate span at least \(\sqrt{D(D-1)}\) has weight at least two. These follow directly from its exact unrounded inequalities (6). The lower endpoint \(D>16/15\) and original \(x<2-D\), with positivity directions in that check, are already known.

For clarity, the boundary inequality is applied only to genuine chosen original diameter edges whose different endpoints have distinct actual supported minimum partners. If \(k\) marks those matched active endpoints and \(l\) genuine nonminimum supported sides of length at most \(2m\) are restored as two-cost links, then at most \(f-l\) transitions break when \(f\) is the number of missing minimum supported sides. The sum of the unbroken weights is at most \(B+l-k-2\), where \(B=22-a-i\) counts all original supported isolates. These are excess costs beyond one link per marked interval. A broken transition cannot spend an unmarked intervening site in one of its intervals on another transition. Every partner interval in one of the original cut shores is used exactly once, preserving the actual order, by [2897 §1][lists]. For a full edge list induced on any set of matched original actives, each disjoint internal transition has both exchanged lengths at most one; an exchanged diameter would be an intervening cell in this induced list. For a thinned list of an entire path plus an exterior edge, its internal disjoint transition is between actual original components, hence likewise low.

The original quantities in [2897 §3][lists]'s local minimum charge are \(h\), the number of active–supported minimum pairs, \(k_A\), active–active minima, \(c\), number of actual cut endpoints, and \(P\), pairs at minimum meeting a pin (including active–pin pairs). Its proof gives
\[
   h\le\min(a,B-c-J),\quad k_A\le u+b,\quad
   \mu(m)=k_A+h+B-f+P,\quad P\le(3,6,10)_i\quad(i=1,2,3).    \tag{2}
\]
Here \((3,6,10)_i\) indexes starting at one. The original mixed supported contacts are a matching by [2797][matching] and use neither cut endpoints nor ordinary doubles. True sibling minima give \(k_A\le u+b\). The support-normal proof uses the strict scale \(D+3m<\sqrt3\), genuine supported sites including cut-only sites, and no population cutoff. The pin tests there are also pointwise: the two-true-leaf alternative at one pin violates the original exterior angle budget; a pin with an active minimum contact then has at most two other supported contacts in the strict normal cells, and adjacent pins cannot both attain three nonpin contacts. Thus the \(3,6,10\) bounds, counting their internal edges once, carry over without an original order assumption. The supported minimum graph consists of hull sides, defining \(f\). There are at least three supported vertices by (1) and the value of \(B\). Moreover \(f\ge1\), since an all-minimum supported cycle would have length \(Bm<2\) from \(B\le14,\ m<.130\), but the two routes between the ends of the actual unit cut have total length at least two.

## 2. One pin: larger original supported boundary, same contradiction

Put \(b'=u+b\le1\). For \(i=1\), \(B=19-t-b'\); (2) and the original threshold \(\mu(m)\ge23\) give \(h\ge t+1+f,\ f\le1+b'\). When \(f=1\) the supported minimum sides form a path over all \(B\) original supported vertices including both actual cut ends. For any \(d\) disjoint pairs, the sum of their supported path index gaps is at most \(d(B-d)\), by subtracting the sum of the \(d\) smallest positions from the \(d\) largest. A true original diameter with both endpoints matched gives a partner gap of distance at least \(D-2m\), and the distinct actual cut endpoints are never in a matched pair.

* At \(t=7\), \(b'=0,B=12,h=9\); all actives match. The four disjoint diameter edges from the true seven-path and exterior edge give at least eight steps each, and the real cut gives at least ten, since \(D>9m,\ 1>9m\); a total of at least \(42>5(12-5)\).
* At \(t=6\), use \(D>10m,\ 1>9m\). The first follows because \(D/w\) decreases with \(D\) (differentiate \(D^2/w^2=1+\sqrt3/w+1/w^2\)), and at the actual upper diameter bound \(1.090\) one has \(w<.103\). So any fully matched diameter pair needs at least nine steps, and the cut at least ten. If \(b'=0\), then \(B=13,h=8\) and there are four disjoint matched diameters, demanding \(46>5(13-5)\). If \(b'=1\), then \(B=12,h\ge8\), and at least three of the same four actual disjoint diameters (three retained in the path and one exterior) are fully matched after at most one unmatched active, demanding \(37>4(12-4)\).
* At \(t=6\) and \(f=2\), \(b'=1,B=12,h=9,k_A=1\). The two actual sibling leaves have actual supported partners, both unit at their unique common mate. The local strict missing-side comparison [2803 §4][span] applies to these two actual partners: their signed offsets are \(\pm\theta\) from adjacent leaf directions separated by \(\delta=2\arcsin(m/(2D))\), with \(2\theta<\delta\) and their partner distance strictly above \(m\). Their short connecting unit arc lies in the intersection of all original unit disks, putting any intervening supported vertex on that arc; the partner angular gap below \(2\delta\) precludes a third real supported vertex there. The partner distance is also below \(2m/D<2m\). Restore this one genuine nonminimum side. The resulting single supported path has one link \(<2m\) and its other links at \(m\); each gap \(j\) spans less than \((j+1)m\). The four fully matched disjoint true diameters need index gaps at least eight each, and the cut gap at least nine. This gives \(41>5(12-5)\). The sibling can come from the exterior multiedge star or the one original omitted true leaf.

At \(t=5\), if \(b'=0\) then \(f=1\) and all seven actives are matched. If \(b'=1\), then \(B=13,a=8\). For \(f=2\) all eight actives are matched and \(k_A=1\); restore the one real short sibling side as just proved. For \(f=1\), at least seven actives are matched. If precisely seven, \(k_A=1\) and the unmatched one is a true sibling leaf, because otherwise the sole missing side is again their short partner side and the original perimeter is \(<(B+1)m<2\). Drop that unmatched original leaf **only from the chosen edge list**: if in the exterior star keep its other actual leaf, and if in the five-path terminal fan choose the actual sibling in its place as the end of the five-vertex path. This does not remove any original site or edge from the count. In all cases choose a genuine fully matched five-path and exterior edge. Apply the marked-list inequality with \(k=7,\ l=0\) if \(f=1\) and \(l=1\) if \(f=2\). The two actual cut transitions and one cross-component disjoint transition have weights at least three each. At most one transition breaks, but \(B+l-7-2\le5<6\). This finishes every one-pin row.

## 3. Seven retained vertices with two pins

Here \(b=u=0,a=9,B=11\). We have \(f\ge2\), because a path of ten consecutive minimum sides cannot span the actual cut at \(m<.087\). Equation (2) gives \(h\ge6+f\ge8\) and \(h\le11-c-J\). The exact equality in (1) forces \(T=1,\ M=K=L=g-1=0\) and \(s+J=3\). In particular all four genuine internal switch marks are unit.

The five actual internal turn magnitudes therefore alternate: if successive full angles are \(\alpha,\eta\), their unit switch obeys
\[
 D^2-1=8D^2\sin(\alpha/2)\sin(\eta/2)\cos((\alpha+\eta)/2).
\]
The function is strictly increasing in each on this physical range (both angles \(<\pi/3\)), forcing equality of turns two apart. Every selected full angle is \(2\arcsin(x/(2D))\). If an unselected pivot has that full angle it admits no original minimum isolate, as each actual mate ray would have to be within angle \(\arcsin(x/(2D))\) of the isolate direction. Equality of the total extreme spread forces the bisector and both original unit contacts, a selection.

If \(J=0\), \(s=3\). Both parities selected would make all turns equal and exclude at least two actives from the matching, contrary to \(h\ge8\). One parity alone means the three selected pivots \(1,3,5\), on the one actual cut shore containing four actives including its exterior end, giving \(a_\pm+s_\pm\ge7\), contrary to the local half-slots. If \(J\ge1\), necessarily \(J=1,c=2,f=2,h=8,s=2\) by (2). Both parities selected would again force all turns equal and leave three unmatched. The two selected pivots cannot belong to the five-active shore, so they lie among \(1,3,5\) on the four-active shore. The remaining one of \(1,3,5\) has the same turn and is the sole unmatched active. In the graph induced by the eight matched actives, retain all of its genuine diameter edges. There are at least seven endpoints of these edges and at least two nontrivial components: removing an interior odd vertex from the true seven-path leaves either a five-path and isolated terminal or two three-paths, plus the actual exterior edge. Therefore two cut transitions have weight at least three and an internal disjoint transition at least four. At most two break; this needs at least three unbroken units of excess, but \(B-k-2\le2\). This rules out the new \(J=1\) row.

## 4. Six retained vertices, two or three pins

By (1) the actives are the original bare \(P_0,\ldots,P_5\) and exterior edge \(P_6P_7\). With three pins, the local argument of [2903 §3][six] uses only the original bound \(L\le s-3\) (from (1) and the vacant score), the common selected span and the actual angle scale \(16/15<D<1.090\). It proves all four turns equal, at least one actual switch unit, and \(x^2=D(D-1)\). In the resulting actual circle, three actual selected pivots provide the two-radius chord lengths in its displayed eleven-label sequence; the authenticated [128-bin numerical comparison][code-2903] applies unchanged. It counts no more than these actual named points and needs no original population quota. This is impossible with ten labels.

With \(i=2\) there are \(B=12\) original supported isolates, and (2) gives \(5+f\le h\le8\). If \(f=1\), at most two actives are unmatched, so at least two of the four disjoint genuine retained-path/exterior diameter edges are fully matched. Their supported pairs require gaps at least nine and the real cut requires at least ten, as in §2. Thus the three disjoint gaps demand \(28>3(12-3)=27\).

For \(f=2\) or \(3\) use all original diameter edges induced on the matched actives. Let \(k,z\) be the number of endpoints of their edges and their nontrivial component count. In each induced path with \(v\) vertices, at least \(\lfloor(v-2)/2\rfloor\) separate pairs of adjacent turns give that many distinct actual shared-end transitions of span at least \(\sqrt{D(D-1)}\) by Ptolemy. Write \(p_*\) for the total. Two true cut weights are at least three, the \(z-1\) internal disjoint weights at least four, and these \(p_*\) shared weights at least two. Drop the largest \(f\) such lower weights. The exact roster is obtained directly from the original bare paths (as in the local [2903 §2][six] diagnostic), with the new original boundary availability \(B-k-2\):
    
| Unmatched actual active | \((k,z,p_*)\) | Maximum \(f\) | Remaining lower weight | \(12-k-2\) |
|---|---|---:|---:|---:|
| none | \(8,2,2\) | 3 | 4 | 2 |
| \(P_0\) or \(P_5\) | \(7,2,1\) | 2 | 5 | 3 |
| \(P_1\) or \(P_4\) | \(6,2,1\) | 2 | 5 | 4 |
| \(P_2\) or \(P_3\) | \(7,3,0\) | 2 | 6 | 3 |
| \(P_6\) or \(P_7\) | \(6,1,2\) | 2 | 4 | 4 |

Only the last row remains. Then \(h=7,f=2\), and the six genuine home-path actives all match. The two cut weights are at least \(3,3\), the two chosen shared weights at least \(2,2\). Unless **both actual cut transitions** break, the unbroken weights already total at least five. Hence both actual cut transitions break.

Let \(W\) be the actual supported partner of the still-matched exterior active (the other one is unmatched). It is a different original supported isolate from all counted home partners and both cut ends, by the genuine supported matching. In the original half-period beginning at the chosen actual cut, the entire exterior original edge block lies strictly before or strictly after the entire home block in **both** forward cut shore orders. The original exterior active therefore lies beyond the first or last home matched active in its own shore order. Its partner \(W\) occupies the corresponding interval between that home partner and the actual cut endpoint: apply the original pairwise supported-partner order proof in [2897 §1][lists] to the home and exterior active, with their actual matches and actual unit support mates. That ordering proof does not need both actives to be endpoints of a chosen list's edges. The interval is one of the two intervals in a cut transition of the **home-only** list. It is not traversed by any internal transition. Since both cut transitions break, this specific unmarked intervening \(W\) is unavailable to pay any unbroken weight. In the final counting step of the order-free inequality, only unmarked intervening vertices on unbroken intervals pay their excess; thus the bound is really at most \(12-6-2-1=3\). The two unbroken shared weights require at least four. This contradiction uses, rather than discards, the original extra supported site.

## 5. Five retained vertices with at least two pins

Now (1) gives exactly the old admissible four shape rows
\[
 (b,u,i)=(0,0,2),(0,0,3),(1,0,2),(0,1,2).
\]
The original actual home-seam and one-cut-arm ledger from [2908 §§1–2][arm] is local in these rows. From its inequality \(K+L_0\le s_H-u-i\le1-u\) (use \(T\ge1,\ J-M\le1\), and the exterior star contributes at most its one internal selector), there are at least two actual home selectors. At least one of its two real arm slots is unit from an original cut endpoint to one end of an actual terminal home diameter. Both orientations of that actual terminal diameter and both signs of the cut endpoint are retained. The two or three home selectors and real switch marks force exactly the three local forms of that proof: two terminal selectors, an adjacent selected pair, or the single actual middle fan split. These are original shapes before any point removal; in the split case it retains the actual omitted spoke and both actual subangle marks.

The [2908 §3][arm] three outward interval charts test just those named original sites, including one actual cut endpoint and the measured selectors. Their only length condition is at most ten original labels, with the actual first-ratio bound when needed. There is no number of unnamed sites or label multiplicity test. Their covered root has the same \(16/15<D<1.114,\ x>m>1/13>3/40,\ x<2-D<14/15\) and all four arms and both signs as here. The exact [public local verifier][code-2908] closed all adjacent/split/terminal boxes without open leaves, so none of the original occupants survives. This contradicts failure in the last possible roster.

## Reproduction

The companion checks the exact new original population rows, sharper \(t=6\) distance/index margins, induced-path boundary table, and the actual unmatched-exterior broken-interval debit as an integer gate. It is not a search for point placements. Exact local geometric guard and interval source/replay pins are supplied separately for 2897, 2903 and 2908; their original whole-order claims are not being applied to 22 sites.

~~~sh
sha256sum -c 2968.sha256
python3 -IB verify.py | diff -u replay.txt -
~~~

[normal]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
[lists]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md
[six]: https://github.com/blakestone-x/math/blob/e5e6a10d309a0e16ae7dc3f111ee36c1ceb42183/Erdos-132-convex-lattice/one-occupied-retained-six-2903/theorem.md
[arm]: https://github.com/blakestone-x/math/blob/a4847bf45642db3f831458a30f124f78ac46b79f/Erdos-132-convex-lattice/one-occupied-p5-arm-2908/theorem.md
[halfrank]: https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md
[bothcontacts]: https://github.com/blakestone-x/math/blob/670d59d6fd46cc31d9b7079243390649daf3149c/Erdos-132-convex-lattice/two-contact-cut-half-2878/theorem.md
[ordinary]: https://github.com/blakestone-x/math/blob/3b4887cd3f15700cb4be021bbd16be89fe62477a/Erdos-132-convex-lattice/ordinary-double-cut-slot-2889/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[angular]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[code-2897]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/verify.py
[replay-2897]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/replay.txt
[code-2903]: https://github.com/blakestone-x/math/blob/e5e6a10d309a0e16ae7dc3f111ee36c1ceb42183/Erdos-132-convex-lattice/one-occupied-retained-six-2903/verify.py
[replay-2903]: https://github.com/blakestone-x/math/blob/e5e6a10d309a0e16ae7dc3f111ee36c1ceb42183/Erdos-132-convex-lattice/one-occupied-retained-six-2903/replay.txt
[code-2908]: https://github.com/blakestone-x/math/blob/a4847bf45642db3f831458a30f124f78ac46b79f/Erdos-132-convex-lattice/one-occupied-p5-arm-2908/verify.js
[replay-2908]: https://github.com/blakestone-x/math/blob/a4847bf45642db3f831458a30f124f78ac46b79f/Erdos-132-convex-lattice/one-occupied-p5-arm-2908/replay.txt
