# A quenched Gaussian law for uniform leaf depths in prime predecessor trees

## Abstract

The Ford–Konyagin–Luca probabilistic model of Pratt trees uses a branching Poisson–Dirichlet cascade. OpenAI's September 2026 prime-predecessor manuscript reports the root factorization law but explicitly leaves recursive independence as an additional hypothesis. We prove, conditional on a precise quantitative weighted shifted-prime input reported by Plasma AI, a recursively valid **two-tag** limit that persists for a growing number of generations. Choose a prime p uniformly up to X and consider the expanded Pratt tree with prime factors of each predecessor counted with multiplicity. Its uniform-leaf depth distribution, centered at \(\log\log p\) and scaled by \(\sqrt{\log\log p}\), converges in probability over p to the standard Gaussian. The same holds for the path that chooses each child in proportion to its logarithmic mass. A single tag converges through a renewal process of independent exponential decrements on the log-log scale; two tags share a geometrically stopped common spine and then evolve independently. The key is a total-variation reset to a mixture of uniform prime dyads under the weighted input, so iteration of the estimate is valid without assuming anything about the conditional law at a fixed prime. We also transfer from logarithmic weights to actual uniform leaves using the quantitative prime workload variance. Using the classical unconditional lower bound on the number of finite prime chains, we also establish the identical result under (W) alone for uniform terminal leaves of the ordinary distinct-child Pratt tree and for a uniformly selected finite prime chain with top p. This is a conditional theorem on depth profiles, not a theorem on the longest path, the full all-branches cascade, or the unconditional status of the imported deep analytic estimate.

## 1. Definitions, input and statement

Write \(P\) for a random prime uniform on \(x<p\le2x\), unless explicitly stated otherwise. For p odd, its predecessor tree has root p and child occurrences given by the prime factors of p−1 counted with multiplicity. Every child is expanded recursively by the same rule, stopping at 2. We distinguish prime occurrences even if they have the same numerical label. This is the multiplicity-expanded variant of the usual Pratt tree. Write \(D_p\) for a depth in edges (so the tree rooted at 2 has depth zero).

There are two probability laws on its terminal leaves:

* Logarithmic path law: from a node q>2, select each child occurrence r with probability \(\log r/\log(q-1)\), independently at successive nodes.
* Uniform leaf law: choose one of the finitely many terminal leaf occurrences with equal probability. Equivalently, at every node q choose each child occurrence r with probability \(F(r)/F(q)\), where F(2)=1 and \(F(q)=\sum_{r\mid q-1}v_r(q-1)F(r)\). The recursive choices then telescope to the uniform probability \(1/F(p)\) of each terminal leaf.

Let \(\mu_p^{\log},\mu_p^{\rm leaf}\) be the laws of their respective \(D_p\)'s on the fixed tree. Two samples from a fixed \(\mu_p\) always use independent random choices given p. This is not a choice of a uniformly random prime chain of every possible length or of a uniformly chosen internal node.

The exact analytic input is the following [P, §3, proposition labelled prop:weighted, equation eq:weighted]. With \(L=\log x,\ T=\log L,\ a=T^{-6},\ m=1/\lceil T^{20}\rceil\), define prime slots
\[
 J_j=(x^{a+jm},x^{a+(j+1)m}],\quad
 N_1=\lfloor(1-2a)/m\rfloor,\quad N_2=\lfloor(1-3a)/m\rfloor.
\]
Let \({\cal R}_1\) be the primes in \(\bigcup_{0\le j<N_1}J_j\), and \({\cal R}_2\) the ordered distinct prime pairs in \(J_i\times J_j\) with \(i,j\ge0,\ i+j+2\le N_2\). Assume for d=1,2 and **all** real weights w on \({\cal R}_d\) of absolute value at most one, independent of the parent prime p, that
\[
 {\mathbb E}_x\sum_{\substack{\mathbf q\in{\cal R}_d\\Q\mid p-1}} w(\mathbf q)
 =\sum_{\mathbf q\in{\cal R}_d}\frac{w(\mathbf q)}{Q}
                                  +O(T^{-7}),\qquad Q=\prod_i q_i. \tag{W}
\]
The error is uniform in the weights, and in real x sufficiently large. We import precisely this reported analytic estimate, conditionally. The unweighted fixed-slot Poisson–Dirichlet theorem alone is not enough.

**Theorem 1.** Conditional on (W), for either \(\mu_p=\mu_p^{\log}\) or \(\mu_p^{\rm leaf}\),
\[
 \sup_{z\in\mathbb R}
 \left|\mu_p\left\{D:\frac{D-\log_2p}{\sqrt{\log_2p}}\le z\right\}-\Phi(z)\right|
                           \longrightarrow0
 \quad\text{in probability over primes }p\le X .              \tag{1}
\]
Here \(\log_2p=\log\log p\) (not a base-two logarithm), \(\Phi\) is the standard normal CDF, and the finitely many small p for which the normalization is nonpositive may be omitted. The convergence also holds over prime dyads \(x<p\le2x\). In particular, the two normalized sample depths are asymptotically independent standard Gaussians when the common prime root is first sampled uniformly and the leaves are then chosen independently given the root.

