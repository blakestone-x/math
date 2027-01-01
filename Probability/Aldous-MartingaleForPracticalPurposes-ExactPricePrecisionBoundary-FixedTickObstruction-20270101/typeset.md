# The price-precision boundary for martingales for practical purposes

Blake Stone — January 1, 2027

## Abstract

We refine the computational optional-stopping model proposed by Aldous. An efficiently samplable bounded price process which fools every uniform probabilistic polynomial-time stopping test but admits a constant unrestricted stopping gain can, assuming one-way functions, be realized with only logarithmically many bits of precision per price and a linear-length observation horizon. In sharp contrast, if every unequal pair of allowed price levels stays a fixed positive distance apart, every such computational martingale must have unrestricted stopping advantage tending to zero. This latter theorem is unconditional: efficient one-step stopping tests control the total quadratic variation in expectation, allowing truncation after a constant number of changes at negligible constant-risk cost. The truncated law has polynomial support, and optimal stopping can then be learned uniformly from the public sampler. More generally, polynomial support of the entire observed path forces negligible unrestricted stopping advantage, and in particular this holds for a fixed number of observations on a polynomial-size price alphabet. The results distinguish the role of total information, observation horizon and price precision without asserting an analogous fixed-tick obstruction at arbitrary inverse-polynomial scales.

## 1. Model and theorem

We use the exact discrete-time computational model of the preceding paper [S], based on Aldous's open-problem formulation [A]. A family is given by one public uniform probabilistic polynomial-time sampler, which on input \(1^n\) produces a row \(X_0,\ldots,X_{L(n)}\in[0,1]\) with exact rational values of polynomial encoding length, using private uniform random tape of polynomial length. The horizon \(L(n)\ge1\) is polynomially bounded and computable. An efficient stopping time is a single uniform randomized polynomial-time algorithm observing successive price histories \(H_t=(X_0,\ldots,X_t)\), never a future price or the sampler's private tape. Its own randomness is independent. The computational MPP condition is
\[
 |E(X_T-X_0)|=\operatorname{negl}(n)
 \quad\text{for every efficient stopping rule }T.              \tag{1}
\]
Here negligible means smaller eventually than every inverse polynomial. Write
\[
 V_n^+=\sup_T E(X_T-X_0),\qquad
 V_n^-=\sup_T E(X_0-X_T),\qquad V_n=\max(V_n^+,V_n^-),           \tag{2}
\]
where the suprema have no computational restriction. The finite sampler implies a finite probability space for each row. Randomized extra coins do not increase (2): condition on their values and take the best deterministic policy.

We call a fixed-tick ensemble a family for which there is an absolute constant \(\eta>0\) such that in each row, any two unequal possible observation values differ by at least \(\eta\). The allowed set may itself depend on \(n\); it need not be explicitly listed or known to the stopping algorithm. In particular each row's total price alphabet has cardinality at most \(1+\lfloor1/\eta\rfloor\). This describes spacing of all observed prices in that row, not only spacing of two consecutive observations on one path.

**Theorem 1 (precision and support).**

(a) Assuming uniform strong one-way functions, there exists an efficiently samplable computational MPP with \(L(n)=O(n)\), whose prices lie on a single dyadic grid of spacing \(\Theta(1/n)\) in \([0,1]\), with every deterministic-time price mean exactly \(1/2\) and
\[
 V_n^+\ge 3/32 \quad\text{for every }n.                         \tag{3}
\]
The unrestricted advantage is thus a fixed constant although the amount of precision in each price is only \(O(\log n)\) bits.

(b) Every efficiently samplable fixed-tick computational MPP has
\[
 V_n\longrightarrow0.                                        \tag{4}
\]
This is unconditional and valid for all polynomial horizons. In particular a uniformly fixed finite price alphabet cannot realize the constant statistical unfairness in (a).

(c) Suppose an efficiently samplable computational MPP has at most polynomially many possible **whole observed paths** in each row. Then \(V_n\) is negligible. No support enumeration oracle is needed. Consequently at fixed horizon, a polynomial-size price alphabet forces negligible statistical advantage under (1). More generally this holds whenever a polynomial bound on whole-path support is known to exist.

Parts (b) and (c) make different claims: a fixed tick and a growing horizon may still give exponentially many possible paths before truncation. We prove vanishing, not negligible, in (b). We do not assert impossibility of an inverse-polynomial but vanishing statistical discrepancy on a fixed grid. Together with the converse of [S], the existence of a constant-gap MPP in the logarithmically encoded polynomial-grid subclass is equivalent to existence of uniform one-way functions.

