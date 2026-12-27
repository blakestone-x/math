# Mixed discriminants under upper spectral bounds alone: random-order projection-swap entropy

Candidate proof, 28 December 2026 internal research date. Requires independent mathematical and priority audits before any release. The source question is answered at its requested polynomial precision. No machine certification, external acceptance, or priority claim.

## Source and precise question

Alexander Barvinok, *Concentration of the mixed discriminant of well-conditioned matrices*, arXiv:1506.03308v1 (2 June 2015), https://arxiv.org/pdf/1506.03308, §1.7, physical pp.4–5, equations (1.7.4)–(1.7.5) and final sentence of subsection. Journal: Linear Algebra and its Applications 493 (2016), 120–133, DOI https://doi.org/10.1016/j.laa.2015.11.040; author-posted journal PDF https://sites.lsa.umich.edu/barvinok/wp-content/uploads/sites/1434/2025/05/upper.pdf, same §1.7 and equations, directly checked. The source establishes D=e^(−n)n^O(1) under a strong condition-number hypothesis, but specifically asks for a similar upper bound if the tuple is doubly stochastic and only λ_max(A_i)≤α/n is imposed, allowing zero eigenvalues. Its equation (1.7.4) gives the analogous permanent bound e^(−n)n^O(α). We answer precisely the mixed-discriminant question, indeed with a universal heterogeneous product bound.

Normalization: D(A_1,…,A_n)=[z_1⋯z_n] det(Σ z_i A_i), with no 1/n! divisor; D(I,…,I)=n!, D(I/n,…,I/n)=n!/n^n. A doubly stochastic tuple comprises n real symmetric or complex Hermitian positive semidefinite n×n matrices with Σ_i A_i=I and tr A_i=1 each. Source uses real symmetric, our argument equally applies to Hermitian. The lower bound n!/n^n for balanced tuples is classical Bapat–Gurvits, arXiv:math/0406420, and is not reproved or claimed new.

Related current paper: The Nguyen, *Random-order entropy bounds for permanents and two conjectures of Gurvits and Samorodnitsky*, arXiv:2612.40351v1 (24 December 2026), https://arxiv.org/pdf/2612.40351, §11 Problem6 explicitly asks about noncommutative upper bounds. Its sharp 2^(n/2) analogue of a complementary entropy product is stronger than our dense/upper-cap concentration theorem and is NOT asserted here. Classical Radhakrishnan random-order entropy method for Brégman and Nguyen's recent permanent row-factor method are credited; the new candidate ingredient is the same-rank projection single-swap comparison averaged before Jensen. Related Dec 2026 Eriksson quantum Schrijver/Bethe candidate at https://itsdavis.com/solved-conjectures/results/quantum-schrijver/ proves lower inequalities and refutes an unrestricted positive-definite free-energy upper inequality, explicitly leaving balanced-only variant undecided. Its claims and objective differ from the present upper-cap theorem.

## Theorem (all PSD, explicit heterogeneous finite bound)

Let A_1,…,A_n be arbitrary Hermitian PSD n×n matrices with sum I. Individual trace-one is NOT needed for the upper bound. Put d_i=λ_max(A_i)−λ_min(A_i), Δ=Σ_i d_i. Then 0≤Δ≤n, and

D(A_1,…,A_n) ≤ (n!/n^n) ∏_{m=1}^n [1+ (Δ/m)(1−m/n)]
             = ∏_{m=1}^n [m/n +(1−m/n)Δ/n].             (1)

For Δ<n, the product equals

((1−Δ/n)/n)^n Γ(n+1+Δ/(1−Δ/n)) / Γ(1+Δ/(1−Δ/n)).

At Δ=n the product is exactly 1. At Δ=0, all A_i are scalar and the upper bound need not be equality without trace-one; with trace-one all A_i=I/n and equality holds. In particular, for doubly stochastic tuples with λ_max(A_i)≤α/n, α≥1, one has Δ≤α and

n!/n^n ≤ D ≤ (n!/n^n) exp(α(H_n−1)),

where H_n=Σ_{m=1}^n1/m. Hence D=e^(−n)n^O(α+1), in particular the requested polynomial factor for every fixed α without any lower eigenvalue bound. For fixed α, (1) even yields D/(n!/n^n)≤(1+o(1)) e^(−α)n^α/Γ(1+α) if Δ≤α (monotonicity; the expression with Δ is exact). No optimal polynomial exponent asserted.

