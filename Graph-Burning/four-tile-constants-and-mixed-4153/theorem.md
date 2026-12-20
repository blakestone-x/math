# An improved linear cutoff and persistent width bound

For \(q\ge2\) bins of integer sizes at least \(L=12000q\) and total size \(m^2\), one can partition the lengths \(2u-1,\ 1\le u\le m\), among the bins with those exact sums. Consequently the Tan–Teh cutoff \(L_q\) is at most \(12000q\). For \(t=\lceil\sqrt n\rceil\), the least persistent reveal width on each path or cycle is at most \(320t\) and at most \(160t+O(1)\), for both reveal conventions. These are effective improvements over batch 4149, not the conjectured \(12q\) or the exact reveal width.

**Peel.** While the remaining index set is a complete prefix through \(s>200q\), assign \(2s-1\) to a largest residual bin. Its residual is at least \(s^2/q-2s+1>L\), so at the end all bins still have size at least \(L\) and all remaining indices are at most \(200q\).

Process residual bins in any order, reserving the last for conservation. With maximum available index \(j\) and current unfilled size \(g\), assign the largest available tile while \(g>9j/2\). Upon stopping, \(g\ge5j/2\), because either the bin just started with \(g\ge L\) and \(j\le200q\), or the previous maximum \(J\) gave \(g>9J/2-(2J-1)=5J/2+1\). Since there is a full untouched bin other than the current one, the unused mass is at least \(L\), hence \(j\ge\lceil\sqrt L\rceil\ge155\).

A finish will take at most four distinct unused indices, all at least \(j/4\). For its inductive verification, let \(h\) be the count of missing indices at most \(j\); none can have been taken by a largest-index move, and each was taken by an earlier finishing move at a maximum \(J\le4j\). When the maximum first fell to at most \(4j\), total unused mass was at most \(16j^2\). The number of subsequent previously completed bins is at most \(1+(16j^2-L)/L\): allow one partially filled bin from the initial instant to count without any charge, and deduct from the available mass at least \(L\) for a bin that is still untouched today. All other counted bins used at least \(L\) after the initial instant. If the instant is during initial peeling, the post-peel residual bound ensures the same charge. Thus
\[
 h\le\min(4q,64j^2/L)\le 16j/\sqrt{12000}<1461j/10000.
\]

Set \(c=\lceil j/4\rceil\). For any even \(R\) in \([33j/20,67j/20]\), let \(S=R/2+1\). The number of ordered solutions of \(u+v=S\) in \([c,j]^2\) is \(\min(S-2c+1,2j-S+1)\ge13j/40\), since \(c\le j/4+1\). Discard the diagonal and divide by two: at least \(13j/80-1/2\) disjoint unordered pairs. Each hole deletes at most one. Even after at most two additional exclusions an intact pair exists, as \((13/80-1461/10000)155-1/2>2\).

For even \(g\le67j/20\), this supplies one pair. For even \(g>67j/20\), write \(g=R_1+R_2\) with even \(R_\nu\) at distance at most one from \(g/2\). Both lie in \([33j/20,67j/20]\), because \(g/2>67j/40\), \(j/40>1\), and \(g/2\le9j/4\). Choose a pair for \(R_1\), then a pair for \(R_2\) excluding the two taken indices. For odd \(g\), choose one available odd length \(a\) in
\[
 [\max(2c-1,g-67j/20),\ \min(2j-1,g-33j/20)].
\]
The width is at least \(7j/20-1\) by all four endpoint differences and \(5j/2\le g\le9j/2\), so at least \(7j/40-3/2>h\) odd lengths qualify. Take a pair for \(g-a\) excluding the chosen index. This closes the induction. Fill the final bin by conservation and restore all initial peel assignments.

For path forests of total at most \(m^2\), pad a path to the square, use the exact odd tiling and project to the original path forest, as in Tan–Teh and batch 4149.

**Liminal width.** For \(t\ge320\) set \(r=\lfloor t/160\rfloor\), \(T=75t\), \(k=\lceil t^2/r\rceil\). Follow the virtual square proof of batch 4149 (endpoint padding for paths; first arc on a cycle then subdivide an edge outside it). All early midpoint exclusions are at most \(i(2T+7t)=157it<ik\) and at most \((157/160)t^2<n\). The square-cycle first tile leaves a gap of size \(t^2-2t+1\ge T\). The same cumulative revealed-or-burned count and legal midpoint choices apply. At reveal \(r\), all still-unburned real vertices are revealed, with at most \(r\) gaps of size at least \(T\ge12000r\). Apply the new exact partition lemma to the remaining prefix (including any peel it chooses), then project as in batch 4149. With \(r\ge t/320\), this proves \(k^*\le320t\), while \(k\le160t+O(1)\). For \(t<320\) use width \(n\le320t\).

**Prior art.** [Tan and Teh, A note on graph burning of path forests](https://dmtcs.episciences.org/13943), Theorem 1.3 and Conjecture 3.1, show \(L_q\ge(12-o(1))q\) and conjecture \(L_q\le12q\). Batch 4149 establishes the earlier \(10^6q\) and \(20000t\) bounds with three-tile finishes. The new ingredients are a balanced pair interval supporting two pairs per finish and subtracting the last untouched bin's mass in the hole accounting. The projection, online reveal counting, and asymptotic lower bounds are unchanged from 4149.


## Mixed paths and cycles: weaker size assumption

The [component-dependent theorem](../mixed-path-cycle-reveal-width-4150/theorem.md) also holds when every component has at least \(150t\) vertices instead of \(2000t\). If \(p\) is the number of path components (among \(q\) total), a uniform upper bound is \(2000(p+1)t\). In the lower-bound proof of 4150 only disjointness of the endpoint strips and the size of \(t\) are required; both hold in this range. For the upper bound, \(q\le t/150\), so the cutoff just proved gives unrestricted burning in \(t\) rounds because \(12000q\le80t\). Use width \(n\) if \(t<800\) or \(p>t/2000\); it satisfies the stated bound. Otherwise take
\[
 r=\lfloor t/400\rfloor,\qquad T=145t,\qquad k=\min(n,1000(p+1)t).
\]
If \(k=n\), again use the unrestricted schedule. In the remaining case \(rk\ge t^2\), since \(r\ge t/800\). The guarded-gap cost from 4150 is at most \(292pt+297it\) before early choice \(i<r\), including occupied, dummy, and burned vertices. This is less than \(ik\) and at most \(.8885t^2<n\), using \(p\le t/2000\) and \(r\le t/400\). On an untouched cycle any midpoint leaves at least \(150t-(2t-1)>T\) unused vertices. At full reveal the gap bins and untouched cycle bins have size at least \(T\), and \(12000(q+r)\le110t\), so the new lemma tiles all gaps. The rest of the argument is unchanged. The four-tile proof and the revised constants were independently checked internally.
