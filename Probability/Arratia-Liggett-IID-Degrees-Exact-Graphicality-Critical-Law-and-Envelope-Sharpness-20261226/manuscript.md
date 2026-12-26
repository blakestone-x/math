# Exact critical iid graphicality probability and sharp range at fixed power-law coefficient

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `e447c8b98a069c310dfedb1667dfe05cec3cf038478da4c88ee2fdf3b89098df`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

December 26, 2026. Mathematical candidate, not externally reviewed. Richard Arratia and Thomas M. Liggett, “How likely is an i.i.d. degree sequence to be graphical?”, Annals of Applied Probability 15 (2005), 652–670, DOI 10.1214/105051604000000693, arXiv:math/0504096, primary https://arxiv.org/pdf/math/0504096. Their theorem part (c), reprint p.4, assumes lim_n nP(D≥n)=c∈(0,∞), local mass comparison (1.3), and summable absolute tail discrepancy (1.4), and concludes that all limiting probabilities lie strictly between 0 and 1/2 under mixed parity. It does not identify the limit or prove uniqueness of limit points. We identify the exact limit via a countable exponential-spacings event, prove it exists without their local mass condition, and characterize the sharp range of limiting probabilities for fixed c. Classical Erdős–Gallai and exponential order-statistic coupling appear in Arratia–Liggett; both credited. The new mechanism is an integrable quantile correction controlling all top o(n) sums, combined with a deterministic Durfee rank reduction and a continuous limiting supremum. Direct author/title/critical exact probability searches and aiXiv/WRS indexed searches found the original paper and later summaries retaining only its limit-point statement (e.g. van der Hofstad random graph text); no matching exact theorem identified. Internal repo search for Arratia Liggett graphical returned no matches. Priority provisional, no claim first exact law until further audit.

## 1. Result

Let D be a positive integer random variable, and let independent D_1,...,D_n be iid copies. Suppose for fixed c>0,
\[
 F(t):=P(D\ge t),\qquad nF(n)\longrightarrow c,\qquad
 \sum_{t\ge1}|F(t)-c/t|<\infty.
\tag{1}
\]
No local pmf condition such as Arratia–Liggett (1.3) is needed. Let E_1,E_2,... be iid unit-rate exponentials, Γ_j=Σ_{i≤j} E_i, H_j=Σ_{i≤j}1/i, m_j=E[min(j,D)]=Σ_{t≤j}F(t), and b=Σ_{t≥1}(F(t)−c/t). Define
\[
 Z_j=c\sum_{i\le j}\Gamma_i^{-1}-m_j,\quad
 Z_\infty=c\sum_{i\ge1}(\Gamma_i^{-1}-i^{-1})-b,\quad
 Z_*=\sup_{j\ge1} Z_j.
\tag{2}
\]
The series is absolutely convergent almost surely, and Z_j→Z_∞. The law of Z_* is atomless. Write
\[
 q(D)=P(Z_*\le0)
 =P\left(c\sum_{i\le j}\Gamma_i^{-1}\le m_j\text{ for every integer }j\ge1\right).
\tag{3}
\]
Then
\[
 P((D_1,\ldots,D_n)\text{ is graphical})
 =\frac{1+\chi^n}{2}q(D)+o(1),\qquad \chi=E[(-1)^D].
\tag{4}
\]
In particular mixed parity gives limit q(D)/2, all-even gives q(D), and all-odd gives q(D) along even n and zero along odd n. “Graphical” means the existence of an undirected simple graph with that degree sequence, no loops or multiple edges.

Moreover
\[
 0<q(D)<e^{-c}.
\tag{5}
\]
For each fixed c>0, every number in the open interval (0,e^{-c}) occurs as q(D) for some positive integer D satisfying (1), mixed parity and even F(t)=c/t for all sufficiently large integer t. Such examples also satisfy local mass condition (1.3). Thus the exact attainable range of limiting graphicality probabilities at fixed c under the original mixed-parity assumptions is (0,e^{-c}/2). No universal value dependent only on c exists.

## 2. Pure Erdős–Gallai reduction