More generally for arbitrary balanced sequences with Δ_n=o(n), log D=−n+o(n) uniformly. In terms of the uniform eigenvalue upper bound λ_max(A_i)≤b_n, b_n∈[1/n,1], the property that all balanced tuples have n^(−1) log D→−1 holds uniformly if and only if b_n→0. This is an exact threshold in exponential rate, not a sharp polynomial factor classification.

## 1. Determinantal Gibbs representation

Choose eigenbases separately for each A_i, writing A_i=Σ_a λ_{ia} u_{ia}u_{ia}*, λ_{ia}≥0. By coefficient multilinearity and the rank-one determinant identity,

D=Σ_{a_1,…,a_n} (∏_i λ_{ia_i}) |det[u_{1a_1},…,u_{na_n}]|².       (2)

Indeed det(Σ z_i v_iv_i*)=|det V|² ∏ z_i for rank-one matrices. If D=0, (1) holds trivially. Otherwise define probability μ on the finite index tuples with positive weight in (2), proportional to that weight. Every sampled tuple has positive eigenvalue choices and linearly independent selected unit vectors v_i=u_{ia_i}. Let σ be an independent uniform random permutation of [n]. For each reveal step, let R be the set of not-yet-revealed indices, m=|R|, i the current index, and P_R the orthogonal projection onto the orthogonal complement of span{v_j:j∉R}. Thus rank P_R=m on every sampled tuple. The Gram determinant or Gram–Schmidt formula yields

|det V|² = ∏_{steps} ||P_R v_i||².                         (3)

All factors are strictly positive on the support of μ. Shannon entropy of the index tuple under μ, denoted H(μ), satisfies the exact log-sum identity

log D=H(μ)+E_μ log[(∏ λ_{ia_i}) |det V|²].

Fix a reveal order and apply the entropy chain rule in that order. At each step, condition on the revealed indices and their chosen eigenvectors (the eigenvector labels themselves may be used, in case a basis ambiguity arises). The conditional law p_a of the next eigenvector label has support only where λ_{ia}||P_R u_{ia}||²>0. The elementary entropy variational inequality

H(p)+Σ_a p_a log w_a ≤ log Σ_a w_a,   w_a≥0

(with zero-weight terms omitted) follows from nonnegativity of relative entropy. Apply it to w_a=λ_{ia}||P_R u_{ia}||². The right side is log tr(P_R A_i). Combining (3), the chain rule, and then averaging over independent σ gives

log D ≤ Σ_{m=1}^n E_{μ,σ} log tr(P_R A_i).               (4)

This use of conditional entropy is exact even though the selected vectors are strongly dependent under μ; it never assumes independent eigenvector choices or a common eigenbasis. On the support of μ, trace(P_R A_i)>0, so logs finite (finite sample space). Zero eigenvalues require no regularization.

## 2. Exchange lemma for uniform subsets and projections

Fix any full tuple of linearly independent vectors v_1,…,v_n, not necessarily orthogonal. For a uniform m-subset R⊆[n], define P_R as above. Then

E_R (1/m)Σ_{j∈R} tr(P_R A_j)
 ≤ m/n +(1−m/n)Δ/n.                                   (5)

Proof. The case m=n has P_R=I and left side 1. For 1≤m<n fix j. Couple R_in uniform among m-subsets containing j with R_out uniform among those excluding j by choosing h uniformly from [n]\\R_in and setting R_out=(R_in\\{j})∪{h}. The target law is uniform: each possible R_out has m equally weighted preimages (one for each h∈R_out), so all target probabilities equal.

The complement sets differ by a single index, and the spans of their excluded vectors share an (n−m−1)-dimensional subspace. More directly, let W be the span of these common excluded vectors, and in W^⊥ choose the unit vectors a,b proportional to the residuals of the two differently excluded vectors. Linear independence guarantees nonzero residuals. Then

P_Rin = P_Wperp − aa*,    P_Rout = P_Wperp − bb*,

with the roles of a and b immaterial. Therefore

|tr(A_j(P_Rin−P_Rout))| = |b*A_j b−a*A_j a|≤d_j.

This is the central bound: despite arbitrary nonorthogonality, the trace difference is at most one spectral width, not 2m operator norms.

Write T_j=tr(P_R A_j). With probability m/n, R contains j. Thus

E[T_j|j∈R]−E[T_j]
=(1−m/n)(E[T_j|j∈R]−E[T_j|j∉R])
≤(1−m/n)d_j.

