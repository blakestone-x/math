# Concavity of offline longest increasing subsequences by adjacent swaps in order-invariant growth

**Candidate manuscript for independent mathematical audit, 25 December 2026.** No external referee acceptance, machine formalization, or settled research priority is claimed.

## Abstract

Arlotto, Nguyen and Steele (2015, Remark 10) conjectured that the expected length of the longest increasing subsequence of a uniform random permutation is concave in the number of entries. We prove this with an adjacent-swap argument on the recording-tableau growth path. In fact, for every central growth process on the ideals of a poset and every nonnegative order-reversing cell weight, its conditional next-weight expectation is a supermartingale; the exact conditional decrease is the expected weight difference on consecutive comparable additions. This gives concavity for all Greene invariants of exchangeable words, including ties, and an exact positive curvature formula for the offline longest increasing subsequence. The proof uses the classical symmetric distribution of standard recording tableaux, not the recently studied log-concavity of the length distribution at fixed sample size.

## 1. Statement and source

For a uniformly random permutation \(\pi_n\) of \(1,\ldots,n\), write \(L_n\) for its longest increasing subsequence length, with \(L_0=0\), and \(b_n=\mathbb E L_n\). Equivalently, \(L_n\) is the longest increasing subsequence length in \(n\) iid observations from any continuous real-valued distribution.

Arlotto--Nguyen--Steele [1, Remark 10] after their Corollary 9 explicitly ask whether the expected length \(b_n\) in the offline problem is concave. Their theorem concerns online irrevocable selection and does not give offline concavity. Their notation \(L_n\) refers to the offline optimum in this remark, as in their equation (8).

**Theorem 1.** For all \(n\ge0\),
\[
 b_{n+2}-2b_{n+1}+b_n\le0.
\tag{1}
\]
Equality holds exactly at \(n=1\). More precisely, let \(\Lambda_n\) have Plancherel distribution on partitions of \(n\). Put missing row lengths equal to zero. For each \(\lambda\) satisfying \(\lambda_1=\lambda_2\), let \(\lambda^\dagger\) be the Young diagram obtained from \(\lambda\) by adding a cell at the end of the first row and then a cell directly below it in the second row. Write \(f^\lambda\) for the number of standard Young tableaux of the given shape. Then
\[
 2b_{n+1}-b_n-b_{n+2}
 =\sum_{\substack{\lambda\vdash n\\\lambda_1=\lambda_2}}
 \frac{f^\lambda f^{\lambda^\dagger}}{(n+2)!}.
\tag{2}
\]
In particular the increment \(b_{n+1}-b_n\) is asymptotic to \(1/\sqrt n\).

The exact formula (2) includes the empty partition at \(n=0\) and gives curvature \(1/2\) there; there are no qualifying partitions of one and hence the discrete second difference vanishes at \(n=1\).

The key is a general result which also applies outside the Young lattice. We first prove the general result from first principles and then specialize it to (1)--(2).

## 2. Adjacent-swap concavity in a countable poset

Let \(P\) be a finite or countable partially ordered set, with finite downsets growing by one element. A finite subset is a *downset* (order ideal) if it contains every predecessor of all its members. Suppose
\[
 A_0=\varnothing,\qquad
 A_n=A_{n-1}\cup\{Z_n\},\qquad |A_n|=n
\]
is a random growth path whose initial sets are downsets of \(P\). In the finite-horizon case require the path only up to its given horizon \(N\). Assume the following conventional centrality or order-invariance property: for each \(m\), conditional on the terminal downset \(A_m\), all legal ordered paths from the empty set to that downset have equal probability. This is the usual uniform-linear-extension conditional property [4,5]; it does not require that the endpoint itself be uniformly distributed across all ideals.

Let \(\mathcal F_n\) denote the history of the ordered additions through time \(n\). A weight \(w:P\to[0,\infty)\) is order reversing if \(x\le_P y\) implies \(w(x)\ge w(y)\). We assume the expectations of the weights at times in use are finite; bounded indicator weights below automatically qualify.

**Theorem 2 (exact central-growth curvature).** Let \(w\) be order reversing, and put
\[
 H_n=\sum_{x\in A_n} w(x),\qquad
 p_n=\mathbb E[w(Z_{n+1})\mid\mathcal F_n].
\]
For every \(n\) for which the two following additions exist,
\[
 p_n-\mathbb E[p_{n+1}\mid\mathcal F_n]
 =\mathbb E[(w(Z_{n+1})-w(Z_{n+2}))
                1_{\{Z_{n+1}<_{P}Z_{n+2}\}}\mid\mathcal F_n]\ge0.
\tag{3}
\]
Consequently \(p_n\) is a nonnegative supermartingale and \(n\mapsto\mathbb EH_n\) is concave. The same assertion holds for every bounded increasing function of \(w(Z_{n+1})\); in particular the earlier addition's weight stochastically dominates the later addition's weight conditional on the history through time \(n\).

