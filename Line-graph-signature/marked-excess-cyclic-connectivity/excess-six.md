# Cyclically six-edge-connected hosts: completing six excess units

**Theorem.** For a simple connected bridgeless cubic graph K of girth at least six and cyclic edge connectivity at least six, subdivide any set of distinct links once. Let the represented rank r=1+|V(K)|/2+R be even. Normalize a maximum matching maximizing exposed ordinary vertices, and let t and j be the counts of exposed ordinaries and subdivision units. If j≤6, there is an acyclic matching of size r/2−1. There is no lower-rank hypothesis.

The [direct small-excess bound](small-excess.md) proves j≤4, j=5 for t≥1, and j=6 for t=3. The [j=5 audit](excess-five.md) treats t=0,j=5. The [j=6 two-center argument](excess-six-low-exposures.md) proves j=6 for t=0,1. This companion treats the remaining t=2 and t≥4 at j=6.

## One adjacent marked erasure in a shore of boundary six

Start with connected spanning unicycles in all overfull marked components, so J=K−S−L has the same components as K−S. Here S is the independent set of t exposed ordinaries, and L is the collection of erased occupied ordinary links whose subdivision units are exposed. Suppose some overfull marked component H of rank at least three lies in an actual component D of ordinary boundary six. Use the adjacent-erasure lemma in H to erase two incident marked links, leaving every marked component cyclic; then keep one connected spanning unicycle in each marked fragment. Keep all other normalized choices fixed. This leaves the maximum matching size, t, and j unchanged, and adds the chosen adjacent pair to the new L.

The new ordinary residual still has the same actual components as K−S. Indeed only D could split. Only the two initially erased links can cross a split of D, since all later erasures have a marked bypass in their retained unicycle component. Every new actual component of a split of D meets an erased intercomponent link (D originally connected), and its endpoint reaches a retained marked unicycle. Thus a split would have at least two cyclic sides, each of ordinary boundary at least six. If q erased links join different new actual components, their boundary sum would be 6+2q≤10, a contradiction.

## Two exposed ordinaries

K−S is connected by the direct small-excess bound's t≤3 argument. Its boundary is 3t=6. Use the preceding adjacent-pair normalization when some overfull marked component has rank at least three; otherwise retain the original connected spanning unicycles. In either case J is connected. For a maximizing Nebeský partition with score F>t+1, use an inclusion-minimal deletion X. All k=p parts are odd, hence each has ordinary boundary at least six. If j_c denotes the number of crossing erased L links, then 2F≤3t+2j_c−2p and F≤p+1. At t=2 and j=6, parity and these inequalities force F=5, p=k=4, |X|=3, j_c=6, and every part boundary six. In the adjacent-pair case each erased link crosses and the part containing the center would have a cyclic 6-cut that is not a matching, impossible. Otherwise all six overfull marked components have rank two, so each supplies a distinct crossing retained bypass edge, contradicting |X|=3.

## Four or more exposed ordinaries

First retain one connected spanning unicycle in every overfull marked component. For each actual component of J let d_i be its boundary in K, j_i its count of erased L links, and F_i the maximizing local score. As in the direct small-excess argument, a cyclic component has d_i≥6 and
`F_i≤(d_i+2j_i+2)/4≤d_i/3+j_i/2.`
A tree has no erased incident link (such an endpoint reaches a marked cycle), has F_i=1, and satisfies strict F_i<d_i/3 since singleton tree components are excluded by the matching augment argument in the small-excess note. Thus F=ΣF_i≤t+j/2=t+3, and obstruction requires equality throughout by parity. In particular every actual component is cyclic and has d_i=6.

For clarity, equality also implies that in each actual component a maximizing partition has only odd parts, each with ordinary boundary six, and every local erased L link crosses the partition. Indeed equality is needed in both 2F_i≤d_i+2j_i−2p_i and F_i≤p_i+1. Every proper ordinary K cut has size at least three: a cut of lower size cannot have two cyclic sides, and an acyclic nonempty side has cut at least three by cubicity. Thus any even part's term 2−b is strictly negative. The local numbers obey F_i=p_i+1=(6+2j_i+2)/4, and the crossing set X_i has size 2p_i−F_i=j_i/2.

If every overfull marked component has rank two, each erased L link has a marked bypass in its own component, distinct from the bypasses for other erased L links. In any actual component with j_i>0, these provide at least j_i distinct crossing edges outside L, more than |X_i|. This contradicts obstruction.

Otherwise choose one adjacent erasure in an overfull rank-at-least-three marked component. Its ordinary actual component has boundary six by the equality argument. The shore argument above ensures that the new ordinary residual has exactly the same actual components, so the identical componentwise score bound applies with the new erasures. Obstruction would again require equality, and all erased L links would cross the relevant local partition cuts of size six. An adjacent pair contradicts the matching property of the cyclic 6-cut about its center's odd part. This closes the t≥4 case.

The result is uniform in ordinary order and makes no claim at j≥7.