The quantitative average CDF and two-sample CDF errors on the dyad, with T as above, are \(O((\log T)^{-3/2})\), uniformly in their real thresholds, for both laws. For every fixed \(\eta>0\), the fraction of primes in a dyad for which the supremum in (1) exceeds \(\eta\) is \(O_\eta((\log T)^{-3/2})\). These slow rates are not proposed as sharp. We establish only convergence of distribution functions, not convergence of the untruncated depth moments.

For context, Ford–Konyagin–Luca [FKL, §6] model the largest depth using the full independent cascade; its predicted normal order is \(e\log_2p\). We study the empirical distribution of the terminal leaf depths, whose center is instead \(\log_2p\). This does not assert the longest-path constant e. The more recent Bansemer–Breyer [BB, §8] directly reports conditional results on the maximum height, spread-height, and fixed-generation largest-factor distributions, and explicitly imports Plasma for the lower height direction. Those results are credited and are not our tagged depth theorem.

## 2. The one-step reset for logarithmic tags

For a real \(y\ge2\), let \(\nu_y\) be the uniform probability distribution on the primes in \((y,2y]\). It exists by Bertrand's postulate; for \(1<y<2\) set \(\nu_y=\delta_2\). In the following mixtures only the measure over the next prime is being approximated, not a conditional distribution given the exact parent p.

Let \(q\) be the numerical child selected by the logarithmic path rule from a fixed prime p. Its probability is
\[
 \lambda_p(q)=v_q(p-1)\frac{\log q}{\log(p-1)} .
\]
For p uniform in the dyad, the average of \(\lambda_p\) is a probability on primes. We claim
\[
 \left\|{\mathbb E}_x\lambda_p-\int_0^1\nu_{x^t}\,dt\right\|_{\rm TV}
                         \ll T^{-6}.                         \tag{2}
\]
Use the convention \(\|\cdot\|_{\rm TV}\) bounded by the supremum over bounded test functions of absolute value at most one; constant factors are immaterial.

We also need a joint distribution of two numerical children selected independently given p. Retain the label “same” if their numbers coincide, and “split” for an ordered pair of distinct numerical primes. Their measures on the resulting disjoint union have total mass one. The corresponding ideal probability consists of two subprobabilities:
\[
 \text{same: }\int_0^1 t\,\nu_{x^t}\,dt,\qquad
 \text{split: }\int_{u>0,v>0,u+v<1}
                      \nu_{x^u}\otimes\nu_{x^v}\,du\,dv .      \tag{3}
\]
The split subprobability is labelled split even in its negligible mass on equal numerical primes. Its first and second total masses are each \(1/2\). Then the total variation between the averaged actual labelled pair measure and (3) is also \(O(T^{-6})\).

Here is a proof of both claims with explicit boundary handling. For a prime q write \(t_q=\log q/L\). For the single and same tests restrict to
\[
 {\cal I}_1=\{q:2a\le t_q\le1-2a\},
\]
and for split to
\[
 {\cal I}_2=\{(q,r):q\ne r,\ t_q,t_r\ge2a,\ t_q+t_r\le1-4a\}.
\]
For sufficiently large T the restrictions lie in \({\cal R}_1,{\cal R}_2\). Indeed each grid upper endpoint differs by at most m from its corresponding coordinate, while the slack a in the inequalities dominates 3m. On these restrictions, an exceptional parent with a repeated factor q≥\(x^{2a}\) has probability \(O(Lx^{-2a})\): count candidate p−1 among all integers ≤2x by \(\sum_{q\ge x^{2a}}2x/q^2\), then divide by the asymptotic dyadic prime count. This cost is negligible compared with \(T^{-6}\). On every other parent the multiplicities on the retained labels equal one. The ratio \(\log(p-1)/L=1+O(L^{-1})\) uniformly on the dyad.

For bounded test functions on the retained labels, apply (W) with the test times \(t_q\), \(t_q^2\), or \(t_qt_r\), as appropriate. They have absolute value at most one. Therefore the actual restricted single, same and split measures have total variation \(O(T^{-7}+L^{-1}+Lx^{-2a})\) from the positive measures with respective weights
\[
 \frac{t_q}{q},\qquad \frac{t_q^2}{q},\qquad
                          \frac{t_qt_r}{qr}.                 \tag{4}
\]
This argument bounds the total variation directly, since (W) is uniform in arbitrary test weights. Concretely the actual single, diagonal and distinct pair probabilities on the good parent are indicator divisibilities times the displayed logarithmic factors, up to the denominator correction. Normalized counts of all tags together are always at most one, so the bad-parent deletion is legitimate. In applying (W) to the good-parent version, restore all parents before making the estimate; the corresponding truncated mass on a deleted parent, computed without multiplicities, is at most a fixed constant.

