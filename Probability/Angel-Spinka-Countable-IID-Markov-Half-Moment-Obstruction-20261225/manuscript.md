# The half-moment obstruction for equal-entropy IID-to-Markov finitary factors

Internally reviewed manuscript, 25 December 2026. Two independent mathematical reviews passed: Recovery4 reviewed the original proof and confirmed the attribution-only revision; Geometry independently reviewed the complete corrected manuscript. These are internal AI reviews, not external expert review or formal verification. Priority remains provisional.

## 1. Source question and results

Omer Angel and Yinon Spinka, *Markov chains with exponential return times are finitary*, Ergodic Theory Dynam. Systems 41 (2021), 2918–2926, DOI 10.1017/etds.2020.100, arXiv:1908.06240, Section 3, Question 8, ask whether every stationary ergodic countable-state Markov chain with exponentially tailed return times can be obtained as a finitary factor of an IID process of exactly the same entropy, with exponentially tailed coding radius. The original preprint p. 9 uses X in the entropy comparison where the target has been named M; the paragraph makes the intended meaning apparent. The source definition of finitary coding is a stopping radius at which the output is measurable from its finite window. We use that definition, not merely approximation in probability by local functions.

The answer is negative already for a two-state irreducible aperiodic chain, allowing arbitrary countable IID source alphabets. Earlier Harvey–Peres finite-alphabet Markov variance obstruction (Section 6, Theorem 15) is essential antecedent; our claim beyond it is the countable-IID extension, including possible infinite information variance, and the resulting unrestricted-source counterexamples. Moreover we give an open family of examples whose transition matrices are strictly positive. The source IID process is allowed an arbitrary countable alphabet and any probability law of the required entropy.

Here is the general obstruction. For a stationary finite-state Markov chain M with irreducible aperiodic transition matrix P and stationary law π, let h be its entropy rate and v its asymptotic information variance,
\[
v=\lim_{n\to\infty}\frac1n\operatorname{Var}(-\log \mathbb P(M_{1:n})).
\]

**Theorem 1.** Suppose Y is IID with an arbitrary countable alphabet and finite one-site entropy h, and M is an equal-entropy finitary factor of Y with coding radius R. If E sqrt R<∞, then the one-site information -log p(Y_0) has finite variance and this variance equals v. For completeness the same argument rederives the earlier Harvey–Peres conclusion of equality of asymptotic information variances for a one-way factor between finite-state irreducible aperiodic stationary Markov chains of the same entropy under this radius assumption. This finite-state part is prior, not a new theorem. No inverse coding assumption is needed.

**Theorem 2.** Let φ=(1+sqrt(5))/2 and
\[
P_0=\begin{pmatrix}1/\phi&1/\phi^2\\1&0\end{pmatrix}.
\]
The stationary chain with transition matrix P_0 satisfies the source assumptions but is not an equal-entropy factor of any IID law with finite half-moment of the radius. More quantitatively, for any equal-entropy IID-to-P_0 finitary factor, there exist c>0 and C<∞, depending on the source law, such that E min(R,n)≥c sqrt n−C for every n. In particular the exponential-tail question has a counterexample. There is an open neighborhood of P_0 within the space of two-state stochastic matrices such that every strictly positive transition matrix in that neighborhood gives the same negative answer, even under the weaker finite-half-moment radius requirement.

The half-moment endpoint is sharp for these examples in the following precise sense, using an existing theorem of Gabor: each such chain does have an equal-entropy finitary isomorphism from some finite-alphabet IID process, with both coding radii having finite moments of every order strictly below 1/2. Thus the obstruction concerns the tail requirement, not merely existence of equal-entropy finitary codings.

## 2. Earlier work and exact distinction

