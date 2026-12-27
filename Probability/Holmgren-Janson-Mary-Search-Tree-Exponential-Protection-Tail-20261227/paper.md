# Exponential protection-number tails in all m-ary search trees via first/last birth bounds

Candidate manuscript, 27 December 2026. Independent review required. No first-priority assertion or exact logarithmic rate claim.

Primary C. Holmgren, S. Janson, *Fringe trees, Crump–Mode–Jagers branching processes and m-ary search trees*, Probability Surveys14 (2017),53–154, arXiv:1601.03691 https://arxiv.org/pdf/1601.03691. Direct §§7.2,10.1, specifically after Thm10.7 (physical arXiv p60; published PDF https://uu.diva-portal.org/smash/get/diva2%3A1160075/FULLTEXT01.pdf#page=64), explicitly conjectures exponential decay of limiting protection/rank probabilities \(P_k(m)\) for \(m\ge3\) after noting binary result. The exact statement uses internal nodes only: protection number/minimum distance from a node to a descendant **internal leaf** (no internal children), not depth or maximum height. Their Theorems 5.14,10.1 and §7.2 supply the independently exponential-aged CMJ fringe law and almost sure empirical rank distribution. We use those as prior.

Binary exponential upper tail already due to M. Bóna and B. Pittel, *On a random search tree: asymptotic enumeration of vertices by distance from leaves*, Adv. Appl. Probab.49 (2017), arXiv:1412.2796, direct https://arxiv.org/abs/1412.2796. No claim binary upper is new. We give exact all-k two-sided exponential estimates for every fixed m≥2 including the missing m≥3, with explicit transform-rate optimization and a general nonsterile CMJ criterion. This answers the stated exponential decay question in the strong sense \(P_k(m)=\exp(-\Theta_m(k))\); we do not establish existence/value of a single asymptotic log slope. The same first/last birth argument is based on standard branching random walk first moments, not a claim of novelty for those methods.

## 1. General CMJ bound

Consider a continuous-time genealogical process started from one existing root at time zero. Every node independently has an identically distributed reproduction point process \((\xi_i)_{1\le i\le N}\), where \(1\le N<\infty\) a.s., \(0<\xi_i<\infty\) a.s., birth delays relative to the parent's birth. Sibling birth delays may be dependent. Assume local finiteness in time (nonexplosion), and let
\[
M(s)=E\sum_{i=1}^N e^{-s\xi_i}.
\]
At independent exponential age \(\tau\sim\mathrm{Exp}(\alpha)\), \(\alpha>0\), write R for the protection number of the root of the tree of already born nodes. If there exists \(\theta>\alpha\) with \(M(\theta)<1\), and some \(\gamma>0\) with \(M(-\gamma)<\infty\), then for all integers k≥0,
\[
\boxed{\quad M(-\gamma)^{-\alpha k/\gamma}\ \le\
P(R\ge k)\ \le\ M(\theta)^{\alpha k/\theta} .\quad}
\tag{1}
\]
In particular the tail has two-sided exponential order. The upper only requires the positive-transform condition, and holds even with sterile nodes (possibly extinct tree); the lower requires no sterile nodes and finite negative transform. In the nonsterile case under the hypotheses \(M(-\gamma)>1\) because positive birth ages, so both rates nontrivial. If the model has Malthusian rate α with \(M(\alpha)=1\), then automatically \(M(\theta)<1\) for every θ>α (positive reproduction times and nonzero reproduction mass). The criterion is useful more generally without assuming α is Malthusian, provided the exponential-aged tree is the object of interest.

**Proof.** In the entire eventual genealogical tree, write \(|v|=k\) for generation k and \(B_v\) for its birth time (root birth time 0). Iterating conditional expectation over the independent reproduction processes gives the exact identity
\[
E\sum_{|v|=k} e^{-s B_v}=M(s)^k
\tag{2}
\]
whenever M(s) finite. Sibling correlations irrelevant: at every generation sum over parents and factor the expected reproductive transform of each parent, independent of its own birth time and previous generation. The eventual number of individuals at generation k is a.s. finite and nonzero under 1≤N<∞. For sterile nodes in upper bound use maximum over empty set zero in the exponential form.

