# A probabilistic answer to the continuous-time Derrida–Retaux exponential-mixture question, and invariant finite or arbitrary mixtures of exponential rates

Research manuscript, 25 December 2026. Two independent internal mathematical audits passed; no external peer review or formal verification is claimed. This note addresses the specific proof-method Question 6.9 of Hu–Mallein–Pain (not their already established two-parameter invariance theorem or the general free-energy conjecture), and extends the invariant class to arbitrary mixtures of exponential rates. The geometric compounding identities and complete-monotonicity preservation under geometric compounding have prior literature, credited below. The distinct step is the quantitative same-Yule-tree coupling of the geometric recursion to the continuous-time paint flow.

## 1. Exact source and theorem

Yueyun Hu, Bastien Mallein and Michel Pain, *An exactly solvable continuous-time Derrida–Retaux model*, Commun. Math. Phys.375 (2020),605–651, arXiv:1811.08749, definition 1.7, Theorem 1.8 and Lemma 3.1, define the flow μ_t from a rate-one binary Yule tree of height t. Give its leaves iid nonnegative finite initial paint with law μ_0. Work backward from leaves to root: traversing a branch of length d erodes paint x to (x−d)_+; at a branching vertex add the paints of the two descendant branches. The law of root surviving paint V_t is μ_t. Their Lemma3.1 proves preservation of the two-parameter class

    μ_0=p δ_0+(1−p) Exp(λ), 0≤p≤1, λ>0,

from a weak partial differential equation. Their Question6.9 explicitly asks for a direct probabilistic proof (arXiv html lines 1307–1310, paper final section6). We give one without using the PDE or its explicit solution.

For m≥1 let C_m be all probability laws of the form

    p δ_0 + Σ_(i=1)^m w_i Exp(λ_i),
    p,w_i≥0, p+Σw_i=1, λ_i>0.

Zero weights and equal rates are allowed, so this means at most m distinct positive exponential rates. Let C_∞ denote arbitrary mixtures of positive exponential rates, with a possible separate atom at zero. Precisely, introduce a probability law H on (0,∞] and given random Λ∼H, take X∼Exp(Λ) if Λ finite, X=0 if Λ=∞. Equivalently X=E/Λ with E independent standard exponential and E/∞=0. Equivalently, the survival function x↦P(X>x) for x>0 is completely monotone, by Bernstein's representation, with finite limit at zero at most one and limit zero at infinity.

**Theorem.** For each t≥0, the original continuous-time DR flow maps C_m into C_m for every finite m and C_∞ into C_∞. The result requires no finite-moment assumption on the initial law. In particular m=1 gives a direct probabilistic affirmative answer to Question6.9. More generally, for ANY initial law on [0,∞), for each integer M≥1 and h=t/M, there exists a coupling of the exact DR paint V_t and the recursive approximation U_M specified below such that

    |U_M−V_t| ≤ 2h(N_t−1)  almost surely,
    E|U_M−V_t| ≤ 2h(e^t−1),                               (1)

where N_t is the number of leaves of the same rate-one Yule tree of height t. This estimate remains meaningful if either paint has infinite expectation: the coupled difference is absolutely integrable. For t=0 the statement is immediate.

## 2. A geometric recursion on the actual Yule tree

Fix t>0. On the rate-one Yule tree, the descendants after a time slab of length h of a given individual have number R with

    P(R=r)=a(1−a)^(r−1), r≥1,  a=e^−h.

For example the pure-birth count increases from j to j+1 at rate j. Its forward equations p_1'=−p_1, p_j'=(j−1)p_(j−1)−jp_j have this explicit geometric solution (or use the standard Yule distribution). Branching property supplies independent descendant trees of different individuals. In particular E N_t=e^t and N_t finite a.s.

At deterministic grid heights 0,h,2h,...,Mh=t, construct an approximation of painting on the same underlying tree with the exact same iid leaf marks. Within each slab subtree from one grid-level individual to all its r descendants at next grid level, replace the true painting map of r nonnegative terminal amounts x_1,...,x_r by

    F_h(x)= (Σ_(j=1)^r x_j−h)_+.                         (2)