Parry's original information obstruction to finite-mean finitary isomorphisms and the work of Krieger and Schmidt concern strong invariants of finitary isomorphisms of finite-state Markov systems. Harvey and Peres, *An invariant of finitary codes with finite expected square root coding length*, ETDS 31 (2011), 77–90, DOI 10.1017/S014338570900090X, arXiv:math/0309120v1, Theorem 1, establish the half-moment information-variance necessity for equal-entropy IID-to-IID factors, not requiring invertibility. Moreover their Section 6 (physical PDF pp. 15–17, specifically Lemmas 12–14 and Theorem 15 on p. 17) already gives the exact one-way variance obstruction for two finite-alphabet ergodic Markov chains of equal entropy, together with the positive lower bound on the liminf of E(min(R,n))/sqrt(n) under unequal variances. Their Section 6 explicitly assumes both alphabets finite. Thus the finite-to-finite variance result, and the half-moment and truncated-mean obstruction for the present golden-mean example against every finite-alphabet IID source, follow from earlier work and are NOT new claims here. Our entropy proof is an alternative to their finite bounded-transition-information comparison; its substantive extension is the unrestricted countable IID input, for which block entropy is still finite but the individual surprise need not be bounded or have finite second moment. We thank the independent priority audit for identifying this exact earlier Markov theorem. Uri Gabor, *Moments of finitary factor maps between Bernoulli processes*, arXiv:2509.06018, Theorem 1.1, extends that necessity to IID processes on Z^d at moment d/2, and Theorem 1.2 establishes exponential-tail equal-entropy factor rigidity for IID sources and IID targets (up to relabeling). Its introduction p. 4 explicitly describes the latter as the IID special case of the Angel–Spinka question; it does not assert the freely selectable IID-source obstruction for a non-IID Markov target. Our proof uses the same general idea of comparing information at the relevant scale, so we do not claim a new discovery of the information variance invariant in either the finite IID or the finite Markov setting.

Gabor's earlier *Moment-optimal finitary isomorphism for i.i.d. processes of equal entropy*, arXiv:2412.15425, Theorem 0.1, already gives both radii with finite sub-half moments between every pair of equal-entropy finite alphabet aperiodic Markov shifts, in particular IID-to-Markov. This supplies the positive half of the threshold statement here; it is not our independent construction.

Meyerovitch and Spinka, *Entropy-efficient finitary codings*, arXiv:2201.06542, Section 8, discuss further equal and nearly equal entropy questions, but Question 8.1 there asks for equal entropy without a moment bound, a distinct issue. Spinka's *A new proof of finitary isomorphism for Markov chains*, arXiv:2506.04069, concerns equal-entropy isomorphism existence; the paper does not demand exponential coding-radius tails. Neither is contradicted.

Shiwei Chen, *Sharp Information-Moment Thresholds for Finitary Bernoulli Isomorphisms*, Hexagon 2612.04238v1 (19 December 2026), https://hexagonmath.org/2612.04238v1, Zenodo DOI 10.5281/zenodo.25410271, studies higher information-moment discrepancies and finite-mean rigidity for IID pairs; Section 10 creates Markov examples by adjoining the same independently copied Markov chain to both IID processes. This is adjacent prior, not the universal assertion that a specified two-state Markov chain cannot be a fast equal-entropy factor of any IID process. The distinct claims here are the one-way block-entropy estimate usable for arbitrary finite-entropy countable IID sources, exclusion of infinite input information variance, and the resulting negative answer to the unrestricted-source reading of Question 8 with an open family and precise half-moment necessity. The two-state obstruction and positive-transition perturbations restricted to finite-alphabet IID sources can already be obtained from Harvey–Peres's finite Markov theorem, combined with the elementary entropy–variance separation used below. The positive sub-half construction is Gabor's prior theorem.

Prior searches: exact internal repository arXiv identifier 1908.06240 returned no matches. The direct WRS title/abstract and full-text searches for the source identifier, Angel–Spinka equal-entropy finitary coding, and equal-entropy Markov coding radius returned no matches; direct specialist prior search located the Gabor and Hexagon works above, inspected in their full accessible PDFs. Indexed EvidencePress and other broad author/topic searches did not identify an exact Markov-source obstruction. The subsequent independent audit directly verified the mandatory Harvey–Peres Section 6/Theorem 15 prior above. The corrected distinction concerns countable IID input, not the already established finite-alphabet Markov theorem. This remains a provisional priority screen, not a guarantee of novelty.

## 3. Block-information transfer by one-way boundary entropy

All logarithms are natural. Given a discrete random block U, write I(U)=-log P(U), evaluated at its realized value; write H(U)=E I(U). The finite-entropy hypothesis ensures these expectations exist and all block conditional entropies used below are finite.