## 2. Streaming a hidden bit into a polynomial grid

Assume one-way functions. Let \(Y=G_n(U_n)\) use the Håstad–Impagliazzo–Levin–Luby pseudorandom generator of [HILL] with a power-of-two output length \(m\) satisfying \(4n\le m<8n\). Independently draw \(J\) uniformly from \(\{1,\ldots,m\}\) and fair signs \(R,S_0,\ldots,S_{m+1}\). As in [S], put
\[
 H=(J,Y_{<J}),\qquad B=2Y_J-1,\qquad d(H)=E[B\mid H].
\]
The entropy chain rule and binary entropy chord bound give
\[
 E|d(H)|\ge 1-n/m\ge3/4.                                      \tag{5}
\]
Moreover any randomized uniform PPT function of \(H\) and independent random coins has only negligible correlation with B, because replacing \(Y\) by independent fair bits makes its marked next bit fair conditional on \(H\). This follows directly from the standard pseudorandom-generator distinguisher reduction detailed in [S, §2.1].

In the present construction, instead of coding the entire prefix into one highly precise price, reveal it in a stream of tiny centered price changes. Define the positive dyadic spacing
\[
 a={1\over64m}.
\]
Start at \(X_0=1/2\). At time one, set
\[
 X_1-X_0=a S_0 J.
\]
For each \(i=1,\ldots,m\), define
\[
 U_i={\bf1}_{\{i<J\}}Y_i,\qquad
 X_{i+1}-X_i=a S_i(1+U_i).
\]
At the next time reveal the independent mask \(R\) by
\[
 X_{m+2}-X_{m+1}=a S_{m+1}(1+{\bf1}_{\{R=1\}}).
\]
Finally add the hidden sign:
\[
 X_{m+3}=X_{m+2}+\tfrac14 RB .                                \tag{6}
\]
All prices belong to the lattice \(a\mathbb Z\cap[0,1]\), since \(m\) is a power of two and \(1/2,1/4\) are integer multiples of \(a\). Every preterminal price stays within
\[
 a(m+2m+2)\le 5/64
\]
of \(1/2\) for \(m\ge1\). The terminal jump of magnitude \(1/4\) therefore stays in \([0,1]\). The observed prices can be encoded as the integer lattice index using at most \(1+\log_2(64m)=O(\log n)\) bits, and the horizon is \(m+3=O(n)\).

Every preterminal increment is of the form “independent fair sign times a bounded magnitude”: the magnitude is a function of \(Y,J,R\), independent of the corresponding \(S_i\). The earlier history is also independent of this sign conditional on those variables. Consequently each preterminal increment has exactly zero conditional mean in the natural observation filtration. The preterminal process is a true martingale. The terminal increment has exactly zero unconditional mean by the independent mask R, so all deterministic-time means equal \(1/2\).

The preterminal observations reveal precisely the data required for the terminal decision: the first increment magnitude gives J; the next \(m\) increment magnitudes give \(U_i\), hence the prefix \(Y_{<J}\) using J; and the last preterminal magnitude gives R. They also reveal the independent signs \(S_i\), but these carry no information on B. All preterminal observations are functions of precisely those data, not of a suffix of the pseudorandom string. For any stopping rule \(T\), discrete telescoping and preterminal martingality give
\[
 E(X_T-X_0)=\tfrac14 E[RB\,{\bf1}_{\{T=m+3\}}].                \tag{7}
\]
The indicator of reaching the terminal observation is decided before seeing it. For a uniform randomized PPT rule, this predicate is a polynomial-time function of the revealed data \(H,R,S_0,\ldots,S_{m+1}\) and its own independent random tape. Replacing Y by a uniform string again gives zero expectation in the analogue of (7), so computational indistinguishability gives negligibility of its absolute value.

The unrestricted rule waits to \(m+2\) then continues exactly when \(R\,d(H)>0\). It is admissible since H,R are recoverable from prices. Its gain equals
\[
 \tfrac14 E(Rd(H))_+=\tfrac18 E|d(H)|\ge3/32
\]
by (5). This proves (a). The sampler is uniform polynomial time (including m independent signs and prefix extraction). No cryptographic assumption beyond the standard HILL implication is used. For any finite number of exceptionally small security parameters in a chosen generator convention, the construction still has the entropy bound (5); only the asymptotic security claim depends on the usual eventual PPT negligibility.