**Proof.** Fix a positive-probability history through time \(n\) with terminal ideal \(A\). Consider any legal two-step continuation \((x,y)\) of this history. If the two new elements are incomparable in \(P\), then \((y,x)\) is also a valid continuation: every predecessor required to add \(y\) in the original path is already in \(A\), because it cannot be the incomparable element \(x\). The new endpoint is \(A\cup\{x,y\}\) in either order. Centrality at time \(n+2\) gives the same joint probability for the two complete paths sharing this fixed history, and dividing by the probability of the history gives the same conditional probability for their continuations. Thus incomparable paths are paired by the fixed-point-free involution \((x,y)\leftrightarrow(y,x)\), cancelling exactly in the conditional expectation of \(w(x)-w(y)\).

If the elements are comparable, the only feasible order is \(x<_{P}y\), since the initial sets are ideals and \(x,y\) are distinct. Then \(w(x)-w(y)\ge0\). Summing these terms gives
\[
 \mathbb E[w(Z_{n+1})-w(Z_{n+2})\mid\mathcal F_n]
 =\mathbb E[(w(Z_{n+1})-w(Z_{n+2}))
                1_{\{Z_{n+1}<_{P}Z_{n+2}\}}\mid\mathcal F_n].
\]
The sums may be countably infinite; conditional integrability allows the pairing and regrouping. The tower property makes the left side precisely (3). For a bounded increasing real function \(\psi\), the weight \(\psi\circ w\) is again order reversing (shift by a constant if necessary), so the same comparison proves the asserted conditional stochastic order. Taking expectations of (3) gives nonincreasing mean increments of \(H_n\), which is discrete concavity. \(\square\)

Consecutive comparable additions \(x<y\) must form a cover relation: an element \(z\) strictly between them would have to precede \(y\) in the ideal path, but it cannot lie in \(A\) because it has predecessor \(x\notin A\). Thus the right side of (3) can equivalently be described as the contribution of adjacent comparable cover additions.

For the special case \(w=1_J\) where \(J\) is any fixed downset of \(P\), the exact curvature reduces to
\[
 \mathbb E[|A_{n+1}\cap J|-|A_n\cap J|]
 -\mathbb E[|A_{n+2}\cap J|-|A_{n+1}\cap J|]
 =\mathbb P(Z_{n+1}\in J,\ Z_{n+2}\notin J,\ Z_{n+1}<_{P} Z_{n+2}).
\tag{4}
\]
There is also the conditional version of (4). In particular, the decreasing-increment property is not only a statement about unconditional means or a comparison between different endpoint distributions.

For example, a uniform random linear extension of a fixed finite poset satisfies the hypothesis. Conditional on any given prefix ideal the number of completions depends only on that ideal, not its internal order. The property also holds for a mixture over terminal ideals with uniform conditional linear-extension order. No assumptions of independence of the successive additions, log-concavity, or Markov property are required.

## 3. Young growth and the offline permutation problem

The Young diagram poset is \(P=\mathbb N_{>0}^2\) with the coordinatewise order; its finite downsets are exactly Young diagrams, using row index first and column index second. The column index increases from left to right and the row index increases from top to bottom.

Take an infinite sequence of iid continuous real observations, and apply the ordinary row-insertion Robinson--Schensted procedure to the successive prefixes. At each step a single new cell appears; the resulting recording tableau encodes the entire growth history. For each \(m\) the relative order of the first \(m\) observations is a uniform permutation of \(1,\ldots,m\). The RSK bijection pairs a permutation with two standard tableaux of the same shape, the insertion and recording tableaux; fixing the terminal shape, every possible recording tableau has the same number \(f^\lambda\) of insertion tableaux [2,3]. Hence the shape history is central, and its marginal shape law is the usual Plancherel probability \((f^\lambda)^2/m!\). The first-row length is the offline longest increasing subsequence length by Schensted's theorem.

Apply Theorem 2 to \(J=\{(1,j):j\ge1\}\), the top-row downset. Then \(H_n=\Lambda_{n,1}=L_n\) and (4) proves (1).