Thus at each grid step first pool all descendant paint and subtract h once. By the Yule branching property and independent leaf marks, each level's approximated masses in different subtrees are independent with the same law. Starting from U_0∼μ_0 at height t, after j upward slabs their common law satisfies the exact distributional recursion

    U_(j+1) =_d (Σ_(i=1)^R U_(j,i)−h)_+,

where R has the geometric law above and U_(j,i) are independent copies of U_j, independent of R. This is the continuous linear-fractional geometric Galton–Watson recursion, now coupled with the actual original continuous Yule tree, not a formal generator approximation.

For any fixed slab subtree the true map G_h of terminal paints satisfies 0≤G_h≤Σx_j, and Σx_j−G_h is at most the sum of edge lengths of the slab: eroding across a branch of length d consumes ≤d, while addition conserves total paint. At every height within this slab there are at most r individuals, so its total edge length is ≤r h. Therefore

    max(0, Σx_j−rh) ≤ G_h(x) ≤ Σx_j.

The same interval contains F_h(x) since r≥1. If r=1 there is no branch, so G_h(x)=F_h(x) exactly. For r≥2, |G_h(x)−F_h(x)|≤rh≤2h(r−1). Every true subtree map is 1-Lipschitz with respect to the sum of absolute changes in all its leaf masses, since addition and the map x↦(x−d)_+ have this property under composition on a tree. So does F_h. By propagating the slab errors upward from the identical leaf marks, triangle inequality gives total root error ≤2h times Σ(r−1) over all grid slab subtrees. For each slab this sum equals its terminal number of individuals minus its initial number. Summing telescopes to N_t−1, proving (1). This coupling works for any finite initial marks, regardless of their expectation.

Consequently U_M→V_t almost surely as M→∞ under this common-tree coupling (choose one tree and its leaf marks for all meshes); here U_M denotes the root output for the M-slab scheme. In particular convergence in distribution, and the bounded-Lipschitz distance, follow immediately. This establishes the direct finite-time transfer of discrete geometric-recursion invariance to the continuous DR dynamics. No PDE, generator uniqueness, stochastic integration, or analytic scaling-limit theorem is needed. We only identify the target with the source's already-defined Yule paint law.

## 3. Probabilistic proof for the original one-rate family

Suppose X is zero with probability p and Exp(λ) otherwise. The erosion step (X−h)_+ preserves the family: positive probability (1−p)e^−λh, and positive residual law Exp(λ) by memorylessness. The geometric sum of independent copies, before erosion, also preserves it.

A direct construction is a sequence of independent trials: each trial gives X, then stop with probability a independently, otherwise continue. This realizes Σ_(i=1)^R X_i. Let q=1−p. If q=0 the sum is zero. Otherwise, the probability at least one positive term occurs is

    b=q/[a+(1−a)q].

Indeed first trial positive with probability q; if it is zero and continuation occurs, restart. The denominator d=1−(1−q)(1−a)=a+(1−a)q. Conditional on a first positive, after each positive term the chance of another positive before termination is (1−a)b, independent of the positive lengths and earlier trials. Thus the number of positive terms given at least one is geometric with parameter a/d, and their lengths are independent Exp(λ). A geometric number of independent exponential interarrival intervals, independent of lengths, is itself exponential with rate λ a/d: realize the interarrivals of a rate-λ Poisson process and stop at the first independently marked arrival with probability a/d. The geometric sum therefore has law

    (1−b)δ_0+b Exp(λ a/d).

Subsequent erosion by h preserves this family, so every grid root law belongs to C_1. Section5 proves it is closed under weak convergent probability-law limits, hence the actual Yule paint V_t belongs to C_1. This is the direct probabilistic proof asked in Question6.9. It does not claim that the one-rate invariance itself is a new theorem; that was already established by Hu–Mallein–Pain, Lemma3.1.

