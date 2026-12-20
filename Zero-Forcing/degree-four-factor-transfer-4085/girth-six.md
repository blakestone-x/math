# A degree-four factor with no cycles below six

**Theorem.** If a finite simple graph \(G\) has a spanning four-regular factor \(H\) of girth at least six, then ordinary and endpoint-rooted path comparisons hold through \(k\le .45n\). If \(H\) has a nonempty set \(W\) of size at most \(.45n\) giving every outside vertex two white witnesses, this extends to every rank on \(G\). In particular all ranks hold for bipartite four-regular graphs with no four-cycle (take \(G=H\) and use the confined-side fort of the [girth-seven companion](girth-seven.md), which relies on zero-or-two white neighbors and does not pass to arbitrary hosts). This complements girth seven's .46 result.

Use the same guard alteration as in the [girth-seven companion](girth-seven.md): delete \(C_0\) (blue vertices with zero white neighbors), keep guarded \(C_1\), and retain the larger side of a maximum cut on the nontrivial components of the graph induced by unguarded \(C_1\) vertices \(U\), deleting its isolates. Therefore keep at least half of the nonisolated \(U\) vertices in the total count; each blue retained vertex has at least two white factor neighbors.

Condition on \(v\) blue and its unique white neighbor \(w\). The 9 outward children of the other three blue neighbors are distinct, and none belongs to the original star; no adjacency from those children to an unexpected star vertex or to another outward child is possible, by the exclusions of cycles of lengths three, four and five. For each branch its blue neighbor lies in \(C_0\) exactly if all three children are blue; call it a candidate to be in \(U\) if exactly two are blue. Under Bernoulli-\(p\) the types on these three groups are independent, with probabilities \(A=p^3\) and \(B=3p^2(1-p)\), respectively. If no group is \(C_0\) and there is a candidate, choose any such candidate by a deterministic order. Its two blue children each have three other neighbors outside the exposed 14 positions. These other neighborhoods may intersect, but the two events that the two blue children are not \(C_0\) are decreasing on the unexposed Bernoulli states. Harris gives joint probability at least \((1-p^3)^2\), ensuring the candidate is in \(U\). Thus
\[
 \mu_6(p)=p-p^5-2p^4(1-p)\left(2(1-A)^3-(1-A)^2[(1-A)^3-(1-A-B)^3]\right)
\]
is a valid survivor density, by half-retention for nonisolated \(U\). This never assumes independence of depth-three branch variables.

For \(n\ge600\) the transfer in the [girth-seven companion](girth-seven.md) uses trim/fill and uniform Jensen. Here use rows \((r_{\min},r_{\max},p,m)\) equal to \((.31,.35,.44,.368),(.35,.40,.53,.414),(.40,.425,.57,.430),(.425,.45,.65,.452)\). The checker verifies all 140 rational intervals. The rooted endpoint correction, exact log bounds, and transfer are the same with \(\mu_6\).

For \(26\le n<600\) work directly with a uniform \(\ell\)-set. The 26 lower bound follows by expanding both sides of a fixed edge to depth two: the two disjoint ternary trees contain \(2(1+3+9)\) entries, since a repetition would give a cycle of length at most five. In the 14 known positions described above, the designated sole-white pattern fixes four blue in its five original star entries. If the nine other entries use \(j\) blue, no \(C_0\) patterns are counted by \(a_j=[z^j](1+3z+3z^2)^3\); \(b_j=[z^j](1+3z)^3\) counts those without any candidate. Their compatible samples number \(D_j=\binom{n-14}{\ell-4-j}\) per pattern. Given a deterministic candidate, the compatible samples making one specified blue child \(C_0\) number \(Q_j=\binom{n-17}{\ell-7-j}\), because the three relevant entries are distinct and outside the 14 known positions. The union bound thus leaves at least \(\max(0,D_j-2Q_j)\) samples with an unguarded candidate. Summing the four sole-white choices and the half-retention result gives
\[
 \mathbb E|T|\ge \frac{n}{\binom n\ell}
 \left(\binom{n-1}{\ell-1}-\binom{n-5}{\ell-5}
 -4\sum_j a_jD_j+2\sum_j(a_j-b_j)\max(0,D_j-2Q_j)\right).
\]
Uniform Jensen certifies 25,124 finite rooted parameter pairs with those four sample fractions; none needs an adaptive fraction. No graph census.

A nonempty 2-white-neighbor fort with \(|W|\le.45n\) compares all ranks above .45 directly by \(\binom{n-|W|}{k}\ge\binom{n-k}{k}\). The bipartite \(G=H\) result follows by the different zero-or-two fort of size below .395 in the companion. It survives only for hosts independently known to preserve that particular fort, not arbitrary added edges.

Sources and scope as in the [girth-seven companion](girth-seven.md). Run `node girth-six-check.cjs`. The internal audit checked conditioned Harris, the finite union bound and rooted scope; no external peer review or unrestricted claim.