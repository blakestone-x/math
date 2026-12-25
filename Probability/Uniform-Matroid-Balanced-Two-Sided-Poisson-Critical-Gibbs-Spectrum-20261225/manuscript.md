# A balanced two-sided Poisson critical Gibbs spectrum for every uniform-matroid rank regime

**Private additive candidate to the universal thermal-isolation work, 25 December 2026.** No first-priority claim or peer review. Indexed searches for uniform matroid random weights, critical Gibbs bases, and Poisson levels in the canonical Fermi ensemble found adjacent familiar canonical partition functions, but no matching all-rank critical random-spectrum theorem. Direct WRS requested, pending. The standard exponential representation of uniform order-statistic spacings and elementary symmetric canonical weights are prior tools, not claimed novel. This theorem explains a different critical class where the collision-free matroid Poisson-product mechanism fails, rather than counting a second named solve. No physical hardware claim.

## 1. Statement and exact model
Let \(1\le k_N\le N-1\). Assign the \(N\) elements of the uniform matroid \(U_{k_N,N}\) independent \(\operatorname{Unif}[0,1]\) weights \(w_i\). The Gibbs law on all subsets \(A\) of size \(k_N\) gives probability proportional to \(e^{-\beta_N E(A)}\), with \(E(A)=\sum_{i\in A}w_i\). The unique minimum \(B_N\) consists of the \(k_N\) lowest weights. Write \(Z_N=\sum_{|A|=k_N}e^{-\beta_N(E(A)-E(B_N))}\), the relative partition function.

Suppose \(N\to\infty\), \(k_N\to k\in\mathbb N\cup\{\infty\}\), \(N-k_N\to h\in\mathbb N\cup\{\infty\}\), and \(\beta_N/N\to b\in(0,\infty)\). At least one of \(k,h\) is infinite. Let two independent rate-one Poisson arrival sequences \(L_i=E^-_1+\cdots+E^-_i\) for \(i\ge1\), \(R_j=E^+_1+\cdots+E^+_j\) for \(j\ge1\), from mutually independent mean-one exponentials, and set \(L_0=0\). Retain \(L_i\) for \(0\le i<k\) (all nonnegative indices if \(k=\infty\)); retain \(R_j\) for \(1\le j\le h\) (all positive indices if \(h=\infty\)). Define
\[
Z_{b;k,h}=\sum_{\substack{I\subset\{0,\ldots,k-1\},\ J\subset\{1,\ldots,h\}\\|I|=|J|<\infty}}
e^{-b(\sum_{i\in I} L_i+\sum_{j\in J}R_j)}. \tag{1}
\]
Here and below the infinite-index conventions are as just stated. Each summand divided by \(Z_{b;k,h}\) is a Gibbs probability, indexed by balanced finite pairs of removal and insertion sets. The series is finite almost surely, and strictly greater than one.

Then:
1. \(Z_N\Rightarrow Z_{b;k,h}\), and the full decreasingly ranked Gibbs probability vector converges in law in \(\ell^1\) to the sorted vector of these probabilities.
2. Conditional ground-state probability converges in law to \(Z_{b;k,h}^{-1}\), and mean agreement to \(\mathbb E Z_{b;k,h}^{-1}\in(0,1)\). This law is nondegenerate.
3. Conditional joint law of number of exchanged elements \(|A\setminus B_N|\) and scaled excess \(N(E(A)-E(B_N))\), as a random probability measure on \(\mathbb Z_{\ge0}\times[0,\infty)\), converges in distribution in the weak topology to that given by selecting balanced pairs \((I,J)\) in (1), with corresponding count \(|I|=|J|\) and energy \(\sum L_i+\sum R_j\). On the common coupling below, the conditional moments of every fixed positive integer order of both count and scaled energy, and their mixed moments, converge almost surely (no annealed moment convergence asserted here).
4. For every fixed target probability \(u\in(0,1)\), the minimum number of most probable bases required for cumulative Gibbs probability at least \(u\) converges in distribution to the same rank-count functional of the limiting sorted vector.
5. For the original finite models, without rank limit assumptions except \(1\le k_N\le N-1\), annealed ground agreement tends to one when \(\beta_N/N\to\infty\), and tends to zero when \(\beta_N/N\to0\). The same claims hold in probability conditionally on the weights. Thus the exact scale \(N\), rather than an order bound for minimum energy gap only, is the universal transition across all nontrivial rank sequences of uniform matroids.

