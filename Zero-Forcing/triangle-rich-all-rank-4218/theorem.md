# Triangle-rich minimum-degree-five graphs satisfy the full coefficient comparison

Let \(G\) have minimum degree at least five. Partition its vertices into \(T\) vertices in disjoint triangles, \(M\) vertices in disjoint edges, and \(U\) singletons (the chosen edges and triangles are vertex-disjoint, not induced components). With \(p=.58\), put
\[
t=p-\tfrac23(3p-1)p^3,\quad m=p-(1-p)p^4-(2p-1)p^3(4-3p),\quad u=p-p^5(5-4p).
\]
If \(tT+mM+uU\ge .48n\), the ordinary and single-suppressed-actor Boyer coefficient comparisons hold at every rank, using [the universal .48 upper-band theorem](../universal-high-rank-degree-five-4217/theorem.md) and [4155](../uniform-degree-five-468-band-4155/theorem.md). For example \(T\ge .96n\) suffices with no condition on the rest, or \(T\ge.83n\) suffices if the residual graph has a perfect matching. This criterion does not settle arbitrary graphs at the remaining middle ranks.

Assign blue independently across blocks. For a triangle choose a uniformly random singleton blue with probability \(2-3p=.26\), or a uniformly random pair blue with probability \(3p-1=.74\). For a matched edge use BW, WB or BB with probabilities \(1-p,1-p,2p-1\), and for singletons use Bernoulli \(p\). All color marginals equal \(p\), and a specified subset of \(j\) positions is all blue with probability at most \(p^j\) by block independence, since the only nontrivial in-block two-position probabilities are \(2p-1\) and \((3p-1)/3\), both \(\le p^2\), and full triangle is never all blue.

We also use that among any \(j\ge4\) selected positions from external blocks, the probability of at most one white is at most \(p^{j-1}(j-(j-1)p)\), the product-measure value. Replace each whole or partial correlated block in turn by independent bits. For a pair with both-blue probability \(a\le p^2\), the increase is \((p^2-a)(P_1-P_0)\), where \(P_j\) is the probability of \(j\) whites among the other positions before replacement. This is nonnegative: if \(P_0>0\), the one-white to zero-white odds sum by block and have total at least \((j-2)(1-p)/p>1\); if \(P_0=0\) the inequality is trivial. For a full triangle the change is
\[
 [p^2(3-2p)-(3p-1)]P_0+p^3P_1.
\]
If \(P_0>0\) there is at least one external position and \(P_1/P_0\ge(1-p)/p\); the resulting coefficient \(p^2(4-3p)-(3p-1)>0\) at \(p=.58\). If \(P_0=0\) the claim again follows. The odds estimates hold because any independent bit contributes \((1-p)/p\), any unreplaced correlated pair with all-blue mass \(a>0\) contributes \(2(p-a)/a\ge2(1-p)/p\), and an unreplaced full triangle would already give \(P_0=0\).

Delete every blue vertex with fewer than two initially white neighbors. Any subset of the survivors fails: those two initially white neighbors stay white and no actor outside the seed can start. The same holds with suppression. A blue triangle actor can be deleted only in the two-blue branch and if all three selected neighbors outside its triangle are blue. Its survival is therefore at least \(t\). A paired blue actor conditioned on its mate white or blue uses respectively an all-blue four-neighbor event or an at-most-one-white four-neighbor event, giving \(m\); a singleton uses the five-neighbor bound, giving \(u\). The expected survivors are thus at least \(.48n\). Each fixed \(k\)-set is contained in the pre-deletion blue set with probability at most \(p^k\); Jensen for the real binomial coefficient extended by zero below \(k-1\) proves \(p^kF_k\ge\binom{.48n}{k}\).

In the middle gap \(.468<k/n<.48\), compare this to \(\binom{n-k}{k}\) with denominator base at most \(.532n\). The left Riemann lower bound using the decreasing integrand \(\log[(.48-v)/(.58(.532-v))]\) is its integral from 0 to \(k/n\), with minimum at an endpoint by concavity. At the two endpoint values \(R/250\) for \(R=117,120\), positivity is the exact integer test
\[
120^{120}(133-R)^{133-R}250^R>(120-R)^{120-R}133^{133}145^R.
\]
Thus the stronger endpoint-suppressed failed count holds. A suppressed actor can also be deleted in the proof; this loses power but not correctness. The earlier low-band and upper-band theorems complete all ranks.

Prior art: independent matching alterations in 4155, path conjecture of Boyer et al., German's split decomposition. The triangle block is additional; no claim on configurations without the stated survival-profile condition. Internal audit checked the outside-block replacement signs and exact endpoint integrals; run the companion checker.
