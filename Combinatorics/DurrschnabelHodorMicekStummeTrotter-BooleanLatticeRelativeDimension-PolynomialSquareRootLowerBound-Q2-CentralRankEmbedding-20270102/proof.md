# A polynomial lower bound on the relative dimension of the Boolean lattice

Blake Stone — January 2, 2027.

## Abstract

The relative dimension of the Boolean lattice \(\mathcal B_n\) on the subsets of \([n]\) satisfies
\[
                      \operatorname{rdim}(\mathcal B_n)\ge c\sqrt n
\]
for a positive absolute constant \(c\) and every sufficiently large \(n\). Dürrschnabel, Hodor, Micek, Stumme and Trotter (2026) introduced this parameter, proved a lower bound of order \(\log\log n/\log\log\log n\) for \(\mathcal B_n\), and asked in Question 2 for its asymptotic behavior. We improve the lower bound from that iterated-logarithmic scale to a polynomial scale. The argument uses a sparse labeled height-two counting construction, followed by a random rank-balanced embedding in the middle of the Boolean lattice. The embedding transfers an average-frequency lower bound without requiring relative dimension to be monotone under taking subposets, a property it does not have. The known linear upper bound remains the best upper bound asserted here; the exact asymptotic order is open.

## 1. Source and definitions

The direct source is [D] D. Dürrschnabel, J. Hodor, P. Micek, G. Stumme and W. T. Trotter, *Relative Dimension of Posets*, arXiv:2609.05166v1, 4 September 2026, https://arxiv.org/html/2609.05166v1 . In §1.4 they define the relative frequency of a local realizer as the total number of occurrences of poset elements divided by the number of elements. Its minimum is the relative dimension. More precisely, a partial linear extension (PLE) is a linear extension of an induced subposet. A local realizer is a family of PLEs in which every pair occurs together at least once, and for two incomparable elements both orders occur in some PLEs. All comparable pairs necessarily occur in the order prescribed by the poset. This agrees with [D, §1.3], including pair coverage. For a nonempty poset \(P\),
\[
    \operatorname{rdim}(P)
       =\frac{1}{|P|}\min_{\mathcal L}\sum_{L\in\mathcal L}|L|.
\]
We may delete empty PLEs and redundant repeated PLEs. The ordinary dimension is the least number of full linear extensions in a realizer, and the local dimension minimizes the maximum element frequency instead of its average. We do not identify these parameters.

[D, Theorem 5 and proof in §3.4] proves unboundedness of relative dimension on Boolean lattices, explicitly yielding
\[
 \operatorname{rdim}(\mathcal B_n)
       \ge c_0\frac{\log\log n}{\log\log\log n},\qquad
 \operatorname{rdim}(\mathcal B_n)\le (2n+1)/3.
\]
Their lower mechanism deletes high-frequency elements and applies a dense-set Boolean-algebra theorem. Their §4 Question 2 asks for the asymptotic behavior. We retain their upper bound but bypass their lower mechanism by transferring a labeled counting lower bound in expectation through a randomized induced embedding.

## 2. Counting occurrence-cost local realizers

All logarithms in the counting argument may be taken to base two. On a fixed labeled ground set of \(v\) elements, the number of different posets admitting a local realizer of total occurrence cost at most \(T\), for an integer \(T\ge0\), is at most
\[
                    \sum_{j=0}^{T}(2v)^j\le 2(2v)^T
                       \quad(v\ge1).
\tag{1}
\]
Indeed choose any ordering of the nonempty PLEs and concatenate their ordered vertex lists; after each listed vertex attach one bit indicating whether this is the end of its PLE. A cost-\(j\) concatenation is a word of length \(j\) over an alphabet of \(2v\) symbols. Some words are not valid, which only enlarges the bound. A valid local-realizer word determines its poset: by pair coverage, \(x\le y\) for distinct \(x,y\) holds exactly when all PLEs containing both place \(x\) before \(y\). Thus the same word cannot witness two different posets. This is the standard local-realizer encoding principle (see [D, introduction and §3.3] and [L] below); the sum bound concerns total cost, not a maximum frequency.

Fix \(d\) and \(k\) with \(2\le k<d\), and let \(M=\binom dk\). On labeled sets \(A=\{a_1,\ldots,a_d\}\) and \(B=\{b_1,\ldots,b_d\}\), take the height-two posets \(P\) determined by \(d\) distinct \(k\)-subsets \(S_j\subset[d]\), by declaring
\[
                 a_i<b_j\ \Longleftrightarrow\ i\in S_j.
\tag{2}
\]
Both labeled parts are antichains, no other strict comparabilities occur, and this is a poset by transitivity (there are no strict chains of length three). The maximum side has no repeated neighborhoods. There are exactly \((M)_d=M(M-1)\cdots(M-d+1)\) different labeled posets of this form when \(M\ge d\). Distinct labeled lists give distinct order relations; no identification under isomorphism is made. A label \(a_i\) may have no neighbors, which does not affect the assertions.

