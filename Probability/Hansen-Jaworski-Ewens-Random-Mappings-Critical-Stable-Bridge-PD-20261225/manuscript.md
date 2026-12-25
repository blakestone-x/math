# All cyclic-root regimes of random mappings with Ewens cycle structure: critical stable bridge, no intermediate Poisson–Dirichlet law, and an explicit Beta-producing root law

Independently audited mathematical manuscript, 25 December 2026. Literature priority remains provisional. Three independent internal mathematical reviews passed the exact frozen 21,278-byte manuscript (SHA-256 49177351f3901594b6ec38d87fc01a0f4fdc92e53c1bc755ca4d2e93e1870dba). This reviewed version clarifies the source's probabilistic-order convention and changes review metadata only; the theorem statements and proofs are unchanged. These audits are not human external peer review or Lean formalization. The model and two questions come from Jennie C. Hansen and Jerzy Jaworski. Their [2010 paper](https://combinatorialpress.com/article/ars/Volume%20094/volume-94-paper-34.pdf), Ars Combin. 94, 341–359, p.357, asks whether some choice of the cyclic-vertex count of order square root of n, with uniform root permutations, yields a Poisson–Dirichlet law of parameter strictly between 1/2 and 1. Their [2013 paper](https://combinatorialpress.com/article/ars/Volume%20112/volume-112-paper-26.pdf), Ars Combin. 112, 307–322, concluding discussion p.321 (PDF manuscript p.15 at https://pure.hw.ac.uk/ws/portalfiles/portal/2600849/Ewens_struct_final.pdf), asks for a root count of order at most square root of n with high probability producing a limiting Beta(1,ρ(θ)) law for the component containing vertex 1. We give a negative answer to the first question and a positive answer to the second with ρ(θ)=θ/2 in the probabilistic-order (tight O_P(√n)) sense, consistent with the preceding source example of the ordinary uniform random mapping and its unbounded Rayleigh limit. Our chi limit is also unbounded, so we do not assert that one fixed deterministic C satisfies P(M_n≤C√n)→1. A literal hard-cap interpretation of that phrase is not resolved here. More generally we give the entire joint critical law and all possible single-parameter Poisson–Dirichlet limits of their model. The θ=1 uniform random mapping PD(1/2) limit itself is classical (Aldous 1985); the deterministic critical one-component marginal at θ=1 and the supercritical PD(θ) regime are established by Hansen–Jaworski (2010, 2013). The new claimed scope, subject to priority review, is the joint finite-critical law for arbitrary θ, the exclusion of every intermediate PD parameter even with arbitrary mixing of root counts, and the explicit root law achieving PD(θ/2) for all θ>0.

## 1. Model and statements

Fix θ>0. For each n let M_n have any probability law on {1,…,n}. Conditional on M_n=m, choose a uniform m-subset of [n] as the cyclic vertices; choose a uniform forest of rooted labelled trees on [n] with exactly these prescribed roots, independently of an Ewens(θ) permutation of the roots. Direct the forest edges towards their roots and add the permutation arrows. Each connected component is a cycle of rooted trees. Let W_n be the ranked sequence of component sizes divided by n, padded with zeros. Let K_n be the size of the component containing label 1. The model is exchangeable, so K_n/n is a size-biased pick from the entries of W_n, given its ranked list.

Use PD(η) for the one-parameter Poisson–Dirichlet distribution, i.e. decreasing rearrangement of GEM(η): p_j=B_j ∏_{i<j}(1−B_i) with iid B_i∼Beta(1,η). Let
     
    g_c(x)=c/(√(2π) x^(3/2)) exp(−c²/(2x)),  x>0, c>0,

and set it to zero on x≤0. This is the positive stable density with Laplace transform exp(−c√(2s)); hence g_c*g_d=g_{c+d}. In particular if S has density g_1 then c²S has density g_c.

For a>0 construct a random sequence as follows. Sample p∼GEM(θ). Given p, sample positive X_j with sum 1 by the stable bridge at 1 of independent variables with densities g_{ap_j}. Precisely, for every k the joint density of X_1,…,X_k on x_i>0, Σ_{i≤k}x_i<1 is

    [∏_{i≤k} g_{ap_i}(x_i)] g_{a(1−Σ_{i≤k}p_i)}(1−Σ_{i≤k}x_i)/g_a(1).             (1)

These densities specify a probability law; the requirement that the sum equals 1 is proved below rather than presupposed. Write Q_a for the law of the decreasing rearrangement of X. Set Q_0=δ_(1,0,…), and Q_∞=PD(θ).

