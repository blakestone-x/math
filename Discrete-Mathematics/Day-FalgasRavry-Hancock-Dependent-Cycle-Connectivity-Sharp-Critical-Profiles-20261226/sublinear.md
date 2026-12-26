# Growing dependence range on cycles: universal lower critical profile

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [sublinear-prior-audit.md](sublinear-prior-audit.md), [sublinear-formal-audit.md](sublinear-formal-audit.md). Frozen pre-status SHA-256 1c716fbb48247156d8e252d3df93c65190da7f064e1b7cfc06fb44d2dd485e74. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion to exact fixed-k critical-window manuscript (Day–FalgasRavry–Hancock arXiv:1909.13771v2 §11.5 Problems11.20–11.22; journal Problem61 and higher-dependency questions). Preserve fixed-k law and proof unchanged; this is one extension within same program, no separate named-solve count or finite exact claim. Source k-independence: random edge sets at cyclic index distance >k independent, including independence of one interval from a union of separated intervals.

**Theorem.** For every integer sequence 1≤k_n=o(n) and p_n=1−c_n/n, with 0≤c_n≤C fixed bounded,
\[
f_{k_n,C_n}(p_n)=\min\{e^{-c_n/2},(1+c_n)e^{-c_n}\}
+O_C\bigl(\sqrt{k_n/n}\bigr).
\]
This includes the same universal lower crossover for unbounded sublinear dependence as for k=1. If k_n→∞ (in fact not necessarily sublinear), F_{k_n,C_n}(p_n)→1 uniformly for bounded c_n. Together with fixed-k theorem this says the maximal critical-window profile is given by the previously displayed function with k=k_n up to o(1) for any such sublinear sequence, by subsequence dichotomy. The count-law classification with bounded marks is asserted only for fixed k in previous manuscript.

**Proof.** Equal edge marginals q_n=1−p_n may be assumed without loss by independent marginal thinning/augmentation as previously justified. Write k=k_n, q=c_n/n, L=ceil sqrt(kn), so k/L≤sqrt(k/n), L/n≤sqrt(k/n)+1/n, and eventually L<n/2. Split cycle into retained consecutive edge intervals of length≤L separated by gaps of k edges, beginning with a k-edge gap. All retained intervals jointly independent. The number of discarded edges D≤k(n/L+2), hence P(any discarded edge closed)≤Dq and mean discarded closures exactly Dq. Both O_C(sqrt(k/n)) since k=o(n).

Let Y_B count closed edges in retained interval B; now do NOT discard large counts. The independent Y_B have support0..L, nonzero probability u_B≤|B|q. As established in parent §3, a categorical variable zero or one occurrence of a size-j mark j=1..L, with probabilities p_{Bj}=P(Y_B=j), has total variation distance ≤2u_B² from independent Poisson mark counts of these means. This error is dimension-independent, by comparing probabilities of all-zero, singleton, and two-or-more events. Product coupling across B and mapping to weighted size sum gives compound Poisson approximation
\[
d_{\rm TV}(\mathrm{Law}(S),\mathrm{Law}(\sum_{j=1}^L jP_j))
\le D q+2\sum_B u_B²\le Dq+2nLq².
\]
No condition on clusters within one interval. The P_j are independent Poisson with λ_j=∑_B p_{Bj}. Their weighted mean exactly c_n−Dq, since no block truncation. Add Dq to λ_1 by independent extra singleton Poisson, changing TV at most Dq, obtaining exact weighted mean c_n and uniform error O_C(sqrt(k/n)). This argument also verifies why the high-mark tail mean issue from the fixed-k theorem no longer matters: there is no bounded-mark assertion or deletion at high count.

The connectivity event S≤1 for compound Poisson has probability g=(1+λ_1)e^{-∑λ_j}. For x=λ_1, ∑_{j≥2}λ_j≤(c_n−x)/2, hence g≥(1+x)e^{-(c_n+x)/2}≥min(e^{-c_n/2},(1+c_n)e^{-c_n}), by log concavity in x∈[0,c_n] as before. This is true irrespective of L or possible jump sizes. TV error gives finite lower bound. Matching upper examples are independent all-singleton closures or independent adjacent-pair all-or-nothing closures (one singleton if n odd); both 1-independent hence k-independent. For c_n≤C their connectivity probabilities differ from the two limiting alternatives by O_C(1/n), by same independent binomial Poisson approximation and parity leftover. Choose smaller; completes two-sided estimate.

For maximal profile when k_n→∞, partition edges into disjoint consecutive groups of length≤min(k_n+1,n), each all-closed independently with probability q. Two k-distant edge sets cannot meet the same group (cyclic index distance of group members ≤k), so model valid. At most ceil(n/(k+1)) groups if k+1≤n, otherwise one. Union bound gives P(any closure)≤q(n/(k+1)+1)=O_C(1/(k+1)+1/n)→0. Thus F≥1−o(1), always ≤1. Fixed-k formula itself tends to1 uniformly as k→∞ for bounded c_n; for arbitrary mixed k_n, any subsequence has further either bounded fixed k or diverging k, proving F minus fixed-k formula at c_n→0. This does not claim relative connectivity errors in other p regimes. ∎

Optional simple scale caveat: for c_n→∞, lower profile always tends0 because independent edges are admissible; F tends0 whenever c_n/(k_n+1)→∞ and k_n=o(n), using independent cyclically spaced edges as in parent. No full maximal transition when c_n,k_n both divergent claimed.

Prior/source status exactly parent: source explicit question for varying dependence (finite exact), classic block Poisson prior fully credited, novel candidate only these extremal asymptotics. No additional public count; await independent cold review.
