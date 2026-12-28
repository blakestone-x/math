# Analytic extraction of reversible Markov density arrays, with the exact trace-normality repair

Two independent mathematical audits passed. This is an ultraproduct-free reconstruction of the substantive limit theorem, with a necessary correction of its literal normalization. It is not a first proof of the measurable limit idea. It also supplies an integer spectral-multiplicity description of what escaped.

## 1. Primary sources and scope

Henry Towsner, *Limits of sequences of Markov chains*, EJP 20 (2015), paper 77, DOI 10.1214/EJP.v20-4188, arXiv:1404.3815v3 https://arxiv.org/html/1404.3815v3, Definitions 2.4–2.6 and 2.13–2.15, Theorem 3.4. A bounded sequence consists of normalized reversible irreducible finite chains, G_n(1)=2, sup_n G_n(t)<∞ for each t>0. Theorem 3.4 gives a pseudofinite chain for the weak sampled density-array limit and requires exact normality G(1)=2. This last conclusion is not true under the stated hypotheses, as established by the separate two-rare-mode complete weighted graph counterexample Literal-Normality-Counterexample.md. That limit is the constant-one density despite G_n(t)→1+2·2^{−t}. The proof below repairs the statement by deleting the normality equality unless uniform integrability is imposed. It leaves the substantive measurable semigroup conclusion intact.

David Aldous, 2018 slides https://www.stat.berkeley.edu/~aldous/Research/OP/talk_towsner_2018.pdf (p.4), specifically asks for a standard, non-logic proof of Towsner's extraction. Jianrui Zhang, *Topological Realization, Ray–Knight Compactification, and Branch-Point Obstructions for Pseudofinite Reversible Markov Chains*, arXiv:2612.34790v1 https://arxiv.org/html/2612.34790v1 (21 December 2026), §8.2 specifically leaves the ultraproduct-free analytic proof as an open question. His topological realization and obstruction results are prior and distinct. Zixuan He, WRS-P007995-v1 https://worldresearchstate.com/research/papers/WRS-P007995/v/1/ (12 December 2026), already provides exactly an unconditional Polish C_b-Feller realization of existing Towsner density models, including diagonal and jointly continuous densities. We do not claim that result, and explicitly distinguish our repair of the preceding extraction theorem. He takes the normalized measurable input as given, as does Zhang.

Internal repository source-ID and name search found no matching prior. Direct WRS live full archive (13,937 versions, 101,173 pages) exact normality/trace escape aliases returned zero, while the topology alias found He, read directly. Related conventional source and correction searches found the above works, not this analytic extraction with trace defect. Additional direct registry search and cold proof review are needed before release. No novelty claim to spectral decompositions, Prokhorov, covariance operators or Towsner’s actual measurable-limit framework.

## 2. Corrected theorem

Let (E_n,Q_n,π_n) be any sequence of finite irreducible continuous-time reversible Markov chains with (not necessarily uniform) positive stationary probability π_n. Denote the Markov transition density p_{n,t}(x,y)=P_{n,t}(x,y)/π_n(y). Assume
 G_n(t)=tr P_{n,t} ≤ B_t<∞ uniformly in n for each t>0.                         (1)
No exact normalization is needed for extraction. There is a subsequence with a standard Borel probability space (E,μ) and nonnegative symmetric measurable density kernels k_t, t>0, that satisfy stochasticity, Chapman–Kolmogorov including the diagonal identity, finite heat trace, and positive-time L² continuity, all in precisely the almost-everywhere sense of Towsner Definition 2.6 except normality. Every finite iid sampled k-array, including diagonal entries and time functions, is the weak limit along this subsequence. In fact convergence holds for the compact-open topology on continuous functions of t>0. If the finite density arrays already converge weakly along the full sequence, their prescribed weak limit has this representative.

After a further common subsequence, the positive eigenvalues of P_{n,1} (ordered and padded with zeros) have limits λ_i, including λ_0=1. Their counting multiplicities are finite at each strictly positive λ. For each t>0 write
 G_*(t)=lim_n G_n(t)=Σ_i λ_i^t.
There are integers d_λ in [0,m_λ] for each distinct positive λ, with m_λ its multiplicity in the limiting list, such that the effective limit kernel trace is
 g(t)=∫ k_t(x,x)dμ(x)=Σ_{λ>0} d_λ λ^t≤G_*(t),
and d_1≥1 (constant eigenfunction survives). Thus trace loss is literal disappearance of whole spectral dimensions, not fractional spectral weights, although the chosen individual limiting coordinate variances may be fractional in a repeated-eigenvalue group.

