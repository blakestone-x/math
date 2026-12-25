# Exact chromatic transition of the random circle Borsuk graph: sharp constant and Gumbel critical window

Internally audited mathematical result, December 25, 2026. Two independent skeptical mathematical reviews passed the exact prior-gated v2 manuscript. Priority remains provisional; no formal verification, external expert acceptance or peer-review claim.

## 1. Source and statement

Matthew Kahle and Francisco Martínez-Figueroa, *The chromatic number of random Borsuk graphs*, Random Structures Algorithms (published online 2019), DOI 10.1002/rsa.20897, arXiv:1901.08488v2, §4 item (1) explicitly asks for sharper constants in the transition to d+2 colors. The stated but unproved Theorem 4.1 for d=1 gives bipartite behavior for C<π²/4 and three colors for C≥9π²/4 at ε=C(log n/n)². We determine the exact circle threshold and its complete critical window.

The current primary sequel Álvaro Acitores Montero, Matthias Irlbeck, Tobias Müller and Matěj Stehlík, *Thresholds for colouring the random Borsuk graph*, arXiv:2603.05467v2 (March 7, 2026), gives the AB continuum-percolation mechanism and the sharp bipartiteness threshold for d≥2 (Theorem 2), intermediate-color results (Theorems 1,4), and the no-edge threshold (Theorem 3). The d≥2 mechanism does not apply to the circle window here. Their angular model is the same one used below. These earlier results and the general topological approach to random Borsuk graphs are prior.

Let Θ_1,…,Θ_n be independent uniform points on the circle of circumference 2π, and G_n(r) their graph with an edge when the angular distance of the two points is greater than π−r. Here r>0 and r<π/2 eventually. For the chord version ε of Kahle–Martínez-Figueroa,

    2−ε=2cos(r/2),   r=2 arccos(1−ε/2)∼2√ε.

Define

    b_n= n r_n/π − log n − log log n.

**Theorem.** If b_n→b∈R, then

    P(χ(G_n(r_n))=3) → exp[−(1/2)e^(−b)],
    P(χ(G_n(r_n))=2) → 1−exp[−(1/2)e^(−b)],
    P(χ(G_n(r_n))=1) → 0.

If b_n→+∞, still assuming r_n→0, the chromatic number is three with probability tending to one. If b_n→−∞ the graph is bipartite with probability tending to one; it is exactly two-colorable whenever additionally n²r_n→∞ (the no-edge exception in much sparser regimes is not an assertion of a different bipartiteness threshold).

In particular the exact leading constant in the original d=1 chord parametrization is

    C_* = π²/4.

For ε=C(log n/n)² with fixed C>0, three colors occur with probability tending to one if C>C_*; two colors occur with probability tending to one if C≤C_*. The equality case is still on the bipartite side owing to the positive log log n correction.

Equivalently, let τ_n be the infimum of angular tolerances r at which G_n(r) is not bipartite (with any harmless definition on n<3). Then

    n τ_n/π − log n − log log n + log 2

converges in law to the standard Gumbel random variable with distribution function exp(−e^(−b)). We make no claim about the sharp d+2 chromatic threshold for d≥2.

The core is an exact deterministic obstruction on a marked projective-circle lift, followed by explicit Poisson calculations.

## 2. Deterministic line lift and gap criterion

We first take a fixed nonempty finite point set in general position on the physical circle (no two points project to the same point modulo π). Write each physical angle uniquely as Θ=x+mπ with 0≤x<π and m∈{0,1}. For each integer k put a lifted vertex at the real coordinate x+kπ with mark m+k modulo 2. Thus translation by π preserves the physical vertex but flips its mark. Connect two lifted vertices iff their marks are opposite and their real-coordinate distance is strictly less than r.

For r<π/2 this graph projects to G_n(r) as a graph covering: from any lift of a vertex there is a unique lift of each of its physical neighbors within real distance r and with opposite mark. Indeed the physical angular difference modulo 2π between two lifted vertices equals their real-coordinate difference plus π times their mark difference modulo 2. Uniqueness follows from 2r<π. A closed physical walk of length L then lifts to a path whose endpoint is the original lifted coordinate plus kπ for some integer k, and k≡L mod 2 because each edge flips mark. Conversely any path from a vertex to its translate by odd kπ projects to an odd closed walk. A finite graph is nonbipartite iff it has an odd closed walk. Hence

    G_n(r) is nonbipartite iff some lifted vertex is joined
    by a lifted path to one of its odd translates.          (1)

