# 2152 independent mathematical review: PASS

Scope: whole diameter graph one simple cycle, length 7, 9 or 11, arbitrary compatible isolates, no attached edges. Double richness forces a regular active polygon with all its near-diameter legs at the second distance. Four-rank conclusion uses 2099, not an exclusion of double richness for regular polygons.

SHA-256, ordered as for the LF-terminated sha256sum manifest:

    1d00ca80ae2926a5cf0b36169c9d9d51d04a7bf6f2b65f4585e552a08ccb4c88  theorem.md
    c51661bc464f0d6de815da07ae81b9eeba1931cb6c0a7798b59285695400e46d  verify.py
    e41e7fb34895234f901bbecba233e73a28b529c68839b306ceb4990ae61ff7eb  replay.txt
    manifest ddd2aca5ed21dca68f634e36a837c12485d9d59d87a20c5132198372740121d4

* I verified the inherited domains: 2112 applies in the one- and two-missing cases because a unit leg survives and the diameter endpoints are strictly convex; 2117 uses the second distance of the whole set. For four or more cuts, 2107 gives (1) and 2151 **V2** propagates the common angle along unit components containing a value two. This uses precisely its conclusion and elementary contact identities, not a continuation of its strict-case normalization into equality.
* At either end of a populated plateau the unit flank's opposite endpoint is strictly between $d$ and one by 2107; the same flank therefore also forbids every single. Its forbidden endpoint is on the exterior side, not the inner junction. The remaining opposite endpoint is below $d$, hence the two end contributions are $-1$ each after subtracting one. There can be only one positive block. At an exterior angle on an edge of length $d$, the only possible positive term is a double-paying single. Recomputing the comparison at the two trial angles gives the first sign from $D\cos(2\theta-\epsilon)<\cos\theta$ and the second from $(F(\theta,2\theta)-p)/p=\cos(2\theta)/\cos\theta>\rho$. Thus $2f<\gamma<2\theta$. Across the next missing edge, $s\ge x$ and $J_s(\gamma-f)>J_s(f)\ge\delta$, including $s=x$. Across a unit edge, $s<x$ and $J_s(\gamma-f)<\delta$ by the stated rational bounds. The two exterior angles cannot belong to any other component carrying a value two, so charging them is not double counting.
* At $h=11,l=8$, the complementary triple is consecutive even across the cyclic seam. I rederived the three complex phases; the middle term has the negative sign, yielding $a=c$ by the imaginary part and $b>a$ by the real part. Each inner cut then costs a separate short join, on top of the two exterior debits. An independent ternary enumeration (unit/$d$/short) over all words with at least four cuts and a block of length at least six gave 0,144,4224 labeled possibilities respectively; imposing the exterior debit leaves only 44 decorations of 11 masks, all with **both** internal cuts at $d$, contradicting the closure test. The supplied isolated-mode rational and binary-mask replay matched byte for byte.

This is an internal mathematical audit, not external peer review.