For the exact curvature, a comparable crossing of this particular downset must be a cover from some \((1,j)\) to \((2,j)\); horizontal covers stay in the first row. The cover occurs in the next two additions precisely if the current first and second row lengths are both \(j-1\), and the first addition is to the top row and the second directly below it. All other lower rows have length at most the second, so both additions are legal. Thus for \(\lambda_1=\lambda_2\) the only such continuation is \(\lambda\to\lambda+\text{top}\to\lambda^\dagger\); for \(\lambda_1\ne\lambda_2\) no such continuation exists.

To obtain its unconditional probability, one can count histories directly. There are \(f^\lambda\) legal recording histories through shape \(\lambda\), and appending those two specified cells defines exactly \(f^\lambda\) distinct recording tableaux of shape \(\lambda^\dagger\). The uniform permutation of length \(n+2\) has \(f^{\lambda^\dagger}\) possible insertion tableaux for each final recording tableau, so this two-step event has probability \(f^\lambda f^{\lambda^\dagger}/(n+2)!\). (Equivalently the classical Plancherel transition is \(f^\nu/((n+1)f^\lambda)\), and the two one-step factors telescope.) Summing the disjoint events yields (2).

All summands in (2) are positive. At \(n=0\) the empty diagram qualifies with \(\lambda^\dagger=(1,1)\), and at every \(n\ge2\) the column \((1^n)\) qualifies. At \(n=1\) the only diagram \((1)\) does not qualify. This proves the exact equality classification.

The classical \(\mathbb E L_n\sim2\sqrt n\) follows from the established Ulam asymptotics, as also recorded in [1]; concavity now determines the asymptotics of the first increment without differentiating any unspecified error term. Write \(d_n=b_{n+1}-b_n\); for fixed \(0<\eta<1\), put \(m_+=\lfloor(1+\eta)n\rfloor\), \(m_-=\lfloor(1-\eta)n\rfloor\). For all sufficiently large \(n\), the monotonicity of \(d_n\) gives
\[
 \frac{b_{m_+}-b_n}{m_+-n}\le d_n
 \le\frac{b_n-b_{m_-}}{n-m_-}.
\]
Multiply by \(\sqrt n\) and use the mean asymptotic at each of the fixed relative scales. The resulting liminf and limsup bounds are respectively
\[
 \frac{2(\sqrt{1+\eta}-1)}{\eta},\qquad
 \frac{2(1-\sqrt{1-\eta})}{\eta}.
\]
Both tend to \(1\) as \(\eta\downarrow0\), proving \(d_n\sim n^{-1/2}\). This is a consequence of the classical mean asymptotic plus the newly proved monotonicity, not a claim of a two-term increment expansion.

## 4. All Greene invariants and arbitrary exchangeable words

The same argument applies much more generally. Let \(X_1,\ldots,X_N\) be a finite exchangeable sequence of values in a totally ordered alphabet. Infinite exchangeable sequences are treated consistently on all finite prefixes. We may view each prefix as a word whose distinct symbols are relabeled in increasing alphabet order; finite words always use finitely many symbols. Conditional on the multiset of a prefix, exchangeability makes all distinct words of that multiset equally likely. For real-valued observations this assertion is understood via the regular conditional law given order statistics; equivalently use exchangeability's finite symmetrization, which avoids any choice among null conditional events.

Ordinary RSK row insertion for words gives a semistandard insertion tableau \(P\) (weakly increasing rows and strictly increasing columns) and a standard recording tableau \(Q\). Its insertion tableau has exactly the word's content. Fix both the content and the terminal shape. Each standard \(Q\) pairs bijectively with every semistandard \(P\) of this shape and content; hence the conditional distribution of \(Q\) is uniform. Averaging over content leaves the same uniform law given the terminal shape. The shape history is consequently central for every exchangeable word, whether or not the underlying observations are independent and whether or not there are ties.

