# Internal review of the supercritical fluctuation theorem

Review of fluctuations.tex as initially proposed on 26 December 2026. I first tried to construct counterexamples using extinction, arithmetic labels, a residual deterministic shift, sparse large labels and finite-radius contact. I independently reached the centered decomposition, the exclusion of nonzero two-sided limiting orbits and a variance lower bound via activation of terminal blocks. My moment proof differed from the manuscript, using Hölder interpolation at a decreasing exponential frequency. The following checks concern the original argument. They do not certify novelty.

## Prior question and fixed law

Li and Zhang, *Asymptotic behavior of the generalized Derrida–Retaux recursive model*, Journal of Statistical Physics 192:98 (2025), [arXiv:2411.13068v3](https://arxiv.org/abs/2411.13068v3), Corollary 1.6(1) and Remark 1.7, give the exponential supercritical limit for geometric arity on the positive integers and a geometric-type marginal, and ask whether other offspring or marginal laws give an exponential limit. The fixed-block argument answers that question under the arity hypothesis used here. The smoothing equation evaluated at the Laplace transform \(1/(1+s)\) forces \(\phi(1/(1+s))=1/(1+ms)\). This determines the generating function throughout \((0,1)\), including its value at zero by continuity. The converse follows by composition. This concerns the unconditional limit. If extinction has positive probability it creates an atom at zero, which is correctly excluded by this characterization.

The population martingale increments have variance \(\operatorname{Var}(D)m^{-i-2}\). The centered recursion
\(U_j=\sum U_{j-1}^{(i)}+a_{j-1}(D-m)-L_j+\mathbb E L_j\)
is exact, including arity zero. Conditional centering of \(U_{j-1}\) gives norm \(\sqrt m\|U_{j-1}\|_2\) for the sum. The norm inequality needs no independence of the remaining error from that sum. In the expansion over many levels, conditioning on the tree down to a given level means that the arities at that level are still random. Its centered remainder terms are independent, and summing the level norms costs a geometric series. The variance limit and the uniform block error follow. In the first-order result truncating the input changes the normalized root mean and the free energy by at most the mean input error. Since \(\mathbb E W=1\), the asserted \(L^1\) limit follows for integrable inputs.

Conditionally on the upper tree, the terminal pairs are independent with the original joint law. At fixed block height the centered second-moment expansion at frequency \(u m^{-n/2}\) gives the variance coefficient \(\sigma_k^2/m^{n-k}\). The random exponents divided by \(m^{n-k}\) converge to \(W\), even on extinction. Joint convergence uses the bounded conditional characteristic functions and the vanishing \(L^2\) difference of the two population martingales. The bound on \(a_n\) makes the remaining mean shift negligible.

## Pretransition extinction

For indices diverging in both directions away from the initial generation and \(K\), finite shifts have uniformly bounded means. Weak lower semicontinuity suffices in the extracted two-sided orbit. There is no use of convergence of the means. Every forward orbit there has zero free energy, so the uniform first tilted moment estimate makes the tilt \(h\) continuous under weak limits of these laws.

If a forward orbit has no atom at zero, the least possible arity must be \(d\ge2\) and the essential infimum of its initial law must be at least \(1/(d-1)\). Otherwise iteration of the essential infimum eventually gives a positive probability of a sum strictly below one. This remains true if the support merely approaches the infimum without attaining it. The uniform upper mean bound forces deterministic arity and the fixed law at \(1/(m-1)\). That law has a unique preimage because the positive constant output forces a constant input sum. The last-exit argument around this law works with any sufficiently small closed ball excluding the zero law. Every fixed late critical distribution is outside, by critical convergence and continuity in the mixture at fixed depth. A bounded gap from the last outside index to the target would contradict unique preimages. At a diverging gap the limit forward orbit would stay in the ball from step one yet start a positive distance from its only constant exceptional state. This excludes the deterministic obstruction.

Forgoing an assumption of nonsummability on the limit orbit is valid. In any excursion from a small minimum to a fixed height \(\eta\), the product to the crossing is at least \((\eta/h_i)^{4/3}\) from each pre-crossing time. The uniform first tilted moment at the crossing and the two defect inequalities imply \(AM_{1,i}=1+O_\eta(h_i)\) there. Thus the two-frequency contradiction of the orbit theorem applies with constants independent of the excursion. If the past had a positive lower limit in \(h\), shifting farther into the past and extracting again would produce a forbidden positive forward orbit. The remaining case therefore has zero law at every time. Applying convergence one step before the target is essential for real inputs. It implies that the probability of a sum exceeding one goes to zero, even though weak convergence of the output to zero alone would not control the positive atom.

## Moment bound and lower variance

For \(s=\lfloor\epsilon K/2\rfloor\), a value greater than \(s+1\) has probability at most \(C m^{-s}\) at every subtree height under consideration, by propagation of the positive excess through \(s\) steps. The first moment of the number of paths with prescribed branching marks is bounded by the product of \(m\) at ordinary levels and \(\mathbb E[D(D-1)]C m^{-s}\) at marked levels. The sibling subtree at a mark is independent of the path being continued. No claim of independence between different paths is needed. The number of choices of marked levels is polynomial in \(K\) for fixed \(b_0\). Taking \(b_0\epsilon/2>12\) suffices; increasing the truncation bound on the arities and input values separately gives the claimed exceptional probability. Contracting each one-child stretch leaves at most polynomially many branches on the good event. The omitted siblings have total at most \(C_0 K(s+1)\) at each retained vertex. On the complement, the eighth-moment estimate and Cauchy–Schwarz cost \(O(m^{4k-5K})\). The eighth moment of the conditioned sum is bounded by a constant times \(Z_k^8\) by convexity, and the branching moments have the claimed growth by expansion and induction.

A direct covariance check gives an alternative to the Hilbert projection. At the terminals of the upper tree set
\(B=\sum_i(\mathbf1_{\{X_{k,i}>0\}}-q_k)\).
Then \(\operatorname{Var}(B)=m^{n-k}q_k(1-q_k)\). Supermodularity and removal of one coordinate at a time give
\(\mathbb E[B X_n]\ge(1-q_k)\mathbb E X_n\).
Also \(\mathbb E[B Z_n]=m^{n-k}((1-q_k)m^k-\mathbb E[Z_k;X_k=0])\).
Thus
\[
 m^{-n/2}\sqrt{\operatorname{Var}(Y_n)}\ge
 m^{k/2}F\,\frac{\mathbb E[Z_k/m^k;X_k=0]}
                    {\sqrt{q_k(1-q_k)}} .
\]
This has the same consequence as the stated projection inequality because the numerator tends to one when \(q_k\to0\), by the uniform second moments of the population martingale. It also checks that the correlation of \(Z_k\) with \(X_k\) causes no hidden independence assumption. The projection proof itself is valid conditionally on each finite upper tree and then by orthogonality in the unconditional space.

## Fluctuation regimes

The small-side convergence uses the probability \(q_n\to0\) rather than a bound on the size of a rare positive observation. The expected population shift divided by the normalization is \(m^{(n-K)/2+o(K)}\). On the large side, \(k=(1-\epsilon)K+O(1)\) and \(l=(1+\epsilon)K+O(1)\) cost at most \(m^{8\epsilon K+o(K)}\) in the fourth moment of the centered terminal variable. The Lyapunov expression has exponent \(-n-l+(2+8\epsilon)K+o(K)\le(7\epsilon-\delta)K+o(K)\). It controls the third-order remainder by Cauchy–Schwarz. Since the block approximation after normalization costs \(O((v m^l)^{-1/2})\), the random-size characteristic function argument applies uniformly over the indicated sequences.

I found no mathematical gap in this version. The review is specific to this version of the theorem. Sharper estimates require separate proofs.