For a sorted deterministic degree sequence d_1≥...≥d_n, the classical inequalities are Σ_{i≤j}d_i ≤j(j−1)+Σ_{i>j} min(j,d_i) for 1≤j≤n, together with even total degree. Set rank L=max{j≤n:d_j≥j}, with zero if no such j. At every j≤L the first j terms satisfy d_i≥j, so the right side simplifies to Σ_{i=1}^n min(j,d_i)−j. For j≥L with j<n, the next degree d_{j+1}≤j, and all later degrees also ≤j. The difference of right minus left as j increases to j+1 is 2j−2d_{j+1}≥0: all tail min terms other than the removed one are unchanged. Thus it suffices to check j≤L. Positive degrees here imply L≥1.

Write M_n(i) for the decreasing order statistics of the random degrees, L_n for their rank above. Let A_n denote the event that all inequalities hold, without parity. Equivalently
\[
 A_n=\left\{\max_{1\le j\le L_n}
 \left[n^{-1}\sum_{i\le j}M_n(i)-n^{-1}\sum_{i=1}^n\min(j,D_i)+j/n\right]\le0\right\}.
\tag{6}
\]
For each fixed j, L_n≥j with probability tending to 1 because P(D≥j)>0. Also L_n=O_P(√n): if L_n≥k then at least k sampled degrees≥k, so Markov bounds its probability by nF(k)/k ≤C n/k² (using uniform F(k)≤C/k from (1)). This is enough; no exact Durfee limit needed.

## 3. Uniform upper order sum approximation from summable tails

Couple D to a reference positive integer Y=max(1,⌊c/U⌋), U uniform (0,1), via the quantile map with both nonincreasing functions of U. For each integer t≥2, P(Y≥t)=min(1,c/t); P(Y≥1)=1. The two tail intervals {D≥t} and {Y≥t} are nested under the common-U quantile coupling, hence
\[
 E|D-Y|=\sum_{t\ge1}|P(D\ge t)-P(Y\ge t)|<\infty,
\tag{7}
\]
where finitely many low t modifications are harmless. For iid pairs (D_i,Y_i) coupled this way, their decreasing order corresponds to increasing U_i, even when ties occur. The absolute difference between any top j sums is bounded by sum of the j largest |D_i−Y_i| over all sample pairs. For j≤k_n=o(n) and each fixed B>0,
\[
 n^{-1}\max_{j\le k_n}|\sum_{i\le j}M_n(i)-\sum_{i\le j}Y_{(i)}|
 \le Bk_n/n+n^{-1}\sum_{i=1}^n |D_i-Y_i|1_{\{|D_i-Y_i|>B\}}.
\]
Its expected upper bound tends to the integrable tail expectation, which tends to zero as B→∞. Thus the difference is o_P(1), indeed L1, for any o(n) ranks.

For each n use the classical common exponential-spacings representation
\[
 (U_{(1)},\ldots,U_{(n)})\overset d=(\Gamma_1/\Gamma_{n+1},\ldots,\Gamma_n/\Gamma_{n+1}).
\]
This follows from the Dirichlet law of uniform spacings (normalizing iid exponentials); it couples the full sorted degree samples for different n on the same exponential sequence. Under this representation the preceding probability and expectation bound remains valid because it concerns only symmetric ordered functions of the samples. The reference order degree differs from cΓ_{n+1}/Γ_i by at most 1, so for fixed B and k_n=⌈B√n⌉,
\[
 \max_{j\le k_n}\left|n^{-1}\sum_{i\le j}Y_{(i)}-c\sum_{i\le j}\Gamma_i^{-1}\right|
 \le k_n/n+c|\Gamma_{n+1}/n-1|\sum_{i\le k_n}\Gamma_i^{-1}=o_P(1).
\]
Indeed Γ_i/i→1 almost surely by SLLN, so the reciprocal sum is O(log n) almost surely with a random finite multiplicative constant, and |Γ_{n+1}/n−1|=O_P(n^−1/2) by variance. Combining these estimates proves under the common coupling
\[
 \sup_{1\le j\le B\sqrt n}\left|n^{-1}\sum_{i\le j}M_n(i)-c\sum_{i\le j}\Gamma_i^{-1}\right|\to0
 \quad\text{in probability.}
\tag{8}
\]
No assumption on individual integer mass sizes was used.

## 4. Uniform truncated mean and growing rank

