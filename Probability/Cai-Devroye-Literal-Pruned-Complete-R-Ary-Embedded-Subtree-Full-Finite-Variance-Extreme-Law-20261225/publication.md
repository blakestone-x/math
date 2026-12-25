# Exact Poisson extreme threshold for literally pruned complete r-ary subtrees of conditioned critical Galton–Watson trees

Blake Stone — independent research with substantial AI assistance, December 25, 2026.

## Publication overview: full finite-variance theorem (v2)

The later Sections 6–9 extend the initial finite-rth-moment theorem to every critical positive finite-variance offspring law and every fixed r≥2 with Pr(ξ≥r)>0, including infinite r-th moments. The exact implicit maximum law P(H_n<h_n)=exp(−n q_{h_n})+o(1), bounded-mean total variation Poisson approximation, abundant LLN, and two-height concentration hold in this full scope. The explicit double-exponential constant formula q_h in the initial theorem alone requires finite rth moment. The initial manuscript is retained unchanged to preserve both audits, and the appended theorem has two additional delta audits. For the special case Pr(ξ>r)=0, literal pruning coincides with the exact-degree subtree problem covered by Kortchemski–Vetter Theorem 1.3(ii); that prior overlap is credited. The contribution for laws with extra children is the literal-pruning criterion in the source question.

## Source question and precise result

Cai and Devroye, *A study of large fringe and non-fringe subtrees in conditional Galton–Watson trees*, arXiv:1602.03850, Section 6 final paragraph (published 2017, p. 610), ask for the size of the largest complete r-ary embedded subtree obtainable from a fringe subtree by pruning entire descendant subtrees. This operation permits removing unwanted children of internal vertices, but does not permit contracting edges. It differs from non-fringe copies, which require exactly r children at each internal vertex, and from homeomorphic embeddings used in the register/Horton–Strahler number. We use the literal pruning definition of the question.

Let \(T\) be an unconditioned critical plane Galton–Watson tree with offspring \(\xi\), where \(\mathbb E\xi=1\), \(0<\operatorname{Var}\xi<\infty\). Let \(T_n\) have its law conditioned on total size \(n\), along admissible sizes. Fix integer \(r\ge2\) such that \(\Pr(\xi\ge r)>0\), and assume \(\mathbb E\xi^r<\infty\). In particular the additional moment assumption is automatic at \(r=2\), so the binary result covers all of Cai–Devroye's positive finite variance critical setting. For \(r>2\) with infinite r-th moment we do not claim this theorem.

Write \(E_h\) for the event that the root of \(T\) supports a complete r-ary tree of height \(h\) by literal pruning; height is the number of edges from its root to a leaf. For any tree \(U\), let \(Z_h(U)\) count the vertices whose fringe subtrees satisfy \(E_h\). Write \(H_n\) for the maximum height of any such pruned tree in \(T_n\), so \(H_n<h\) iff \(Z_h(T_n)=0\). Define
\[
q_0=1,\qquad q_{h+1}=\mathbb E\,\Pr(\operatorname{Bin}(\xi,q_h)\ge r\mid\xi),
\qquad A=\mathbb E\binom{\xi}{r}.
\tag{1}
\]

**Theorem.** There exists a strictly positive finite constant \(c=c(\xi,r)\) with
\[
 q_h=A^{-1/(r-1)}\exp(-cr^h)(1+o(1)),\qquad h\to\infty.
 \tag{2}
\]
For every deterministic sequence of nonnegative integer heights \(h_n\), as \(n\to\infty\) along admissible sizes:
- If \(nq_{h_n}\to0\), then \(Z_{h_n}(T_n)\to0\) in probability.
- If \(nq_{h_n}\to\lambda\in(0,\infty)\), then \(Z_{h_n}(T_n)\) converges in distribution to a Poisson random variable with mean \(\lambda\).
- If \(nq_{h_n}\to\infty\), then \(\Pr(H_n\ge h_n)\to1\). In fact \(Z_{h_n}(T_n)\to\infty\) in probability.

Equivalently for arbitrary sequences,
\[
 \Pr(H_n<h_n)=e^{-nq_{h_n}}+o(1).
 \tag{3}
\]
Together with (2) this gives an exact lattice-modulated extreme law:
\[
 \Pr(H_n<h_n)
 =\exp\!\left[-n A^{-1/(r-1)}e^{-cr^{h_n}}\right]+o(1),
 \tag{4}
\]
for heights \(h_n\to\infty\). In particular \(H_n=\log_r\log n-\log_r c+O_{\mathbb P}(1)\). The maximum subtree size is \((r^{H_n+1}-1)/(r-1)\), and (4) gives its entire lattice-scale distribution. It is concentrated on at most two consecutive heights determined by the nearest integer to \(\log_r(\log n/c)\), with an explicit possible nondegenerate transition when \(cr^h-\log n\) is bounded. There is not a single universal nonlattice limiting constant for maximum size divided by \(\log n\).

The assumptions on the full offspring law and pruning matter. The old exact-degree non-fringe formula only uses \(\Pr(\xi=r)\); our \(q_h\) permits all larger degrees. The ordinary Horton–Strahler number permits contraction and has a different order for binary trees. We do not claim results for those already studied statistics.

## 1. One-root pruning probabilities

Recursion (1) is classical for complete r-ary subtrees rooted at the initial individual, going back to Dekking and Pakes–Dekking; see Yanev–Mutafchiev, arXiv:math/0601585 and Lyons–Peres, *Probability on Trees and Networks*, Section 5. We give the needed refinement explicitly.