**Theorem 1.** For every deterministic m_n with m_n/√n→a∈[0,∞], the conditional law of W_n given M_n=m_n tends weakly in ℓ¹ to Q_a. At finite positive a, more strongly, in cycle order by increasing least root (the induced root-size-biased order), the normalized cyclic sizes tend to p jointly with the normalized component sizes tending to X given by (1). For arbitrary random M_n, if M_n/√n converges in law on the extended half-line to A, then

    (M_n/√n,W_n) ⇒ (A,W),   Law(W|A=a)=Q_a.                                                  (2)

The limiting K_n/n is the size-biased pick of W, which also supplies a complete mixture answer for that scalar marginal. At a=∞ the marginal is Beta(1,θ); at a=0 it is 1.

**Theorem 2.** For every finite positive a, if W∼Q_a, almost surely

    lim_{ε↓0} #{j:W_j≥ε}/log(1/ε)=θ/2.                                                        (3)

Consequently, over all possible laws of M_n, the only PD(η) laws with positive parameter that can be weak limits of W_n are PD(θ/2) and PD(θ). If M_n/√n is tight, PD(θ) is not possible. In particular no critical choice in the first published question yields a PD parameter strictly between 1/2 and 1. This exclusion is valid even if the root count is randomly mixed, not just deterministic.

**Theorem 3.** Define

    P(M_n=m)=Z_n^−1 m (θ)_m/m! · (n)_m^fall/n^m,    1≤m≤n,                                     (4)

where (θ)_m=θ(θ+1)…(θ+m−1), (n)_m^fall=n(n−1)…(n−m+1), and Z_n normalizes. Then M_n/√n ⇒ χ_{θ+1}, the law on a>0 with density

    a^θ e^(−a²/2)/[2^((θ−1)/2) Γ((θ+1)/2)].

Moreover W_n⇒PD(θ/2), and K_n/n⇒Beta(1,θ/2). Equivalently (4) is obtained by assigning a mapping f probability proportional to θ^(number of connected components of f). This satisfies the second published question for all θ>0 in the stated probabilistic-order interpretation, not a fixed deterministic hard cap. It proves that the first alternative of Theorem 2 is attained; the second is already attained by M_n=n.

## 2. Forest sizes and the critical limit

Given the ordered list of m prescribed roots, write N_i for the size of the i-th tree. For sizes k_i≥1 with sum n, the number of forests realizing these sizes is

    (n−m)! ∏_{i=1}^m k_i^(k_i−2)/(k_i−1)!.

This follows by choosing the labelled nonroots of each tree and using Cayley's labelled-tree formula with the root prescribed; the singleton factor is one. Thus the vector is distributed as iid Borel(1) variables conditioned on their sum n, because their probabilities are b_k=e^−k k^(k−1)/k!, and the product exponential contributes e^−n, constant under the conditioning. The identity Σ b_k=1 follows, for example, from total progeny in a critical Poisson(1) Galton–Watson process (extinction probability 1), with generating function B(z)=z exp(B(z)−1), whose coefficient gives b_k. Lagrange inversion also gives the Borel–Tanner sum distribution

    p_m(k)=P(Σ_{i=1}^m N_i^unconditioned=k)
          = (m/k) e^−k k^(k−m)/(k−m)! , k≥m.                                                (5)

The finite distribution is zero for k<m. Forest sizes are independent of the Ewens root permutation before aggregation.

Let the root cycles be ordered by increasing least root (arbitrary fixed order on roots), and write L_j for their root counts. The Ewens sampling formula implies (L_j/m) ⇒ GEM(θ) in ℓ¹ as m→∞. One way to see this without an additional asymptotic theorem is to use the sequential Chinese restaurant construction: the count of the first cycle evolves as a two-color Pólya urn with initial masses 1 and θ, so the limiting first fraction is Beta(1,θ). Conditional on the first cycle, the permutation on remaining roots again has Ewens law; successive residual fractions converge to independent Beta(1,θ), since the remaining population diverges at each fixed step. The limiting stick breaks sum to one by the strong law for log(1−B_i); finite-dimensional convergence therefore implies ℓ¹ convergence by truncation.