Assume \(k=\Theta(\sqrt d)\) with a fixed positive constant factor. For all sufficiently large \(d\), \(M\ge2d\), and
\[
 \begin{aligned}
 \log_2 (M)_d
    &\ge d(\log_2 M-1)\\
    &\ge d k\log_2(d/k)-d
      =(\tfrac12+o(1))dk\log_2d .
 \end{aligned}
\tag{3}
\]
Here \(\binom dk\ge(d/k)^k\): each quotient \((d-i)/(k-i)\), \(0\le i<k\), is at least \(d/k\). Applying (1) with \(v=2d\), \(T=\lfloor dk/4\rfloor\), the logarithm of the bound for cost at most \(T\) is at most \(1+T\log_2(4d)=(\tfrac14+o(1))dk\log_2d\), strictly smaller than (3). Thus there is a labeled poset of the form (2) with every local realizer of total cost greater than \(T\). In particular, for some \(P=P_{d,k}\),
\[
                    \operatorname{rdim}(P)\ge k/9
\tag{4}
\]
for all sufficiently large \(d\). The harmless constant \(1/9\) allows the floor; the asymptotic comparison would in fact give a larger constant. The key point is a linear-in-\(k\) lower bound on average frequency.

Every poset of the form (2) embeds as an induced subposet of \(\mathcal B_d\) by
\[
                        a_i\mapsto\{i\},\qquad
                        b_j\mapsto S_j.
\tag{5}
\]
Since \(k\ge2\), upper and lower images are distinct and no upper image is a subset of a lower one. Within either part, equal ranks and distinctness give incomparability. Cross comparability is precisely (2). This induced embedding has all ranks equal to either \(1\) or \(k\).

## 3. A central-rank averaging lemma

The following principle avoids the invalid inference of monotonicity for relative dimension.

Let \(P\) be any nonempty poset with a fixed induced embedding into \(\mathcal B_d\), where \(d\le n/3\). Suppose all image ranks are at most \(K\le 2\sqrt n\). There is an absolute constant \(C\) such that, for all sufficiently large \(n\),
\[
                          \operatorname{rdim}(P)
                            \le C\,\operatorname{rdim}(\mathcal B_n).
\tag{6}
\]
Here the bound is uniform over the poset and its embedding in the stated rank range. Versions with any fixed constant times \(\sqrt n\) have constants depending only on that factor.

To prove this, choose a uniform random injection \(\iota:[d]\to[n]\). Independently choose an integer \(R\) uniformly in
\[
       I_n=\{\lfloor n/2\rfloor-\lfloor\sqrt n\rfloor,\ldots,
                                      \lfloor n/2\rfloor\}.
\]
Conditional on \(\iota\) and \(R\), choose a uniform \(R\)-element set \(Z\) from \([n]\setminus\iota([d])\). This is feasible: for sufficiently large \(n\), \(R\ge0\) and \(R\le n/2\le n-d\). The random map
\[
                         S\longmapsto Z\cup\iota(S)
\tag{7}
\]
is an induced order embedding on every subset of \([d]\), since the base \(Z\) is fixed in the map and disjoint from the injection image. In particular it restricts to an induced embedding \(\phi:P\to\mathcal B_n\).

Fix one image subset \(S\subseteq[d]\) of rank \(s\le K\). Conditional on \(R\), the distribution of \(Z\cup\iota(S)\) is invariant under all coordinate permutations of \([n]\), and its rank is exactly \(R+s\). Thus it is uniform over that rank. Unconditionally, for any \(X\subseteq[n]\),
\[
 \mathbb P\{Z\cup\iota(S)=X\}
    =\begin{cases}
       (|I_n|\binom n{|X|})^{-1}, & |X|-s\in I_n,\\
       0,&\text{otherwise}.
      \end{cases}
\tag{8}
\]
If the first case occurs, its rank lies in the fixed central window
\[
                  \big||X|-n/2\big|\le 2\sqrt n+1.
\]
There is an absolute \(c_1>0\) with
\[
               \binom nr\ge c_1\, 2^n/\sqrt n
               \quad\text{for } |r-n/2|\le 2\sqrt n+1
\tag{9}
\]
for all sufficiently large \(n\). For completeness, the central coefficient is \(\sim 2^n\sqrt{2/(\pi n)}\) by Stirling. Moving \(O(\sqrt n)\) integral steps away from the center multiplies it by ratios \((n-r)/(r+1)\) (or their symmetric counterparts) each at least \(1-C_0/\sqrt n\) in this window for an absolute \(C_0\); their product over at most \(2\sqrt n+2\) steps is bounded below by a positive absolute constant. This gives (9) directly, including odd \(n\).

Since \(|I_n|=1+\lfloor\sqrt n\rfloor\ge\sqrt n\), equations (8)–(9) imply
\[
                            \mathbb P\{\phi(x)=X\}
                              \le c_1^{-1}2^{-n}
                    \quad(x\in P,\ X\subseteq[n]).
\tag{10}
\]
This is a pointwise domination, not merely an assertion about the mean rank.