Let (Y_i,M_i) be the jointly stationary coupling determined by the factor map. Assume the target alphabet has finite size k. For the block J={1,...,n}, let d_i=min(i-1,n-i). On a given Y_J-cylinder, if the coding procedure stops for M_i at or before radius d_i, the value of M_i is fixed on that cylinder up to null sets: the stopping event and its output are measurable in the radius-d_i window. Thus whenever the cylinder is certified, its conditional entropy of M_i is zero. Uncertified cylinders have entropy at most log k. The probability of being uncertified is bounded by P(R>d_i). Indeed the certificate event {R_i≤d_i} is measurable on Y_J and is sufficient, even if additional cylinders could also determine the output. This yields
\[
H(M_i\mid Y_J)\le \log(k)\,\mathbb P(R>d_i).
\]
The argument applies to any a.s. finite stopping radius, without a finite-mean hypothesis. In particular we do not use a Fano bound with an additional binary entropy term, and no summability of the coding-radius tail is assumed.

By conditional subadditivity and stationary translates of the radius,
\[
B_n:=H(M_J\mid Y_J)
\le 2\log(k)\sum_{r=0}^{n-1}\mathbb P(R>r)
=2\log(k)\,\mathbb E\min(R,n). \tag{1}
\]
Each distance r occurs for at most two sites; retaining a few extra summands merely enlarges the bound.

For the stationary finite-state target, H(M_J)=H(π)+(n-1)h. The IID source of equal entropy has H(Y_J)=nh. Hence H(Y_J)-H(M_J)=h-H(π) is a constant independent of n. The exact chain rule for the joint distribution says
\[
I(Y_J)-I(M_J)=I(Y_J\mid M_J)-I(M_J\mid Y_J).
\]
Both quantities on the right are nonnegative random conditional information values. Therefore
\[
\begin{aligned}
\mathbb E|I(Y_J)-I(M_J)|
&\le H(Y_J\mid M_J)+H(M_J\mid Y_J)\\
&=H(Y_J)-H(M_J)+2B_n\\
&\le |h-H(\pi)|+4\log(k)\,\mathbb E\min(R,n). \tag{2}
\end{aligned}
\]
No invertibility, two-sided coding, or assumptions on the source information variance enter. For two finite-state Markov chains of equal entropy, the same proof replaces the entropy difference by H(π_Y)-H(π_M), another bounded constant.

If E sqrt R<∞, then
\[
\frac{\mathbb E\min(R,n)}{\sqrt n}\longrightarrow0,
\]
by dominated convergence: pointwise the ratio tends to zero and \min(R,n)/\sqrt n≤\sqrt R. It follows from (2) that centered block informations divided by √n differ by a variable tending to zero in L¹. This stronger conclusion applies to any such coupled processes with bounded difference of block entropies, not only Markov processes.

## 4. Markov information variance and its continuity

For completeness we exhibit the finite-state variance used in Theorem 1 and later in the perturbation argument. For an irreducible aperiodic stochastic matrix P, restrict to realized transitions with P_ij>0 and let
\[
g(i,j)=-\log P_{ij}-h,\qquad m(i)=\sum_jP_{ij}g(i,j).
\]
Terms with P_ij=0 contribute zero. Stationarity gives π m=0. There is a unique vector u of π-mean zero solving (I-P)u=m, since eigenvalue one is simple; explicitly u=(I-P+1π)^{-1}m. Set D(i,j)=g(i,j)+u(j)-u(i). Then Σ_jP_ij D(i,j)=0. Along the stationary chain these are bounded martingale differences because the support is finite. The sum of centered transition informations equals the sum of the martingale differences plus u(M_1)-u(M_n). The initial-block information -log π(M_1) and the fixed subtraction of h are also bounded. Thus the information variance exists and equals
\[
v(P)=\sum_{i,j}\pi_iP_{ij}D(i,j)^2. \tag{3}
\]
The bounded martingale differences satisfy the ordinary martingale central limit theorem: the Lindeberg condition is automatic, and the averages of their conditional variances converge almost surely to v(P) by the stationary ergodic theorem. Adding the bounded endpoint term does not affect the limit. Consequently
\[
\frac{I(M_{1:n})-nh}{\sqrt n}\Rightarrow N(0,v(P)),
\]
including the degenerate Gaussian when v(P)=0.