The exact limit is a partition function of elementary symmetric functions,
\[
Z_{b;k,h}=\sum_{r\ge0} e_r\big((e^{-bL_i})_{i<k}\big)e_r\big((e^{-bR_j})_{j\le h}\big),
\]
where \(e_0=1\), and \(e_r=0\) past a finite side. Equivalently take independent Bernoulli holes among the left points and particles among the right points with respective probabilities \((1+e^{bL_i})^{-1},(1+e^{bR_j})^{-1}\), conditioned that the two counts agree. This conditioning has strictly positive probability because all-zero selections have positive probability. In particular it is NOT the independent single-side Poisson subset product which arises for bounded-size equipartition matroids or collision-free maximum swaps.

## 2. Exact finite representation and joint coupling
Let \(w_{(1)}<\cdots<w_{(N)}\) be the order statistics (ties null). Relative to threshold \(w_{(k_N)}\), define
\[
L_{N,i}=N(w_{(k_N)}-w_{(k_N-i)}),\quad0\le i<k_N;\qquad
R_{N,j}=N(w_{(k_N+j)}-w_{(k_N)}),\quad1\le j\le N-k_N.
\]
A feasible basis has a unique removed-index set \(I\) on the left and inserted-index set \(J\) on the right with equal cardinality. Threshold terms cancel, so scaled excess is exactly sum of their gaps; this proves finite version of (1) with \(b_N=\beta_N/N\).

The \(N+1\) uniform spacings including both boundary gaps have Dirichlet(1,…,1) law, obtained by dividing \(N+1\) independent mean-one exponentials by their total. This standard representation follows from the constant density \(N!\) on the uniform order simplex and the gamma change of variables. Construct both independent infinite exponential arrays above, and two independent boundary exponentials \(E_a,E_z\). For each \(N\) set
\[
T_N=E_a+E_z+\sum_{i=1}^{k_N-1}E^-_i+\sum_{j=1}^{N-k_N}E^+_j,\quad
L_{N,i}=(N/T_N)L_i,\quad R_{N,j}=(N/T_N)R_j
\]
within their available lengths. This has the exact joint finite gap law. The arrays also show \(T_N/N\to1\) almost surely for arbitrary rank sequences: for each array its centered prefix sum is \(o(m)\) as \(m\to\infty\), and for bounded prefix length its contribution divided by \(N\) tends to zero uniformly over finitely many lengths. Summing gives \(N\) times an \(o(1)\) fluctuation. The two boundary exponentials vanish after division by \(N\). Therefore \(b_N N/T_N\to b\) almost surely in the critical case.

## 3. Entire spectrum and conditional moments by dominated summation
Work on a realization where the above strong laws hold. On the fixed countable space of all pairs of finite sets \(I\subset\mathbb Z_{\ge0}, J\subset\mathbb Z_{\ge1}\) with equal cardinality, set each finite-model raw weight to zero if its sets use forbidden indices. Their raw weights converge pointwise to (1) because finite membership eventually stabilizes under the stated rank limits (integer sequences converging finitely are eventually constant). Eventually the effective inverse temperature \(b_N N/T_N\ge b/2\). The dominating weights over all unbalanced pairs, even without cardinality constraint, sum to
\[
\prod_{i\ge0}(1+e^{-(b/2)L_i})\prod_{j\ge1}(1+e^{-(b/2)R_j})<\infty,
\]
as \(L_i/i,R_j/j\to1\). Thus dominated convergence on this countable space gives raw-weight and normalized-probability-vector \(\ell^1\) convergence almost surely. Sorting nonexpansive in \(\ell^1\) holds first for finite sequences by monotonically matching ordered coordinates (uncrossing reduces sum of absolute differences), then for countable summable sequences by truncation. Hence sorted convergence follows. Empty pair yields exactly probability \(Z_N^{-1}\); bounded convergence gives annealed expectation.

