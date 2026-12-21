# Exact liminal reveal widths at order 81

For the cycle \(C_{81}\), the least width achieving its ordinary nine-round burning time is **20** under the persistent unburned-only rule and **21** under the persistent all-slots rule. These are exact finite widths, not a claim about leading constants. The setup and width monotonicity are as in [4199](../liminal-rule-transfer-4199/theorem.md). Square-time equality forces the final balls to form a circular tiling by \(1,3,\ldots,17\).

## Certificate common to both cases

The companion [bounds](bounds.md) and its code prove the all-slots result (width 20 adversary certificate, width 21 upper using a verified 40-clique cover) and the unburned-only lower (width 19). It remains to show width 20 suffices under the unburned-only rule. Every center in a compatible tiling is unburned when it is scheduled, by disjointness of the final balls.

## Width 20 under the unburned-only rule

Use \(T(w)\) for the possible third centers when the first is translated to 0 and the second is \(w\). For a compatible pair \((w,z)\), let \(U(w,z)\) be its possible fourth centers. The independent geometry replay assigns the five smaller tiles to the four circular gaps among the four largest tiles, in every one of the six cyclic orders rooted at the first tile. It certifies all 998 compatible pairs, 96 having singleton \(U\).

After a first reveal \(S\), fix any first center \(v\). The second-round revealed set \(R\) has exactly 40 distinct vertices, contains \(S\), and cannot newly include a neighbor of \(v\) not already in \(S\). For a compatible second center \(w\in R\), use \(F_3\) for the vertices burned before the third reveal (radius two at \(v\), radius one at \(w\)). For fixed \(w\) after translation, distinguish these cases.

1. **Hide every third option.** This is possible exactly when \(T(w)\cap R=\varnothing\) and \(|T(w)|+|F_3\setminus R|\le21\). The forbidden fresh positions are disjoint, since third candidates in compatible tilings are unburned.
2. **Expose some third option.** If \(F_3\not\subset R\), its unrevealed burned vertex remains unavailable at the third and fourth reveals. Then the fourth reveal exposes every as-yet-unseen unburned vertex, since before it only 21 vertices are unseen. Exposure of any compatible third option is therefore winning for the Arsonist. Otherwise \(F_3\subseteq R\), and the third reveal adds 20 new unburned vertices. Let \(X\) be the 21 positions still unseen. If a compatible third option \(z\notin X\) is ignited, Saboteur can prevent a viable fourth ignition exactly if \(U(w,z)=\{x\}\), \(x\in X\), and \(X\cap F_4=\varnothing\), where \(F_4\) is the union of the radius-three, radius-two and radius-one burned intervals for \(v,w,z\). These conditions let Saboteur hide \(x\) with its sole remaining withheld slot. If any fail, some viable fourth source is known. Once a viable fourth source is selected the fifth reveal exposes all remaining unseen unburned vertices, and a compatible tiling completes. Fourth decisions can depend on the chosen \(z\).

An immediate closure consequence in the second case is that if \(z\notin X\) is exposed, any third candidates adjacent to \(z\) must be exposed too: they belong to \(F_4\). Thus any cyclic contiguous component of \(T(w)\) containing an option with multiple fourth continuations must be wholly hidden. Regenerating this condition leaves only eight potentially exposable ordered pairs.

## Complete search and pruning

For every first set of size 20, tested up to rotation by including 0, a losing Saboteur position would require a legal containing second set \(R\) for **every** possible first ignition \(v\in S\). Each such \(R\) must defeat **every** viable \(w\in R\); after \(w\), the choice of \(X\) in the third round can depend on \(w\). The program searches this exact finite decision tree in reverse order using necessary pruning and the two conditions above.

For fixed \(R,w\) in Case 2, start with the forced-hidden options from closure and allowable hidden positions outside \(R\). When a singleton option \(z\) is forced exposed, force its unique fourth position hidden and forbid \(F_4\) from being hidden. When that fourth position cannot be hidden or \(F_4\) already contains a forced-hidden position, force \(z\) hidden. Branch on each remaining singleton option's hidden/exposed status. If none is undecided, any completion to exactly 21 hidden positions from the allowable set is valid. The search rejects a partial position only if its required and permitted sets conflict or have impossible cardinalities.

For partial second sets, forced-exposure/strong-option conflicts eliminate a pair of choices. If a viable \(w\) and one of its third options already lie in the partial set, \(F_3\) is forced into the eventual \(R\). If an \(F_3\) vertex can no longer enter \(R\), every third option is forbidden in \(R\), and the full hiding inequality must still have room for the permanently missing burned vertices. These are necessary conditions just proved. Complete second sets are accepted only after the exact third-set tests. For partial first sets, each pair is necessary in either first-choice order, and a neighbor that cannot be in the final first set cannot enter its completion to a second set after that first choice. The program tests second-set existence under those relaxations. Otherwise inclusion and exclusion branches exhaust all choices.

The replay eliminates all possible first sets: 2,780 first-set search nodes, 448,828 second-set nodes and 11,743 cached forced-set queries. Together with the width-19 obstruction this proves the unburned-only width exactly 20.

Run `node bounds-check.cjs` for the lower/upper certificates of the companion bounds, and `node check.cjs` for the width-20 decision. A separate internal reconstruction checked the fourth-round logic, all pruning conditions and the exact four-tile compatibility data. Both replays ran successfully. No external peer review.