Associate to each lifted edge its closed real interval between endpoints. Two overlapping such intervals have their endpoints in the same graph component: if shared endpoint this is immediate; otherwise one endpoint of one interval lies strictly inside the other (including containment). The mark of that endpoint is opposite to at least one of the two endpoints of the other interval, and their distance is strictly less than the length of that other interval, which is <r. Thus an edge links their graph components. Conversely graph connectivity of lifted edges implies their intervals lie in the same connected union.

The union of all lifted edge intervals is locally finite and π-periodic. If it covers the real line, then all nonisolated vertices belong to one graph component: for any two edge intervals the bounded segment between them is covered by finitely many overlapping intervals, and the preceding observation connects endpoints. There is at least one edge in this case, so v and its π-translate are connected, and (1) gives nonbipartiteness. If the union fails to cover, its complement is a nonempty open set, periodic by π. Select a missing point and all its translates by π. No edge interval crosses any such point, so every path is confined between successive cuts, in an interval of length π. No projected-vertex odd translate can be in the same component: cut points are not incident to edges; all other component vertices lie strictly inside one of those intervals. Thus

    G_n(r) is bipartite iff the union of lifted edge intervals
    fails to cover the real line.                           (2)

There is one convenient deterministic description of failure. Call a gap [a,b] between consecutive lifted points of the SAME mark bad if its length ℓ=b−a is >r and the open overlap interval

    (b−r, a+r)

contains no point of the OPPOSITE mark. If ℓ≥2r this interval is empty and the gap is automatically bad. We henceforth ignore equality coincidences of pairwise gaps with r or 2r or boundary mark positions; these occur with probability zero for the random input at any deterministic tolerance. The strict inequalities below can be used with endpoint conventions whenever such coincidences are absent.

**Gap lemma.** The lifted edge intervals fail to cover the line iff at least one bad same-mark gap exists.

Proof. Suppose [a,b] is a same-mark gap with length>r. No edge whose endpoints are both outside this interval can cross it, since its length would exceed r. Edges intersecting its interior must therefore connect an opposite-mark point in [a,b] to an endpoint of the gap or to a same-mark point farther outside. The union reached from same-mark points on the left is no farther right than the rightmost opposite-mark point at distance<r from a (or a itself if none); analogously the union reached from the right starts no farther left than the leftmost opposite point at distance<r from b (or b itself). If no opposite point lies in the overlap (b−r,a+r), these two portions are separated. When ℓ>2r this follows directly from a+r<b−r. When r<ℓ<2r, any point reachable from the left is strictly to the left of b−r and any point reachable from the right is strictly to the right of a+r, since the overlap is empty. In both cases an open uncovered interval exists.