The formula also proves continuity of v(P) up to boundary matrices that remain irreducible and aperiodic, a fact needed below. If P^{(l)}→P, stationarity vectors converge by uniqueness and compactness. The entropy rates and m-vectors converge because x log x→0 at zero. The inverses defining u vary continuously wherever I-P+1π is invertible, and thus the u-vectors converge. The contribution of a vanishing transition to (3) goes to zero because x log²x→0 while h and u remain bounded. Every positive transition contributes continuously. The same reasoning shows h(P) continuous there.

Suppose now that the IID input law has entropy h and finite variance σ² for its one-site information. Its usual IID CLT together with the preceding Markov CLT and the L¹ block comparison (2) forces σ²=v(P), because two centered Gaussian laws with distinct variances cannot be equal. If the input has infinite variance, let Z=-log p(Y_0)-h, with characteristic function χ, and let Z' be an independent copy. Then
\[
1-|\chi(t)|^2=\mathbb E[1-\cos(t(Z-Z'))].
\]
The symmetric difference Z-Z' has infinite second moment: choose a finite L with P(|Z'|≤L)>0, and on that event and |Z|>2L its magnitude is at least |Z|/2. Fatou's lemma and the pointwise limit (1-cos tx)/t²→x²/2 give
\[
\liminf_{t\to0}\frac{1-|\chi(t)|^2}{t^2}=\infty.
\]
For each fixed s≠0, the absolute value of the characteristic function of n^{-1/2}Σ Z_i equals |\chi(s/\sqrt n)|^n and tends to zero, using (1-a)^{n/2}≤e^{-na/2}. This contradicts convergence of these normalized sums to the finite-variance normal limit, whose characteristic function does not vanish. Thus even an arbitrary countable IID input must have finite information variance if the half-moment condition holds. Theorem 1 follows. The finite-state Markov-to-Markov version follows by applying the same CLT to both sides of (2).

## 5. The explicit zero-variance counterexample and a quantitative tail obstruction

Let A=[[1,1],[1,0]] be the adjacency matrix of the golden-mean shift. Its Perron eigenvalue is φ and positive right eigenvector is r=(φ,1). The Parry transition matrix P_0(i,j)=A_ij r(j)/(φ r(i)) is exactly the matrix in Theorem 2. It is finite-state irreducible and aperiodic, and has exponential return times from every state (a uniformly positive chance to hit any prescribed state in a fixed number of steps gives a geometric tail). Its stationary distribution is positive on both states.

Every allowed length-n path satisfies
\[
\mathbb P(M_{1:n}=x_{1:n})
=\pi_{x_1}\phi^{-(n-1)}\frac{r(x_n)}{r(x_1)}.
\]
Its logarithmic information therefore differs from n log φ by a uniformly bounded amount. Hence h=log φ and v(P_0)=0. If an equal-entropy IID law had finite half-moment coding radius to this target, Theorem 1 forces information variance zero, which means -log p(Y_0) is almost surely constant equal to h. All positive probabilities must then be e^{-h}=1/φ. Normalization would require an integer number φ of positive-probability symbols, which is impossible. Countably infinite support cannot avoid this obstruction.

In fact the following quantitative assertion needs no finite-moment condition on the code. For a nonconstant real integrable IID variable Z of mean zero, there is c_Z>0 such that
\[
\mathbb E\left|\sum_{i=1}^n Z_i\right|\ge c_Z\sqrt n,\qquad n\ge1.
\]
To see this, independently copy the entire sequence to Z'_i. The symmetric differences D_i=Z_i−Z'_i have the joint law of independent Rademacher signs times independent magnitudes A_i=|D_i|. Conditional on the magnitudes, Khintchine's elementary L¹ bound gives E_\varepsilon|Σ ε_i A_i|≥c_0(Σ A_i²)^{1/2}; one may derive it by the second moment ΣA_i², fourth moment ≤3(Σ A_i²)² and the Paley–Zygmund inequality at level one-half of the second moment. Since D_i are nondegenerate, there exist a,p>0 with P(A_i≥a)=p. The count of these magnitudes is Bin(n,p), and E sqrt count≥c_p sqrt n, by a binomial lower-tail bound for large n and reduction of the constant for finitely many small n. Finally the triangle inequality gives E|Σ D_i|≤2E|Σ Z_i|, proving the assertion without requiring finite second moment.

Every IID law with entropy log φ has nonconstant information, as above. Apply the preceding inequality to Z_i=-log p(Y_i)-h. Since I(M_J)-nh is bounded uniformly for P_0, the triangle inequality implies E|I(Y_J)-I(M_J)|≥c_Z√n-C_0. Together with (2), for k=2, this gives E min(R,n)≥c√n-C for constants c>0 and C<∞. In particular a finite half moment is impossible. A coding radius with exponentially tailed law would have finite half moment and cannot exist.

## 6. An open family of strictly positive two-state examples

The zero transition in P_0 is not essential. We prove the elementary information-variance separation needed to perturb it.

**Lemma.** For any h_0>0 not in {log m:m=1,2,...}, there exist δ,c>0 such that every finite or countable probability distribution p with |H(p)-h_0|<δ has Var(-log p(Y))≥c, allowing infinity.

If this failed, there would be distributions p^{(l)} with entropy h_l→h_0 and information variance tending to zero. Removing zero probability symbols, Chebyshev's inequality shows all but o(1) of the probability mass lies where the surprise -log p_j belongs to [h_0-ε_l,h_0+ε_l] for some deterministic ε_l↓0. For example use ε_l=|h_l−h_0|+Var^{1/4}+1/l. On that good set, each probability is in [e^{-h_0-ε_l},e^{-h_0+ε_l}]. There can be only a bounded integer number of good symbols, since each is bounded below by a fixed positive constant for large l. Passing to a subsequence with constant cardinality m and using that their total probability tends to one yields m e^{-h_0}=1, a contradiction. This proves the uniform separation.

Apply the lemma at h_0=log φ with constants δ,c. By (3) and continuity, in some neighborhood of P_0, all stochastic matrices P are irreducible and aperiodic and satisfy |h(P)-log φ|<δ and v(P)<c. The neighborhood can be chosen within the space of two-state stochastic matrices; P_0 itself is a boundary point, and its intersection with strictly positive matrices is nonempty and relatively open. For example P_ε=[[1/φ,1/φ²],[1−ε,ε]] belongs for sufficiently small ε>0. Every IID law of entropy h(P) has information variance either infinite or at least c. Theorem 1 rules out every equal-entropy finitary factor to P with finite half moment. This establishes the stated open family under the literal source hypotheses. The claim is a qualitative open-neighborhood existence, not an explicit numerical perturbation threshold.

## 7. Sharp moment threshold using Gabor

Any finite value h≥0 is the entropy of a finite-alphabet IID law: choose an alphabet size m with log m≥h, and interpolate continuously between a point mass and the uniform distribution; by continuity the entropy hits h. In our examples h>0. The corresponding finite-alphabet IID process and our finite irreducible aperiodic Markov target are finite aperiodic Markov shifts of the same entropy. Gabor's Theorem 0.1 in arXiv:2412.15425 gives a finitary isomorphism with coding tails bounded by n^{-1/2} times a fixed polylogarithmic factor in each direction. In particular one code has both radii with every moment of order q<1/2 finite.

Combining this prior constructive result with Theorem 2 proves the exact open/closed moment distinction for these counterexamples: all sub-half moments are simultaneously achievable, while no equal-entropy IID source, including a different countable law, can attain the half moment. The asymptotic power n^{-1/2} is thereby optimal in the moment sense, not asserted as an exact tail equivalent at every n. The bound on E min(R,n) for P_0 does not claim a pointwise lower bound on P(R>n).

## 8. Limitations and verification scope

The countable-source extension negates the unrestricted universal existential assertion of Angel–Spinka Question 8. No first finite-Markov variance obstruction, first finite-IID-source counterexample, or first sub-half coding construction is claimed. It does not characterize which Markov chains happen to have fast equal-entropy factors, assert that identical information variance is sufficient, or address the exact same question for arbitrary infinite-entropy systems. Finite-entropy IID laws can be assumed discrete: in the ordinary Kolmogorov–Sinai entropy of an IID process, a nonatomic component yields arbitrarily large finite partitions and infinite entropy, so an IID law of finite entropy on a standard Borel alphabet is purely atomic up to null sets. In the usual discrete source convention this is immediate.

The lower proof uses only the stopping-window definition, elementary conditional entropy comparison, finite-state Markov martingale CLT, and a simple nonconcentration argument. The positive sub-half threshold is explicitly imported from Gabor. No new formalization or external expert validation is claimed.