Conditional on \(\xi=d\), the root supports height \(h+1\) iff at least r of its d independent child subtrees support height h. This proves that \(q_h=\Pr(E_h)\). Critical nondegenerate Galton–Watson extinction is almost sure, so \(q_h\downarrow0\). Since some fixed \(d_0\ge r\) has \(\Pr(\xi=d_0)>0\), requiring the first r children to succeed gives \(F(x)\ge p_{d_0}x^r\), where \(F(x)=\mathbb E\Pr(\operatorname{Bin}(\xi,x)\ge r\mid\xi)\). The union bound over r-sets of children gives \(F(x)\le A x^r\). For each fixed d, \(x^{-r}\Pr(\operatorname{Bin}(d,x)\ge r)\to\binom dr\) as \(x\downarrow0\). Dominated convergence gives \(F(x)/x^r\to A>0\).

Put \(a_h=-\log q_h\), \(b_h=\log(F(q_h)/q_h^r)\). The sequence \(b_h\) is bounded and tends to \(\log A\). The recurrence \(a_{h+1}=r a_h-b_h\) implies that \(a_h/r^h\) has a finite limit \(c\). As \(a_h\to\infty\), choose h with \(a_h>\sup_j|b_j|/(r-1)+1\); the telescoping series then gives \(c>0\). Moreover
\[
 a_h=c r^h+\sum_{j\ge h}r^{h-j-1}b_j
 =c r^h+\frac{\log A}{r-1}+o(1).
\]
This proves (2). In particular \(q_h/q_{h-1}\to0\) and \(q_h\asymp q_{h-1}^r\) with constants fixed by the offspring distribution and r.

## 2. Conditioned fringe probabilities and large-fringe bounds

Let \(L=|T|\), and let \(S_m=\sum_{i=1}^m(\xi_i-1)\) for iid offspring. The cyclic lemma and the finite-variance lattice local central limit theorem give
\[
 \Pr(L=k)=k^{-1}\Pr(S_k=-1)\le Ck^{-3/2},
 \qquad
 \Pr(L=k)\ge c_0 k^{-3/2}\quad(k\text{ large admissible}).
 \tag{5}
\]
Hence \(\Pr(L>x)\le C(1+x)^{-1/2}\). For d independent copies \(L_i\), the forest version of the cyclic lemma (Dwass formula) yields
\[
 \Pr(L_1+\cdots+L_d=k)=\frac d k\Pr(S_k=-d)\le C d k^{-3/2},\quad d,k\ge1.
 \tag{6}
\]
The cited LLT gives the uniform upper \(\sup_j\Pr(S_k=j)\le C/\sqrt k\) and the lower in (5) along admissible k. These formulas also hold with zero for impossible sizes. The periodicity is harmless: since \(\Pr(\xi=0)>0\), write \(g=\gcd\{j:\Pr(\xi=j)>0\}\); admissible tree sizes are congruent to 1 modulo g, and the required local probabilities in (5) are central lattice values. All sufficiently large n in that residue class have positive probability by the LLT.

We first prove a uniform large conditioned-tree root bound. For h≥1 and k large admissible, the following holds:
\[
 \Pr(E_h\mid L=k)\le C q_{h-1}^{r-1}.
 \tag{7}
\]
Indeed at root degree d≥r on \(E_h\), among r successful child subtrees choose r−1 excluding the largest of those r by total size (break ties deterministically). The selected sizes sum to at most \((r-1)(k-1)/r\). Take a union bound over all \(\binom d{r-1}\) possible such sets of children, each of which must have \(E_{h-1}\) and the displayed size-sum restriction. Conditional on their trees, the remaining \(d-r+1\) independent children have size sum at least \((k-1)/r\). Formula (6) bounds the probability of the exact remaining size by \(C_r d\, k^{-3/2}\). Therefore the joint probability of \(E_h,L=k,\xi=d\) is at most
\[
 C_r k^{-3/2}\Pr(\xi=d) d^r q_{h-1}^{r-1}.
 \tag{8}
\]
Summing and dividing by (5) proves (7) using precisely the finite r-th moment. Moreover the same proof bounds the degree-tail probability conditional on \(L=k\), with \(\mathbb E[\xi^r1_{\{\xi>D\}}]\) instead of the full moment.

We require an improvement by a factor tending to zero:
\[
 \sup_{k\ge K,\ k\text{ admissible}}
 \frac{\Pr(E_h\mid L=k)}{q_{h-1}^{r-1}}\longrightarrow0
 \quad\text{whenever }h\to\infty,\ K\to\infty .
 \tag{9}
\]
First restrict the root degree to a fixed D. On \(E_h\), select a set of r successful children. If their total sizes are ≤(k−1)/2, the remaining children must have total ≥(k−1)/2. If there are no remaining children this case is impossible for k>1; otherwise (6) and independence bound its probability by \(C_D k^{-3/2}q_{h-1}^r\). If the r selected children's total exceeds (k−1)/2, at least one selected child has size ≥(k−1)/(2r). Condition on all other child trees; that selected child must have one particular size s≥(k−1)/(2r) and satisfy \(E_{h-1}\). Its probability is at most \(C_r k^{-3/2}q_{h-2}^{r-1}\) by (5), (7), for h≥2 and k sufficiently large. The other r−1 selected successes have total probability \(q_{h-1}^{r-1}\); summing over designated child sets and indices costs only a constant depending on D,r. Thus after dividing by (5), the degree≤D contribution, divided by \(q_{h-1}^{r-1}\), is at most \(C_D(q_{h-1}+q_{h-2}^{r-1})\to0\). The remaining degree-tail contribution is bounded by \(C\,\mathbb E[\xi^r1_{\{\xi>D\}}]\) by (8), independently of h,k. Let D→∞ to prove (9).

For any fringe property B, the cyclic lemma gives the exact expected count
\[
 \mathbb E\#\{v\in T_n:(T_n)_v\in B\}
 =n\sum_{k\le n}\Pr(T\in B,L=k)
       \frac{\Pr(S_{n-k}=0)}{\Pr(S_n=-1)}.
 \tag{10}
\]
Here \(\Pr(S_0=0)=1\). To see this, take an iid word of n offspring values conditioned on total n−1. The unique good cyclic shift encodes the conditioned tree. From every cyclic starting position the first consecutive segment whose increment sum is −1 encodes its fringe subtree after the good shift. This first hitting segment is entirely within the word of that fringe subtree, including for the root, and the multiset of these segments is invariant under rotation. The n starting positions are exchangeable before the good shift. For a specified initial tree segment of length k, the remaining increment sum must be zero; independence yields (10). The existence and uniqueness of the good cyclic shift follow from the standard cyclic lemma for increments ≥−1 summing to −1. Rotation preserves product masses, giving the conditioned tree law.