Unconditionally Σ_j E[T_j]=E tr(P_R Σ_j A_j)=m. Since every index has inclusion probability m/n,

E (1/m)Σ_{j∈R}T_j = (1/n)Σ_j E[T_j|j∈R]
≤m/n +(1−m/n)(Σ_j d_j)/n.

This proves (5) for each fixed linearly independent full vector tuple, uniform in its geometry. It is crucial that the random reveal order is independent of μ; we condition on the full tuple only in this exchange analysis, not in the entropy chain rule.

## 3. Combination and asymptotics

Conditional on any full tuple and the remaining set R of cardinality m in the independent uniform permutation, the current index i is uniform in R. The projection P_R depends only on R and the full tuple, not on the order inside its complement or inside R. Hence (5) implies E_{μ,σ} tr(P_R A_i)≤m/n +(1−m/n)Δ/n. Apply Jensen to (4) at each m and exponentiate. This gives (1). Since A_i≤I, every spectral width≤1, and Δ≤n; all factors are positive.

If Δ≤α, then for every m,
log[1+ (Δ/m)(1−m/n)]≤ (α/m)(1−m/n).
Summing yields α(H_n−1). Stirling and Bapat–Gurvits immediately imply the advertised fixed-α polynomial order, with no conditioning or rank assumptions. For α fixed and n>α, the gamma expression follows by factoring (1−α/n)m/n from each factor and using Γ(x+1)=xΓ(x); Stirling's gamma ratio asymptotic gives exp(−α)n^α/Γ(1+α).

For growing Δ, the stronger uniform error
log(D/(n!/n^n)) ≤ Σ_{m=1}^n log(1+Δ/m) ≤ C(1+Δ) log(en/(1+Δ))
holds with an absolute C for 0≤Δ≤n (for Δ<1 use ΔH_n; for Δ≥1, split m≤floor Δ and m>floor Δ, use factorial bound on the first sum and harmonic bound on the second; n/(1+Δ)≥n/(n+1) and the log stays positive). Thus Δ=o(n) implies uniform exponential concentration.

To prove necessity for the uniform cap b_n, if b_n does not tend to zero there is a subsequence with b_n≥ε>0. Choose fixed t∈(0,min(ε/2,1/2)) and the diagonal tuple corresponding to the doubly stochastic matrix A=t I+(1−t)J/n. Its eigenvalue cap t+(1−t)/n≤ε for all sufficiently large n of that subsequence. Multilinear expansion of the permanent gives the exact formula

per A = n! ((1−t)/n)^n Σ_{k=0}^n (nt/(1−t))^k/k!.

Since t/(1−t)<1, this sum is exp(nt/(1−t))(1−o(1)) by the Poisson law of large numbers. Therefore

(1/n)log per A → −1+log(1−t)+t/(1−t)>−1.

Strict positivity of the increment follows by derivative t/(1−t)^2>0 and value zero at t=0. Thus no uniform e^(−n+o(n)) bound under caps that fail to vanish. This necessity concerns worst-case guarantee, not a claim that every tuple with nonvanishing cap has larger exponential rate.

## 4. Source and attribution boundaries

Positive scalar and planar commuting special cases can be compared with much sharper permanent Brégman/Nguyen estimates, which remain prior. The proof above supplies the broad missing Barvinok upper-only hypothesis, but not the sharp rank-row Brégman analogue, the exact extremal polynomial exponent, or Nguyen's sharper complementary entropy product bound for every noncommuting balanced tuple. It is a direct deterministic upper bound and supplies a polynomial factor estimate from the universal lower bound for already balanced upper-capped input; we do not assert that arbitrary unbalanced upper-capped tuples can be efficiently scaled without increasing their cap.

Prior gate: direct latest arXiv and author PDF checked as described, no revision solving this question. Targeted ordinary searches for 1506.03308, Barvinok mixed discriminant upper eigenvalue/singular/condition number, random-order entropy, and specialist-indexed Left to Solve, Luminary, certXiv, Evidence Press, itsdavis/Prove2Me and Hexagon found related lower bounds, stability and unrestricted Bethe counterexamples, but no matching upper-only concentration theorem. Direct live repository search for Barvinok mixed discriminant well-conditioned and Nguyen Gurvits Samorodnitsky permanent entropy returned zero. This is provisional, not exhaustive. Independent cold proof and prior audits are required.