## 4. All finite mixtures under geometric compounding: reversible absorbing-chain proof

For a finite mixture in C_m, erosion by h gives positive weights w_i e^−λ_i h at the same rates, with remaining probability transferred to zero; thus stays in C_m. For a geometric sum with stop probability a∈(0,1), the same thinning of zero trials from Section3 shows that conditional on at least one positive summand, the number of positive summands is geometric on positive integers with parameter

    c=a/[a+(1−a)q],  q=P(X>0)>0.

Their independent positive lengths have original conditional mixture law Σ_i u_i Exp(λ_i), u_i=w_i/q positive after removing zero weights. The case q=0 trivial. It remains to show that a geometric sum of such positive-mixture lengths stays a positive mixture of at most m exponential rates.

Use a finite-state continuous-time Markov model with transient types i=1,...,k (k≤m) and an absorbing state. Start with type i chosen with probability u_i. In type i wait Exp(λ_i); upon completion, stop in absorbing state with probability c, or restart a new type chosen with probabilities u_j, independently. Restarts to the same type are allowed (they are invisible as changes of visible type but restart an exponential clock). By construction the absorption time A is exactly the geometric number of independent positive-mixture lengths. The transient subgenerator Q has entries

    Q_ij=(1−c)λ_i u_j−λ_i 1{i=j}.

Its off-diagonal rates are nonnegative and row sum −c λ_i is the killing rate. It is reversible (symmetric in a weighted inner product) for positive weights π_i=u_i/λ_i, because for i≠j,

    π_i Q_ij=(1−c)u_i u_j=π_j Q_ji.

No normalization of π is needed. Let ⟨·,·⟩_π be the corresponding weighted Euclidean inner product. Negative Q is positive definite: for any vector g,

    ⟨g,−Qg⟩_π = Σ_i u_i g_i²−(1−c)(Σ_i u_i g_i)²
                   ≥ c Σ_i u_i g_i²>0 for g≠0.

Thus −Q has an orthonormal eigenbasis φ_l with strictly positive eigenvalues θ_l, l=1,...,k, by the finite-dimensional symmetric spectral theorem. Also −Q1=c λ coordinatewise. The survival probability of A is the transient semigroup applied to the length-one vector and averaged over initial u_i:

    P(A>x)=Σ_i u_i (e^(xQ)1)_i
          = c^−1⟨−Q1,e^(xQ)1⟩_π
          = Σ_(l=1)^k [θ_l/c · |⟨1,φ_l⟩_π|²] e^−θ_l x.

All weights are nonnegative, and they sum to one by setting x=0 (equivalently ⟨−Q1,1⟩_π=c). This is exactly a positive mixture of at most k≤m exponential rates. Combining with the atom at zero from zero-trial thinning proves the required closure under geometric summation and therefore the preservation of C_m by every step (2). This is a direct probabilistic absorption construction followed by symmetric spectral expansion, not a formal claim that arbitrary mixtures are closed under deterministic convolution (they need not be).

The known complete-monotonicity closure of geometric compounds also implies the unrestricted mixture case; the spectral proof above provides an elementary finite-rank version and a transparent count of rates.

## 5. Weak closure and arbitrary mixing laws

We record closure without a moment assumption. Represent every μ∈C_∞ by a probability H on (0,∞] as in Section1. Compactify rates to [0,∞], including rate 0 temporarily as mass at infinite paint. For s>0 the Laplace transform of paint is

    q_μ(s)=∫_[0,∞] λ/(λ+s) H(dλ),