The observation history, not any single price, contains the hidden-bit input. This distinction is why polynomially many grid levels suffice here, whereas part (c) below precludes a constant number of observations with that many levels.

## 3. Learning stopping policies when the observable path support is small

We prove a general elementary finite-support estimate, including polynomial-time computation of the policy from samples. It does not presume that the true path probabilities can be computed.

Let \(\mu\) be a probability law on a finite set of length-\((L+1)\) observed rational paths in \([0,1]\). Suppose there are at most \(D\) possible distinct paths. Draw \(M\) independent full paths from its public sampler and form their empirical law \(\hat\mu\). The elementary multinomial estimate is
\[
 E d_{\rm TV}(\mu,\hat\mu)
 ={1\over2}E\sum_{\omega}|\mu(\omega)-\hat\mu(\omega)|
 \le {1\over2}\sqrt{D/M}.                                    \tag{8}
\]
Indeed apply Cauchy–Schwarz to the sum of absolute errors and Jensen's inequality, and use \(\sum_\omega E(\hat\mu(\omega)-\mu(\omega))^2=(1-\sum_\omega\mu(\omega)^2)/M\le1/M\). This bound counts the support of the true law, including paths absent from the training sample.

Fix a sign \(s\in\{-1,1\}\), and optimize \(s E(X_T-X_0)\). The empirical optimum is computed by backward induction over the trie of all sample history prefixes. At a node \(H_t\), choose the larger of the immediate reward \(s X_t\) and the empirical conditional average of its children's optimal values. At the terminal node choose the immediate reward. At time zero include the empirical root distribution; the term \(-s EX_0\) is independent of the policy and need not be included in each local comparison. Each node's conditional probabilities are rational sample counts. To implement the arithmetic exactly, store the total accumulated reward over visits to that node rather than dividing by the node count: stopping has total \(s X_t\) times the node count, and continuing has the sum of the children's optimized totals. This uses \(O(ML)\) nodes, and additions/comparisons of rationals whose bit sizes are polynomial in \(M,L\) and the original observation encoding. For example denominators divide a product of no more than M sample reward denominators per subtree, which has polynomial bit length. Thus the training algorithm is polynomial in the number of sampled paths and their encoded length.

Complete this learned policy to a total stopping rule on other histories by stopping immediately at the first history absent from the empirical trie. It is an ordinary deterministic stopping rule for any fixed training output. It can be evaluated online using exact rational observation codes and the stored trie. Let \(T_{\hat\mu,s}\) be this policy, and \(V_s(\mu)=\sup_T s E_\mu(X_T-X_0)\). For every fixed rule \(T\), its path payoff lies in \([-1,1]\), so a difference of path laws changes the expected signed payoff by at most \(2d_{\rm TV}\). Taking an optimal true rule, comparing to an optimal empirical rule, and transferring back gives
\[
 s E_\mu(X_{T_{\hat\mu,s}}-X_0)
 \ge V_s(\mu)-4d_{\rm TV}(\mu,\hat\mu).                         \tag{9}
\]
Here \(T_{\hat\mu,s}\) is considered fixed once trained; the comparison holds for every training output, since its decisions on the empirical support are optimal. Averaging (9) over training independent of the actual observed path gives a single randomized stopping rule with signed expected gain at least
\[
 V_s(\mu)-2\sqrt{D/M}.                                        \tag{10}
\]
No sign switching based on noisy training is needed. We obtain separate test algorithms for \(s=1\) and \(s=-1\).

For the ensemble of part (c), some fixed polynomial bounds \(D=D(n)\). If \(V_n\) were not negligible, there would be a fixed integer \(b>0\), infinitely many n, and one fixed sign s such that \(V_{n,s}\ge n^{-b}\) on that subsequence. Choose a fixed polynomial sample size \(M(n)\) so large that \(2\sqrt{D(n)/M(n)}\le n^{-b}/2\) for all sufficiently large n. The existence of a polynomial support bound suffices; the algorithm can simply hard-code exponents dominating it, without enumerating the true support. The trained stopping rule is uniform randomized PPT by the trie argument and independent simulation of the public sampler. Its signed expected gain is at least \(n^{-b}/2\) infinitely often, contradicting (1). This proves (c).

If the price alphabet has size \(A(n)\) and the horizon is an absolute constant L, the support has size at most \(A(n)^{L+1}\); for polynomial \(A(n)\) this is polynomial. This yields the fixed-horizon corollary even if the alphabet is not known explicitly.