The energies attached to each fixed pair converge by \(N/T_N\to1\). Weak convergence of random conditional laws on \(\mathbb Z_{\ge0}\times[0,\infty)\) follows under the same coupling from pointwise convergence of their individual energies against each bounded continuous test and the \(\ell^1\) probability convergence. To establish all stated conditional moments, let \(s=\sum L_i+\sum R_j\) and \(r=|I|\). Every nonzero pair has \(r\) upper points each at least \(R_1>0\), so \(r\le s/R_1\); for the empty pair \(s=r=0\). Since eventually \(N/T_N\le2\), any fixed polynomial moment of scaled energy and count is at most a sample-dependent constant times \(1+s^m\). This times the raw weight is dominated by a constant times \(e^{-(b/4)s}\), which is summable by the same product argument. Dominated convergence and \(Z_N\ge1\) prove conditional moment convergence almost surely. This statement is conditional, not a claim of uniform integrability over disorder for those moments.

The Bernoulli conditioning expression follows by factoring the unbalanced product and comparing weights: independent selections have probability proportional to these raw weights on every finite pair. Since total expected selections conditional on the arrival sequences is finite, selections are finite almost surely, and the all-zero event has probability equal to the positive reciprocal unbalanced product. Restrict to equal cardinality to obtain (1).

## 4. No rank-count boundary atoms
For the limit, the top \(m\) raw weights (counted with multiplicity) depend only on the first finitely many available arrival points on each side. Specifically, any pair containing an upper index \(j\ge m\) has energy at least \(R_j\), and is exceeded in weight by the empty pair and \(m-1\) pairs removing \(L_0=0\) and adding \(R_1,\dots,R_{m-1}\), all available because \(j\ge m\). Any pair containing a lower index \(i\ge m-1\) with \(i\ge1\), for \(m\ge2\), has energy at least \(L_i+R_1\), and is exceeded by empty plus \(m-1\) single-removal pairs using left indices \(0,\ldots,m-2\) and upper index 1, all available. For \(m=1\) the top weight is empty, always one. Thus for any \(m\), the top-\(m\) numerator is determined by a finite prefix and has no dependence on arrivals strictly beyond it. There are infinitely many available pairs, because one side is infinite and the other has at least one element.

Choose an arrival increment on an infinite side beyond these prefixes. Conditional on every other increment of both arrays, this is an independent continuous exponential. Varying it upward shifts all subsequent gaps on that side upward by the same positive change. The denominator \(Z_{b;k,h}\) decreases strictly and continuously, because some allowed balanced pair uses a shifted available point (the other side is nonempty). Continuity follows from uniform domination by the product series when that one increment ranges over any positive compact interval. The top-\(m\) numerator is fixed. It follows that the cumulative probability of the first \(m\) sorted weights has no atom at any fixed \(u\in(0,1)\); taking \(m=1\) also proves the nondegeneracy of the ground probability. Countable union over m proves almost sure continuity of rank-count functional at the limiting sorted vector: if the count is \(m\), then cumulative first \(m-1<u<\) cumulative first \(m\), and both strict inequalities survive an \(\ell^1\) perturbation. The count is finite because total mass one. This establishes conclusion 4 and nondegenerate conclusion 2.

## 5. Exact high/low transition without rank assumptions
Use the same exponential coupling even if the ranks fail to converge. When \(b_N\to\infty\), the effective \(c_N=b_N N/T_N\to\infty\) almost surely. Each nonempty balanced pair has at least one upper point and energy at least \(R_1>0\). Every raw nonempty weight tends to zero, dominated eventually by the same summable unbalanced product at effective inverse temperature one. Thus \(Z_N\to1\) almost surely in the coupling, implying conditional ground mass tends to one in probability in the original model and annealed by bounded convergence.