For \(k\le n/2\) the probability ratio in (10) is bounded by a fixed constant; for \(k=o(n)\) it tends to 1 uniformly over admissible k by the same LLT, since the numerator and denominator are central admissible lattice values. For \(k>n/2\) it is at most \(C\sqrt{n/(n-k+1)}\). From (5) it follows that the expected total number of fringe roots of size>n/2 is at most
\[
 C n\sqrt n\sum_{k>n/2} k^{-3/2}(n-k+1)^{-1/2}=O(\sqrt n).
\]
By (7), (9), the expected number of successful fringe roots of size>n/2 is at most
\[
 O(\sqrt n\,q_{h-1}^{r-1}),
 \quad\text{and improves to }o(\sqrt n\,q_{h-1}^{r-1})
 \text{ if }h\to\infty. \tag{11}
\]
Since \(q_h\asymp q_{h-1}^r\), for \(n q_h\) bounded this is \(o(1)\), including the critical binary case. Indeed \(\sqrt n\,q_h^{(r-1)/r}=O(n^{1/r-1/2})\) for bounded \(nq_h\). If \(n q_h\to0\), also the small-fringe expected count from (10) is \(O(n q_h)=o(1)\), proving the first part of the theorem.

## 3. Conditional witness size and overlap control

The key point for literal pruning is that genuine success involves an existential choice of child subtrees. We cannot assume the entire witness neighborhood has fixed degrees, nor can we graft independent unrestricted trees onto all leaves of an exact-degree skeleton and call that the conditional law.

On \(E_h\), choose the first r successful children of each witness vertex in plane order, recursively, until residual height zero. This gives a deterministic complete r-ary witness with exactly \(\sum_{j=0}^h r^j\) vertices. A vertex at depth d has residual height j=h−d. Conditional on root \(E_h\), the fringe tree at any designated witness address, specified by its sequence of child ranks among the selected r rather than original child indices, has the unconditioned GW law conditional on \(E_j\). This follows inductively: given the degree, independence of child fringe trees implies that the statuses of children relative to \(E_{j-1}\) are iid Bernoulli; inspecting them until the r-th success, the first r successful child trees are independent with law \(T\mid E_{j-1}\). Before that stopping index the failed children have law \(T\mid E_{j-1}^c\), and after it the children have unrestricted law. Given the degree and the inspected statuses, their conditional laws are independent. Conditioning the parent on success affects the degree/status distribution but not these conditional subtree laws. Recursing establishes the witness construction. In particular after revealing all witness internal degrees and all inspected statuses, the attached off-witness trees are independent under their respective unrestricted or failure-conditioned laws. At a terminal witness vertex (residual height zero) reveal no offspring; its entire original fringe tree is unrestricted. Failure conditioning can occur only at residual height at least one, since \(E_0\) is certain, and its probability is at least \(1-q_1>0\). The terminal witness fringe trees can therefore also be regarded as attached trees in this representation, with their roots counted among the witness vertices only once.

We prove the following useful conditional small-size claim:
\[
 \Pr(L>n^\varepsilon\mid E_{h_n})\to0
 \quad\text{for every }\varepsilon>0,
 \tag{12}
\]
whenever for fixed positive constants \(B_1,B_2\) one has \(n^{-B_2}\le q_{h_n}\le n^{-B_1}\) for all sufficiently large n. This includes all nondegenerate extreme-height subsequences. It also follows from (2) that \(h_n\to\infty\) and \(r^{h_n}=O(\log n)\) in this regime.

Indeed by (1) and the union bound, for every residual height j≥1 and threshold D,
\[
 \Pr(\xi>D\mid E_j)
 \le \frac{q_{j-1}^r\,\mathbb E[\binom{\xi}{r}1_{\{\xi>D\}}]}{q_j}
 \le C\mathbb E[\xi^r1_{\{\xi>D\}}],
 \tag{13}
\]
uniformly in j. Also \(\Pr(\xi>D\mid E_j)\le\Pr(\xi>D)/q_j\le C D^{-r}/q_j\). Fix \(\eta>0\) small. We claim all internal witness degrees are ≤\(n^\eta\) with conditional probability tending to one. At depths \(d<L_0\) for any fixed integer \(L_0\), there are at most \(\sum_{d<L_0}r^d\) vertices; their union probability of violation tends to zero by (13). Choose \(L_0\) large enough that \(B_2 r^{-L_0}<r\eta/2\). For all deeper vertices, residual heights \(j\le h-L_0\), monotonicity and (2) give \(q_j\ge q_{h-L_0}\ge n^{-r\eta/2}\) for large n (increasing \(L_0\) to enforce strict margin if necessary). The second bound above now gives a total violation probability \(O(\log n\, n^{-r\eta/2})=o(1)\) using at most \(O(\log n)\) witness vertices. This proves the degree claim.

On that good witness information event, the number M of attached off-witness or terminal trees is at most \(O(n^\eta\log n)\). Their conditional size tails are bounded by \(C x^{-1/2}\), uniformly by (5) and the lower bound for failure-conditioning probability. If their total size exceeds \(n^\varepsilon/2\), then one has size greater than \(n^\varepsilon/(2M)\). The conditional union probability is at most \(C M^{3/2}n^{-\varepsilon/2}=o(1)\) if \(\eta<\varepsilon/3\), even with the logarithmic factors. The deterministic witness internal vertices have size \(O(\log n)\). This proves (12).