Let \(b_k=\min_{|v|=k}B_v\) and \(d_k=\max_{|v|=k}B_v\) in the nonsterile case. Protection \(R\ge k\) at any finite time t implies there exists a generation k node (at least one path of length k). Conversely if **every** eventual generation k node has been born by t, every node of depth<k is born and has a born child: follow at least one descendant to level k using nonsterility. Therefore root has no born leaf shallower than k. This direction is robust against later births: once the whole generation k is born the property persists, whereas rank at an arbitrary prior time need not be monotone (a new internal child can introduce a shallow leaf). We use only these inclusions:
\[
P(\tau\ge d_k)\le P(R\ge k)\le P(\tau\ge b_k).
\]
Integrating over the independent exponential age gives the bounds \(Ee^{-\alpha d_k}\), \(Ee^{-\alpha b_k}\), respectively. For θ>α,
\[
e^{-\alpha b_k}
=\left(\max_{|v|=k}e^{-\theta B_v}\right)^{\alpha/\theta}
\le \left(\sum_{|v|=k}e^{-\theta B_v}\right)^{\alpha/\theta}.
\]
Concavity of z↦\(z^{\alpha/\theta}\), Jensen and (2) yield exactly the upper in (1). If generation k empty, set \(e^{-\alpha b_k}=0\); the proof still applies. Similarly for γ>0,
\[
e^{-\alpha d_k}
=\left(\max_{|v|=k}e^{\gamma B_v}\right)^{-\alpha/\gamma}
\ge \left(\sum_{|v|=k}e^{\gamma B_v}\right)^{-\alpha/\gamma}.
\]
Convexity of \(z^{-\alpha/\gamma}\) on (0,∞), Jensen and (2) yield lower in (1). The sum is positive and has finite expectation, so Jensen is legitimate, even if its inverse moment were initially unknown; in fact sum≥1 so inverse ≤1. The proof is exact for all k, including k=0. □

## 2. Source m-ary search tree: correct internal reproduction

An internal node is born when it acquires its first key. As in Holmgren–Janson §7.2 physical pp43–44, it must acquire its remaining \(m-2\) keys at independent waiting times \(Y_j\sim\mathrm{Exp}(j)\) for j=2,...,m−1 before becoming fertile. Write \(S=\sum_{j=2}^{m-1}Y_j\), empty sum for m=2. After fertility, the m empty gap children acquire their first key at independent \(X_i\sim\mathrm{Exp}(1)\), independent of S. Thus the internal child birth delays are \(\xi_i=S+X_i\), i=1,...,m. They share S, so are not independent siblings, but node reproduction iid and (2) applies. Every node eventually has exactly m internal children. The process is nonexplosive: total insertion gaps (keys+1) form the linear-rate Yule process starting from two gaps as source §7.2; each arrival inserts one key and gives one additional gap. This pure birth process has divergent sum of mean waiting times and is nonexplosive (or direct Yule distribution). The Malthusian parameter is 1 since
\[
M_m(s)=m E e^{-sS} E e^{-sX_1}
=\frac{m!}{\prod_{j=1}^{m-1}(j+s)},\quad s>-1,\qquad M_m(1)=1 .
\tag{3}
\]
This is exactly source equations (7.2),(7.14). Source Theorem7.10 or §7.2 together with 5.14 identifies asymptotic fringe tree \(\mathcal T_\tau\) of a uniformly sampled **internal** node as this process stopped at independently \(\mathrm{Exp}(1)\) age. Theorem10.1 and (10.11)–(10.13) state that
\[
P_k(m)=P(R_0(\mathcal T_\tau)\ge k)
=\lim_{n\to\infty}\frac{\#\{\text{internal nodes in }T_n
\text{ with rank }\ge k\}}{|T_n|}\quad\text{a.s.}
\]
for each fixed k (do not interchange k,n). The conditional age law for internal nodes is obtained from the internal CMJ model, not assuming that unconditioned external fringe tree at exponential age always has an internal root. The first key is already present at time zero in §7.2. Alternatively source Theorem7.10 gives finite key-count mixture \(P(K=k)=2/[(k+1)(k+2)]\), k≥1 (different notation K from protection index), which is consistent with the same fringe law.