Under Towsner's normalization G_n(1)=2, this representative satisfies g(1)=2 IF AND ONLY IF the sequence of sampled nonnegative diagonals p_{n,1}(U_n,U_n), U_n∼π_n, is uniformly integrable along the convergent subsequence. In this case no positive limiting spectral multiplicity is lost, g(t)=G_*(t) at every t>0, and sampled diagonals are uniformly integrable at every positive time. Otherwise g(1)<2 and there is no normalized representative preserving the sampled array law; equality of the sampled diagonal expectation is an invariant of that law. In particular the original theorem holds with this precise additional uniform-integrability hypothesis. Rescaling time on the limit cannot restore the original sampled array law, and in a constant-one limit there is no normalizing time anyway.

## 3. Weak eigenfeature compactness and array convergence

For each n use a real orthonormal basis of L²(π_n) of eigenfunctions ν_{n,i}, with eigenvalues λ_{n,i}∈(0,1] for P_{n,1}, ordered decreasingly, ν_{n,0}=1. For indices beyond the state-space dimension put λ_{n,i}=0 and ν_{n,i}=0. Reversibility and continuous time yield
 p_{n,t}(x,y)=Σ_i λ_{n,i}^t ν_{n,i}(x)ν_{n,i}(y).                         (2)
This is the same elementary spectral starting point as Towsner; we do not preserve eigenfunction norms by fiat.

Take a subsequence where every λ_{n,i}→λ_i. Since the eigenvalues are ordered and trace-bound (1) holds at arbitrarily small positive times, for any u>0 and integer K≥1,
 sup_n Σ_{i>K} λ_{n,i}^u ≤ B_{u/2}²/(K+1),                            (3)
with a harmless change for indexing 0. Indeed λ_{n,K+1}^{u/2}≤B_{u/2}/(K+1) and factor it from one half-power of every summand. Thus trace tails are uniformly small and G_n(t)→Σ λ_i^t=G_*(t), uniformly on each compact positive-time interval, by controlling the tail at its left endpoint. In particular Σ λ_i^t<∞ and each λ>0 has finite multiplicity.

Let X_n=(ν_{n,i}(U_n))_{i≥0} with U_n drawn from π_n. Each coordinate has second moment at most 1. The joint laws of X_n on E=ℝ^{ℕ_0} are tight: choose finite bounds R_i with Σ_i R_i^−2<ε, then the product ∏[-R_i,R_i] is compact in the countable product topology, and Markov/union bounds give probability at least 1−ε. Take a further weak subsequence X_n⇒X∼μ. Its coordinate X_0=1 almost surely, E X_i=0 for i>0 by uniform integrability of the FIRST moments from the uniform second-moment bound. For every finite scalar vector v,
 E (Σ v_i X_i)^2 ≤Σ v_i²                                                (4)
by weak lower semicontinuity of second moments and finite n orthonormality (including padding). Define the bounded positive contraction Q on ℓ² by covariance Q_{ij}=E X_i X_j, i.e. the second-moment operator of the feature linear functionals, including the constant. Inequality (4) is crucial: Q≤I, not assumed equal to I. Finite moments and the bilinear extension follow from Cauchy–Schwarz and density of finitely supported sequences.

For μ-almost every x and every t>0 the sum b_t(x)=Σ_i λ_i^t x_i² is finite, since E b_t≤G_*(t), first intersecting the full-measure sets for countably many rational t>0, then using monotonicity in t. Work on this Borel full-measure set. Define
 k_t(x,y)=Σ_i λ_i^t x_i y_i,                                              (5)
with 0^t=0 and diagonal defined by the same series; Cauchy–Schwarz shows absolute convergence and locally uniform convergence in t>0 for each x,y. In particular it is measurable and continuous in time pointwise. Definitions off this set, if needed, can use a probability-preserving version on the restricted full-measure space.

For a finite sample block of iid U_{n,i}, joint feature laws converge to independent copies of X (product weak convergence). At any fixed spectral truncation K, the finite sums in (2) converge in law to those in (5), simultaneously with any finite sample-index collection and jointly as time functions on a compact J⊂(0,∞): the finite polynomial map of coordinates and eigenvalues is continuous, including λ=0 since t≥min J>0. The discarded spectral tails obey
 sup_{t∈J}|Σ_{i>K} λ_{n,i}^t ν_{n,i}(U)ν_{n,i}(V)|
 ≤(1/2) Σ_{i>K} λ_{n,i}^{min J}[ν_{n,i}(U)^2+ν_{n,i}(V)^2],
for U,V any chosen sampled pair, including the same random state (or same index). The expectation is at most the uniform trace tail (3). The corresponding bound holds for (5) using E X_i²≤1. Let K→∞, use Markov and finite union bounds, and the converging-together lemma on the compact-open function space, which is Polish. This proves convergence of all finite sampled arrays as claimed, also jointly with the sampled feature coordinates themselves. In particular from finite positivity k_t≥0 for μ×μ-a.e. (x,y) at each rational t, hence all t on a common full product-measure set by continuous dependence on t. On the diagonal (5) is manifestly nonnegative. For each t the exceptional off-diagonal null set may be assigned zero values, or one can remove the common product null by a measurable time-continuous all-t modification; only almost-everywhere axioms and iid sampling are used here. The diagonal has already the prescribed nonnegative values.