## 4. A fixed tick imposes a quadratic-variation budget

We now prove (b). Without any actual martingale hypothesis, (1) already constrains the expected quadratic variation
\[
 {\cal Q}_n=\sum_{t<L}(X_{t+1}-X_t)^2 .
\]
As in [S, §2.2], we can hold the terminal value until a power-of-two horizon, still polynomial, without changing (1), (2) or the number of nonzero increments. Thus take \(L\) a power of two and choose \(t\) independently and exactly uniformly from \(\{0,\ldots,L-1\}\).

The efficient randomized rule that simply stops at \(t\) has negligible expected gain. Consider instead the efficient rule that waits to \(t\) and continues exactly one further step with probability \(X_t\), otherwise stopping at \(t\). With \(n\) additional uniform bits, this probability can be implemented within \(2^{-n}\) by rational comparison; the induced expected payoff error is at most \(2^{-n}\). Put \(\Delta_t=X_{t+1}-X_t\). The difference between the two tests' expected gains is therefore
\[
 E[X_t\Delta_t]+O(2^{-n})
 ={1\over L} E\sum_{j<L}X_j\Delta_j+O(2^{-n}).
\]
Both tests are uniform PPT and satisfy (1). Multiplication by polynomial \(L\) preserves negligibility. Hence
\[
 E\sum_{j<L}X_j\Delta_j=\operatorname{negl}_{\pm}(n).           \tag{11}
\]
The elementary pathwise telescoping identity is
\[
 X_L^2-X_0^2
   =2\sum_{j<L}X_j\Delta_j+\sum_{j<L}\Delta_j^2.
\]
Since \(0\le X_0,X_L\le1\), taking expectations and (11) gives
\[
 E{\cal Q}_n\le1+\operatorname{negl}(n),                        \tag{12}
\]
where the last negligible term can be chosen nonnegative.

This is an exact consequence of two efficient stopping tests and bounded prices. It does not assume pointwise conditional mean zero, and it does not use the deterministic final-time equality directly.

For a fixed tick \(\eta>0\), every nonzero difference has absolute value at least \(\eta\). Let
\[
 K_n=\#\{0\le t<L:X_{t+1}\ne X_t\}.
\]
Then \(\eta^2 K_n\le{\cal Q}_n\) for every path. Thus for all sufficiently large n,
\[
 E K_n\le2/\eta^2,\qquad P(K_n\ge k)\le2/(\eta^2 k)\quad(k\ge1). \tag{13}
\]
We only need this expectation estimate, not a stronger conditional or exponential-tail assertion.

## 5. Truncation and the uniform efficient contradiction

For a fixed positive integer \(k\), define the stopping time \(\tau_k\) to be the first time that the kth nonzero increment has occurred, or L if this never happens before L. Freeze the process there:
\[
 \widetilde X_t=X_{t\wedge\tau_k}\quad(0\le t\le L).            \tag{14}
\]
This gives an efficiently samplable process: run the original public sampler and freeze at the prescribed count. It has at most \(k\) nonzero changes. Its original row alphabet contains at most
\[
 A=1+\lfloor1/\eta\rfloor
\]
values; the actual values need not be known in advance. A path with j changes is specified by at most j chosen times and j+1 alphabet levels. Therefore the support of (14) is bounded by
\[
 D_k(n)\le \sum_{j=0}^k {L\choose j}A^{j+1}
          \le (k+1) A^{k+1}(L+1)^k.                          \tag{15}
\]
For every fixed k, this is polynomial in n.

Let \(T\) be any deterministic original stopping rule, considered simply as a function of observed history. Apply the same rule on (14), completing it arbitrarily on histories absent from the original law, and compare the two coupled paths. If no truncation before L occurs, the paths are identical so its payoff is identical. If truncation occurs, the two stopped prices can differ by at most one, since both are in \([0,1]\) and have the same initial observation. Thus, for either sign s,
\[
 V_s(\widetilde X)\ge V_s(X)-P(\tau_k<L)
                 \ge V_s(X)-2/(\eta^2 k).                    \tag{16}
\]
The same conclusion follows by using the original rule stopped at \(\tau_k\); its history before this time is identical. Equation (16) does not require that the rule know the full law or be efficient.

