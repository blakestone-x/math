# The exact logarithmic prefactor for finite separable derangements

**Theorem.** Let \(q_n\) be the derangement proportion of the uniform length-\(n\) separable permutation. For the critical Schröder spine with negative level displacement increment \(J\sim\nu\), let \(P(x)\) be the probability that all side children at a positive level avoid the displacement \(-x\), and let \(V\) be the unique normalized positive harmonic function of \(Kf(x)=P(x)\mathbb E f(x+J)\) with \(V(x)\sim\log^2(2+|x|)\). Then
\[
q_n=\frac{C_{\mathrm{sep}}}{(\log n)^2}
\left(1+O((\log n)^{-1/5})\right),
\qquad
C_{\mathrm{sep}}=\frac{V(0)}2\left(1+\frac1{P(0)}\right)>0.
\]
In particular, the logarithmically rescaled fraction converges. The constant is specified by the normalized harmonic exhaustion, not by an elementary closed-form evaluation. All logarithms are natural.

**Dependencies.** This is a follow-on to [the companion killed-spine proof](spine.md), which establishes \(V\)'s existence, uniqueness, normalization, and exact survival through \(H\) positive levels with coefficient \(V(x)/(4\log^2 H)\). That companion uses [pinned batch 3657](https://github.com/blakestone-x/math/blob/424480f1eeab89abf8615b97630007689d9ecba0/Derangement-limits/separable-sharp-logarithmic-derangements-3657/theorem.md) for sharp logarithmic order and critical occupation estimates, with critical enumeration and spine model from [Davis's limit proof](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/proof/), [asymptotic-conjecture refutation](https://itsdavis.com/solved-conjectures/results/separable-derangements-asymptotic/proof/), and [logarithmic bounds](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/logarithmic-bounds/). None of these gives the finite prefactor. No priority certification.

## 1. Full spine records and measurement at a random displacement

Keep all off-spine child trees in every recorded level of the independent infinite spine. In the positive-root case take the first \(H\) positive levels and their \(H-1\) preceding/interleaved negative levels. In the negative-root case take \(H\) of each. Stop immediately after recording the \(H\)-th positive level. Let \(A_H\) be the event that no side subtree at a recorded positive level hits global displacement zero. Let \(L_{\rm rec}\) be total recorded side leaves and \(D\) the sum of the negative increments, which is the shift of the deepest unrecorded subtree. Both root signs use the same notation separately. The deepest subtree is rooted at a negative level. Let \(B_{m,\pm}(d)\) denote the probability that the uniform \(m\)-leaf Schröder shape with prescribed root sign \(\pm\) has a point at displacement \(d\); a leaf's sign has no effect.

For the Boltzmann size law \(p_m=\rho^m s_m/s\), we have \(p_m\asymp m^{-3/2}\), where \(s_m\) counts Schröder shapes, \(s=1-1/\sqrt2\) and \(\rho=3-2\sqrt2\). Its displacement occupation is \(h_\pm(d)=\sum_m p_m B_{m,\pm}(d)\). By 3657, the uniform bound \(h_\pm(d)\le C/[\sqrt{1+|d|}\log(2+|d|)]\) holds. Consequently for either root sign,
\[
\sum_{m=\lceil 2n/3\rceil}^{n}\ \sum_{|d|\le n} B_{m,\pm}(d)
\le Cn^{3/2}\sum_{|d|\le n}h_\pm(d)
\le \frac{Cn^2}{\log n}.
\tag{1}
\]
For the last inequality split the sum at \(\sqrt n\), bounding smaller terms by \(O(n^{1/4})\) using the inverse-square-root envelope and the rest by \(O(\sqrt n/\log n)\). The new point is to randomize both terminal size and displacement on a two-dimensional spread, so this average controls the suffix that remains after the survival event.

## 2. Two-dimensional concentration of late negative records

For \(M\) independent ordinary negative records, let \(Q_j\) be their respective total side sizes and \(J_j\) their signed increments. Then
\[
\sup_{l,d\in\mathbb Z}
\Pr\left(\sum_{j\le M}Q_j=l,\ \sum_{j\le M}J_j=d\right)
\le C M^{-4}.
\tag{2}
\]
Proof: at each record there is a fixed probability \(p_2>0\) of either binary category (arity two, spine child is respectively left or right). Conditional on a binary category, its sole sibling size \(N\) has the critical Boltzmann size law, and \((Q,J)=(N,+N)\) or \((N,-N)\), respectively. With probability \(1-O(e^{-cM})\) each category occurs at least \(c'M\) times by binomial Chernoff estimates. Condition on all arities and continuation indices and the whole nonbinary records. The remaining sibling sizes are independent, and the two binary subsums \(S_+\), \(S_-\) are independent. For the Boltzmann size law, \(\sup_k\Pr(N_1+\cdots+N_r=k)\le Cr^{-2}\): its characteristic function \(S(\rho e^{it})/s\), with \(S(z)=(1+z-\sqrt{1-6z+z^2})/4\), has modulus at most \(e^{-c\sqrt{|t|}}\) near zero by its one-sided Puiseux expansion, and uniformly less than one away from zero, since every positive integer has positive mass. Fourier inversion then gives \(O(r^{-2})\) by integrating \(e^{-cr\sqrt{|t|}}\). The integer linear map \((S_+,S_-)\mapsto(S_++S_-,S_+-S_-)\) is injective, irrespective of parity restriction. Multiply the two concentration factors and add the exponentially rare bad-category event. This proves (2).

## 3. Controlling side size and the terminal subtree

Let \(H=\lfloor\sqrt n/(\log n)^\delta\rfloor\), where later we take \(\delta=1/5\). Write \(h=\lfloor\sqrt H\rfloor\) and \(H_0=\lfloor H/2\rfloor\). Split records at the moment immediately after the \(h\)-th positive level. The early records have total side size exceeding \(n/6\) with probability \(O(h/\sqrt n)\) by the critical side-size tail \(O(u^{-1/2})\) and truncation/union bound already used in 3657. For the late records the corresponding unconditional probability is \(O(H/\sqrt n)\), and their side sizes are independent of \(A_h\). Therefore
\[
\Pr(A_H,\ L_{\rm rec}>n/3)\le C h/\sqrt n+C\Pr(A_h)H/\sqrt n
=O((\log n)^{-2-\delta}).
\tag{3}
\]
Here \(\Pr(A_h)=O((\log n)^{-2})\) for either root sign by the exact survival result (or its upper bound).

Now split instead immediately after the \(H_0\)-th positive level. Condition on that entire prefix and all later positive records. The late \(M=H-H_0\) negative records are independent of this conditioning and have the unaltered law, even though late positive *hits* could depend on their shifts. We do not condition on any of those later hits, and use \(1_{A_H}\le1_{A_{H_0}}\). Formula (2) supplies a bound \(C H^{-4}\) on each atom of the total pair \((L_{\rm rec},D)\) under this conditioning, since other contributions are fixed. Specifically the negative records determine their own independent sum; the conditioned positive record descriptors are the whole raw side trees and arity/continuation indices, not their cumulative-shift-dependent hit outcomes. On \(L_{\rm rec}\le n/3\) we have \(m=n-L_{\rm rec}\in[2n/3,n]\) and \(|D|\le L_{\rm rec}\le n\). By (1), for the terminal sign (or indeed for either sign) it follows that
\[
\mathbb E\,[1_{A_H}1_{\{L_{\rm rec}\le n/3\}}B_{n-L_{\rm rec},-}(-D)]
\le C\Pr(A_{H_0})H^{-4}\frac{n^2}{\log n}
=O((\log n)^{-2-(1-4\delta)}).
\tag{4}
\]
The map \((l,d)\mapsto(n-l,-d)\) is injective; thus there is no unidentified multiplicity factor in (4).

## 4. Exact finite transfer and prefactor

Whenever \(L_{\rm rec}\le n/3\), the contracted terminal subtree has more leaves than every recorded sibling; therefore the specified record is realized at the unique recursively largest child of the finite tree. Its probability in the uniform shape of size \(n\) is exactly \(s_{n-L_{\rm rec}}/s_n\), whereas the corresponding independent infinite record has probability \(\rho^{L_{\rm rec}}\). Uniformity of \(s_n\rho^n=c n^{-3/2}(1+O(n^{-1}))\) gives a finite-to-infinite record ratio at least \(1-C/n\) throughout \(L_{\rm rec}\le n/3\). Conditional on these records, the remaining subtree is a uniform shape of its required size and sign by the same bijection.

At any recorded negative level, write \(L_{\rm prev}\) for side leaves consumed before this level, \(Q\) for current side leaves, and \(u\) for the size of any examined side sibling. Its shift from this node includes the continuing subtree of size \(n-L_{\rm prev}-Q\) with one sign, and all other sibling contributions have total absolute value at most \(Q-u\). The incoming shift has absolute value at most \(L_{\rm prev}\) and the examined child's intrinsic displacement at most \(u-1\). Its displacement from the global target is therefore at least \(n-2(L_{\rm prev}+Q)+1>0\) on the stated side-size event. Thus no recorded negative side subtree can hit. Positive side subtrees do not hit on \(A_H\), and the only remaining requirement is that the terminal residual misses \(-D\).

Write \(q_{n,\pm}\) for uniform finite derangement probability conditional on root sign. Combining the exact ratio lower bound, (3), and (4), for \(\delta=1/5\) we get
\[
q_{n,\pm}\ge(1-C/n)\,
[\Pr_\pm(A_H)-O((\log n)^{-2-1/5})].
\tag{5}
\]
The plus sign has initial displacement zero, the minus sign initial \(J\). By the spine survival result,
\(\Pr_\pm(A_H)=(\log n)^{-2} c_\pm[1+O(\log\log n/\log n)]\), with \(c_+=V(0)\) and \(c_-=\mathbb E V(J)\). The stated error for the initial \(J\) law follows from the time sandwich in the companion: it is uniform relative to \(V(x)\) for \(|x|\le H\) (the two chosen radii exceed \(2H\) and \(\inf V>0\)), while the excluded initial tail has \(\mathbb E[V(J); |J|>H]\ll H^{-1/2}(\log H)^2\), using jump decay and the global upper domination. Here \(\log H=\tfrac12\log n+O(\log\log n)\).

For the opposite bound choose \(H'=\lfloor\sqrt n/(\log n)^4\rfloor\). The hit-complement upper transfer in the companion gives \(q_{n,\pm}\le\Pr_\pm(A_{H'})+O((\log n)^{-4})\). Use the same survival equivalent with error and average the two signs, which have probabilities exactly \(1/2\) for \(n\ge2\). Harmonicity at zero gives \(\mathbb E V(J)=V(0)/P(0)\), proving the formula and error term. No numerical value of the harmonic constant is asserted.