Next let \(q=q_h\) and let K be a positive integer. The expected number of successful proper descendant roots of a successful root, restricted to \(L\le K\), obeys
\[
 \mathbb E\!\left[
 1_{\{L\le K\}}\#\{v\ne\varnothing:T_v\in E_h\}\mid E_h\right]
 \le C\big(r^{h} q/q_{h-1}+K^2q\big)=:D_{h,K},
 \qquad h\ge1 .
 \tag{14}
\]
For any proper witness vertex of residual height j≤h−1, its marginal conditional fringe law is \(T\mid E_j\), so the conditional probability it also has \(E_h\) is \(q/q_j\le q/q_{h-1}\) (since \(E_h\subset E_j\)). There are \(O(r^h)\) such vertices. For all other vertices use the attachment construction just proved. In a single unconditioned GW tree, the expected number of roots supporting \(E_h\) among the first K vertices of its depth-first enumeration (or all vertices if fewer) is at most Kq: whether a given DFS position exists is determined by the preceding offspring increments, and the yet-unexplored fringe tree there has the independent unconditioned law. For a tree conditioned to fail a specified \(E_j\), the same expected count is at most \(Kq/(1-q_1)\) because conditioning on an event of probability ≥\(1-q_1\) can increase a nonnegative expectation by at most this factor. Given the revealed witness information, this bound applies separately to each attached tree; it also applies to terminal witness fringe trees, whose root may be counted redundantly in this upper bound. On \(L\le K\) the number of attachments is at most K, since they are disjoint nonempty trees. This restriction on count is determined by witness information before the attached trees are revealed. Dropping the remaining size restriction and counting only the first K vertices of each attachment gives the upper bound \(CK^2q\). Together this proves (14).

By (2), whenever \(q=n^{-b+o(1)}\) with fixed b>0, \(q/q_{h-1}=n^{-b(r-1)/r+o(1)}\) and \(r^h=O(\log n)\). Thus if K is chosen \(n^{o(1)}\), the conditional overlap expectation \(D_{h,K}\) is polynomially small, and multiplication by any fixed power of K still leaves a term tending to zero.

## 4. Poisson limit at the exact discrete threshold

Suppose \(nq_{h_n}\to\lambda\in(0,\infty)\). By (12) a deterministic sequence of integers \(K_n=n^{o(1)}\) with \(K_n\to\infty\) can be chosen such that
\[
 q'_n:=\Pr(E_{h_n},L\le K_n)=(1-o(1))q_{h_n}.
 \tag{15}
\]
For example diagonalize the convergence in (12) over \(\varepsilon=1/j\), increasing j sufficiently slowly. All overlap bounds below apply to this same sequence. Write \(Y_n\) for the number of successful fringe roots of size at most \(K_n\) in \(T_n\).

First \(\mathbb E[Z_h(T_n)-Y_n]\to0\): small and intermediate fringes \(K_n<k\le n/2\) contribute at most \(C n(q-q'_n)=o(1)\) by (10), and larger fringes contribute o(1) by (11). Thus the random counts differ with probability tending to zero.

We calculate every factorial moment of \(Y_n\) in the cyclic word representation. Fix a positive integer p. An ordered p-tuple of distinct marked roots in a rooted tree consists of disjoint or nested fringe subtrees. First consider the tuples whose fringe subtrees are pairwise disjoint. Under the unconditioned iid cyclic-word variables, fix p distinct starting positions. Each chosen local tree segment has size ≤K_n. For any disjoint specification of these segments with sizes \(k_1,\ldots,k_p\), their joint probability is the product of their separate tree probabilities, because the underlying coordinates are disjoint. Conditioning the total increment sum to be −1 multiplies it by
\[
 \frac{\Pr(S_{n-\sum_i k_i}=p-1)}{\Pr(S_n=-1)}=1+o(1),
 \tag{16}
\]
uniformly in all such segments. The ratio is between central admissible lattice probabilities: each \(k_i\equiv1\pmod g\), so the remainder required to have centered sum p−1 is admissible. The uniformity follows from the finite-variance lattice LLT since p fixed, \(\sum k_i=o(n)\), and the deviations are fixed. This provides the disjoint tuple upper bound \((1+o(1))n^p(q'_n)^p\), summing even over local segment combinations whose disjointness is feasible. Conversely all p ordered starting positions separated cyclically by at least K_n necessarily allow disjoint segments for every chosen local tree size ≤K_n. There are \((1-o(1))n^p\) such tuples (exclude at most \(O_p(K_n n^{p-1})\)). Formula (16) gives the matching lower bound. Thus the disjoint part tends to \(\lambda^p\).

We bound the nested tuple part without treating nested indicators as independent. The maximal fringes among any such p-tuple are l disjoint successful fringe subtrees, with \(1\le l<p\). Each of the remaining selected vertices belongs to one of the maximal fringes. At fixed p there are only a finite number of assignments of the p ordered slots into clusters with specified maximal root and proper descendant slots. Let a cluster contain s selected vertices, 1≤s≤p. For a single unconditioned local tree the expected number of cluster choices, restricted to root success and size≤K_n, is at most \(q'_n\) when s=1. When s≥2, its number of ordered distinct successful proper descendants chosen is at most \(K_n^{s-2}\) times the number of successful proper descendants (choose the first, bound every other choice by K_n). Consequently its expectation is at most
\[
 q_{h_n}\,K_n^{s-2}D_{h_n,K_n}=o(q_{h_n}),
\]
by (14) with \(q_{h_n}=n^{-1+o(1)}\). These weighted expectations may be used for disjoint maximal segment specifications because the cluster choices are functions of their individual finite local tree words. Conditioning the sum multiplies all such product masses by a uniformly bounded ratio (16), now with l in place of p. There are at most \(n^l\) ordered choices of maximal starting positions. Each nested tuple has at least one cluster s≥2, giving total expectation at most \(O_p((nq_{h_n})^l)o(1)=o(1)\) after summation over assignments. This proves the required negligible nested contribution.

Thus \(\mathbb E(Y_n)_p\to\lambda^p\) for every p≥1. The ordinary method of moments, or the factorial-moment characterization of Poisson law, implies \(Y_n\) converges in distribution to Poisson(\(\lambda\)): all polynomial moments are determined by these factorial moments and the limiting Poisson distribution is moment determinate. Its replacement by \(Z_{h_n}(T_n)\) changes the count with probability o(1), proving the second part of the theorem.

## 5. Abundant occurrences and full height law

For a sequence satisfying \(nq_{h_n}\to\infty\) and, for fixed constants \(0<B_1\le B_2\), \(n^{-B_2}\le q_{h_n}\le n^{-B_1}\), use again (12) to choose \(K_n=n^{o(1)}\) and \(q'_n\sim q_{h_n}\). The first moment of truncated \(Y_n\) is \(\sim n q_{h_n}\) by (10). The disjoint ordered pair contribution in \(\mathbb E(Y_n)_2\) is at most \((1+o(1))n^2(q'_n)^2\) by (16). The nested contribution is \(O(nq_{h_n}D_{h_n,K_n})=o(nq_{h_n})\) by (14), since under the polynomial regime \(q_{h_n}/q_{h_n-1}\le n^{-B_1(r-1)/r}\) times a fixed constant, and \(r^{h_n}=O(\log n)\). Hence \(\operatorname{Var}Y_n=o((nq_{h_n})^2)\), and \(Y_n\to\infty\) in probability. Since \(Z_h(T_n)\ge Y_n\), abundance follows in this regime.

To remove the polynomial upper bound on q in the abundant case, fix \(b=1/(2r)\). Define deterministically \(j_n\) to be the largest height j with \(q_j\ge n^{-1/2}\); such j exists and is finite since \(q_0=1\) and \(q_j\downarrow0\). From \(q_{j_n+1}<n^{-1/2}\) and \(q_{j_n+1}\asymp q_{j_n}^r\), we get \(q_{j_n}\le C n^{-1/(2r)}\), while \(q_{j_n}\ge n^{-1/2}\). Thus the preceding argument proves \(Z_{j_n}(T_n)\to\infty\). Whenever \(h_n\le j_n\), monotonicity \(Z_{h_n}\ge Z_{j_n}\) gives abundance. For \(h_n>j_n\), we have \(q_{h_n}<n^{-1/2}\) and \(q_{h_n}>1/n\) eventually on the given hypothesis \(nq_{h_n}\to\infty\). The polynomial regime already proved applies to that subsequence. Together these cover all abundant sequences, including bounded heights.

Now (3) follows by subsequences: every subsequence of \(nq_{h_n}\) has a further subsequence converging in \([0,\infty]\); in each of the three cases the claimed error tends to zero, by the corresponding count result. Otherwise a nonvanishing error subsequence would contradict one of those cases. Formula (4) follows because \(q_h\) has the relative asymptotic (2); \(e^{-x}\) changes by o(1) uniformly for multiplicative \(1+o(1)\) changes to \(x\ge0\). For bounded h, \(nq_h\to\infty\) and the height distribution tends to zero on that range.

Finally put \(t_n=\log_r(\log n/c)\), and \(k_n=\lfloor t_n+1/2\rfloor\). Since \(k_n-1-t_n\le-1/2\), \(cr^{k_n-1}\le r^{-1/2}\log n\), so \(nq_{k_n-1}\to\infty\). Since \(k_n+1-t_n\ge1/2\), \(cr^{k_n+1}\ge r^{1/2}\log n\), so \(nq_{k_n+1}\to0\). Hence with probability tending to one \(H_n\in\{k_n-1,k_n\}\), and the probability of the lower of those two heights is \(e^{-nq_{k_n}}+o(1)\) by (3). This also proves the lattice-scale assertion for size and displays the transition parameter. No unproved estimate for infinite r-th moment offspring is used.

## References and priority

- X. S. Cai and L. Devroye, *A study of large fringe and non-fringe subtrees in conditional Galton–Watson trees*, arXiv:1602.03850, Adv. Appl. Probab. (2017), Section 6 final question, published p. 610. Direct primary https://arxiv.org/pdf/1602.03850. Their Lemma 27 (preprint numbering) is the exact-degree non-fringe height result, not the last open literal-pruning question. Their methods of cyclic coding and fringe counts are prior.
- F. M. Dekking (1991), and A. G. Pakes and F. M. Dekking (1991), complete N-ary subtrees rooted at the ancestor; see G. P. Yanev and L. Mutafchiev, *Number of complete N-ary subtrees on Galton–Watson family trees*, arXiv:math/0601585, Methodol. Comput. Appl. Probab. 8 (2006), 223–233. Their root recursions (1) are prior, not new. L. Mutafchiev, *Survival probabilities for N-ary subtrees on a Galton–Watson family tree*, arXiv:0706.1904, Theorem 1 studies finite-height survival conditionally on absence of an infinite subtree in the case where its extinction probability lies strictly between zero and one; the critical underlying process here has subtree extinction probability one. R. Lyons and Y. Peres, *Probability on Trees and Networks*, gives the same root-event recursion.
- A. M. Brandenberger, L. Devroye and T. Reddad, *The Horton–Strahler Number of Conditioned Galton–Watson Trees*, arXiv:2010.08613, defines the k-ary register function by a recursive maximum that permits contractions. Their results are explicitly distinguished from literal pruning here.
- I. Kortchemski and L. Vetter, *Rare subtree patterns in size-conditioned Bienaymé trees: Poisson approximation and declumping*, arXiv:2607.22291 (July 2026). Their Theorem 1.3 concerns non-fringe embeddings obtained by grafting trees onto the leaves of an exact-degree r-ary skeleton; the current model additionally allows pruning unwanted siblings at every internal vertex. Their general marked-fringe Poisson framework and conditional nested-cluster analysis are relevant prior. The present proof is a direct witness/status argument for the different mark in (1), including exact count Poisson asymptotics and finite-r-moment size/overlap estimates that permit arbitrary internal degrees.
- The cyclic lemma, Dwass forest size identity and lattice local central limit theorem for iid finite-variance variables are classical and used in the precise forms stated in Section 2.

Indexed literature searches December 25 2026 for the exact Cai–Devroye final problem, literal pruning complete r-ary maxima, and conditioned GW complete-subtree extremes found the above non-fringe, contraction and root-recursion literature but no matching literal-pruning conditioned-tree extreme law. Earlier direct WRS exact source 1602.03850 and title/abstract complete embedded subtree returned zero; fulltext Cai Devroye embedded subtree zero. Novelty remains provisional, particularly because of the very recent general marked-fringe theorem. This is a prose proof candidate, not a Lean-formalized or human-peer-reviewed result.

# Extension to the full finite-variance source problem, including infinite r-th moments

The following strengthens the theorem above to remove the assumption \(\mathbb E\xi^r<\infty\) from the exact implicit extreme law, using the general marked-fringe theorem of Kortchemski–Vetter arXiv:2607.22291, Theorem 1.1, as a credited ingredient. The original direct proof in Sections 1–5 above remains intact.

**Full theorem (all finite variance).** Let \(r\ge2\) be arbitrary, \(\Pr(\xi\ge r)>0\), \(\mathbb E\xi=1\), \(0<\operatorname{Var}\xi<\infty\), with no higher moment assumption. Define \(q_h\) by (1), and the literally pruned maximum \(H_n\) and count \(Z_h(T_n)\) as above. For every deterministic height sequence \(h=h_n\) along admissible n:
\[
\begin{array}{ll}
n q_h=O(1):&
d_{\mathrm{TV}}(\mathcal L(Z_h(T_n)),\operatorname{Poisson}(nq_h))\longrightarrow0,\\
n q_h\to\infty:&
Z_h(T_n)/(nq_h)\xrightarrow{\mathbb P}1 .
\end{array}\tag{17}
\]
Here the bounded condition in the first assertion means along that sequence. In particular for every sequence \(h_n\), the exact implicit maximum law \(\Pr(H_n<h_n)=e^{-nq_{h_n}}+o(1)\) holds, and determines the size law under the original finite-variance assumptions for every \(r\). Write \(a_h=-\log q_h\) and choose \(k_n\) to be a height attaining the minimum of \(|a_h-\log n|\) over nonnegative integer h (break ties by the smaller h). Then
\[
 \Pr(H_n\in\{k_n-1,k_n\})\to1,
 \qquad
 \Pr(H_n=k_n-1)=e^{-nq_{k_n}}+o(1).
 \tag{18}
\]
The recurrence (1) and this explicit threshold rule do not require that the infinitely many coefficients of the offspring law have a particular power tail or finite r-th moment. If the r-th moment is finite, the previous explicit elementary formula (2) gives the more concise lattice-scale evaluation (4). If \(\Pr(\xi\ge r)=0\), trivially \(H_n=0\), so all r are covered.

## 6. Strong conditioned-root bounds with only second moments

Without higher moments, the tail recursion still satisfies
\[
 c_r x^r \le F(x)\le C x^2,\qquad 0<x\le1,
 \tag{19}
\]
where the lower bound was proved in Section 1 from a fixed degree d≥r of positive probability, and the upper follows since a success of at least r≥2 requires a pair of successful children. Also \(F(x)\le x/r\) by Markov's inequality and critical mean one. Consequently \(q_h\) decreases strictly to zero, and for some positive constants \(c_1,C_1\) and all large h we have
\[
 c_1 2^h\le a_h\le C_1 r^h.
 \tag{20}
\]
Indeed \(a_{h+1}\ge2a_h-\log C\) and \(a_{h+1}\le r a_h-\log c_r\); iteration after \(a_h\) is sufficiently large proves (20). In particular \(r^h=O(a_h^{\log_2 r})\). We also have \(q_{h-1}\ge c\sqrt{q_h}\) from the upper half of (19).

For \(d\ge r\), \(0<x\le1\), let \(p_r(d,x)=\Pr(\operatorname{Bin}(d,x)\ge r)\). A uniform elementary lower bound is
\[
 p_r(d,x)\ge c'_r\min\{(dx)^r,1\}.
 \tag{21}
\]
If \(dx\le1\), the probability of exactly r successes is at least \(\binom dr x^r(1-1/d)^d\), which is bounded below by \((d/r)^r x^r/4\) since \(d\ge r\ge2\). If \(dx\ge1\), compare by monotonicity to \(x=1/d\). This proves (21), including x=1 by the second case. In particular \(\min\{(dx)^{r-1},1\}\le C_r\sqrt{p_r(d,x)}\) because \(r-1\ge r/2\).

The original bound (8) on the joint probability at one fixed degree did not use the moment assumption. Combining it with the unconditional exact-forest-size bound (6) for the d children yields, for all sufficiently large admissible k, writing \(x=q_{h-1}\),
\[
 \Pr(E_h,L=k,\xi=d)
 \le C_r k^{-3/2}\Pr(\xi=d)d\min\{(dx)^{r-1},1\}
 \le C'_r k^{-3/2}\Pr(\xi=d)d\sqrt{p_r(d,x)}.
 \tag{22}
\]
Degrees less than r give zero. Summing and applying Cauchy–Schwarz, then dividing by (5), now gives the uniformly valid bound
\[
 \Pr(E_h\mid L=k)\le C\sqrt{q_h}.
 \tag{23}
\]
Indeed \(\mathbb E[\xi\sqrt{p_r(\xi,x)}]\le\sqrt{\mathbb E\xi^2\,\mathbb E p_r(\xi,x)}=\sqrt{\mathbb E\xi^2\,q_h}\). For degrees \(d>D\) the same inequality replaces \(\mathbb E\xi^2\) by its tail expectation. Thus, more strongly,
\[
 \sup_{k\ge K,\ k\text{ admissible}}
 \Pr(E_h\mid L=k)/\sqrt{q_h}\to0
 \quad(h\to\infty,\ K\to\infty).
 \tag{24}
\]

Here are the details for the fixed-degrees contribution in (24). For degrees \(d\le D\) and a set of r successful child subtrees of total size ≤(k−1)/2, the remaining forest LLT (6) gives a joint bound \(C_D k^{-3/2} q_{h-1}^r\), exactly as before. If the r successful sizes sum to more than (k−1)/2, designate one with size ≥(k−1)/(2r). Its particular size is determined once other children are specified. Its probability of that size and \(E_{h-1}\) is bounded by \(C k^{-3/2}\sqrt{q_{h-1}}\), using (5),(23) in place of (7); the other r−1 selected successes contribute \(q_{h-1}^{r-1}\). Taking the finite union and dividing by (5) bounds this contribution by
\[
 C_D(q_{h-1}^{r}+q_{h-1}^{r-1+1/2}).
\]
Divide by \(\sqrt{q_h}\ge\sqrt{c_r}\,q_{h-1}^{r/2}\) from (19); both exponents after division are positive for every r≥2. This tends to zero as h→∞. Tail degrees tend uniformly to zero as D→∞ by (22) and finite second moment. This proves (24).

It follows as in (11) that the expected successful count from fringe sizes>n/2 is \(o(\sqrt{nq_h})\) when \(h\to\infty\). With h bounded, use the coarse \(O(\sqrt n)\) total large-fringe count instead. Thus if \(nq_h\to0\) the large-fringe contribution tends to zero, and smaller fringes contribute \(O(nq_h)=o(1)\). This proves (17) in the vanishing-mean case (the two count distributions both concentrate at zero).

## 7. Small witness fringes at every remaining rare or abundant scale

It remains to prove (17) along sequences with \(nq_h\ge b>0\) eventually. Height zero gives the deterministic count n; assume h≥1 initially. We use the same conditional witness construction of Section 3, including the failure-conditioned attached trees. Let R_h denote the number of attached trees in that construction (off-witness children of internal witness vertices, plus the full fringe trees rooted at the terminal witness vertices). Their root count is deterministic conditional on witness information, their conditional size tails are uniformly bounded by \(C x^{-1/2}\), and the internal witness size \(s_h=(r^h-1)/(r-1)\) is deterministic. The original size is exactly \(L=s_h+\sum_{i=1}^{R_h}L_i\), where the terminal witness vertices are counted in the attached trees, not in \(s_h\). Independence of the attachments is available from the conditional construction, but the tail estimate below does not need it.

The crucial improvement is an expected attachment-count bound using only the second moment:
\[
 \mathbb E[R_h\mid E_h]=o(q_h^{-1/2})\quad(h\to\infty).
 \tag{25}
\]
At the root, conditional mean degree satisfies
\[
 \mathbb E[\xi\mid E_h]
 =\frac{\mathbb E[\xi p_r(\xi,q_{h-1})]}{q_h}
 \le q_h^{-1/2}\sqrt{\mathbb E[\xi^2 p_r(\xi,q_{h-1})]}
 =o(q_h^{-1/2}),
\]
by weighted Cauchy–Schwarz using \(\mathbb E p_r=q_h\), and dominated convergence as \(q_{h-1}\to0\). For any residual j≥1 the same bound without little-o gives \(\mathbb E[\xi\mid E_j]\le C q_j^{-1/2}\). At every proper internal witness address j≤h−1, \(q_j\ge q_{h-1}\ge c\sqrt{q_h}\), so its mean degree is at most \(C q_h^{-1/4}\). The number of all witness vertices is \(O(r^h)=O((\log(1/q_h))^{\log_2 r})\) by (20). Their degree sums, excluding the root, and terminal vertex count are therefore \(o(q_h^{-1/2})\). Each off-witness attachment is bounded in count by the corresponding degree, proving (25). For bounded h the analogous mean is finite, bounded uniformly over the finite set of heights.

Under \(nq_h\ge b\), (20),(25) give \(s_h=n^{o(1)}\) and \(\mathbb E[R_h\mid E_h]=o(\sqrt n)\), including bounded heights. Choose a deterministic integer cutoff \(M_n\to\infty\) with \(M_n=o(n)\), \(s_h=o(M_n)\) and \(\mathbb E[R_h\mid E_h]=o(\sqrt{M_n})\). Such a cutoff exists because \(s_h=o(n)\) and the square of the mean attachment count is o(n): for example put \(u_n=\max\{1,s_h,(\mathbb E[R_h\mid E_h])^2\}=o(n)\) and choose \(M_n=\lceil\sqrt{nu_n}\rceil\).

Condition on witness information. For \(R_h\) attached trees whose conditional tails are uniformly \(C x^{-1/2}\), the probability their total exceeds \(M_n/2\) is at most \(C R_h/\sqrt{M_n}\). To see this, take a union bound for individual sizes exceeding \(M_n/2\); on the complement, use the conditional truncated expectation bound \(C\sqrt{M_n}\) per attachment, derived by summing the tail, and Markov's inequality. Averaging and using the cutoff construction gives
\[
 \Pr(L>M_n\mid E_h)\to0.
 \tag{26}
\]
This proves microscopicity in the unconditioned marked law. The same holds at a uniform vertex of the conditioned tree: for \(L\le M_n\), (10) and the uniform LLT ratio show the expected successful count is \((1+o(1))nq_h\), using (26); for \(M_n<L\le n/2\) the ratio is bounded and (26) gives \(o(nq_h)\). For \(L>n/2\), (24) and the large-fringe total bound give \(o(\sqrt{nq_h})=o(nq_h)\) if \(h\to\infty\). When h remains bounded, the \(O(\sqrt n)\) bound is also \(o(nq_h)\) since q_h is then bounded away from zero. Both arguments cover arbitrary sequences by subsequences. Therefore
\[
 \mathbb E Z_h(T_n)\sim nq_h,\qquad
 \mathbb E\#\{v:T_{n,v}\in E_h,\ |T_{n,v}|>M_n\}=o(nq_h).
 \tag{27}
\]
These are exactly the two microscopicity conditions (M) of Kortchemski–Vetter, as verified directly rather than via their stronger structural assumption (S), which demands unrestricted attachments and need not hold for the literal-pruning witness.

## 8. Pair non-clustering without a subpolynomial fringe cutoff

We now verify condition (C) of Kortchemski–Vetter Theorem 1.1 at the same cutoff \(M_n\). Let \(D_h(K)\) denote the expected number of successful proper descendant vertices among the first K+1 DFS positions of \(T\), conditional on \(E_h\), where nonexistent positions contribute zero. A better bound than (14), valid for larger cutoff K and without conditioning on total size, is
\[
 D_h(K)\le C r^h q_h/q_{h-1}
     + C q_h\sqrt{K+1}\,\mathbb E[R_h\mid E_h].
 \tag{28}
\]
As in (14), the proper witness vertices contribute at most \(C r^h q_h/q_{h-1}\). For each attached tree, any vertex among the first K+1 positions of the whole tree must be among the first K+1 positions of its attached tree. In a single unconditioned GW tree, the expected successful-root count among its first K+1 DFS positions is exactly
\[
 q_h\sum_{j=1}^{K+1}\Pr(L\ge j)
 \le C q_h\sqrt{K+1},
\]
by independent future fringe exploration at each existing position, as explained in Section 3, and the size tail (5). If that attachment was conditioned on failure of some \(E_j\), divide by at most \(1-q_1\) to obtain the same bound up to a fixed constant. Sum over all attached trees given witness information, and average. Terminal witness roots can be counted again in this upper bound harmlessly. This proves (28).

With \(q_h\ge b/n\), the first term in (28), divided by \(n q_h\), is at most \(C r^h/(n\sqrt{q_h})=O(n^{-1/2}(\log n)^{\log_2 r})\to0\), by (19),(20). The second term divided by \(nq_h\) is bounded by \(C\sqrt{M_n+1}\mathbb E[R_h\mid E_h]/n=o(1)\), since \(M_n=o(n)\) and (25). Bounded heights also satisfy these bounds with fixed constants. Thus \(D_h(M_n)=o(nq_h)\). Multiplying by the probability of root success gives
\[
 \sum_{\ell=1}^{M_n}
 \Pr(L\ge\ell+1,\ E_h(T),\ E_h(T_{u_{\ell+1}}))
 =q_h D_h(M_n)=o(nq_h^2), \tag{29}
\]
where \(u_j\) is the j-th vertex in DFS order. This is exactly their condition (C).

A critical finite positive variance law is in the normal domain of attraction, i.e. stable index 2, so (27),(29) meet the hypotheses of Kortchemski–Vetter Theorem 1.1 for marks \(G_h=1_{E_h}\). Their theorem yields total variation convergence in the bounded-mean regime and a law of large numbers in the divergent-mean regime, precisely (17). The vanishing-mean case was already proved directly in Section 6. For arbitrary bounded \(nq_h\) not bounded away from zero, every subsequence contains a further subsequence either tending to zero or bounded below by a positive constant, so the two established cases imply the same total variation statement on the original sequence. If h=0 occurs infinitely often, the count there is deterministically n and only the abundant assertion is relevant. This completes (17) for all finite variance offspring.

## 9. Exact all-r lattice concentration

From (17) and subsequences we get the analogue of (3) for all finite variance laws, with \(q_h\) evaluated by (1). Let \(L_n=\log n\) only in this paragraph. Since \(a_h\) increases strictly to infinity, for \(L_n>0\) there is a unique bracketing index j such that \(a_j\le L_n<a_{j+1}\). The nearest index \(k_n\) is either j or j+1. By (19) we have
\[
 2a_h-C\le a_{h+1}\le r a_h+C
\]
with a fixed C. Thus \(a_j\ge(L_n-C)/r\) and \(a_{j+1}-a_j\ge a_j-C\ge L_n/r-O(1)\). If \(k_n=j\), then \(a_{j+1}-L_n\ge(a_{j+1}-a_j)/2\ge L_n/(2r)-O(1)\) by the nearest-index convention, while \(a_{j-1}\le (a_j+C)/2\le L_n/2+O(1)\). If \(k_n=j+1\), the nearest convention gives \(L_n-a_j\ge (a_{j+1}-a_j)/2\ge L_n/(2r)-O(1)\), and \(a_{j+2}\ge2a_{j+1}-C\ge2L_n-C\). In both cases some fixed \(\epsilon_r>0\) satisfies eventually
\[
 a_{k_n-1}\le (1-\epsilon_r)L_n,\qquad
 a_{k_n+1}\ge (1+\epsilon_r)L_n.
\]
The indices are positive for all sufficiently large n by \(a_h\to\infty\) and (20). Hence \(nq_{k_n-1}\to\infty\) and \(nq_{k_n+1}\to0\), which prove \(H_n\in\{k_n-1,k_n\}\) with probability tending to one. Using the maximum-law formula at the middle height k_n proves (18). This is a full lattice-scale distribution rule, even if some higher moments are infinite and the elementary constant representation (2) does not hold.

The proof of this extension deliberately invokes Kortchemski–Vetter Theorem 1.1 instead of claiming their general marked-fringe result independently. Their own application to complete r-ary trees had exact internal degrees, not literal pruning; our witness law and estimates (22)–(29) verify the theorem's hypotheses for a different mark and remove the finite-r-th-moment restriction. The exact direct source is https://arxiv.org/pdf/2607.22291, pp. 3–4 (Assumptions M and C; Theorem 1.1), and its later complete-r-ary application defines the exact-degree non-fringe relation by grafting onto leaves only. No results outside the original finite-variance setting or on homeomorphic embeddings are asserted in this extension.