## 4. Stochasticity and off-diagonal composition by uniform integrability of a different quantity

For μ-a.e. x, termwise expectation in y is justified because
 Σ_i λ_i^t |x_i| E|X_i| ≤ (Σ_i λ_i^t x_i²)^{1/2}(Σ_i λ_i^t)^{1/2}<∞.
All nonconstant feature means vanish. Thus ∫ k_t(x,y)dμ(y)=1. Symmetry is immediate. Notably, although the diagonal trace expectation can be lost, the off-diagonal first moment equals 1 exactly in the limit.

Fix s,t>0 and iid independent samples U,V,W. For the finite chains their exact composition law and stochasticity give
 E[p_{n,s}(U,W)p_{n,t}(W,V)]=1.
For independent X,Y,Z with law μ, the nonnegative limit product similarly has expectation 1 by Fubini, symmetry and stochasticity of (5):
 E[k_s(X,Z) k_t(Z,Y)] = ∫[∫k_s(x,z)dμ(x)][∫k_t(z,y)dμ(y)]dμ(z)=1.
From §3 the finite products converge weakly to this product; nonnegative random variables with weak convergence and convergence of means to the finite limit mean are uniformly integrable. Hence the products are uniformly integrable, even though the sampled diagonal need not be. The single off-diagonal factors are likewise uniformly integrable (their means all equal 1).

For any bounded continuous F on E×E, multiply the finite Chapman–Kolmogorov identity by F(X_{n,U},X_{n,V}) and integrate. By §3 joint convergence with the feature variables and the preceding uniform integrability, pass to the limit to get
 E F(X,Y) k_{s+t}(X,Y)
   = E F(X,Y) k_s(X,Z) k_t(Z,Y).                                     (6)
Bounded continuous functions determine finite Borel measures on Polish E×E. Thus
 k_{s+t}(x,y)=∫ k_s(x,z)k_t(z,y)dμ(z)                                (7)
for μ×μ-a.e. (x,y). This argument does not assume that a general product of array entries is uniformly integrable; it proves it for the exact composition product from conservation of its mean. It is the key substitute for the ultraproduct norm-transfer assertion.

## 5. Diagonal identity and exact visible spectral dimensions

Let I={i:λ_i>0}, and restrict Q to ℓ²(I), still a positive contraction. Coordinates with λ_i=0 never appear in any positive-time kernel. Let D_s be the diagonal operator with entries λ_i^s. Then D_s X is a genuine ℓ²-valued random variable with finite second moment, bounded in expectation by Σ_i λ_i^{2s}. By (4), for deterministic u,v∈ℓ²(I), the random linear functionals u·X are defined in L² as limits of finite sums, with E[(u·X)(v·X)]=⟨u,Qv⟩. For u=D_s x, the L² limit of the finite sums agrees with k_s(x,X) by the absolutely convergent series on the full-measure set. Consequently (7) with s=t gives
 ⟨D_s X,(I−Q)D_s Y⟩=0 almost surely for iid X,Y.                      (8)
Let W_s=(I−Q)^{1/2}D_s X, W'_s iid. These are ℓ²-valued with finite second norm moment. Equation (8) says ⟨W_s,W'_s⟩=0 a.s. If C_s=E[W_s⊗W_s] is the positive trace-class second-moment operator, independence implies
 E⟨W_s,W'_s⟩²=tr(C_s²).
For example, condition on one vector and sum in an eigenbasis of C_s, or use finite projections and dominated convergence by ||W_s||²||W'_s||². Hence C_s=0, W_s=0 a.s., and QD_s X=D_s X a.s. for every s>0. For any fixed s,t, almost surely both identities hold. Then
 ∫ k_s(x,z)k_t(z,x)dμ(z)=⟨D_s x,QD_t x⟩
                          =⟨D_s x,D_t x⟩=k_{s+t}(x,x),               (9)
proving exactly the separate diagonal CK property. No implication from off-diagonal identity on a measure-zero diagonal was used; positivity of I−Q recovers it.

We can say more. Let H_vis be the closed span of the ranges of the second-moment operators of D_s X for rational s>0, equivalently the smallest closed subspace containing D_s X almost surely for each such s. Then Q acts as identity on H_vis by (8). For rational r>0, D_r maps H_vis into itself, since it maps each D_s X to D_{r+s}X and the countable almost sure span generates H_vis. As D_r is self-adjoint, H_vis reduces D_r and, by strong continuity, every D_r with r>0. If v∈H_vis^⊥ then ⟨v,D_s X⟩=0 a.s. for every rational s>0, giving Q^{1/2}D_s v=0. The positive diagonal D_s is injective on ℓ²(I), and its restriction to the reducing H_vis^⊥ has dense range in H_vis^⊥ (orthogonal complement of the range is kernel of its adjoint, zero). Therefore Q vanishes on H_vis^⊥. We have proved
 Q=orthogonal projection onto H_vis, and Q commutes with every D_r.    (10)
