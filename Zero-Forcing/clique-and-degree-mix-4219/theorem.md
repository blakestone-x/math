# Clique-rich minimum-degree-five graphs satisfy the full coefficient comparison

Let \(G\) have minimum degree at least five. Partition its vertices into disjoint clique blocks of sizes \(1,\ldots,5\); let \(v_j\) be the vertex count covered by blocks of size \(j\). With \(p=.58\) put
\[
a_1=p-p^5(5-4p),\quad a_2=p-(1-p)p^4-(2p-1)p^3(4-3p),\quad
a_3=p-\tfrac23(3p-1)p^3,\quad a_4=p-\tfrac34(4p-2)p^2,\quad a_5=p .
\]
If \(\sum_{j=1}^5 a_j v_j\ge .48n\), the ordinary and single-suppressed-actor Boyer comparisons hold at every rank, using [the universal .48 upper-band theorem](../universal-high-rank-degree-five-4217/theorem.md) and [4155](../uniform-degree-five-468-band-4155/theorem.md). For instance, each of the following packings suffices independently: at least 96% triangular coverage (83% if the residual graph has a perfect matching), at least 80% coverage by disjoint \(K_4\), or at least 44% by disjoint \(K_5\). No other structure is required on the remaining vertices. This remains a sufficient class.

Assign blue independently across blocks. A size-\(s\) clique chooses a uniform subset of \(b=\lfloor ps\rfloor\) or \(b+1\) blue positions, with probabilities \(1-\theta,\theta\), where \(\theta=ps-b\). Its marginal is \(p\). For any \(j\)-subset of the block, conditional on \(b'\) blue positions, the exact probability of \(x\) blue among the \(j\) is
\[
 \binom{b'}x\binom{s-b'}{j-x}/\binom s j.
\]
For all \(1\le j\le s\le5\) this two-point mixture has all-blue probability at most \(p^j\); hence this holds across arbitrary blocks by independence. We also use that among any \(j=4,5\) selected positions from external blocks, at most one is white with probability at most \(p^{j-1}(j-(j-1)p)\), the independent value. This is a small exact parameter verification: each external block contributes its selected count \(s'\), probability \(Z\) of zero white, and probability \(O\) of one white by the hypergeometric formula above. Combining blocks replaces \((Z,O)\) by \((ZZ',\,ZO'+OZ')\). Enumerate the sequences of positive selected counts summing to 4 or 5, each supported by an available host block size at most five. The accompanying exact checker verifies all 6,608 such profiles by integer cross products. This verifies the probability bound for every possible arrangement of the relevant neighbors; it is not a graph census.

Delete every blue vertex with fewer than two initially white neighbors. Any subset of the survivors fails: those two initially white neighbors stay white and no actor outside the seed can start. The same holds with suppression. A blue triangle actor can be deleted only in the two-blue branch and if all three selected neighbors outside its triangle are blue. Its survival is at least \(a_3\). A size-four clique actor is automatically safe with two initially blue there, or has one white there with three initially blue; the latter branch requires both of two chosen outside neighbors blue for deletion, giving \(a_4\). A size-five clique has at least two initially white vertices, giving \(a_5=p\). A paired blue actor conditioned on its mate white or blue uses respectively an all-blue four-neighbor event or an at-most-one-white four-neighbor event, giving \(a_2\); a singleton uses the five-neighbor bound, giving \(a_1\). The expected survivors are thus at least \(.48n\). Each fixed \(k\)-set is contained in the pre-deletion blue set with probability at most \(p^k\); Jensen for the real binomial coefficient extended by zero below \(k-1\) proves \(p^kF_k\ge\binom{.48n}{k}\).

In the middle gap \(.468<k/n<.48\), compare this to \(\binom{n-k}{k}\) with denominator base at most \(.532n\). The left Riemann lower bound using the decreasing integrand \(\log[(.48-v)/(.58(.532-v))]\) is its integral from 0 to \(k/n\), with minimum at an endpoint by concavity. At the two endpoint values \(R/250\) for \(R=117,120\), positivity is the exact integer test
\[
120^{120}(133-R)^{133-R}250^R>(120-R)^{120-R}133^{133}145^R.
\]
Thus the stronger endpoint-suppressed failed count holds. A suppressed actor can also be deleted in the proof; this loses power but not correctness. The earlier low-band and upper-band theorems complete all ranks.

Prior art: independent matching alterations in 4155, path conjecture of Boyer et al., German's split decomposition. The larger clique blocks and their exact regression are additional; no claim on configurations without the stated survival-profile condition.

## An irregular degree-mix corollary without any clique assumption

If \(n\ge500\) and at least \(.45n\) vertices have degree at least six, the full ordinary and arbitrary single-suppressed-actor comparisons hold. Let \(d=n-2\nu(G)\) be matching deficiency. The existing [4174 deficiency theorem](../irregular-degree-mix-4174/theorem.md) covers \(d\ge.0129n\). Otherwise use the edge/singleton partition of a maximum matching, still at \(p=.58\). A vertex of degree at least \(e\) has survival at least
\[
 m_e=p-(1-p)p^{e-1}-(2p-1)p^{e-2}[(e-1)-(e-2)p],\quad
 u_e=p-p^e[e-(e-1)p]
\]
if matched or unmatched, by [4174's pair conditioning](../irregular-degree-mix-4174/theorem.md). Take \(e=5,6\) as appropriate (for an unmatched degree-six vertex's six-neighbor test the edge/singleton bound there still applies). Here \(m_5=.4619182176,\ m_6=.503907880896\), and \(m_e-u_e\le m_5-u_5=.057821831424\). Thus the mean proportion surviving is at least \(m_5+.45(m_6-m_5)-.0129(m_5-u_5)>.48\). The identical middle comparison applies. This corollary does not assume any perfect matching or triangle density.
