# Direct small-excess bound for cyclically six-edge-connected hosts

**Theorem.** Let K be a simple connected bridgeless cubic graph of girth at least six and cyclically six-edge-connected. Subdivide distinct links once, with even represented rank r=1+O/2+R. Among maximum matchings maximize ordinary exposures t, and let j be the number of exposed units. Without a lower-rank hypothesis, an acyclic matching of size r/2−1 exists if any of the following holds:

* the ordinary residual K−S is connected and 2j<t+10;
* t≥4 and j≤5;
* t≥4 and 2j+2c<t+12, where c=c(K−S).

In particular all j≤4 close, and so do j=5 for t≥1 and j=6 when t=3. This is a bounded-excess result, not the entire positive-excess class.

## Erasing exposed units in a normalized matching

Use the full-marked-component identities of [the marked-cycle tracking note](README.md). Pick the same optimum auxiliary matching on marked trees, choose the corresponding roots and orient them, and match every ordinary of a cyclic marked component using the incoming units of a spanning unicycle. The j exposed units are precisely the units of marked links in surplus to these unicycles. Let L be those ordinary links, and let J=K−S−L. Every erased link L has a retained marked bypass in its component; thus J and K−S have the same connected components. Any component incident with erased links still contains a cycle, since its selected marked unicycle is retained. The projection argument for feedback sets applies to J: any erased link carries an unmatched unit, so its ordinary adjacency is absent from the endpoint graph of retained matching pairs.

The ordinary set S is independent in K. A marked link joining two exposed ordinaries would have an exposed unit, adjacent to an exposed ordinary, which would augment; an unmarked such link also augments. Consequently m(J)−n(J)=O/2−2t−j. The matching has (O+R−t−j)/2 pairs, hence allowable feedback loss (O/2+1−t−j)/2. By [Nebeský](https://dml.cz/handle/10338.dmlcz/101776) and [cotree pairing](https://arxiv.org/pdf/2309.11606#page=11) it suffices that F≤t+1, with F=max_X(k+p−|X|) as in the zero-excess proof. Parity gives F≡t+1 modulo two.

For a maximizing partition and its parts A_i with ordinary K-cut b_i, write p_i=1 if rank odd and 0 otherwise. Use an inclusion-minimal maximizing X in J, so its erased links are crossing, no even-rank part touches a crossing link, and at most one link crosses between any pair of parts (restoring internal links or merging parts in those forbidden cases would not decrease F). Let j_cross be the number of L-links crossing the partition. Since Σ b_i=3t+2j_cross+2|X|,
`2F = 3t+2j_cross+Σ_i (2+2p_i−b_i).`
Thus replacing j_cross by j is conservative and erased links internal to a part are not charged twice.

## Connected residual

If J is connected and F>t+1, the maximizing partition is nontrivial (one part gives F≤2) and all parts odd. For t=0 the parity also ensures any obstruction has F≥3. Each part and its complement in K contains a cycle (at least one other odd part). Therefore b_i≥6 by cyclic six-edge-connectivity, and 2F≤3t+2j−2p. Since connectedness gives F≤p+1, we get 4F≤3t+2j+2. Obstruction parity requires F≥t+3, hence 2j≥t+10. This proves the claimed connected band.

The residual is always connected when t≤3. For t=0,1 this follows from ordinary bridgeless cubicity. At t=2,3 at most one actual component of K−S could be cyclic if it were disconnected: two cyclic components would each need cut at least six, exceeding 3t. A tree component cannot be a singleton, since an ordinary with all neighbors in S must use a marked unit on one of those links, cannot have another marked S-link (its unit would augment with the other exposed S endpoint), and moving the unit to its exposed S-neighbor exposes the ordinary for an immediate augment along an unmarked S-link. Thus a tree component needs cut at least four. With one cyclic component and a tree component, the cyclic component has cut at most 3t−4≤5; its complement contains S and at least two tree ordinaries, at least four vertices. An acyclic cubic shore of cut at most five has at most three vertices (cut equals order plus twice the component count), impossible by cyclic six-edge-connectivity. If every component is a tree, O−t=3t−2c, hence O≤4t−4≤8, contrary to cubic girth six. This proves connectedness as used in the small cases.

## Split residual at t≥4

Every cyclic part of J has ordinary K-cut at least six: its complement contains S of size at least four, hence cannot be acyclic of cut at most five. In particular every odd part has contribution 2+2p_i−b_i≤−2, and the even contributions are at most zero by bridgelessness. Summing gives 2F≤3t+2j−2p and F≤p+c, hence 4F≤3t+2j+2c. Obstruction F≥t+3 requires 2j+2c≥t+12.

For a slightly stronger bound at low j and many components, work componentwise. Let d_i be an actual component's ordinary K-boundary (to S), j_i the erased L count within it, and F_i,p_i its maximizing score and number of odd parts. If the component is cyclic, d_i≥6, and the same inequalities give 4F_i≤d_i+2j_i+2, so F_i≤d_i/3+j_i/2. If the component is a tree, j_i=0 by the retained unicycle property and F_i=1≤d_i/3. Since Σd_i=3t and Σj_i=j, F≤t+j/2. For j≤5 this is strictly below t+3, settling the target by parity.

The [excess-five completion](excess-five.md) and [excess-six completion](excess-six.md) take care of the remaining exposure counts for these levels. Together the direct proof covers **every \(j\le6\)** without a lower-rank hypothesis.