Uniform tail bound F(t)≤C/t gives E[min(j,D)^2]=Σ_{t≤j}(2t−1)F(t)≤2Cj. Each independent truncated sample summand is bounded by j. Bernstein's inequality gives for every ε>0 fixed,
\[
 P(|n^{-1}\sum_i\min(j,D_i)-m_j|>\epsilon)
 \le2\exp\{-n\epsilon^2/[2(2Cj+j\epsilon/3)]\}.
\]
Union over at most B√n integer j bounds the error probability by O(√n)exp(−c_{ε,B}√n)→0. Hence uniformly over j≤B√n the empirical truncated means converge to m_j in probability. This bound also holds on the common exponential order-statistic space; no coupling of labels across n is required. The error j/n is negligible there. Since P(L_n>B√n)≤C/B² for all large n, first take n→∞ then B→∞ to infer that the maximum in (6) differs by o_P(1) from max_{j≤L_n} Z_j.

The series defining Z_∞ is absolutely convergent: for any fixed δ∈(0,1/2), Chernoff bounds for sums of exponentials and Borel–Cantelli imply |Γ_i−i|≤i^(1/2+δ) eventually almost surely, and Γ_i≥i/2 eventually. Then |Γ_i^−1−i^−1|≤2i^(−3/2+δ), a summable bound. Also m_j−cH_j→b by (1), proving Z_j→Z_∞. This makes Z_* finite. Since L_n→∞ in probability, max_{j≤L_n} Z_j→Z_* in probability on the same coupling: every fixed finite initial max is included with probability→1; the finite initial maxima increase to Z_* almost surely. Thus the actual maximum of EG margin converges in probability to Z_*.

## 5. Atomless limit and strict nontrivial range

