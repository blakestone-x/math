# Uniform extreme occupancy and arrival processes for random-permutation partial products in every finite group

January 2, 2027 — mathematical proof independently reconstructed and audited.

## 1. Statements and scope

Let \(G\) be any finite group, not necessarily abelian, of order \(n\). For a uniform permutation \(x_1,\dots,x_n\) of its elements let \(P_j=x_1\cdots x_j\) (ordered product), and let \(L_g(m)\) count its visits to \(g\) at times \(1,\dots,m\), \(M_m=\max_g L_g(m)\), \(Z_{m,k}=\#\{g:L_g(m)\ge k\}\). The initial identity is not counted. Define \(\beta=m/n\), \(\Lambda_{n,m,k}=n e^{-\beta}\beta^k/k!\). The endpoint product need not be deterministic.

**Theorem 1 (all groups, all prefixes).** Uniformly in all group types of size \(n\), \(0\le m\le n\) and integers \(k\ge2\),
\[
 \Pr(M_m<k)=\exp(-\Lambda_{n,m,k})+o(1).
\]
Whenever \(\Lambda\to\lambda<\infty\), the exceedance count converges in law and total variation to \(\operatorname{Poisson}(\lambda)\); when \(\Lambda\to\infty\), \(Z_{m,k}/\Lambda\to1\) in probability in the moving-threshold or sparse regime (for bounded \(k\) and \(\beta\) bounded away from zero, the exact mean factor is instead the Poisson tail, as for independent allocation). More precisely, for any fixed positive fraction \(a\) and \(an\le m\le n\), \(M_m/(\log n/\log\log n)\to1\) in probability and in all positive moments, with the same moving two-integer concentration as [A]. For each fixed \(k\ge2\), the first \(k\)-fold visit divided by \(n^{1-1/k}\) has limiting survival \(\exp(-t^k/k!)\).

**Theorem 2 (empirical and joint laws).** The empirical distribution of all \(L_g(m)\) converges in probability in total variation, uniformly over \(0\le m\le n\), to \(\operatorname{Poisson}(m/n)\). In particular the number of distinct partial products of a full random permutation is \((1-e^{-1}+o_{\mathbb P}(1))n\), with the same relative asymptotic in expectation. This gives the direct nonabelian analogue of Lev's old conjecture, whose abelian form was already proved in [K,B,BE].
Let \(D_n=\lceil(\log n)^8\rceil\). For prescribed distinct target elements and every prefix \(n^{1/3}\le m\le n-D_n\), the relative local joint laws of [A, Theorem 2 and §5.3] hold exactly as there, including growing order \(O(\log n/\log\log n)\). No fixed-target assertion is made at the untrimmed endpoint.

**Theorem 3 (unmarked arrival process, all groups).** All the unmarked clock Poisson arrival process, joint independence of a fixed number of different moving collision levels, ordinary fixed-level birthday arrival process, and dense backward time conclusions of [P] hold for these arbitrary groups. The deterministic compact-space label-marked versions of [P] hold as well: outside the trimmed suffix the prescribed-label estimates suffice; in any fixed compact clock window the expected count of visits crossing the threshold inside the trimmed suffix is \(o(1)\) whenever the suffix can contribute, as proved in §6. This gives the full marked process even though the unconditional endpoint fixed-label law is not asserted. The proof of the extreme count at the full endpoint uses relative labels, not a hypothetical uniform law for the endpoint product.

The principal new tool is a noncommutative collision-partition estimate for a short sample of distinct elements of a spectrally uniform pool. It requires no structure theory of finite groups. The relative label trick handles the full endpoint; merely replacing commuting character swaps by matrix products would not justify that step.

## 2. Uniform random pools and distinct-sample product mixing

Write \(\ell=\log n\), and fix \(A>0\). Let \(R=\lceil A\ell/\log\ell\rceil\), \(h=\lceil100(R+1)\ell\rceil\). For sufficiently large \(n\), \(R h=o(D_n)\). All constants can depend on \(A\). Every irreducible representation \(\rho\) is taken unitary, of dimension \(d_\rho\). The orthogonality identity \(\sum_\rho d_\rho^2=n\) and the fact that \(\sum_{g\in G}\rho(g)=0\) for nontrivial irreducibles follow from the finite-group regular representation and averaging onto invariant vectors.

**Lemma 1.** Let \(S\) be a uniform subset of \(G\) of a fixed cardinality \(s\) in \([D_n,D_n+Rh]\). Then except on an event of probability at most \(\exp(-c\ell^2\log\ell)\), for all nontrivial irreducibles,
\[
 \left\|s^{-1}\sum_{x\in S}\rho(x)\right\|\le 1/8.       \tag{4}
\]
In fact this holds with that error for every \(D_n\le s\le 2D_n\). If at most \(Rh\) elements are deleted from such a pool, the mean operator norm on the remainder is at most \(1/4\), uniformly over every choice of the deleted elements.

Proof. First draw \(s\) iid uniform group elements, and for a fixed nontrivial \(\rho\) let \(H_i\) be the \(2d_\rho\)-dimensional self-adjoint dilation of \(\rho(x_i)\), namely \(\begin{pmatrix}0&\rho(x_i)\\\rho(x_i)^*&0\end{pmatrix}\). Each has norm one and mean zero. Take \(p=\lceil\ell^2\rceil\). In the trace expansion of \((\sum H_i)^{2p}\), any word in which an index occurs exactly once has expectation zero: condition on all other matrices and integrate that factor. Every remaining word uses at most \(p\) distinct indices and has absolute trace at most \(2d_\rho\). The number is at most \(\sum_{j=1}^p\binom{s}{j}j^{2p}\le p s^p p^{2p}\). Positivity of the even power and Markov give
\[
 \Pr\left(\|s^{-1}\sum_i H_i\|>1/8\right)
 \le 2d_\rho\,p\,(64p^2/s)^p .
\]
The norm of the sum of dilations is the norm of the sum of the original matrices. The probability of any repeated draw is at most \(s(s-1)/(2n)=o(1)\); conditioning on all draws being distinct thus multiplies this bound by at most two and gives the uniform subset. Sum over representations, using \(\sum d_\rho\le n\). Since \(p^2/s=O(\ell^{-4})\), the result follows. Removing at most \(Rh=o(D_n)\) changes the normalized sum bound to at most \((s/8+Rh)/(s-Rh)\le1/4\). ∎

**Lemma 2 (spectral pool mixing).** Suppose a pool \(S\) has size \(s\ge D_n-Rh\) and every mean in (4) has norm at most \(1/4\). Draw \(h\) distinct elements \(Y_1,\dots,Y_h\) uniformly in order from it. Then, uniformly over \(u\in G\),
\[
 \Pr(Y_1\cdots Y_h=u)=n^{-1}(1+O(n^{-10R-10})).       \tag{5}
\]

Proof. Let \(X_1,\dots,X_h\) instead be iid uniform on \(S\), and condition that all are distinct. Partition inclusion–exclusion gives the exact identity
\[
 {\bf1}_{\{\rm distinct\}}=\sum_{\pi}\mu(\pi)
 {\bf1}_{\{X_i=X_j\ {\rm whenever}\ i,j\ {\rm in\ same\ block\ of}\ \pi\}},
 \quad
 \mu(\pi)=\prod_{B\in\pi}(-1)^{|B|-1}(|B|-1)! .
\]
For completeness this is ordinary Möbius inversion on the partition lattice: on a given equality partition it is the product over its blocks of the signed permutation cycle count, which is one for a singleton and zero for a block of size at least two (the signed sum of all permutations). If the defect \(j=h-|\pi|\), the equality constraint has probability \(s^{-j}\); conditional on it the block values are independent uniform elements of \(S\), not required to be distinct. At least \(h-2j\) positions are singleton blocks. In the ordered matrix product \(\rho(X_1)\cdots\rho(X_h)\), condition on all repeated-block values; each independent singleton can be integrated into a mean operator of norm at most \(1/4\), while all other factors are unitary. Thus the resulting mean norm is at most \(4^{-\max(h-2j,0)}\). This argument needs no commutation, and applies to the ordered product exactly.

Summing \(|\mu(\pi)|\) over defect \(j\) gives the unsigned Stirling number of the first kind \(c(h,h-j)=e_j(0,1,\dots,h-1)\le h^{2j}\) (it counts permutations by number of cycles, and follows also from the elementary insertion recurrence). Since \(h^2/s=o(1)\),
\[
 \left\|\mathbb E[\rho(X_1\cdots X_h){\bf1}_{\rm distinct}]\right\|
 \le \sum_{j=0}^{h-1}(h^2/s)^j4^{-\max(h-2j,0)}
 \le 3\cdot4^{-h}.
\]
Indeed for \(j\le h/2\) factor \(4^{-h}(16h^2/s)^j\), and for \(j>h/2\) the geometric remainder is at most \(2(h^2/s)^{h/2}\le 4^{-h}\) for large \(n\). Distinctness probability is \(1-O(h^2/s)\ge1/2\). Thus each nontrivial Fourier matrix of the distinct product has norm at most \(6\cdot4^{-h}\). Fourier inversion on the finite group bounds the absolute pointwise difference from uniform by \(n^{-1}\sum_{\rho\ne1}d_\rho^2\,6\cdot4^{-h}\le6\cdot4^{-h}\). Since \(h\ge100(R+1)\ell\), the relative bound in (5) follows. ∎

The same reasoning works for any fixed material surrounding the chunk on either side, because fixed left and right multiplication maps a given target to a unique target; we use the simplest contiguous chunk choice below.

## 3. Joint ordered block probabilities with a reserve

Consider any list of at most \(R\) disjoint nonempty consecutive position intervals whose ordered products are prescribed, and suppose at least \(D_n\) other positions are unconstrained (the reserve). No restriction on the positions or the products except disjointness is needed. A prescribed block is called short if its length is less than \(h\), long otherwise. We claim
\[
 \Pr(\text{all }r\text{ prescribed products})
 = n^{-r}(1+O(n^{-3}))\quad\text{if every block is long},           \tag{6}
\]
and in general
\[
 \Pr(\text{all }r\text{ prescribed products})\le 2^{r+1}n^{-r}.      \tag{7}
\]
Here \(r\le R\), and for \(r=0\) the empty event is exact. The absolute error terms will be negligible even relative to \(n^{-R}\).

Expose all short blocks first, one at a time, leaving the last position of each block until the other positions of that block are exposed. The ordered product equation uniquely forces that last value, irrespective of commutation. There are at least \(n-Rh\) still available values at each such last reveal; conditioning on every previously revealed value and satisfied constraint, the probability is at most \(1/(n-Rh)\). If there are \(s_0\) short blocks, the total success probability of those constraints is at most \((n-Rh)^{-s_0}\le 2^{s_0}n^{-s_0}\).

In each long block leave its first \(h\) positions unexposed. Leave any fixed \(D_n\) positions from the unconstrained reserve unexposed. Now reveal every other position. The pool of values at these predetermined unexposed positions is unconditionally a uniform subset of size \(D_n+q h\) with \(q=r-s_0\) long blocks; this is true regardless of the reveal order and even though conditioning on the short-product events might alter its law. We do NOT assume uniformity after such conditioning. Instead the unconditional bad-pool probability from Lemma 1 is \(\exp(-c\ell^2\log\ell)=o(n^{-R-10})\), so it is harmless even without conditioning. On each actual realization of the revealed values with a good pool, the remaining assignment is uniformly random on those unexposed slots. Sequentially reveal the \(q\) long chunks. Each conditional remaining pool is formed by deleting at most \(Rh\) entries from the good original pool, and is spectrally uniform by Lemma 1. Each long-block constraint is now a single target for its leading chunk product, since its remainder is known. Lemma 2 gives conditional probability \(n^{-1}(1+O(n^{-10R-10}))\) for each constraint even conditioned on success of previous ones; the bound holds for every realized previous chunk. Iteration yields \(n^{-q}(1+O(Rn^{-10R-10}))\). If all blocks were long, integrate over the good original pool event, of probability \(1-o(n^{-R-10})\), and include the bad pool error to prove (6). With short blocks use the earlier probability upper bound and add the unconditional bad pool error, obtaining (7). This proves the claimed block lemma, both for reserve at the end and for a noncontiguous reserve.

## 4. Relative factorial occupancy through the complete endpoint

For \(n^{1/3}\le m\le n-D_n\), ordered partial targets at distinct increasing times \(t_1<...<t_r\le m\) prescribe disjoint consecutive block products \(u_1=g_1\), \(u_i=g_{i-1}^{-1}g_i\), where \(g_i\) here is the target at time \(t_i\). Their lengths are \(t_1,t_2-t_1,\dots,t_r-t_{r-1}\); the unconstrained suffix contains at least \(D_n\) entries. Short blocks occur in at most \(rh\binom{m}{r-1}\) tuples by deleting the position after a specified short gap and recording its length and slot (for the initial block delete the first position). For \(r\le R\) this fraction is \(O(r^2h/m)=n^{-1/3+o(1)}\) uniformly. Multiply by the error factor \(2^{r+1}=n^{o(1)}\). For distinct prescribed labels \(g_1,\dots,g_b\), expand the binomial moments with orders \(k_i\ge0\), \(r=\sum k_i\le R\), as in [A, §3]. There are \(r!/\prod k_i!\) assignments of an increasing time tuple. The estimate (6) on good tuples and (7) on bad gives exactly
\[
 \mathbb E\prod_{i=1}^b\binom{L_{g_i}(m)}{k_i}
  =(1+o(1))\frac{\beta^r}{\prod_i k_i!},                             \tag{8}
\]
with relative error \(n^{-1/3+o(1)}\), uniformly even for growing orders and moving targets. The binomial-to-power correction uses \(\binom mr=m^r/r!(1+O(R^2/m))\). When \(r=0\) the identity is exact.

For **any** \(n^{1/3}\le m\le n\), the following averaged version is true, including the untrimmed suffix:
\[
 \frac1{(n)_b}\sum_{\substack{g_1,\dots,g_b\in G\\{\rm distinct}}}
   \mathbb E\prod_i\binom{L_{g_i}(m)}{k_i}
   =(1+o(1))\frac{\beta^r}{\prod_i k_i!}.                             \tag{9}
\]
Here \(b\) is fixed and \(k_i\ge0\). If an order is zero, the sum over its unused distinct label simply gives the appropriate factor \(n-b'+\cdots\) and cancels after division by \((n)_b\). Thus assume every order positive (the zero-total case exact).

For a fixed increasing time tuple and assignment of its positions to the \(b\) abstract colors, the sum over all distinct actual target labels is precisely the probability that these \(r\) partial products have the prescribed equality pattern. This assertion follows because every realization with that equality pattern supplies one and only one injective assignment of its used labels to the prescribed colors. Normalize the actual partial products by left-multiplying by \(P_{t_1}^{-1}\). Then the first relative product is the identity and the ordered increments from \(t_1\) to the successive times are products of the \(r-1\) internal gaps. The same equality pattern holds; its event is a disjoint union over the \((n-1)_{b-1}\) injective assignments of relative colors to group elements, with the color of the first position assigned to the identity. Each relative assignment is exactly a list of \(r-1\) prescribed internal block products. Neither the prefix before \(t_1\) nor the suffix after \(t_r\) is constrained.

If \(t_1+(n-t_r)\ge D_n\), these two outer ranges form a reserve large enough for (6),(7). When all internal gaps are at least \(h\), the equality-pattern probability is therefore
\[
 (n-1)_{b-1}n^{-(r-1)}(1+O(n^{-3}))
     =(n)_b n^{-r}(1+O(n^{-3})).                                  \tag{10}
\]
When some internal gap is short the same upper bound without the relative error and with factor \(2^{r+1}\) applies. The fraction of such tuples is again \(O(r^2h/m)\).

There remains the genuine seam \(t_1+(n-t_r)<D_n\). This is impossible for \(m\le n-D_n\); otherwise \(m\sim n\). If \(r=1\) it is impossible because \(t_1=t_r\); if \(r\ge2\), one of the \(r-1\) internal gaps has length at least \((n-D_n)/(r-1)>D_n\). Discard its product equation entirely and use this interval as the unconstrained reserve. All other relative target equations are still necessary, so the original equality pattern has probability at most the union bound over \((n-1)_{b-1}\) relative label assignments times \(2^{r+1} n^{-(r-2)}\) by (7); i.e. at most \(2^{r+1} n (n)_b n^{-r}\). Even when the assignment has zero remaining constraints this is a valid bound. No independence of the discarded equation is asserted.

The number of seam tuples is at most \(D_n^2\binom{m}{r-2}\) because both outer margins are less than \(D_n\); delete the first and last positions and record them. Their fraction is \(O(D_n^2 r^2/m^2)\), which after the extra \(n\,2^{r+1}\) factor is \(n^{-1+o(1)}\) since \(m\sim n\). Thus every bad-tuple contribution is negligible relative to the main term (10). Counting the \(r!/\prod k_i!\) assignments and dividing by \((n)_b\) proves (9), uniformly with relative error \(n^{-1/3+o(1)}\). This seam argument is the reason the maximum/empirical result is not restricted to a trimmed prefix.

## 5. Inversion, maximum and empirical laws

For the trimmed prescribed-label version (8), apply exactly the elementary finite alternating inversion [A, §4], and for the full averaged version (9), apply the same inversion after summing uniformly over distinct labels. It remains valid because the averaging weights are positive and independent of the counts. Explicitly for fixed \(b,J\) use the truncations
\[
 \sum_{\sum j_i\le J}(-1)^{\sum j_i}
    \prod_i\binom{k_i+j_i}{k_i}\,
    \mathbb E\prod_i\binom{L_{g_i}(m)}{k_i+j_i}.
\]
Even and odd \(J\) bracket the probability of equality of all counts. The cancellation of factorial coefficients after division by \(B=\beta^r/\prod_i k_i!\) leaves exactly \(\prod_i\beta^{j_i}/j_i!\), whose truncated sum converges uniformly for \(0\le\beta\le1\) to \(e^{-b\beta}\). Enlarge \(A\) to cover the fixed truncation, take \(n\to\infty\) then \(J\to\infty\). Both prescribed (trimmed) and uniformly averaged (full) local probabilities are thus
\[
 (1+o(1))e^{-b\beta}\beta^r/\prod_i k_i!.                           \tag{11}
\]
The same relative formula holds for simultaneous upper tails when every \(\beta/(k_i+1)=o(1)\), since each term of the difference from equality is bounded by the corresponding binomial moment with one order increased, whose ratio to \(B\) is \(O(\beta/(k_i+1))\). This covers growing \(k_i\) and every sparse fixed-order regime. The estimates are uniform even when \(\beta\to0\), provided \(m\ge n^{1/3}\).

For \(k\ge2\) at the active scales \(k=O(\ell/\log\ell)\), with \(k\to\infty\) or \(\beta\to0\), use (11) in the exact identity \(\mathbb E(Z_{m,k})_b=\sum_{\rm distinct}\Pr(L_{g_i}\ge k\ \forall i)\). This gives \((1+o(1))\Lambda^b\) for every fixed \(b\). For finite \(\Lambda\) limits the factorial moments yield Poisson convergence (or elementary inclusion–exclusion for every count, followed by tightness); for divergent \(\Lambda\) the first two give relative concentration. In particular the absence probability is \(e^{-\Lambda}+o(1)\) in all these regimes. If both \(k\) bounded and \(\beta\) bounded away from zero, the averaged joint **exact** local probabilities (11) for order \(k\) imply by the second moment that there are \(\gg n\) labels with exactly \(k\) visits, with probability tending to one; the absence probability tends to zero, as does \(e^{-\Lambda}\). The empirical exact Poisson tail concentration in this regime follows from the empirical result below. If \(k\) exceeds \(2\ell/\log\ell\), bound its exceedance probability by that at the integer threshold \(\lceil 2\ell/\log\ell\rceil\), where \(\Lambda=o(1)\); uniformly so. For \(m<n^{1/3}\), two distinct partial products coincide only if the intervening block product is identity; expose its entries last-value-last to see probability at most \(1/(n-m)\), so the union over all pairs is \(O(m^2/n)=o(1)\). In that range \(\Lambda\le m^2/(2n)=o(1)\). These cases, via subsequences if necessary, prove uniform Theorem 1, including all moving thresholds and finite or infinite exceedance limits in their stated ranges.

The macroscopic dense two-integer and moment conclusions follow from the same estimates as [A, §5]. For clarity choose \(k_0\) maximal with \(\Lambda_{n,m,k_0}\ge1\); \(k_0\sim\ell/\log\ell\) uniformly \(\beta\in[a,1]\), and consecutive ratios \(\Lambda_{k+1}/\Lambda_k=\beta/(k+1)\). Hence \(\Pr(M_m<k_0-1)=o(1)\), \(\Pr(M_m\ge k_0+2)=o(1)\); along any subsequence either \(\Lambda_{k_0}\to\infty\) and then \(M_m\ge k_0\) with high probability or \(\Lambda_{k_0}\) bounded and then \(M_m<k_0+1\) with high probability, yielding the same two-integer alternatives as [A]. For moments of any fixed order \(p>0\), take \(K=\lceil (p+3)\ell/\log\ell\rceil\). The factorial bound (9) with \(b=1\) at order \(K\) gives \(\Pr(M_m\ge K)\le(1+o(1))n/K!=n^{-p-2+o(1)}\); since \(M_m\le n\), this tail contributes \(o(1)\) to even the unnormalized moment of order \(p\). The bounded part \(M_m\le K\) then yields the claimed normalized all-moment convergence by the established convergence in probability and boundedness. At the sparse fixed \(k\) scale take \(m=\lfloor t n^{1-1/k}\rfloor\), and \(\Lambda\to t^k/k!\), proving its first-arrival law.

For the empirical distribution, (11) with fixed \(k_1=k_2=j\) and respectively one and two averaged labels proves mean convergence and vanishing variance for the normalized number of labels with exactly \(j\) visits. This includes \(j=0\) using the fixed finite inversion with zero orders. The empirical mass of counts \(>J\) is at most \(1/(J+1)\), since there are at most \(n\) visits in total, and the Poisson tail has the same bound. Sum finitely many coordinates, then let \(J\to\infty\). For \(m<n^{1/3}\), the empirical positive mass is deterministically at most \(m/n\) and the Poisson positive mass at most \(m/n\), so the assertion holds trivially there. The distinct-products full-prefix corollary is the \(j=0,m=n\) case and boundedness gives expectation convergence.

## 6. Joint marked clock processes, including full endpoint

Use exactly the notation and arrival-process theorem [P]: \(\tau_{g,k}=\inf\{m:L_g(m)\ge k\}\), clock \(C_{n,k}(m)=n e^{-m/n}(m/n)^k/k!\), endpoint \(L_{n,k}=n/(e k!)\). On each fixed compact window and any finite list of distinct moving collision levels with convergent endpoints in \([0,\infty]\), we first truncate observation times at \(n-D_n\). All required **mixed-domain** relative binomial moments in [P, §2] follow from (6),(7): choose independent auxiliary uniform subsets in each prescribed domain, all contained in \([1,n-D_n]\). As in [P], when each domain size at least \(n^{1/3}\) the relative number of tuples with duplicates or short initial/internal gaps is \(O(R^2 h/n^{1/3})\); count each occurrence's marginal and condition on all other occurrences in its own domain (at most \(R\) removals), so probability of another occurrence in a length-\(2h\) interval is at most \(2h/(d-R)\). For the initial gap use the same uniform marginal. A suffix gap no longer needs testing, since the reserve exists deterministically. The error factor \(2^{R+1}\) is absorbed. If a domain is tiny use the crude bound \(2^{R+1}n^{-r}\) on every admissible tuple from (7). Consequently each mixed-domain and crude bound of [P] holds with this immaterial factor two, preserving every relative asymptotic and polynomial saving. Assignments of repeated target labels cause no problem because the constraints are on mutually distinct ordered times; (6),(7) allow arbitrary target products. All subsequent steps of [P, §§3–7] depend solely on these two bounds: finite weighted inversion for mixed-prefix probabilities, repeated-label witnesses across distinct levels, joint factorial moments for disjoint clock cells and deterministic mark sets, Laplace functionals and tightness. They can therefore be applied verbatim on the truncated prefix. In particular the marked process is on the same clock as before, with terminal cap \(C_{n,k}(n-D_n)\) rather than \(C_{n,k}(n)\). For relevant \(k=O(\ell/\log\ell)\) their ratio is
\[
 e^{D_n/n}(1-D_n/n)^k=1+o(1).
\]
If the levels exceed that range with endpoint tending to zero, the maximum theorem makes the process empty with probability tending to one. Thus all asserted limit clocks, including infinite endpoints, are unchanged by truncation.

It remains to justify not only the unmarked count but the **marked** process at the actual endpoint. If the original clock endpoint tends to infinity, every fixed bounded window precedes the trimmed suffix for all sufficiently large \(n\): the trimmed terminal cap tends to infinity as well. If its endpoint tends to zero, the full theorem already makes the process empty. If its endpoint tends to \(\lambda\in(0,\infty)\), necessarily \(k\to\infty\), \(k=O(\ell/\log\ell)\). At both prefixes \(m=n-D_n,n\) we have \(\Lambda_{n,m,k}\to\lambda\), and §5's averaged first moment estimate gives \(\mathbb EZ_{n,k}=\lambda+o(1)\) and \(\mathbb EZ_{n-D_n,k}=\lambda+o(1)\). The exceedance counts are pathwise nondecreasing in the prefix. The probability any new label hits this threshold during the suffix is at most the expected difference of these counts, which is \(o(1)\). This argument requires no uniformity whatsoever of the actual endpoint product or its label. The same reasoning for any fixed number of levels and a union bound proves that all relevant additional atoms, with any deterministic marks, are absent with probability tending to one in the relevant finite windows. Consequently all full marked arrival limits, joint independence and backward limits of [P] follow. We do not infer their pointwise fixed-target endpoint probabilities from this disappearance of a globally rare set.

## 7. Sources and scope

[A] *Exact extreme occupancy laws for partial sums of uniformly permuted finite abelian groups*, January 2, 2027, immutable proof https://github.com/blakestone-x/math/blob/9df0772b15540d82bcf6cad91610478981aa8564/Probability/LevKongBrasoveanuBeker-RandomPermutationPartialSums-ExactMaximumVisitMultiplicity-RelativeGrowingOrderOccupancyExtremeLaw-20270102/proof.md . Prior abelian relative factorial-to-probability inversion and extreme thresholds credited.

[P] *All collision levels: joint marked Poisson arrival processes for random-permutation partial sums*, January 2, 2027, abelian companion, immutable proof https://github.com/blakestone-x/math/blob/a3e9704a488e44b17691cef34a304d0a2e15462b/Probability/LevKongBrasoveanuBeker-RandomPermutationPartialSums-AllCollisionLevels-JointMarkedPoissonArrivalProcesses-UniversalDeterminantClock-20270102/proof.md . Mixed-domain moment argument and repeated-label collision control, conditional on the requisite block estimates, credited exactly.

[L] V. F. Lev, *Permutations in abelian groups and the sequence n! mod p*, European J. Combin. 27 (2006), 635–643, DOI 10.1016/j.ejc.2005.03.003. Original abelian expected range problem already proved by the following works; no first abelian proof is claimed.

[K] W. Kong, *On Lev's conjecture on random partial sums in finite abelian groups*, arXiv:2612.33544v1, December 20, 2026; actual §2 Lemma 1 character pair swaps, §3 Lemma 2 missing-target estimate. [B] A. Brasoveanu, *Distinct partial sums of a random ordering of a finite abelian group: a proof of Lev's conjecture*, arXiv:2612.33393v1; actual §4 conditional Fourier and §6 short-block-first exposure with exact collision bound; exact mean correction and variance. [BE] A. Beker, *On the number of distinct partial sums in random orderings of finite abelian groups*, arXiv:2612.41925v1, abelian range LLN. We do not claim first short-block exposure, abelian pair swaps or abelian occupancy results.
[D] D. Berend and S. Mamana, *On random permutations of finite groups*, DOI 10.1007/s10801-020-00999-4, adjacent cyclic differences/ordered products rather than cumulative products.
[H] A. Müyesser and A. Pokrovskiy, *A random Hall-Paige conjecture*, arXiv:2204.09666, Invent. Math. DOI 10.1007/s00222-025-01328-x, sequenceability existence classification for large groups, not distribution of uniformly random cumulative products.
Recent *Graham's rearrangement conjecture in finite groups*, arXiv:2612.02209, proves existence of a valid ordering of every sufficiently large set of nonidentity elements, not statistics of the uniform ordering of all elements. These stronger existence theorems are logically different.

Current scoped search for partial products of random permutations, nonabelian group distinct occupancy and Lev analogue, yields above abelian and sequenceability/adjacent-pair works, no same uniform nonabelian range/extreme/arrival result. Fresh raw WRS 14,045/AIRR 5,380 title and abstract check on January 2, 2027, nonabelian within 100 characters of occupancy/local visits/partial sum/product and partial products within 100 characters of random or permutation (both orders) returned no exact record. The actual complete and untruncated Probability subtree at main a3e9704a488e44b17691cef34a304d0a2e15462b (14,314 entries) contains only the two explicitly pinned abelian parent packets and no nonabelian permutation occupancy, partial product, or ordered noncommutative collision alias. No claim that Lev stated the nonabelian variant or that literal old conjecture remains open after 2026. This manuscript establishes the natural stronger all-group result through a different ordered-matrix technique; not a result about arbitrary subsets of groups or endpoint marginal equidistribution.

Independent cold mathematical reconstruction passed by two peer research lanes and the director, including the noncommutative pool concentration, distinct-product Fourier estimate, full-prefix seam, and joint marked endpoint transfer. Current-source and own-tree screening above found no exact duplicate within the checked scopes; this is not an external peer-review or formal Lean certification claim.