We compare (4) with the actual ideal mixture weights. If q lies in \({\cal I}_1\), the scales y for which q lies in \((y,2y]\) are exactly \(q/2\le y<q\), apart from endpoints of zero measure, both within \([2,x]\) for large x. Uniformly there, the prime number theorem gives
\[
 (\pi(2y)-\pi(y))^{-1}=\frac{\log y}{y}(1+O((\log y)^{-1}))
\]
using partial integration in the prime number theorem. Since \(\log y\ge2aL-\log2\), the error is uniform and negligible compared with a. With \(dt=dy/(Ly)\),
\[
 \int_0^1\nu_{x^t}(q)\,dt
 =(1+o(a))\frac{1}{L}\int_{q/2}^q\frac{\log y}{y^2}\,dy
 =\frac{t_q}{q}(1+O((aL)^{-1})+o(a)).                        \tag{5}
\]
The exact integral is \((\log q+1-2\log2)/q\). Likewise multiplication by t in the mixture gives weight \(\frac{t_q^2}{q}(1+O((aL)^{-1})+o(a))\), because t differs from \(t_q\) by \(O(1/L)\) on the interval. For q,r in \({\cal I}_2\) both t-intervals form a rectangle contained in \(u+v<1\); the double mixture in (3) therefore factors and gives \(\frac{t_qt_r}{qr}(1+O((aL)^{-1})+o(a))\). The total harmonic mass of these measures on the retained positions is bounded, either from (5) and its analogues summing against the ideal probabilities or from Mertens' theorem. Thus the summed errors of this comparison are o(a).

It remains to show that the restrictions omit only O(a) of the ideal probability, including the diagonal of the split measure. On the event \(y=x^t\ge2\), a sampled prime q lies in the interval with \(\log q/L=t+O(1/L)\); for y<2 we use the declared \(\delta_2\). The complement of \(3a\le t\le1-3a\) in \([0,1]\) has measure 6a. The corresponding statement in the triangle \(u,v>0,\ u+v<1\) follows by deleting the boundary strips \(u<3a\), \(v<3a\), and \(u+v>1-5a\), of total area O(a). On the remaining parameters each uniform dyad contains at least \(c x^{3a}/L\) primes for large x, by PNT; conditional on the scales, the two independent sampled primes coincide with probability at most \(C L x^{-3a}\). Thus the split diagonal omission is negligible. This proves the claimed omitted ideal mass. Since the actual measures are probabilities (single or the two labelled pair cases jointly), the preceding restriction comparisons show that the omitted actual mass is also O(a). This establishes (2) and (3) with the stated error.

## 3. Whole-path iteration of an averaged estimate

We explain why the averaged reset can be used recursively. For an arbitrary bounded function of the eventual depth after the first step, its conditional expectation given the next numerical prime q is a bounded deterministic function of q. All randomness of the remaining path is fresh. Thus (2), as total variation on q, allows substitution of the mixture of \(\nu_{x^t}\)'s for that next-prime law with error \(O(T^{-6})\). The substitution is valid for any such function, including an indicator of the eventual total depth or a bounded functional of both later paths given the pair. In the pair case, conditional on the two numerical children, the future random paths are independent. This holds even when the two numbers coincide: they are independent choices in the same deterministic subtree, or in identical copies of it. There is no need for the descendants of distinct primes to have independent factorizations.

We can therefore use a sequence of hybrid sampling laws. At each step in the surrogate prefix, conditional only on its current real scale y, the root prime is freshly uniform from \(\nu_y\); its unexpanded continuation can be replaced by a further mixture using the total-variation error at y. We do not condition on the exact numerical parent of an already expanded step. Formally let \(L_y\) be the probability law of the entire remaining single depth when p∼ν_y. Equation (2) and the deterministic continuation kernel give
\[
 \left\|L_y-\int_0^1(1+L_{y^t})\,dt\right\|_{\rm TV}
                     \le C(\log_2 y)^{-6}                   \tag{6}
\]
for y sufficiently large, where \(1+L\) denotes translation of a law by one. Let \(M_y\) be the joint law of two independent conditional depths from a shared prime with p∼ν_y. Equation (3) gives analogously
\[
 M_y\simeq
 \int_0^1 t\,[ (1,1)+M_{y^t}]\,dt
 +\int_{u,v>0,u+v<1}[(1,1)+(L_{y^u}\otimes L_{y^v})]\,du\,dv,
                                                               \tag{7}
\]
with total variation error \(C(\log_2 y)^{-6}\). The notation in (7) means translation by (1,1); the two measures are subprobabilities of mass 1/2. These are identities up to a controlled error for **laws**, not assertions of a pointwise transition or of independent prime factors at the next generation.