Condition on E_2,E_3,... and write e=E_1>0, A_i=Σ_{t=2}^i E_t (A_1=0). For e<e′, the difference between corresponding Z_j values, for every j≥1, is
\[
 c\sum_{i\le j}\big((e+A_i)^{-1}-(e'+A_i)^{-1}\big)\ge c(1/e-1/e')>0.
\]
Taking sup over j proves exactly the same strictly positive separation for Z_*(e)−Z_*(e′). On an event of probability one for the remaining exponentials, reciprocal sums converge after harmonic centering for every fixed e>0 (the same eventual i^(.5+δ) bound with a finite shift), so the sup is finite. Thus for any prescribed real z there is at most one e with Z_*(e)=z. Conditional E_1 continuous gives no atoms, in particular no mass at 0. Measurability follows from countable supremum of continuous functions. Consequently (6) gives P(A_n)→q(D), including convergence of the event indicator on the coupled space to 1_{Z_*≤0} in probability.

For positivity, condition on the same realization of E_2,... and choose e_0=1. Let M=Z_*(e_0), finite. For any J≥1 and j≥J the shrinkage Z_j(e_0)−Z_j(e) for e≥e_0 is at least the sum over i≤J. As e→∞ this lower bound tends to cΣ_{i≤J}(e_0+A_i)^−1, whose value can be made arbitrarily large by choosing J because A_i/i→1. Choose J with sum>M+1, then e sufficiently large so all j≥J have Z_j(e)<0. For finitely many j<J, Z_j(e)→−m_j<0, so enlarge e to make all j simultaneously negative. Monotonicity then gives an interval of e values of strictly positive conditional exponential probability for the entire event. Hence q>0.

Since D≥1, m_1=1, and the first constraint is E_1≥c, so q≤e^−c. Strict inequality: there exists some finite j≥2 with m_j<j because D finite almost surely and some integer value has positive mass. The event E_1 near c from above and E_2,...,E_j all positive and sufficiently near zero has positive probability and gives cΣ_{i≤j}Γ_i^−1 arbitrarily near j>m_j, while first constraint still holds. This excludes a positive subset of {E_1≥c}, so q<e^−c. These arguments do not require local pmf regularity.

## 6. Parity independence

If χ=1 or −1, parity is deterministic; (4) follows directly from P(A_n)→q. Suppose |χ|<1. For fixed J let B_{n,J} denote the event n^−1Σ_{i≤j}M_n(i)≤m_j for all j≤J, depending only on top J values. On the common coupling, equation (8) and atomlessness of each finite Z_j imply B_{n,J} indicators converge in probability to B_J={max_{j≤J}Z_j≤0}. (Each Z_j as function of E_1 conditional on others is strictly decreasing.) Therefore
\[
 \limsup_n P(A_n\triangle B_{n,J})=P(\{Z_*\le0\}\triangle B_J)
 \to0\quad(J\to\infty),
\]
because B_J decreases to {Z_*≤0}. Here the probability convergence of the paired indicators on the coupling gives equality for each J.

Remove the last m_n=⌊√n⌋ labeled iid degrees. Let B'_{n,J} be the identical top-J threshold event for the retained n−m_n samples (still use original normalization n). Couple continuous independent tie-breaking ranks to the degree ordering. By exchangeability, probability a removed label occupies one of the top J ranks is at most Jm_n/n→0, even with ties. On the complementary event B_{n,J}=B'_{n,J}. (For n large the retained sample has ≥J points.) The parity of the removed sum is independent of B' and all retained variables, so
\[
 |E[1_{B'_{n,J}}(-1)^{\sum_i D_i}]|\le|\chi|^{m_n}\to0.
\]
It follows for fixed J that the same expectation for B_{n,J} tends to zero. Approximate A_n by B_{n,J} and let J→∞ to get E[1_{A_n}(-1)^{Σ_i D_i}]→0. Since indicator even sum equals (1+(-1)^sum)/2, (4) follows. No independence between actual EG inequalities and parity at fixed n is asserted.

## 7. Every intervening critical limiting probability is attained

Fix c>0 and a reference law Y=max(1,⌊c/U⌋) as above, whose survival is c/t for all integer t>max(1,c), so large consecutive masses strictly positive. For integer M>max(1,c) define two laws
\[
 D_M^+=\max(M,Y),\qquad D_M^-=Y1_{\{Y\ge M\}}+1_{\{Y<M\}}.
\]
Each has eventual exact F(t)=c/t, summable discrepancy and local mass comparison (1.3), and mixed parity because arbitrarily large consecutive integers have positive mass. For minus law, m_j^-→1 as M→∞ for each fixed j. Thus for any fixed j the upper bound q(D_M^-)≤P(cΣ_{i≤j}Γ_i^−1≤m_j^-) converges to P(cΣ_{i≤j}Γ_i^−1≤1) by atomlessness of the sum. As j→∞ this goes to zero since reciprocal sum diverges almost surely. Hence q(D_M^-)→0.

For plus law, m_j^+=j when j≤M, and m_j^+=M+c(H_j−H_M) for j>M. When E_1≥c all Γ_i≥c, so all j≤M constraints hold automatically. The centered sum cΣ_{i≤j}Γ_i^−1−cH_j has a finite supremum almost surely by absolute convergence. Since M−cH_M→∞, on each realization with E_1≥c the constraints j>M also hold for all sufficiently large M. On E_1<c first fails for every M. Thus dominated convergence gives q(D_M^+)→P(E_1≥c)=e^−c.

For a common sufficiently large finite M, mix these two laws with mass interpolation parameter t∈[0,1]. Their tails coincide for all integer levels above M and thus mixture has same eventual tail, mixed parity and (1.3). Its m_j(t) is affine in t, with sup_j |m_j(t)−m_j(t′)|≤M|t−t′| (tails differ only through level M). Hence Z_*(t) is samplewise Lipschitz in t with the same deterministic constant. For each t, law of Z_*(t) has no atom at 0 by §5. For any t′→t the event indicator converges almost surely except that null boundary, giving continuity of q(t) by dominated convergence. The intermediate value theorem supplies any prescribed q∈(0,e^−c) by choosing M sufficiently large then t. Conversely all such q strictly in that interval by §5. This proves sharp range (including original local mass condition).

## Scope

This strengthens Arratia–Liggett theorem part (c), proves a unique limiting probability under their assumptions and removes their local adjacent-integer mass condition. All displayed probabilities concern iid input degrees and graphicality, not the uniform simple graph conditional on graphicality, erased configuration model, or connectivity. The summable tail-discrepancy hypothesis (1) is retained; mere nF(n)→c without sum control is not claimed sufficient for a single limit. Their other tail regimes are credited, not claimed. No first-priority or expert-accepted assertion.