Fix a deterministic sequence m/√n→a>0. For each k, the normalized first k cycle-root counts and the residual fraction converge jointly to positive values p_1,…,p_k,p_* with p_*=1−Σ_{j≤k}p_j>0 almost surely. Given all cycle counts, the first k component sizes C_j and the residual C_* are sums of disjoint Borel variables conditioned on total n. For fixed integer sizes c_j with sum less than n, their joint conditional probability is exactly

    (∏_{j≤k} p_{L_j}(c_j)) p_{m−Σ_{j≤k}L_j}(n−Σ_{j≤k}c_j)/p_m(n).                          (6)

For deterministic integers l/√n→c>0, t/n→x>0, Stirling in (5) yields n p_l(t)→g_c(x). Indeed with u=l/t, the exponential in the Stirling expression is exp(−l+(t−l)log(1/(1−u)))=exp(−l²/(2t)+O(l³/t²)), while l/t·(2π(t−l))^−1/2 supplies c/(√(2π)n x^(3/2)). This asymptotic is uniform when c,x range over compact subsets of (0,∞), with integer rounding allowed. Applied to (6), it gives convergence of the discrete density n^k times (6) to (1), uniformly on compact subsets of the open simplex. The limit integrates to one by convolution of the densities g_c. Riemann sums on interior compact boxes, followed by exhaustion of the simplex, both prove weak convergence and exclude any missing boundary mass. This argument works along every deterministic sequence of root counts with positive limiting fractions. Conditioning on the random cycle-count vector, the same result gives joint convergence by coupling these finite vectors to converge almost surely and integrating bounded continuous test functions.

The marginal densities (1) are compatible by convolution, which defines the infinite sequence by consistency. The finite sequences have total normalized size one. Conditional on their root cycle counts, exchangeability of conditioned tree sizes implies

    E[Σ_{j>k} C_j/n | root permutation] = 1−Σ_{j≤k} L_j/m.                                  (7)

Pass to the limit for E[1−Σ_{j≤k}X_j], using bounded finite-dimensional convergence; this equals E[p_*]=(θ/(θ+1))^k. Therefore Σ X_j=1 almost surely. In fact conditionally for almost every p the same identity follows from the conditional finite-dimensional limits in (6). Markov's inequality in (7) shows that tails of the finite and limiting sequences are uniformly negligible in probability as k→∞. This proves joint ℓ¹ convergence, not merely convergence of finitely many masses. Sorting is Lipschitz in ℓ¹ on nonnegative sequences (pairwise uncrossing in finite sequences followed by truncation), so the ranked conclusion follows. No conditioning on an arbitrary null event is necessary: the exact densities provide the version at total 1.

## 3. Endpoints and random mixing

If m=o(√n), the largest forest tree has normalized size tending to one, hence so does the largest mapping component for every θ. Here is a direct proof. The size T of the forest tree containing a uniform vertex, given m, satisfies

    P(T=k)= m k b_k p_{m−1}(n−k)/(n p_m(n)).

For m=1 the statement is immediate. Otherwise p_m(n)∼m/(√(2π)n^(3/2)) uniformly along m=o(√n), by (5) and Stirling. Also b_k≤C k^−3/2. For fixed ε>0 and k≤(1−ε)n, n−k≥εn and m−1=o(√(n−k)), so the identical Stirling bound gives p_{m−1}(n−k)≤C_ε(m−1)n^−3/2. Thus

    P(T≤(1−ε)n)≤ C_ε (m−1)/n · Σ_{k≤n} k b_k = O_ε(m/√n)→0.

Consequently the maximum tree fraction is at least T/n and tends to one. This includes bounded m and is independent of how roots are permuted.

If m/√n→∞ the ranked PD(θ) limit is exactly Hansen–Jaworski (2013), Theorem 2. Their simplex convergence upgrades to ℓ¹ because the limiting PD sequence has total mass one and all finite-n ranked sequences have total mass one: a finite coordinate truncation loses uniformly little mass in probability once the number of coordinates is large. We use this prior, not claim a new supercritical theorem.

For the random mixing claim, all deterministic sequences of ratios converging in the compactified interval [0,∞] have now been handled. The family a↦Q_a is continuous for weak ℓ¹ convergence: to prove continuity for any a_i→a (including either endpoint), use, for each i, a sufficiently large n_i and integer m_i making m_i/√n_i arbitrarily close to a_i in the compactification metric and the conditional ranked law arbitrarily close to Q_{a_i} in a metric for weak convergence. Choose n_i→∞. The deterministic theorem implies convergence to Q_a on that diagonal. Similarly for every bounded continuous test f of a and W, compactness of the ratio interval and the deterministic theorem show that

    sup_{1≤m≤n} |E[f(m/√n,W_n)|M_n=m]−∫ f(m/√n,w)Q_{m/√n}(dw)|→0.