Choose a cutoff \(T_0\) with \(T_0\) large and use the ideal steps of (6) or (7) only while \(\log_2 y>T_0\). At cutoff use the actual law \(L_y\) or \(M_y\), unexpanded. Its depth is deterministically bounded by \(C e^{T_0}\): a prime child is at most half its predecessor prime except the final link 3→2, and the sampled prime is at most \(2\exp(e^{T_0})\) (or is 2). This remains true for both path sampling laws.

On the single ideal process, let \(s=\log_2 y\). The next scale is \(y^U\) for a uniform U∈(0,1), hence the next s is \(s+\log U\). Its decrement is an independent exponential of rate one. The expected sum of any nonnegative error bound \(f(s)\) over the ideal states before cutoff is exactly
\[
 f(T)+\int_{T_0}^{T} f(s)\,ds ,                               \tag{8}
\]
because the subsequent decrements are arrival times of a rate-one Poisson process in cumulative log-log distance. In particular for \(f(s)=Cs^{-6}\) it is \(O(T_0^{-5})\), uniformly for T≥T0.

In the common-spine case (7), choose the same branch with probability 1/2. Conditional on same, the relative coordinate t has density \(2t\) on (0,1), so its log-log decrement is exponential of rate two. Otherwise split, with relative coordinates (u,v) of density 2 in the open simplex. Thereafter each branch evolves with independent single ideal steps. The common-spine number of expanded nodes is at most a geometric variable of mean 2, with additional early stopping at cutoff. The expected total error along it is at most \(2CT_0^{-6}\); each of the two single continuations costs at most the bound (8).

For rigor the estimates accumulate by telescoping the hybrid replacements on a finite exploration up to N levels, bounding the total variation at each new node by the conditional error in (6) or (7) under the ideal prefix, using the contraction of total variation under the unexpanded continuation kernel. For both paths, after split, replacement in one product component costs at most that component's total variation. The resulting error is at most the expected sum just computed plus the probability of an ideal exploration still above cutoff at level N. The latter tends to zero as N→∞, because exponential decrements have a.s. divergent cumulative sum and the common trunk is geometrically finite. The actual finite tree also terminates. Thus the total-variation distance between actual whole-depth laws and the stopped ideal sampling procedure is \(O(T_0^{-5})\), for one or two tags. This explains exactly how a one-dyad estimate suffices for growing generations despite the absence of a pointwise Markov approximation.

## 4. Replace the logarithmic tag by a genuinely uniform leaf

The completely additive workload \(F(n)\) defined from its prime values above is the function \(W_2(n)\) in [C, Eq. (3)], the queue companion. Its value on a prime counts exactly the number of terminal leaves of the multiplicity-expanded predecessor tree. The elementary workload bounds (also the classical Pillai bounds for these additive quantities) give
\[
 \frac{\log q}{\log3}\le F(q)\le \frac{\log q}{\log2}.
                                                               \tag{9}
\]
In particular the leaf law is always well-defined. The elementary moment and renewal argument of [C, §4 Lemma 4, Eq. (20) and the subsequent C+D estimate], based solely on (W), gives an \(\alpha\in[1/\log3,1/\log2]\) such that uniformly over prime dyads \(y<q\le2y\),
\[
 {\mathbb E}_y(F(q)-\alpha\log q)^2
       \ll \frac{(\log y)^2}{(\log_2 y)^5}.                   \tag{10}
\]
For clarity this is a consequence of its prime dyad moments themselves: \({\mathbb E}_y F(q)=\alpha\log y+O(\log y(\log_2 y)^{-5})\) and \({\mathbb E}_y F(q)^2=\alpha^2(\log y)^2+O((\log y)^2(\log_2 y)^{-5})\), obtained by combining (20) with the harmonic B and C+D expansions. Expanding the square proves the assertion with \(\log y\); changing to \(\log q=\log y+O(1)\) does not alter the bound. We cite the pinned proof of the elementary renewal transfer, not an independent assertion of a deep arithmetic estimate.

For a fixed p, the leaf-child law is \(\kappa_p(q)=v_q(p-1)F(q)/F(p)\). The following deterministic comparison of two normalized positive vectors will be useful:
\[
 \sum_i\left|\frac{A_i}{\sum_j A_j}
             -\frac{B_i}{\sum_j B_j}\right|
 \le \frac{2\sum_i|A_i-B_i|}{\sum_j A_j}.                      \tag{11}
\]
Indeed add and subtract \(B_i/\sum_j A_j\) and bound the difference between the sums. Apply this with \(A_q=v_q(p-1)F(q)\) and \(B_q=\alpha v_q(p-1)\log q\). By (9) the denominator is at least a constant times L on the parent dyad. It suffices to bound
\[
 {\mathbb E}_x\frac1L\sum_{q\mid p-1}v_q(p-1)
                                  |F(q)-\alpha\log q|
                         \ll T^{-5/2}.                        \tag{12}
\]