Let \(\mathcal L\) be any local realizer of \(\mathcal B_n\), and let \(c(X)\) be the number of its PLEs containing \(X\). Restrict every PLE to \(\phi(P)\), omitting empty restrictions and deduplicating if necessary. Because (7) is an induced order embedding, the resulting family is a local realizer of \(\phi(P)\): every pair retains its original covering witnesses and both reversal witnesses for incomparable pairs. Its total cost is at most \(\sum_{x\in P}c(\phi(x))\). Hence for every embedding outcome
\[
               |P|\,\operatorname{rdim}(P)
                    \le\sum_{x\in P} c(\phi(x)).
\]
Now average and use the marginal domination (10). No independence among different image vertices is required:
\[
 \begin{aligned}
 |P|\,\operatorname{rdim}(P)
  &\le \sum_{x\in P}\sum_{X\subseteq[n]}c(X)
                                     \mathbb P\{\phi(x)=X\}\\
  &\le |P|\,c_1^{-1}2^{-n}\sum_{X\subseteq[n]}c(X)\\
  &=|P|\,c_1^{-1}2^{-n}\sum_{L\in\mathcal L}|L|.
 \end{aligned}
\tag{11}
\]
Choose \(\mathcal L\) optimal (an optimum exists, since only finitely many PLEs are possible). Cancel \(|P|\) and recall \(|\mathcal B_n|=2^n\). This proves (6) with \(C=c_1^{-1}\). The proof deliberately uses an embedding distribution and expected total restriction cost: a single induced subposet alone does not give (6).

## 4. The lower bound for \(\mathcal B_n\)

For every sufficiently large \(n\) take
\[
                   d=\lfloor n/3\rfloor,\qquad
                   k=\lfloor\sqrt n\rfloor.
\]
Then \(k=\Theta(\sqrt d)\), \(2\le k<d\), and the poset \(P_{d,k}\) from §2 exists. Its embedding (5) has all ranks at most \(k\le\sqrt n\), so §3 applies. Combining (4) and (6) proves
\[
               \operatorname{rdim}(\mathcal B_n)
                       \ge c_1\,\operatorname{rdim}(P_{d,k})
                       \ge c_1 k/9
                       \ge (c_1/18)\sqrt n.
\tag{12}
\]
This is the claimed positive universal constant. In particular it upgrades the earlier iterated-logarithmic lower bound in [D] to a polynomial lower bound. The known upper bound \((2n+1)/3\) still leaves a gap.

Because \(\operatorname{rdim}(P)\le\operatorname{ldim}(P)\) always, (12) also supplies a square-root lower for local dimension; however the stronger pre-existing local-dimension lower bound \(\Omega(n/\log n)\) is already known and is not improved here.

## 5. Scope and a stopped upper-bound mechanism

One might try to use the concentration of uniform Boolean ranks together with ordinary-dimension bounds for nearby layers to prove a matching upper estimate. That route does not follow from the established ordinary-dimension theorem: Brightwell, Kierstead, Kostochka and Trotter, *The dimension of suborders of the Boolean lattice* (1994), give an \(O(k^2\log n)\) bound for layers whose ranks differ by \(k\), not an \(O(k\log n)\) bound when the rank gap grows. At the natural middle width \(\sqrt n\) this estimate already exceeds the trivial linear bound. No sublinear upper is asserted here.

Precise antecedents: [D] above, actual §§1.3–1.4, Theorems 3 and 5, §3.4 and §4 Question 2 read directly. [L] D. Lewis, *The local dimension of suborders of the Boolean lattice*, arXiv:2001.08628, improves the counting lower bound for maximum local dimension and analyzes pairs of Boolean layers. The standard cost encoding (1) is not itself new. The contribution here is its fixed-sparse-degree application on distinctly labeled incidence neighborhoods and, especially, the central-rank averaging transfer (6), which yields the stronger average-frequency lower bound in a setting that is not induced-subposet monotone. We neither claim an improvement to ordinary or local dimension, nor an exact asymptotic for relative dimension, nor answers to the source's other open questions.

Independent cold verification and final current prior receipts pending.

## 6. Verification and prior receipts

The actual [D] v1 paper was reopened at its full text on January 2, 2027, including the exact average-frequency definition, nonmonotonicity example, Theorem 5 and its lower proof, and the original §4 Question 2. A broad title sweep at 07:58 UTC of the current external raw corpora (14,045 WRS and 5,362 AIRR records) found no matching relative-dimension paper. Current searches identified [D] and a recent answer to its separate block-relative-dimension Question 4, not to the Boolean lattice Question 2. The canonical repository tree at 32572dd3 was checked by the Director for Dürrschnabel, relative dimension, Boolean relative and 2609.05166 aliases and was clear. This is scoped prior screening, not exhaustive priority adjudication.

The Director, independent prior reviewer, and independent discovery reviewer each cold reconstructed the full 13,043-byte mathematical core: the labeled word injectivity, distinct-neighborhood sparse count, random injection with disjoint common base, permutation invariant exact conditional rank uniformity, Stirling central mass lower, pointwise marginal bound and expected restriction cost (without induced-subposet monotonicity). All found no gap. The proof is frozen after these receipts.