Otherwise select a violating sequence and a convergent ratio subsequence; both terms converge to the same joint test expectation. This proves (2) by continuity of the integral and weak convergence to A. For an arbitrary sequence of root laws, every subsequence admits a further subsequence with a ratio limit on the compactification, so (2) describes all possible ranked subsequential limits. Size-biased sampling is continuous in distribution under ℓ¹ convergence: the bounded continuous scalar test is the function w↦Σ_j w_j f(w_j), which is continuous by finite truncation and mass-tail control.

## 4. Small-component invariant and exclusion of intermediate PD laws

For GEM(θ), p_j=B_j∏_{i<j}(1−B_i), the strong law gives log p_j/j→−1/θ almost surely, because −log(1−B_i) has exponential distribution of mean 1/θ and log B_j/j→0 by the summably small probabilities of B_j<exp(−εj). Fix a realization of p with this property. Let Y_j=(ap_j)^2 Z_j for independent Z_j with density g_1. Their sum is finite almost surely, with density g_a: the partial sums have Laplace transforms exp(−a Σ_{j≤k}p_j √(2s)), so the monotone limit has transform exp(−a√(2s)) and is finite. From the explicit density, P(Z>e^(εj))≤C e^(−εj/2) and P(Z<e^(−εj)) are summable. Thus log Z_j/j→0 by Borel–Cantelli, giving

    log Y_j/j→−2/θ almost surely.

We must transfer the assertion to the bridge at total exactly 1, rather than assume an almost-sure event survives conditioning at every null event. Define R=Σ_{j≥2}Y_j, and weight the unconditional law of this tail sequence by

    g_{ap_1}(1−R)/g_a(1).

It is a bounded nonnegative density of total expectation one, by the convolution identity since R has density g_{a(1−p_1)}. Set X_1=1−R and X_j=Y_j for j≥2 under this weighted law. It has exactly the finite-dimensional densities (1), so is the required version; it is absolutely continuous on the full tail. The almost-sure logarithmic limit therefore holds for X_j too. For any positive sequence x_j with log x_j/j→−c<0, all sufficiently large j satisfy exp(−(c+δ)j)≤x_j≤exp(−(c−δ)j). Counting terms at least ε gives a limit of 1/c for the count divided by log(1/ε), and ranking does not change the count. This proves (3).

In exactly the same way, a PD(η) sequence has this measurable count invariant equal to η (apply the GEM strong-law argument before ranking). The giant law Q_0 has invariant 0; Q_∞ has invariant θ. Thus an arbitrary mixture in (2) has invariant values supported in {0,θ/2,θ}. If its ranked marginal were PD(η) for η>0, then the invariant must equal η almost surely, which forces η∈{θ/2,θ}; if the ratios are tight then Q_∞ has zero mixing weight, and only θ/2 can occur. In particular, if there were convergence to another PD parameter along the original sequence, choosing a ratio-convergent subsequence would contradict the mixture invariant. This proof excludes the entire interval in the 2010 question, and all other positive parameters too. It does not assert that every mixture on finite a is PD(θ/2); the invariant gives a necessary condition, and the next section supplies an explicit attaining law.

## 5. Explicit Beta-producing law and PD limit

Give a mapping f on [n] the weight θ^(number of connected components). Conditional on the number m of cyclic vertices, choosing the roots and forest retains the uniform laws because the weight only counts cycles in the root permutation. The sum of weights of permutations on m roots is (θ)_m. The labelled forest count for prescribed m roots is m n^(n−m−1): this also follows by multiplying (5) at total n by (n−m)!e^n using the forest enumeration of Section 2. It remains valid at m=n (equals one). Therefore the weighted mapping count on [n] is

    n^(n−1) Σ_{m=1}^n m (θ)_m/m! · (n)_m^fall/n^m,

which proves (4).

Here are explicit asymptotics without requiring a separate logarithmic-assembly limit theorem. For fixed θ>0, (θ)_m/m!∼m^(θ−1)/Γ(θ), by the gamma ratio asymptotic, and is ≤C_θ m^(θ−1) uniformly for m≥1. Also (n)_m^fall/n^m→exp(−a²/2) when m/√n→a, by expanding Σ_{j=0}^{m−1} log(1−j/n). Uniformly for all m, this factor is ≤exp(−m(m−1)/(2n)). Riemann summation, with small-a and large-a tails bounded by this Gaussian envelope times the power m^θ, gives

    Z_n ∼ n^((θ+1)/2) I_θ/Γ(θ),
    I_θ=∫_0^∞ a^θ e^(−a²/2) da = 2^((θ−1)/2) Γ((θ+1)/2).