Suppose that \(V_n\) does not tend to zero. Choose \(\epsilon>0\), one fixed sign s and infinitely many n for which \(V_{n,s}\ge\epsilon\). Choose a fixed integer \(k\) with \(2/(\eta^2 k)\le\epsilon/4\). By (16) the truncated ensemble has signed optimal advantage at least \(3\epsilon/4\) on that subsequence. Train the policy of §3 directly on independent sampled truncated paths, with a fixed polynomial \(M(n)\) such that \(2\sqrt{D_k(n)/M(n)}\le\epsilon/4\) for all sufficiently large n. This is possible by (15). The learned randomized policy then has signed gain at least \(\epsilon/2\) on that subsequence when applied to a new truncated path, by (10).

This is also an efficient stopping rule on the actual original row. Before time zero generate the training batch using the independent known sampler. While observing the actual row, apply the trained policy to each genuine history before \(\tau_k\); stop forcibly at \(\tau_k\) if not already stopped. This yields exactly the same stopped price as applying the learned policy to the frozen path (14): if the learned policy would continue beyond \(\tau_k\), its eventual frozen payoff equals the value at \(\tau_k\). In particular the forced stopping decision does not need to look into the future. Both sampling and policy execution are uniform polynomial time, since k and the sample-size exponent are fixed and the training is independent of the actual row.

Its signed expected gain is bounded below by \(\epsilon/2\) infinitely often, contradictory to (1). This establishes (4).

The pruning argument explains the role of a fixed tick more concretely than simply bounding the information in one observation. A bounded process passing the two simple tests has only a bounded expected number of substantial price changes, even if it can wait for a polynomially long time. Capturing its full constant-risk statistical stopping value therefore needs only a constant number of such changes; their positions in time and observed levels describe a polynomial-size effective support. At inverse-polynomial risk the necessary truncation threshold from (13) may grow, so (15) no longer ensures a polynomial-time learning algorithm. We do not overlook that distinction.

## 6. Prior and scope

The source is Aldous's [A] formulation of practical martingales under optional stopping, motivated by financial-price models. Our base paper [S] determines the existence of an efficiently sampleable strong statistical/computational separation exactly by ordinary uniform one-way functions, provides a two-increment example with polynomial-bit dyadics and proves an exponential obstruction to predetermined stopping equalities. The present result changes the observation precision and establishes the unconditional fixed-tick impossibility at constant statistical scale, with a constructive logarithmic-precision counterpoint conditional on one-way functions. The hidden-bit and entropy tools are classical [HILL] as explicitly credited in [S]. Empirical finite-law approximation and backward induction are classical; the quadratic-variation constraint (11)–(12) and truncation (13)–(16) connect them to the optional-stopping computational model.

The exact theorem is not a claim about arbitrary economic markets, hidden signals available to traders, or altered definitions of what a stopping rule can observe. In particular the public sampler hypothesis is crucial to the learning procedure, and a fixed tick in normalized \([0,1]\) is a mathematical uniform lower bound, not a claim that real price ranges are fixed across securities or horizons. A fixed alphabet may vary with the parameter, but the separation between all possible levels must be uniformly positive in part (b). The prior review under the Aldous source and price-precision/finite alphabet computational optional-stopping terms found the direct open source and ordinary martingale/cryptographic antecedents, no exact matching theorem. The base paper's broad own, raw WRS/AIRR and current source gate is separately documented there.

## References

[A] D. Aldous, *Martingale, for practical purposes*, https://www.stat.berkeley.edu/users/aldous/Research/OP/fields.html .

[S] B. Stone, *Martingales for practical purposes: an exact one-way-function equivalence and an exponential obstruction to finite stopping tests*, January 1, 2027, preceding paper, https://github.com/blakestone-x/math/blob/f6df4a086bfc5887a351691c1c8b0be4684b84b0/Probability/Aldous-HastadImpagliazzoLuby-MartingaleForPracticalPurposes-ExactOneWayFunctionEquivalence-FiniteStoppingTestLowerBound-20270101/paper.md . See Theorem 1, especially §§2.1–2.2.

[HILL] J. Håstad, R. Impagliazzo, L. A. Levin and M. Luby, *A pseudorandom generator from any one-way function*, SIAM J. Comput. 28 (1999), 1364–1396, https://doi.org/10.1137/S0097539793244708 , author PDF https://www.cs.bu.edu/fac/lnd/pdf/hill.pdf . Theorem 6.3 and polynomial stretch; hidden-bit antecedents §§3.5, 4.1.

Proof status: complete mathematical argument in the stated setting, independently reconstructed in internal mathematical audits with no mathematical blocker; the preceding paper is pinned above. No external peer review is claimed. The construction is conditional on one-way functions while both impossibility statements are unconditional.