We prove it without assuming a uniform primewise bound on the error. On the interior \({\cal I}_1\) remove repeated factors as in Section 2, and apply (W) to the nonnegative weight \(|F(q)-\alpha\log q|/(C L)\le1\), using (9). Its expected sum divided by L is bounded by a constant times \(T^{-7}+\frac1L\sum_{{\cal I}_1}|F(q)-\alpha\log q|/q\). Split the prime sum into dyads with y≥\(x^{2a}/2\). On each dyad, Cauchy–Schwarz and (10) imply
\[
 \sum_{y<q\le2y}\frac{|F(q)-\alpha\log q|}{q}
 \ll (\log_2 y)^{-5/2},
\]
since there are \(O(y/\log y)\) primes and the root mean squared error is \(O(\log y/(\log_2 y)^{5/2})\). Throughout these dyads \(\log_2 y\ge T-6\log T+O(1)\), so the bound is \(O(T^{-5/2})\). There are O(L) dyads. Partial dyads at the ends are bounded by their containing dyad, because the summands are nonnegative. This proves the desired bound on the harmonic sum. On omitted small or very large prime labels, the summand before normalization is bounded by a fixed constant times \(v_q(p-1)\log q\); their mean divided by L is \(O(a)\) by the omitted actual log-tag mass proved in Section 2. The bad-parent probability is negligible and on it the entire normalized sum is bounded by (9) and \(\sum_qv_q(p-1)\log q=\log(p-1)\). This proves (12).

Combining (11) and (12), the expected total variation between \(\kappa_p\) and \(\lambda_p\) on the uniform parent dyad is \(O(T^{-5/2})\). The same bound, multiplied by at most two, holds for the two independent child laws, including their deterministic same/split label. Thus (2) and (3) remain valid for actual **leaf** transitions with the larger error \(O(T^{-5/2})\). The remainder kernels in (6) and (7) are now the leaf continuation laws. The conditional choices are still independent given the fixed root; no uniform measure on trees has been postulated. By precisely the argument in Section 3, the whole-depth approximation error is now
\[
                       O(T_0^{-3/2})                        \tag{13}
\]
for a single or two leaf tags. This is also an upper bound for the smaller error of logarithmic tags, uniformly in T≥T0. Both sampling mechanisms may consequently be analyzed together in the same ideal process.

## 5. Gaussian limit and two-tag asymptotic independence

Take \(T_0=(\log T)/4\) for sufficiently large T. This tends to infinity but is much smaller than T. The depth left at cutoff is always between zero and \(Ce^{T_0}=CT^{1/4}\). The single ideal process takes
\[
           1+\operatorname{Poisson}(T-T_0)
\]
steps to first cross cutoff, since its independent rate-one exponential decrements are the successive arrival times of a Poisson process. Whether equality occurs at a threshold is immaterial because every positive arrival has a continuous distribution. The actual stopped ideal total depth differs from this count by a bounded residual of size \(CT^{1/4}\). The ordinary Poisson central limit bound, uniformly in real z, is \(O(\lambda^{-1/2})\) for mean \(\lambda\to\infty\); for example apply Berry–Esseen to \(\lfloor\lambda\rfloor\) independent Poisson(1) variables and one bounded-mean Poisson remainder (or the standard binomial-to-Poisson limit version). Centering at T rather than \(T-T_0\) costs \(O(T_0/\sqrt T)\), and the scale ratio tends to one with difference \(O(T_0/T)\). By sandwiching CDFs with a displacement \(CT^{-1/4}\), using boundedness of the Gaussian density, and then applying the whole-law error (13), we obtain
\[
 \sup_z\left|\mathbb E_x\mu_p\{(D-T)/\sqrt T\le z\}
                              -\Phi(z)\right|
      \ll (\log T)^{-3/2}+T^{-1/4}+T_0/\sqrt T.             \tag{14}
\]
The last two terms are smaller than the first.

For the two-tag stopped ideal law, first ignore stopping and sample the common same/split decisions until the first split. The number J of same steps before split has \(\Pr(J=j)=2^{-j-1}\), j≥0; conditional on J, their log-log decrements are independent Exp(2) variables. Their sum has a finite positive exponential moment: for 0<δ<1 its expectation is
\[
 \sum_{j\ge0}2^{-j-1}\bigl(2/(2-\delta)\bigr)^j<\infty.
\]
The two log-log decrements at split, \(-\log U,-\log V\) for density 2 on the open simplex, have exponential tails, since each marginal density is at most two. These facts imply that except on an event \(O(T^{-1})\), J and the total common plus each split decrement are at most \(C\log T\). This follows by choosing the constant C sufficiently large in the exponential tail bounds. On this event no cutoff occurs before the split, and both starting scales s_i of the separate single continuations satisfy
\[
                 T-C\log T\le s_i\le T .
\]
The common and split node count is also \(O(\log T)\). Conditional on this entire ideal prefix, the later steps on the two branches are independent Poisson processes of rate one on their respective remaining log-log intervals. Their hitting counts are independent \(1+\operatorname{Poisson}(s_i-T_0)\). The cutoff residuals again have magnitude ≤\(CT^{1/4}\), and any common-prefix time shift is \(O(\log T)\); these estimates are uniform in the retained prefix. It follows from the product Poisson CLT and the same CDF sandwiches as above that the complete stopped ideal joint CDF, at thresholds z_1,z_2 for both depths centered by T and scaled by \(\sqrt T\), differs from \(\Phi(z_1)\Phi(z_2)\) by at most \(O(T^{-1/4}+(\log T)/\sqrt T+T^{-1})\), uniformly in both thresholds. This uses neither independence of the two cutoff residuals nor independence of the prefix from their terminal primes: deterministic residual size alone suffices. Applying the total-variation error (13) yields
\[
 \sup_{z_1,z_2}\left|\mathbb E_x\big[
  \mu_p\{(D-T)/\sqrt T\le z_1\}
  \mu_p\{(D-T)/\sqrt T\le z_2\}\big]
  -\Phi(z_1)\Phi(z_2)\right|\ll(\log T)^{-3/2}.             \tag{15}
\]
The left hand expectation is indeed the two-tag law, because the two original tags are independent given their prime root.