This is an identity only on the positive limiting spectral coordinates; no assertion about zero limiting eigenvalue coordinates is needed.

Since D_1 is compact diagonal with strictly positive finite-multiplicity eigenvalues, its reducing subspace decomposes into the finite-dimensional intersections with the distinct eigenvalue spaces. Let d_λ be the dimension of H_vis in the λ-group of size m_λ. Then
 g(t)=E k_t(X,X)=tr(D_t Q)=Σ_{λ>0} d_λ λ^t.                           (11)
The constant coordinate e_0 belongs to H_vis because Qe_0=e_0 (E X_0²=1, all other means zero) and (10), ensuring d_1≥1. Equation (11) proves the integer spectral multiplicity defect claim. The coefficient Q may have fractional diagonal entries within a repeated group because its projection need not be aligned with the chosen finite eigenbases, but its trace in that group is an integer. The positive eigenvalues of the actual limit integral operator are exactly λ^t with these multiplicities: define J:H_vis→L²(μ) by Jv=v·X, which is an isometry by (10); then K_t=J(D_t|H_vis)J^*, checked by pairing with bounded L² functions and finite approximations. It vanishes on the orthogonal complement. The range of J carries the effective semigroup; the usual measurable quotient removes instantaneously mixed state copies, if a stochastically continuous zero-time version is desired.

## 6. Continuity, normalization and exact repair

Bounded heat trace follows from (11) and (1). The spectral series is continuous in L²(μ×μ) at every t>0: the rank-one term x_i y_i has L² norm E X_i²≤1, and the sum of absolute coefficients at any smaller positive time is finite. Dominated convergence, or the isometric representation in §5, gives ||k_t−k_s||₂→0. The diagonal and off-diagonal stochastic/CK axioms for every specific fixed times were proved above, exactly matching the a.e. quantifiers of Definition 2.6. If desired, rational-time simultaneous sets, time continuity of the series and row L² continuity give the corresponding common positive-time version. The sampled array law includes diagonal separately; modifications on null product sets were not allowed to erase diagonal values.

For normalized finite chains G_n(1)=2, weak convergence of the sampled diagonal to k_1(X,X)≥0 implies g(1)≤2; (11) identifies the exact spectral deficit. Equality g(1)=2 holds iff the nonnegative sampled diagonals are uniformly integrable along the subsequence, by the elementary weak-convergence + means criterion. It also holds iff d_λ=m_λ for every λ>0: the lost sum Σ (m_λ−d_λ)λ is a sum of nonnegative terms, each λ strictly positive. In this case g(t)=G_*(t) for every t>0; the actual finite-chain diagonal means at each t converge to these values, so sampled diagonal UI holds for every t. Conversely normalization failure cannot be cured by a change of state space preserving the same array-law, because the diagonal expectation is fixed by that law. This gives an exact one-time uniform-integrability hypothesis under which the literal normalized Towsner Theorem 3.4 is valid. Under the original bound alone, all other stated pseudofinite axioms still hold after dropping only the fixed numerical normality equality.

This proof is a standard probabilistic subsequence construction from feature weak convergence, finite rank tails, positivity and conservation, not an ultraproduct. It resolves the analytic extraction question with the necessary normalization correction. It does not itself assert a locally compact Feller topology, path regularity, Gromov–Hausdorff–Prokhorov convergence, or a first topological realization theorem; He and Zhang have important results on those separate topics. The two-rare-mode witness gives the sharp extreme of trace loss allowed by G_n(1)=2 (limit g(1)=1); the above theorem explains such loss spectrally and ensures nothing else in the measure-theoretic Markov identities need fail.

No external accepted erratum or priority claim; two independent audits required.
## Lebesgue realization and common nonnegative version

The standard-Borel probability law of the feature coordinates can be realized as the pushforward of Lebesgue measure by a measurable map F:[0,1]→E. Pull back the kernels by (u,v)↦(F(u),F(v)). This preserves the separate tied-index diagonal, the iid arrays, all L² identities, and the Chapman–Kolmogorov identities, even when the feature law has atoms. To choose nonnegative versions simultaneously, set the entire positive-time function to zero only on the symmetric product-null set of pairs negative at some positive rational time (excluding the actual diagonal). Positive-time continuity retains nonnegativity elsewhere; almost-everywhere identities are unchanged. This supplies the corrected analytic existence on the Lebesgue interval requested in Zhang §8.2, without any new topological/Feller conclusion.