Conversely choose an uncovered cut point strictly between two consecutive lifted points x<y of the combined marked configuration. If the marks at x,y are opposite, their gap is >r (otherwise their edge covers the cut). Take the same-mark gap [x,b] starting at x (next point of x's mark); b≥y so its length>r, and the overlap (b−r,x+r) lies inside (x,y), if nonempty. It contains no point of the other mark. If x,y have the same mark, let a be the nearest opposite point to the left and b the nearest opposite point to the right. These exist since the nonempty lifted configuration has both marks periodically, and are consecutive in that opposite mark. Since the cut is uncovered, both cross-cut opposite-mark pairs (a,y) and (x,b) have lengths>r. Consequently b−a>r, b−r>x and a+r<y. The overlap (b−r,a+r), if nonempty, lies strictly between x and y and contains no point of their mark. Hence [a,b] is bad. This proves the lemma.

Combining (2) with the gap lemma, the circle chromatic transition is exactly the disappearance of bad marked gaps on a projective period. The twist of marks after π is crucial: a covered line creates an odd walk, not merely ordinary connectivity in an untwisted two-color graph.

## 3. Poissonized model: local mark processes and first moment

First sample a homogeneous Poisson process on the physical circle with mean N (a real parameter tending to infinity). Its intensity per angular length is λ=N/(2π). The projection to [0,π) gives there two independent homogeneous Poisson processes, one per mark, each of intensity λ. Extend periodically with the mark twist. Every window of real length less than π sees two independent intensity-λ Poisson processes, because its two mark sets correspond to disjoint physical arcs, each with injective projection. Conditional on a designated anchor by the Poisson Palm formula, its other lifted copies have distance at least π and so do not affect such a local window. We only need windows of length 2r<π.

Assume the critical scaling

    2λ r = log N + log log N + b_N,    b_N→b∈R.          (3)

In particular λr→∞, r→0. Count bad-gap anchors in one projective period, each anchor the left endpoint of a bad same-mark gap. If the configuration is empty, take the count zero; its probability tends to zero, so it is harmless to all zero-event conclusions.

For a given anchored mark point the distance L to the next point of its mark has exponential survival e^(−λL) up to distances ≤2r, by the Palm/void probability. For r<L<2r the density is λ e^(−λL), and the probability its opposite-mark overlap of length 2r−L is empty is e^(−λ(2r−L)), independently. Therefore the probability of a bad gap with length in (r,2r), given the anchor, is exactly

    ∫_r^(2r) λ e^(−λL) e^(−λ(2r−L)) dL
       = λ r e^(−2λr).                                   (4)

The probability of a gap of length≥2r is e^(−2λr). This latter case is automatically bad and does not need any further condition on distances beyond 2r. The total expected number of long bad gaps in the projective period is N e^(−2λr)=O(1/log N) under (3), so they are absent with probability tending to one. The total expected number of short bad gaps is

    N λr e^(−2λr) → (1/2)e^(−b)=: μ.                      (5)

These formulas hold equally for anchors near the seam by the local-window observation. We now prove the zero-event probability exp(−μ) using independent retained blocks. This avoids assuming that consecutive bad gaps are independent.

## 4. Rare nearby pairs: exact forbidden-interval cost

We provide a uniform bound for the expected number of distinct ordered pairs of short bad-gap anchors whose start points are in the same block of length h, with h→0 and h>2r. Here we only count anchors whose whole forward window of length 2r lies inside [0,π), so both mark processes are genuinely independent Poisson processes there.

A short bad gap of the plus mark with left endpoint at a and length L∈(r,2r) requires designated plus points at a,a+L, no other plus points in (a,a+L), and no minus points in (a+L−r,a+r). The total forbidden length in the two mark processes is L+(2r−L)=2r. The same description holds with marks switched. Campbell–Mecke supplies intensity factors λ for each distinct anchor or endpoint, and the joint void probability for surviving designated endpoints is the exponential of minus λ times total forbidden length, summed across the two independent marks. If any designated endpoint lies strictly in a forbidden interval of its own mark the configuration is impossible and contributes zero. We work only with Lebesgue integrals over endpoint locations, so exact endpoint equalities except genuine shared endpoint cases have zero measure.

### Same-mark pairs

Two distinct short bad gaps of the same mark must have disjoint gap interiors since each is a consecutive gap. They may share exactly one endpoint (the earlier gap's right endpoint and later gap's left endpoint). Their opposite-mark forbidden intervals are also disjoint: each lies strictly inside its own gap because r<L<2r. Thus the combined total forbidden length is 4r. For pairs with four distinct designated endpoints, the first anchor ranges over length at most π, the second anchor within distance h (total length≤2h), each gap length ranges over width r; the expected number of such ordered pairs over all blocks is at most

    C λ^4 h r² e^(−4λr).

For a shared-endpoint pair, there are only three designated points; one anchor and two lengths parameterize them with unit Jacobian. The bound is

    C λ³ r² e^(−4λr).

Here and below C is an absolute constant, allowed to change between estimates and absorb the interval length π and the two choices of mark.

### Opposite-mark pairs

Translate relative coordinates so the first plus gap is (0,L),  r<L<2r, with minus forbidden overlap (L−r,r). The second minus gap is (a,a+M), r<M<2r, with plus forbidden overlap (a+M−r,a+r). If the plus forbidden overlap of the second event intersects the interior of the first plus gap at all, it must lie entirely inside that gap: its length is <r<L, and otherwise it would contain one of the designated plus endpoints 0 or L, making the event impossible. The analogous fact holds for the first minus forbidden overlap and the second minus gap. Moreover these two containments are equivalent. Both are exactly the pair of inequalities

    1st containment: 0≤a+M−r and a+r≤L,
    2nd containment: a≤L−r and a+M≥r,

i.e.

    r−M ≤ a ≤ L−r.

This interval has length L+M−2r≥0. Consequently the permitted configurations split into two types. Either both overlaps are disjoint from the other same-mark gap, in which case the total forbidden length is 4r and the bound C λ^4 h r² e^(−4λr) applies, or both are contained, in which case the total forbidden length is L+M, and the relative anchor position has available length at most L+M−2r.

For the contained type, integrate over the first anchor (length≤π), the two lengths and the relative position, disregarding the same-block restriction to get an upper bound:

    C λ^4 ∫_r^(2r)∫_r^(2r) (L+M−2r)e^(−λ(L+M)) dL dM
       ≤ C λ e^(−2λr).

Indeed substituting L=r+u,M=r+v and extending u,v to infinity leaves e^(−2λr) times ∫_0^∞∫_0^∞ (u+v)e^(−λ(u+v))du dv=2 e^(−2λr)/λ³. The estimate includes the almost coincident, oppositely marked bad gaps which might otherwise invalidate a naive Poisson calculation. The four designated endpoints are distinct across different marks as points of independent Poisson processes; accidental coincident coordinates have probability zero.

Adding all cases shows that the expected number of ordered distinct short bad-gap anchor pairs occurring within one block, summed over blocks, is at most

    C [ λ^4 h r² e^(−4λr) + λ³ r² e^(−4λr)
                         + λ e^(−2λr) ].                (6)

At (3), e^(−2λr)=O(1/(N log N)), λ=Θ(N), λr=Θ(log N). Thus the three terms in (6) are respectively O(h), O(1/N), and O(1/log N), all tending to zero.

## 5. Independent blocks give the zero-event limit

Choose h=sqrt(r), say. Partition [0,π) into disjoint intervals of lengths at most h, all but the final interval of length h. In each full interval retain only anchor positions at distance greater than 2r from its right endpoint; discard the final incomplete interval. The total discarded length is O(r/h+h)=o(1). Every short bad-gap event with retained anchor is determined by the two marked Poisson processes within its own interval, because the forward gap lengths and overlap all lie in the interval up to distance 2r. Thus the counts Z_j of short bad-gap anchors with these retained starts, indexed by full intervals, are independent.

The expected number of discarded short bad anchors tends to zero by (4), uniform in the anchor position: the mean over a set of angular length a inside a projective period is 2λ a times the Palm probability. Equation (5) gives

    Σ_j E Z_j → μ,      max_j E Z_j = O(h)→0.

The difference between E Z_j and P(Z_j≥1) is bounded by E[Z_j(Z_j−1)]/2 for every nonnegative integer-valued count. The sum of these factorial moments tends to zero by (6). Therefore the independent-block existence probabilities p_j=P(Z_j≥1) obey

    Σ_j p_j→μ,    max_j p_j→0.

It follows directly by expanding log(1−p_j) that

    P(Z_j=0 for all j) = ∏_j(1−p_j) → e^(−μ).

The discarded anchor and long-gap events both have probability tending to zero by their first moments. Hence the probability of **no bad gap** in the entire twisted period converges to exp(−(1/2)e^(−b)). By the deterministic gap lemma this is the probability of nonbipartiteness in the Poissonized model, up to the negligible empty configuration. The proof does not require a general Poisson approximation theorem.

## 6. Exact-n sampling, chromatic number and threshold

Return to n independent uniform physical-circle points and tolerance r_n with b_n→b as in the theorem. Couple all graphs by an infinite IID point sequence; for each n independently choose Poisson counts of means N_−=n−n^(3/4), N_+=n+n^(3/4) (positive for large n). With probability tending to one these counts satisfy count_−≤n and count_+≥n, by Chebyshev or the standard Poisson tail bound. Nonbipartiteness is monotone under adding vertices with fixed tolerance. Moreover for these two parameters,

    N_± r_n/π − log N_± − log log N_± = b_n + o(1),

because r_n=O(log n/n). Thus sandwiching the exact-n probability between the two Poissonized probabilities gives the identical limit exp(−(1/2)e^(−b)).

For r_n<π/3 the full circle graph is three-colorable by dividing the circle into three fixed arcs of length 2π/3 (same-color geodesic distance≤2π/3<π−r_n). Also the exact-n graph has at least one edge with probability tending to one in the critical window: for each pair of disjoint indices (1,2),(3,4),… the edge probability is r_n/π independently, so the chance none of these edges occurs is (1−r_n/π)^floor(n/2)→0. Combining yields both chromatic probabilities in the theorem.

If b_n→+∞ or −∞, monotonicity in r_n allows sandwiching against every fixed finite centered b and then b→±∞; for the +∞ case r_n→0 ensures the deterministic upper bound three. Thus the leading constant follows, since r_n=2√ε(1+O(ε)) and at ε=C(log n/n)²,

    n r_n/π = (2√C/π) log n+o(1).

At C=π²/4 this equals log n+o(1), so b_n→−∞. For every fixed C>0 the disjoint-pair argument above still gives an edge w.h.p.

More generally if b_n→−∞ but n²r_n→∞, the no-edge probability tends to zero. Indeed the expected edge count is binom(n,2) r_n/π→∞, and indicators of two distinct unordered pairs are pairwise independent, including shared vertices: conditional on a common vertex each other independent angle has the same deterministic edge probability. Thus the total edge-count variance is at most its expectation, and Chebyshev suffices. This recovers the corresponding coarser no-edge assertion independently, already treated in general dimension in Acitores Montero et al.

Finally, define the random transition tolerance τ_n as the infimum for which G_n(r) has an odd cycle. At deterministic r_n the chance of equality to any pairwise edge threshold is zero, so P(τ_n≤r_n)=P(G_n(r_n) nonbipartite) up to null events. Setting r_n=(π/n)(log n+log log n+b−log2) gives the standard Gumbel distribution after the stated +log2 centering. This completes the theorem.

## 7. Scope and prior limitations

This is an exact leading constant and complete critical window in dimension one for the question of Kahle–Martínez-Figueroa §4(1), not an extension of the 2026 d≥2 percolation theorem. The earlier circle constants and full d≥2 semi-sharp bounds are credited. The proof uses standard Poisson processes, Campbell–Mecke, elementary independent blocks and the standard bipartiteness criterion. The new ingredients are the exact twisted-line gap obstruction and the overlap-cost estimate including nested opposite-mark gaps.

Exact primary source 1901.08488v2 §4 and current sequel 2603.05467v2 §1 Theorems1,2,4 were checked directly; the sequel explicitly restricts to d≥2 for those theorems, and contains no circle critical-window theorem. Conventional indexed exact-title and one-dimensional Borsuk threshold searches located these works but no matching circle exact result. Independent direct WRS supplementary screen across the 12,447-work archive returned zero matches for exact source ID1901.08488 and the phrases 'random Borsuk graph sharp threshold circle chromatic', 'Borsuk graph Gumbel loglog circle', and 'Kahle Martinez-Figueroa one dimensional Borsuk chromatic'. Priority provisional; no claim concerning other circle metrics, higher-dimensional sharp d+2 thresholds, human acceptance, or Lean.

## 8. Finite regression of the deterministic criterion

A separate author regression compares the marked-lift bad-gap test against direct graph bipartite BFS for 10,000 seeded configurations with integer physical angles, distinct projected coordinates and half-integer angular tolerance, avoiding the relevant equalities. All tests passed, using integer inequalities only. Source Kahle-Martinez-Figueroa-Circle-Borsuk-Exact-Mark-Gap-BFS-Regression-20261225.py, 1,368 bytes, SHA256 8d97d891b48d8fbfb2f3f4b3ef689bf847ed0e1cfb653dbb17bd6b7ea584e9b1, ordinary Python standard library. This finite regression is supplementary, not the proof of the deterministic lemma or asymptotic law.

## 9. Independent mathematical review and reproducibility

Two separate skeptical internal audits of the unchanged v2 mathematical argument passed. The exact prior-gated v2 source was 22,552 UTF-8 bytes, SHA256 23e1d0e9402af48926cdc0c1815674e5673e68a1ff6f1b6f13e5063131eeb5df.

- Predual2 independent cold audit, 8,613 bytes, SHA256 7cb5a140abdbbf767ef21931f94b98ee093f2b8530b5553d123584e9b807df0c. Independently checked the exact deterministic equivalence in 114,380 exhaustive integer-grid comparisons; PASS.
- Taranenko2 independent cold audit, 8,691 bytes, SHA256 8f412c3f923ef464108a558826798a76eb3901541af18b2829e71ac3bc7341bc. Independently replayed the original 10,000-case exact checker; PASS.

Both reviewers reconstructed the marked-gap mechanism, the Poisson close-pair estimate and the critical-window limit. These are internal mathematical audits; the finite checker is supplemental and the theorem has not been formalized in Lean. No result for higher-dimensional sharp chromatic transitions is claimed.