Applying (1) with α=1 and (3) yields for every m≥2, k≥0, θ>1, γ∈(0,1),
\[
\left(\frac{m!}{\prod_{j=1}^{m-1}(j-\gamma)}\right)^{-k/\gamma}
\le P_k(m)\le
\left(\frac{m!}{\prod_{j=1}^{m-1}(j+\theta)}\right)^{k/\theta}.
\tag{4}
\]
For example choose θ=2 and γ=1/2 to obtain an especially simple explicit pair:
\[
\boxed{\quad
\left(\frac{\Gamma(m-1/2)}{\sqrt\pi\,m!}\right)^{2k}
\le P_k(m)\le
\left(\frac{2}{m+1}\right)^{k/2}.
\quad}
\tag{5}
\]
Both bases lie strictly between zero and one, establishing source conjecture for every fixed m≥3 with no asymptotic remainder constants. For θ=2, \(M_m(2)=m!/(3\cdots(m+1))=2/(m+1)\); for γ=1/2, product \(1/2\cdot3/2\cdots(m-3/2)=\Gamma(m-1/2)/\sqrt\pi\), giving the stated lower. These bounds also imply exponential tail of the full limiting internal-node rank law (and a finite exponential moment in some interval), not automatically matching point probability \(P_k-P_{k+1}\) from below. We make no stronger assertion of point-mass exponential lower.

For the strongest bounds of this transform method, define
\[
a_m=\sup_{\theta>1}\frac{-\log M_m(\theta)}{\theta},
\qquad
b_m=\inf_{0<\gamma<1}\frac{\log M_m(-\gamma)}{\gamma}.
\]
Both are positive and finite; for a_m, at θ↓1 and θ→∞ the expression tends to zero (M(1)=1; \(-\log M(\theta)=O_m(\log\theta)\) for large θ), so the positive maximum attained inside. For b_m the expression diverges as γ↓0 because M(0)=m≥2 and as γ↑1 because the factor j=1 denominator tends to zero; hence finite positive interior minimum. In particular
\[
e^{-b_m k}\le P_k(m)\le e^{-a_m k}.
\tag{6}
\]
These are explicit branching-transform speed bounds; they are not asserted equal. In fact they correspond to standard minimum/maximum BRW birth-time speed variational expressions. We only use (2) and Jensen, not any unverified large-deviation theorem about extreme births.

## 3. Consequence for finite growing tree root (prior-aware, not separate named result)

A related check illustrates the distinction between the empirical fringe tail and actual root rank. In the continuous internal CMJ tree at deterministic t, the root rank is sandwiched for all real times by the first/last birth thresholds used above, without requiring rank monotonicity. For any fixed \(a<a_m\), choose θ>1 with \(-\log M_m(\theta)/\theta>a\). Then \(P(b_k\le ak)\le e^{\theta ak}M_m(\theta)^k\), exponentially summable in k. Similarly for any \(b>b_m\), choose γ with \(\log M_m(-\gamma)/\gamma<b\); \(P(d_k>bk)\le e^{-\gamma bk} M_m(-\gamma)^k\), exponentially summable. Borel–Cantelli gives almost surely for all large k, \(b_k>ak\) and \(d_k\le bk\). Consequently for all large t, root rank between \(t/b-O(1)\) and \(t/a+O(1)\), as is tree maximum rank (above by total height and below by root rank). At the random insertion time τ_n of n keys, the Yule gap count has rates j+1; equivalently insertion time is sum of independent exponential waiting times with means 1/(j+1), j=1,...,n−1. Centered sum converges a.s. since variances summable, so τ_n/log n→1 a.s. under the natural continuous insertion coupling. It follows \(\liminf R_0(T_n)/\log n\ge1/b_m\) and \(\limsup \max_v R_v(T_n)/\log n\le1/a_m\) a.s. by choosing increasing a↑a_m, decreasing b↓b_m on a countable deterministic sequence. This is a basic same-method consequence, with classical height/fill-up-level results (Devroye, *On the height of random m-ary search trees*, Random Struct. Algorithms1(1990),191–203, DOI10.1002/rsa.3240010206) acknowledged; not claiming new height asymptotic or exact finite-tree maximal protection constant. The source named result remains the full limiting typical-node exponential tail (4)–(6).

## 4. Priority and limits

Primary source direct arXiv late §10.1 and published author/institutional PDF confirm the exponential-decay conjecture for m≥3. Binary case explicitly prior. Conventional focused exact-source searches found the original conjecture, known binary result and fixed-k protected-node CLTs, and 2024 generic simply-generated-tree maximum protection work (Heuberger–Selkirk–Wagner, Combin. Probab. Comput.33,518–553, https://doi.org/10.1017/S0963548324000099), not the exact m-ary search-tree all-k fringe tail. Simply-generated trees are a distinct model. Existing live repo exact ID 1601.03691 and related title queries returned no competing result before work; later check remains provisional. No novelty certification from absent search. No inference that exact rate \(-k^{-1}\log P_k\) converges, no claimed sharp tail prefactor, point-probability lower, or solution to separately named maximum protection conjectures. General criterion (1) only in stated nonexplosive iid reproduction model.