When \(b_N\to0\), \(c_N\to0\) almost surely. For each \(N\), at least one of \(k_N,N-k_N\) is at least \(N/2\). Fix any integer \(M\); for \(N\ge2(M+1)\), if upper side has at least \(M\) points, use the \(M\) single exchanges removing \(L_0\) and adding \(R_1,\ldots,R_M\). If lower side has at least \(M\) points, use the \(M\) single exchanges removing \(L_0,\ldots,L_{M-1}\) and adding \(R_1\). Both collections have each energy at most \(L_M+R_M\) in the infinite array. The \(M\) raw weights therefore all tend uniformly to one in this finite list as \(c_N\to0\), independently of which side is larger. Thus \(\liminf Z_N\ge1+M\) almost surely for every M; \(Z_N\to\infty\), and ground mass tends to zero. This proof is uniform over nontrivial rank sequences. If \(k_N=0\) or \(N\), the only base has mass one at every temperature, so these are excluded precisely as stated.

## 6. Sharp cold asymptotic of the critical family (uniform among rank limits)
For completeness the limit law itself agrees with the sharp leading high-temperature-isolation bound in the cold limit \(b\to\infty\):
\[
\mathbb E(1-Z_{b;k,h}^{-1})\sim\frac{\log2}{b},
\qquad \mathbb E\log Z_{b;k,h}\sim\frac{\pi^2}{12b}.
\]
Both asymptotics are uniform over all possible \(k,h\ge1\) including infinity. To prove them, write \(q_1=e^{-bR_1}\), \(P_+=\prod_{j\ge1}(1+e^{-bR_j})\), \(P_-=\prod_{i\ge1}(1+e^{-bL_i})\), using complete arrays even if an actual side is finite. The empty pair and first swap yield \(Z\ge1+q_1\). The balanced pairs using only \(L_0\) on the left are empty or single upper selections; their raw and surplus weights are bounded by the entire upper product and its surplus. Every other balanced pair contains at least one nonzero lower point and at least one upper point, and its raw weights total at most \(2(P_--1)(P_+-1)\), since the lower zero point is optionally present. Hence
\[
0\le Z-(1+q_1)\le P_+-(1+q_1)+2(P_--1)(P_+-1).
\]
Poisson generating functional gives \(\mathbb EP_\pm=e^{1/b}\) and \(\mathbb E q_1=1/(1+b)\). Independence gives expected upper bound \(e^{1/b}-1-1/(1+b)+2(e^{1/b}-1)^2=O(b^{-2})\), uniform in retained lengths. Both functions \(z\mapsto1-1/z\), \(z\mapsto\log z\) are 1-Lipschitz on [1,∞), so replacing Z by \(1+q_1\) has \(O(b^{-2})\) expected error. Finally \(R_1\sim\operatorname{Exp}(1)\). Substituting \(t=bR_1\), dominated convergence gives
\(b\mathbb E q_1/(1+q_1)\to\int_0^\infty(1+e^t)^{-1}dt=\log2\) and
\(b\mathbb E\log(1+q_1)\to\int_0^\infty\log(1+e^{-t})dt=\pi^2/12\).
This gives sharp constants in the limiting class.

## 7. Prior and precise distinction
The source for the broader motivation is Kúsz, arXiv:2410.18269, Problem 2, graphic-matroid agreement scale; that problem concerns a different family, not uniform matroids, and was independently addressed in our earlier graphic packet. This note uses the general binary thermal-isolation and collision-free matroid companion only as conceptual comparison; its proof is standalone. In a uniform matroid every excluded element's fundamental circuit contains the entire winning basis and the same maximum element, so collision-free products are inapplicable at the critical scale. The balanced canonical law and its finite elementary symmetric weights are standard concepts of fixed-number statistical mechanics; we distinguish the full random Poisson spectrum limit, all rank regimes, arbitrary-rank temperature transition, and rank-quantile continuity as candidate contributions. No claims about all general matroids, computational complexity, actual material experiments, or direct practical calibration.
