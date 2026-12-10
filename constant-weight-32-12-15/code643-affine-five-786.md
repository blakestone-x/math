# Five-deletion optimality of the 643-word code in its affine hull

Let $C$ be the 643-word constant-weight-15, distance-12 code in [the pinned certificate](code643.txt), and let $H$ be its binary affine hull. If a compatible code $C'\subset H$ contains at least 638 words of $C$, then $|C'|\le643$. Thus **no strict improvement is possible with at most five deletions** when all added words come from this fixed affine hull. The bound is local; it neither improves the known lower bound nor bounds codes outside this scope.

As in [batch 785](code643-affine-four-deletions-785.md), the affine hull has dimension 20 and its weight-15 layer contains 285,139 words. For $x\notin C$ in that layer, let $B(x)$ be the seed words at Hamming distance less than 12 from $x$. The number of such $x$ with 0 through 5 blockers is exactly $0,6,171,978,4065,10892$. Hence the relevant pool at deletion budget five is 16,112.

A set $X$ of proposed additions must be internally compatible. It can coexist with all seed words except those in $\bigcup_{x\in X}B(x)$. Consequently no improvement is possible unless this union has size at most five and strictly smaller than $|X|$. If $|X|>6$ is improving, any six of its elements already improve; checking additions through size six suffices. In the table below every listed set is compatible and has blocker union at most the budget.

| Deletion budget | 1 addition | 2 additions | 3 additions | 4 additions | 5 additions | 6 additions |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 5,220 | 22,714 | 3,327 | 31 | 0 | not needed |
| 5 | 16,112 | 223,827 | 131,232 | 6,376 | 46 | 0 |

Both enumerations check gains directly; aggregate counts alone would not exclude every smaller improving set. Each of the 46 five-addition sets blocks exactly five seed words and so yields a distinct neutral five-for-five move.

## Exhaustion

The [standalone checker](verify-code643-affine-five-786.cjs) uses a fixed sorting of the relevant candidates and examines each as the first member of a proposed set. To find the suffix candidates, it includes every later compatible candidate whose blocker count fits the remaining budget, and uses inverted lists on the root's blockers to handle candidates that require an overlap. For those, the actual overlap determines whether the union fits. This gives exactly all forward root pairs. The subsequent recursion maintains compatibility and the literal blocker union; it tests a fixed suffix order, so it neither loses nor double counts combinations. A second enumeration constructs the complete forward pair graph by explicit blocker-union tests and intersects the successor lists before updating the actual union at each node. It agrees at both budgets. [Reference replay](code643-affine-five-786.out).

From the certificate directory, run the checker with Node.js and the unchanged seed as its only input. No packages or external solver are needed. The result does not test six deletions from the original seed or additions outside $H$.

## Moves from the neutral neighbors

Starting from any of the 46 five-for-five neighbors, **a further exchange of at most two deletions cannot give an improvement** when all added words still lie in the original affine hull. This does not say that the enlarged region of all codes at distance seven from the original seed is closed; only the specified two-step paths are tested.

To exhaust these paths, regenerate the layer through seven original blockers. If an outside word has at most two blockers after one of the first-stage moves, it had at most seven before it: at most five original blockers could have disappeared, and new neighbors can only add blockers. For each neutral neighbor, subtract the five removed seed words from each original blocker list, then add its conflicts with the five incoming words. The five outgoing seed words also become eligible; the other old seed words and the five new incumbent words cannot be additions. As before, a larger improving set at budget two would have an improving three-element subset. Exhaust each candidate pool up to size three, checking compatibility and its exact current blocker union. Across the 46 searches there are 7,386 candidate appearances in total, at most 195 in any one search, 1,249 feasible compatible pairs and no feasible compatible triple; neither one nor two additions ever exceed their blocker union. The [separate checker](verify-code643-neutral-neighbors-786.cjs) and [output](code643-neutral-neighbors-786.out) reproduce these counts.