with the integrand continuously extended as 0 at λ=0 and 1 at λ=∞. Suppose μ_n∈C_∞ converge weakly on [0,∞) to an actual probability law μ. Choose a subsequence of H_n converging weakly on the compactified rate space to H. Then passing to the limit in the bounded continuous integrand for every s>0 gives q_μ(s)=∫ λ/(λ+s) H(dλ). Let s↓0. The left side→1, right side increases to H((0,∞]) by monotone convergence, so H({0})=0. Thus H is a valid mixing law for μ and μ∈C_∞ by uniqueness of Laplace transforms. If each H_n has at most m atoms in (0,∞) plus possible atom at ∞, the limit has at most m interior rates: m+1 distinct interior support points would have disjoint open neighborhoods of positive H-mass, forcing H_n to have at least m+1 interior atoms eventually by Portmanteau. With no rate0 mass, μ∈C_m. This proves the needed weak closure of C_m and C_∞, including μ=δ0 and rate sequences tending to either edge.

For arbitrary H on (0,∞], approximate it weakly by finite-rate atomic H_n with possible mass at ∞ (e.g. discretize a compactification coordinate), hence μ_n∈C_{m_n} converging weakly to μ by Laplace transforms, or by coupling λ→λ' and E/λ. Geometric sums preserve this convergence: condition on finite R, use product weak convergence and continuous addition for each R, then dominated convergence in the geometric distribution. Erosion is continuous in the initial variable. Thus the finite-mixture closure of these operators extends to C_∞ by weak closure. Apply these operators at each grid step of (2), then (1) and weak closure with M→∞. This completes the theorem.

## 6. Prior scope

The exact question is Hu–Mallein–Pain arXiv:1811.08749 §6 Question6.9 and Lemma3.1. Their one-rate marginal invariance and two-parameter ODE are established prior facts; no new invariance claim for one rate, no new free-energy theorem.

Gerold Alsmeyer, Yueyun Hu and Bastien Mallein, *The Derrida–Retaux model on a geometric Galton–Watson tree*, arXiv:2502.02991, §2.2 (authors' PDF https://www.math.univ-toulouse.fr/~bmallein/publications/drsol.pdf pp.10–11), Facts2.9 and 2.10, already give the exact one-rate geometric summation law and erosion law including independent random subtraction. Their discussion there notes a scaling link but no direct link between the two specific continuous and discrete geometric models. We credit these identities and do not claim first discovery. Our Section2 makes the direct same-tree bridge explicit and gives a quantitative pathwise bound for arbitrary initial laws; this proves the requested method without importing a scaling theorem.

Zenghu Li and Run Zhang, arXiv:2411.12189v2, *Derrida–Retaux type models and related scaling limit theorems*, §§2.4 and5, already establish scaling limits from generalized discrete recursions to generalized continuous DR models; their companion arXiv:2411.13068, Theorem1.1 and Remark1.12, proves preservation of geometric/exponential-type laws for geometric offspring in discrete time. We credit these general scaling and closure precedents: no claim that a discrete-to-continuous strategy or existence of a scaling limit is new. The coupled explicit Yule slab error (1), which avoids analytic limits and applies even with infinite initial mean, is the precise proof here. More importantly the invariant C_m and C_∞ classes go well beyond the already-established one-rate family.

Sung Nok Chiu and Chuancun Yin, *On the complete monotonicity of the compound geometric convolution with applications in risk theory*, Scandinavian Actuarial Journal (2014)2,116–124, DOI10.1080/03461238.2011.647061, already show preservation of complete monotonicity under mixed geometric compounding. We credit this classical ingredient; the finite-type reversible absorption proof is included self-contained to exhibit preservation of the finite number of exponential rates, without asserting first geometric-compound complete-monotonicity. The new proposed outcome is its combination with the continuous DR tree flow for arbitrary mixing laws and finite-rate counts.

Direct WRS exact 1811.08749, Derrida Retaux mixture exponential, and Derrida Retaux Yule exponential mixture returned zero (independent priority search). Internal GitHub exact source ID returned zero. Conventional targeted searches identified precisely the cited papers above. Indexed Hexagon/EvidencePress exact title/mixture query returned no matching proof; not exhaustive direct catalogue coverage. No external review, Lean, or guaranteed absolute novelty. Two independent internal mathematical audits passed; no proof of remaining phase-transition conjectures claimed.