We used T rather than the exact \(\log_2p\); on the dyad their difference is \(O(1/L)\) and the scale ratio is \(1+O(1/(LT))\). These deterministic bounds hold uniformly for all p. Thresholds for one normalization can be sandwiched by those for the other. For the finitely bounded z-range this is immediate, and the full uniform error follows since \(\sup_z|\Phi(az+b)-\Phi(z)|\ll |a-1|+|b|\) for \(1/2\le a\le2\), by the boundedness of the Gaussian density and of \(|z|\Phi'(z)\). One may take the upper and lower affine maps according to the sign of z. Thus (14)–(15) hold with the exact p-normalization and the same order of error.

## 6. Quenched convergence

Define \(G_p(z)=\mu_p\{(D-\log_2p)/\sqrt{\log_2p}\le z\}\). Put \(e_T=(\log T)^{-3/2}\). Applying (14) and (15) at \(z_1=z_2=z\) gives
\[
 {\mathbb E}_x(G_p(z)-\Phi(z))^2
 ={\mathbb E}_x G_p(z)^2-2\Phi(z){\mathbb E}_x G_p(z)+\Phi(z)^2
 \ll e_T .                                                  \tag{16}
\]
Uniformity in z is already established.

Fix η>0 and choose a finite grid \(-\infty=z_0<z_1<\dots<z_k=+\infty\) so that successive Gaussian CDF values differ by at most η/4. Both G_p and \(\Phi\) are nondecreasing CDFs; at the endpoints their values are 0 or 1. If each interior grid difference is at most η/2, then the supremum over all z is at most \(3\eta/4\) by monotonicity. The union bound and Chebyshev applied to (16) show that the exceptional fraction in each dyad is \(O_\eta(e_T)\). This proves (1) on dyads and the quantitative assertion there. To obtain the ordinary counting measure on primes ≤X, partition into dyads with top \(X/2^j\), keeping those above \(\sqrt X\). Their log-log parameters are all \(\log_2 X+O(1)\); the error bound is uniform there. The omitted prime fraction is \(o(1)\) by the prime number theorem. This proves (1) in natural prime density.

The result establishes a recursively justified mass-weighted path central limit and the empirical distribution of terminal leaf depths, conditional on the stated input. It does not bound the maximum depth by the Gaussian law or imply a full independent multi-branch representation. In particular convergence in probability of the CDF does not alone imply convergence of untruncated moments, where very rare long paths could matter.


## 7. The ordinary distinct-child Pratt tree

The classical tree in [FKL] uses each distinct prime predecessor once, rather than creating multiple occurrences for a factor with multiplicity. Different branches can still contain different occurrences of the same prime label. We now obtain the same genuinely uniform-terminal-leaf theorem for this standard tree under (W) alone. The additional classical input is **unconditional**: [FKL, Theorem 2(i), p. 3] establishes \(f(p)\ge 0.378\log p\) for almost all primes p, where \(f(p)\) counts every finite prime chain with top p (including the singleton). No new arithmetic hypothesis is needed.

**Theorem 2.** Conditional only on (W), the uniform-terminal-leaf depth law of the ordinary distinct-child Pratt tree also satisfies (1), including the same quantitative dyad error. Its logarithmic path law with probability proportional to \(\log r\) over distinct children has the same conclusion.

Proof. For primes p put \(F_*(2)=1\) and \(F_*(p)=\sum_{q\mid p-1}F_*(q)\) when p is odd, summing over distinct primes. It counts terminal leaf occurrences in the ordinary tree; it is positive and bounded above by \(F(p)\le\log p/\log2\), by induction on p. Every odd internal vertex has exactly one immediate child labelled 2, and its other children are odd. Every leaf is labelled 2. In a tree with odd root there is therefore a bijection between its internal vertices and its leaves, sending each internal vertex to that immediate 2 child. A tree node corresponds to the prime chain from its label up to the root, including the root node itself. Consequently \(f(p)=2F_*(p)\) for every odd prime, and \(f(2)=1\). In particular
\[
               F_*(p)=f(p)/2\ge 0.189\log p
                        \quad\text{for almost all odd primes }p.      \tag{17}
\]

We need the quantitative prime-dyad normal order for \(F_*\). It is an elementary adaptation of the cited proof of [C, Lemma 4], with a different recursion but without requiring that F_*(p) be bounded below by a constant times \(\log p\) pointwise. We give the exact change. Write \(a_q=F_*(q)\) and form its three harmonic sums \(B(x)=\sum_{q\le x}a_q/q,\ C_2(x)=\sum_{q\le x}a_q^2/q,\ D(x)=\sum_{q\ne r,\ qr\le x}a_qa_r/(qr)\), with ordered pairs. The identity on parent primes is the distinct-factor sum \(F_*(p)=\sum_{q\mid p-1}a_q\); its square is the diagonal squares plus the ordered distinct pairs. Truncate them to the exact \({\cal R}_1,{\cal R}_2\) of (W). Every omitted term in the first and second expressions is nonnegative and bounded by a fixed constant times the corresponding term using \(\log q\) and products \(\log q\log r\). In turn the latter is bounded by the omitted terms in the expansion of \(\log(p-1)\) or its square **with multiplicities**: the full multiplicity expression contains the distinct expression and their retained terms are identical. The omitted mean estimates \(O(LT^{-6}),O(L^2T^{-6})\) are proved in [C, proof of Eq. (20)], or follow from the retained log-mass totals in Section 2. For the harmonic sums, omitted boundary terms have the same bounds by Mertens, as in [C]. Applying (W) with weights bounded by \(a_q/(\log q)\le1/\log2\) times the appropriate powers of logarithmic coordinates after fixed normalization proves
\[
 \mathbb E_x F_*(p)=B(x)+O(LT^{-6}),\qquad
 \mathbb E_x F_*(p)^2=C_2(x)+D(x)+O(L^2T^{-6}).             \tag{18}
\]
This is exactly the prime moment equation (20) of [C]. All subsequent dyadic partial summation and renewal recurrences in its Lemma 4 up through the harmonic \(C_2+D\) asymptotic use only (18), positivity and \(a_q\ll\log q\); their integer-moment step is unnecessary here. Hence they give, for some \(\beta\ge0\),
\[
 B(x)=\beta L+O(LT^{-5}),\qquad
 C_2(x)+D(x)=\beta^2 L^2+O(L^2T^{-5}),\qquad
 \sum_{q\le x}F_*(q)=\pi(x)B(x)+O(xT^{-6}).
\]
The unconditional lower bound (17) forces \(\beta\ge0.189\): on each large dyad all but a fraction tending to zero satisfy (17), since this holds up to all large cutoffs and the dyad has asymptotic half of the primes up to its upper endpoint. Their nonnegative mean divided by L is at least \(0.189-o(1)\), whereas (18) and B's asymptotic give limit \(\beta\). Expanding the prime dyad moments as in (10) therefore proves
\[
  \mathbb E_y(F_*(q)-\beta\log q)^2
          \ll \frac{(\log y)^2}{(\log_2 y)^5}.              \tag{19}
\]
This uses only (W) and the classical unconditional lower bound (17).

For the uniform leaf law on the ordinary tree, the numerical child distribution is \(\kappa^*_p(q)=F_*(q)/F_*(p)\) over distinct prime factors q of p−1. On a prime parent dyad the fraction for which \(F_*(p)<\beta L/2\) is \(O(T^{-5})\) by (19) and Chebyshev, since \(\log p\ge L\). Bound their whole variation by two. On the other parents use (11) with \(A_q=F_*(q)\), \(B_q=\beta\, v_q(p-1)\log q\). The denominator is at least \(\beta L/2\) and the numerator is bounded by
\[
 \sum_{q\mid p-1}|F_*(q)-\beta\log q|
             +\beta\sum_{q\mid p-1}(v_q(p-1)-1)\log q.
\]
The mean divided by L of the first term is \(O(T^{-5/2})\), by exactly the interior (W) and dyadic Cauchy–Schwarz proof of (12), now using (19); outside the interior, it is bounded by the omitted logarithmic mass. For the second term the omitted interior bad-parent event is negligible and on that event the normalized total is at most one, while the exterior repeated logarithmic mass is bounded by the exterior full logarithmic mass, of expected size O(a). Thus the mean child-law difference is again \(O(T^{-5/2})\), with the small-denominator exception already included.

For the distinct-child logarithmic law, apply instead (11) with \(A_q=\log q\) for distinct factors and \(B_q=v_q(p-1)\log q\), interchanging their roles so that the denominator is the full known \(\log(p-1)\). The same repeated-mass bound gives a mean difference \(O(a)\), without the positive-coefficient comparison. In either case two independent conditional child choices cost at most twice the single total variation. Future uniform leaf or log choices are independent given the numerical child labels. Consequently (6)–(7) hold for the ordinary tree, with error respectively \(O(T^{-5/2})\) and \(O(T^{-6})\), and Sections 3, 5 and 6 apply verbatim. The deterministic residual depth bound is unchanged, because it concerns prime chain length and not branching multiplicity. This proves Theorem 2. \(\square\)

**Corollary (uniform finite prime chains).** Under (W) alone, the same quenched Gaussian law holds for the length in edges of a uniformly selected finite prime chain having top p, including the singleton chain. Indeed for an odd root every ordinary-tree node is either a terminal leaf or the unique parent of such a leaf, in the exact bijection proving (17). Conditional on p, a uniform node is thus a fair mixture of a uniform leaf and the parent of a uniform leaf. Their depths differ by exactly one. Since nodes correspond bijectively to finite chains with top p, the desired normalized CDF is the average of the leaf CDF and its translate by 1/√log₂p, so the same convergence and dyad rate follow by the Gaussian density bound. Counting members rather than edges also changes the depth by only one. This describes the exact ordinary uniform-chain distribution, not the maximal height. The positive normal-order constant is not an additional hypothesis: its positivity follows from the older unconditional bound [FKL, Theorem 2(i)]. The resulting asymptotic for the prime-chain count is already reported in [BB] and is not claimed as new.

## References and scope

[FKL] K. Ford, S. V. Konyagin, F. Luca, *Prime chains and Pratt trees*, Geom. Funct. Anal. 20 (2010), 1231–1258, https://arxiv.org/abs/0904.0473 ; actual authors' PDF https://ford126.web.illinois.edu/wwwpapers/chains.pdf . Section 6 describes the branching-random-walk model, conditional fixed-generation factor laws via Lamzouri, and the maximum-depth conjecture. We do not claim the latter.

[O] OpenAI, *The Poisson–Dirichlet law for prime predecessors*, September 24, 2026, Theorem 1.1, Theorem 7.1, Section 8, primary https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026 . The introduction explicitly says the root law does not settle recursive independence at later generations. Theorem 7.1 is stated for unweighted fixed interior slots; our stronger actual analytic input is separately stated (W). No assertion of proving the complete recursive independence problem is made.

[P] Plasma AI, *The normal order of the number of iterations of Euler's function*, October 14, 2026, actual immutable source https://raw.githubusercontent.com/plasma-ai/erdos-408/4ea44bf/paper/totient_iterates.tex, §3 prop:weighted and eq:weighted. We import exactly (W), conditional on its validity; the quantitative rectangle extraction and reported deep OpenAI inputs are not independently verified here.

[C] Companion *The macroscopic trajectory of iterated Euler totients: a queue representation, unconditional power-shrinkage scale, and conditional exact profile*, January 1, 2027, Lemma 4 (prime dyad moment equation (20), B and C+D asymptotics thereafter), elementary workload bound and exact conditional W stated there. [Immutable publication](https://github.com/blakestone-x/math/blob/fd57e551e020e6a16492ad231b950d65136aa696/Number-Theory/ErdosGranvillePomeranceSpiro-Plasma-IteratedTotientMacroscopicFluidLimit-ConditionalPowerShrinkage-1980-20270101/paper.pdf).

[BB] J. Bansemer and D. Breyer, *Shifted primes: further consequences of a bilinear hypothesis*, December 8, 2026, aiXiv:2612.03111, actual full manuscript https://zenodo.org/records/24986379/files/Bansemer-Breyer_Shifted-primes-further-consequences.pdf?download=1 . Section 8, Theorem 8.8 conditional lower height, Theorem 8.13 fixed-generation largest-prime distribution under the stronger T1(1), and §9 terminal iteration and prime-chain count rates are exact antecedents. Its actual abstract reports limsup of height/loglog p infinite under T1(1), not equality e; the upper in-density height remains open there. We credit those results. The positive chain-count theorem [BB, Theorem 1.10(v)] is credited; it is not imported as an additional hypothesis, since [FKL, Theorem 2(i)] gives the required unconditional positive-coefficient lower bound. The logarithmic tag and uniform leaf empirical depth CLT are distinct. Initial targeted current search found no matching tagged depth theorem. Live WRS14,045 and AIRR5,284 at 21:33 UTC, broad Pratt tagged/depth/spine/size-biased/CLT aliases zero exact. Discovery cold HARD original integrated37,185B and comb HARD37,848B (including uniform-chain bridge); post-cold removal of input (C) uses the directly verified FKL Thm2(i) unconditional lower bound, same proof except positivity. Both independent positivity delta cold reviews (comb, discovery) passed on the final 38,468-byte mathematical version. Root cold HARD on that same exact mathematical version; fresh own main aab96ed1 full recursive tree broad Pratt/leaf/quenched/depth aliases zero. Final manuscript is frozen; no new mathematical changes in this receipt.