Greene's theorem [2] identifies
\[
 G_k(n)=\sum_{i=1}^k \Lambda_{n,i}
\]
with the greatest number of word positions that can be covered by \(k\) pairwise disjoint weakly increasing subsequences. Similarly the sum of the first \(k\) column lengths is the greatest number of positions covered by \(k\) pairwise disjoint strictly decreasing subsequences (the dual form of Greene's theorem for ordinary row insertion). The first \(k\) rows and first \(k\) columns are both downsets. Therefore:

**Corollary 3.** For every finite or infinite exchangeable word sequence, and each fixed \(k\ge1\), the expected maximum number of positions covered by \(k\) disjoint weakly increasing subsequences, or by \(k\) disjoint strictly decreasing subsequences, is concave in prefix length. Reversing the alphabet gives the same result for strictly increasing and weakly decreasing subsequences. More generally every weighted Young-diagram statistic with a fixed nonnegative order-reversing cell weight has concave expectation, together with the conditional increment theorem (3) for its recording-shape filtration.

The conditional statement is with respect to the **shape history**, not the original observed word values. No claim is made that the conditional expected increment given the full observed numerical prefix is a supermartingale. For nonexchangeable arbitrary words centrality may fail; the theorem's scope is explicitly exchangeable inputs or other central growth processes. Greedy online policies are different objects not covered by this proof.

In the Plancherel case for \(k\ge2\), the expected top-\(k\)-row sum has zero discrete curvature for \(0\le n<k-1\), and strictly positive discrete curvature for every \(n\ge k-1\). The former follows because all diagrams up to size \(k\) lie in the first \(k\) rows. For the latter, take any partition of \(n\) with exactly \(k-1\) nonempty rows, which exists when \(n\ge k-1\) and \(k\ge2\). Its Plancherel probability is positive; adding cell \((k,1)\) then \((k+1,1)\) crosses the top-\(k\) downset by a legal comparable cover, with positive path probability. Formula (4) gives strict curvature. By transpose symmetry the same classification holds for the first \(k\) columns. For \(k=1\) the separate exact classification is Theorem 1.

An additional immediate consequence of the mean concavity is that for an independent integrable nonnegative integer sample size \(N\) with integer mean \(m\), the expected offline longest increasing subsequence length is at most \(b_m\). Extend \(b\) linearly between integers, a concave function by (1); then \(\mathbb E b_N\le b_{\mathbb EN}\) by Jensen. This is a fixed-mean random-horizon comparison and does not assume the random horizon is hidden from an optimizer.

## 5. Relation to prior work

The named target is Arlotto--Nguyen--Steele [1], Remark 10, arXiv:1408.6750 / published SPA 125 (2015), 3596--3622, printed p.3604. We directly checked the exact Remark and its offline statistic definition. Their existing online concavity (Corollary 9) is distinct. The recently announced result of Yupeng Li [6] on log-concavity of counts indexed by length at a *fixed* permutation size addresses Chen's different question; we make no claim concerning that distributional log-concavity. The centrality of the recording tableau, Greene's invariants, Plancherel growth and order-invariant poset measures are all classical, and adjacent swaps of incomparable elements are an elementary and established feature of linear-extension theory; we do not claim to introduce that framework. The contribution shown here is the conditional exact curvature identity (3) and its application to the offline concavity problem and its full exchangeable-word/weighted-diagram extensions.

Priority searches on 25 December 2026: direct full-text World Research State index (12,635 paper versions) returned zero for '1408 6750', 'arlotto nguyen steele concavity', 'offline monotone subsequence concavity', and 'plancherel concavity expected longest increasing subsequence'. Direct Hexagon catalog returned zero for '1408.6750', 'offline monotone subsequence', 'longest increasing subsequence concavity', and 'Arlotto'. Direct Evidence Press structured catalog (454 papers) contained no exact target terms 'arlotto', '1408.6750', 'offline monotone subsequence', or 'longest increasing subsequence'; its one Plancherel mention was unrelated. Internal repository search surfaced the previous Peng--Steele online manuscript, explicitly disavowing any offline claim. Conventional alternate-term searches surfaced the original Remark, Chen's separate fixed-size log-concavity result, and foundational adjacent order-invariant measures, but no exact offline proof. These are negative screens rather than an assertion of established priority.

## References

[1] A. Arlotto, V. V. Nguyen, and J. M. Steele, *Optimal online selection of a monotone subsequence: a central limit theorem*, Stochastic Processes and their Applications 125 (2015), 3596--3622, doi:10.1016/j.spa.2015.03.009; arXiv:1408.6750, especially Remark 10.

[2] C. Greene, *An extension of Schensted's theorem*, Advances in Mathematics 14 (1974), 254--265.

[3] R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999 (partitions, tableaux, symmetric functions and the Robinson--Schensted--Knuth correspondence).

[4] G. Brightwell and M. Luczak, *Order-invariant measures on causal sets*, Annals of Applied Probability 21 (2011), 1493--1536, doi:10.1214/10-AAP736, arXiv:0901.0240.

[5] G. Brightwell and M. Luczak, *Order-invariant measures on fixed causal sets*, Combinatorics, Probability and Computing 21 (2012), 330--357, arXiv:0901.0242.

[6] Y. Li, *Log-concavity of longest increasing subsequence*, arXiv:2610.36483 (2026), addressing a distinct fixed-size count question.