The same estimates with any bounded continuous function of m/√n show the stated chi law. This implies tightness and a limit with neither zero nor infinity atom.

Let h_n denote the total weighted mapping count divided by n!, including h_0=1. Let c_n denote the total weighted connected mapping count divided by n!, n≥1. A connected mapping has one root cycle, so it has weight θ, and a cycle on m root labels admits (m−1)! permutations. Summing the same forest count gives

    h_n = n^(n−1)Z_n/n!,
    c_n = θ n^(n−1)/n! · Σ_{m=1}^n (n)_m^fall/n^m.

The latter sum is asymptotic to √n I_0, by the same Gaussian envelope and Riemann sum, where I_0=√(π/2). Stirling yields

    h_n ∼ C_θ e^n n^(θ/2−1),    C_θ=I_θ/(√(2π)Γ(θ))>0,
    c_n ∼ (θ/2) e^n/n.                                                                       (8)

For the weighted model, the exact probability of the size k of the component containing label 1 is

    P(K_n=k)= k c_k h_{n−k}/(n h_n).

Indeed choose its other k−1 labels, one weighted connected mapping on them, and an arbitrary weighted mapping on the remaining n−k labels, using multiplicativity of weights. Using (8) on compact interior k/n∈(0,1) yields

    n P(K_n=k) → (θ/2)(1−x)^(θ/2−1),     k/n→x∈(0,1).

The density integrates to one, so Riemann exhaustion proves the full Beta(1,θ/2) weak limit. Conditional on the component containing the first label (even including its entire structure), the mapping on remaining labels is again weighted by θ to its component count; relabeling preserves this law. Thus repeat deletion of the component containing the least remaining label. For each fixed number of deletions the residual mass fractions converge jointly to independent Beta(1,θ/2) breaks: induction uses the conditional law at residual integer size and the fact that this size diverges in probability (the product of finitely many limiting residual fractions is positive almost surely). The limiting GEM(θ/2) sequence sums to one; finite-dimensional convergence and mass-tail truncation as before give ℓ¹ convergence and sorted PD(θ/2). This proves all assertions of Theorem 3, with the ordinary θ=1 result credited as prior.

## 6. Prior context and exact limits of the claims

Hansen–Jaworski 2010 paper p.357 exact intermediate-PD question checked directly in publisher PDF screenshot, and 2013 final discussion exact Beta existence checked directly in author-hosted version and publisher text. Both originals are broader than merely the usual uniform mapping. We credit their deterministic-critical scalar results for θ=1, and their 2007 cutting-process non-PD statement (a particular trimmed-mapping model, not arbitrary cyclic-count laws), as well as the 2013 supercritical all-θ theorem. The weighted model is a standard logarithmic combinatorial assembly when expressed with tree series T(z)=z exp(T(z)): its total exponential generating function is (1−T(z))^(−θ). General Poisson–Dirichlet limits of logarithmic assemblies and the θ=1 random mapping case have substantial prior literature (Aldous 1985; Hansen 1994; Arratia, Barbour, Tavaré 2003). We explicitly use elementary counts rather than claim a new logarithmic-assembly mechanism. Borel–Tanner, positive stable densities and GEM limits are standard. The paper's distinct work is their synthesis at finite critical scale to resolve the original two named questions, not new identities for the underlying distributions.

Indexed conventional searches of the source titles, author names plus Ewens/critical/PD/Beta, and weighted-component mappings found the exact source and credited prior, but no matching proof of arbitrary root-count exclusion. Exact internal repository search for the 2013 title returned none. Domain-restricted searches of the source/question across alternative mathematical result catalogs returned no relevant match; these are not complete direct catalog audits. A separate internal priority lane directly queried the live World Research State catalog on 25 December 2026 for 'Hansen random mappings Ewens cycle structure', 'Ewens random mapping chi component Poisson Dirichlet' and 'random mapping critical root count Ewens'; each gave zero matches. This is provisional only. Three independent internal mathematical reviews passed the frozen original. The second question uses the tight O_P interpretation as explicitly clarified in the introduction. External validation and absolute priority remain open; no Lean proof is asserted.

Review receipts accompanying this manuscript:

- [Director independent mathematical audit](audit-director.md).
- [Taranenko3 independent mathematical audit](audit-taranenko3.md).
- [Recovery4 independent mathematical audit](audit-recovery4.md).
