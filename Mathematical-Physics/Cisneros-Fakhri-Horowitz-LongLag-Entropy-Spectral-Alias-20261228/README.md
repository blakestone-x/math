# Spectral visibility and exact reversal-alias phases of temporally sampled Markov entropy production

Two independent internal mathematical audits passed on 28 December 2026; source equation numbering corrected per the second audit. External review and priority remain provisional.

## Source and priority

Freddy A. Cisneros, Nikta Fakhri, Jordan M. Horowitz, *Dissipative timescales from coarse-graining irreversibility*, arXiv:2305.16197v2, https://arxiv.org/pdf/2305.16197, JSTAT (2023) 073201, DOI 10.1088/1742-5468/acdce6. Direct latest PDF §2, Eqs. (2),(5)–(10) defines stationary full-state regular-snapshot entropy rate. Equation (13) already writes spectral expansion of the transition matrix under their diagonalizable assumption. Their fast single driven transition asymptotic ansatz §3 Eqs. (24)–(25) is not contradicted. The section 5 discussion explicitly leaves theoretical analysis beyond fast-driven limit open, noting observed functional-form variation with transition speed and driving. We establish the exact long-lag envelope, Jordan corrections, perfect alias set and impossibility of general rate attribution for the same finite-network observable, not a full all-lag constructive inverse inference procedure nor a first spectral decomposition.

Primary adjacent prior Bauer–Seifert–van der Meer arXiv:2412.15642v2 §3.2.2 Eqs. (30)–(33) exhibits reversible versus irreversible generators with identical sampled transition matrix on a three-state ring. Their Appendix A gives explicit distinct aliases. Baake–Sumner J. Math. Biology (2024) DOI10.1007/s00285-024-02112-w Example 3.2, Remark 3.3 gives three-state equal-input embedding branches. Matrix exponential aliasing itself is classical: Casanellas et al. arXiv:2005.00818 and Yue et al. arXiv:1605.06973. TruReturing's Dec 1 2026 triangle finite-lag dissipation minimum and angle argument, https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/StatisticalMechanics/HiddenExcursionDissipation.html , explicitly treats oscillatory three-state aliases, with wider hidden-state entropy bounds. The three-cycle example below is therefore an illustrative prior-derived example and not a first alias observation. The general spectral-envelope statement, all-generator exact arithmetic of reversible lags and all-rate counterexamples to universal rate inference are distinct proposed contributions.

Direct priority screen: live blakestone-x/math exact source 2305.16197 zero; WRS library 13,749 papers and 13,943 versions direct source ID and coarse-graining irreversibility title words zero; stroboscopic five adjacent Floquet/quantum/heat-cumulant works, no match. Diderot 330 direct irreversibility and stroboscopic searches zero. Direct trureturing conjectures 4827 lines exact 2305.16197 zero; direct Luminary all-papers 918 lines irreversibility zero. Current conventional source-specific and spectral/Jordan/coarse-graining entropy searches found source and adjacent inference papers but no precise envelope theorem. Zenodo 19824647 is authors' figure-generation code, not this theorem. Priority provisional, not a guarantee. All statements here concern mathematical finite CTMCs, not experimental dissipation measurement performance or hidden-state coarse sampling.

## 1. Setup and exact quadratic reduction

Let W be a real irreducible finite-state continuous-time Markov generator with source column convention (W_ij≥0 off-diagonal is rate j→i; columns sum to zero), and assume bidirectional support. Let π_i>0 stationary probabilities, P(t)=exp(tW) and D=diag(π_i). For t>0 all entries P_ij(t) are strictly positive. Define J_ij(t)=π_j P_ij(t) and

σ(t)=(1/t) Σ_ij J_ij(t) log[J_ij(t)/J_ji(t)].

The π factors inside the logarithm cancel under summation since J has both marginals π; this is exactly source Eq. (10). The true stationary microscopic entropy production is Σ=Σ_{i≠j} π_j W_ij log(W_ij/W_ji), equivalent to edge-paired expression with stationary fluxes. Then σ(t)≥0 and σ(t)≤Σ by time-reversal relative entropy contraction under recording only the endpoints. We need a more precise behavior as t→∞.

Put A=D^(-1/2) W D^(1/2), w_i=√π_i. The stationary eigenprojection is ww^T because w has norm one and A w=A^T w=0; irreducibility makes all other eigenvalues strictly negative real part, zero simple. Write E(t)=exp(t A) and S(t)=E(t)−E(t)^T. Thus J_ij(t)=√π_iπ_j E_ij(t) and J_ij−J_ji=√π_iπ_j S_ij. Pairing directed terms gives the exact symmetric identity

2t σ(t)=Σ_ij (J_ij−J_ji)² ∫_0^1 [u J_ij+(1−u)J_ji]^(-1) du.                 (1)

It follows from the mean-value identity for the logarithm, including equal arguments by continuity. As t→∞, E(t)→ww^T exponentially up to polynomial factors. In particular J_ij=π_iπ_j(1+O(e^(−ct))) uniformly over all i,j for some c>0 (take c smaller than the spectral gap). Therefore

2t σ(t)=(1+O(e^(−ct))) ||S(t)||_F².                                          (2)

This means two-sided multiplicative inequalities uniform in t for large t, even at exact zeros or unusually severe oscillatory cancellations. It follows by bounding each positive logarithmic denominator in (1) relative to π_iπ_j; after cancelling, the squared difference is S_ij². No normality, diagonalizability, or lower bound away from zero on S is used.

## 2. General exact long-lag phase

For each distinct complex eigenvalue z of A, let P_z be its complex Riesz projection, and let d_z be the largest Jordan size. For j=0,…,d_z−1 define

C_(z,j) = [(A−zI)^j P_z − ((A−zI)^j P_z)^T]/j!.

Transpose is the ordinary complex transpose, not adjoint; conjugate eigenvalues and coefficients occur in conjugate pairs. Then finite-dimensional Jordan expansion gives exactly

S(t)=Σ_z e^(tz) Σ_j t^j C_(z,j).                                             (3)

The zero mode has C_(0,0)=0. If W is reversible in π, then A=A^T, σ vanishes identically. Conversely if all C vanish then S≡0 and differentiating at zero gives A=A^T. Hence for an irreversible W there is at least one nonzero C with Re z<0.

Define the visible decay exponent

κ=min{−Re z: C_(z,j)≠0 for some j}>0,

and k=max{j: Re z=−κ, C_(z,j)≠0}≥0. The leading real matrix oscillation is

B(t)=Σ_{Re z=−κ} e^(it Im z) C_(z,k),

omitting missing or zero coefficients. It is not identically zero, since distinct eigenvalues in the sum have distinct imaginary parts and exponential functions of distinct frequencies are linearly independent. Complex conjugate terms make B real for real t. The lower-degree same-real-part terms and more rapidly decaying terms give uniformly

e^(κt) t^(−k) S(t)=B(t)+O(t^(-1)), t→∞,

where the remainder may be exponentially small if no lower degree terms. Combining (2) yields the exact additive normalized envelope

e^(2κt) t^(1−2k) σ(t) = (1/2)||B(t)||_F² + O(t^(-1)).                        (4)

No pointwise relative equivalent to the right side is claimed near zeros; the relative statement is (2) with the full skew semigroup. In particular σ(t)=O(t^(2k−1)e^(−2κt)). The exponent and power are both sharp in the upper-envelope sense.

For rigor of sharpness and uniform window detection, fix H>0. List the distinct frequencies b_1,…,b_l in B, with nonzero coefficients M_i. The Gram matrix G_(ij)=∫_0^H exp(i(b_j−b_i)s)ds is Hermitian strictly positive definite, because a finite nonzero combination of distinct exponentials cannot vanish on an interval. Its min eigenvalue is positive. For every real T the phases e^(ib_i T) multiply the coefficient matrices by unit moduli. Applying the Gram inequality entrywise gives

∫_T^(T+H) ||B(t)||_F² dt ≥ λ_min(G) Σ_i ||M_i||_(complex,F)² >0,

and a finite upper bound by the max eigenvalue. Thus for all sufficiently large T, (4) implies

0<c_H≤ e^(2κT) T^(1−2k) ∫_T^(T+H) σ(t)dt ≤ C_H<∞.                         (5)

The bounded factor e^(−2κ(t−T)) within the fixed window is between e^(−2κH) and 1, and t/T→1 uniformly. Positivity of the asymptotic lower integral survives the uniform O(1/T) remainder. In particular limsup_{t→∞} (1/t) log σ(t)=−2κ, with log0=−∞. A full pointwise log limit may fail through exact aliases below. The sharp spectral law also has exact averaged coefficient: for any H_T→∞,

(1/H_T)∫_T^(T+H_T) e^(2κt)t^(1−2k)σ(t) dt → (1/2)Σ_i ||M_i||_(complex,F)².

Indeed each offdiagonal frequency integral divided by H_T is bounded by 2/(|b_i−b_j|H_T), uniformly T, and O(1/t) averages to O(1/T). No restriction H_T=o(T) is needed.

The entropy-visible κ can exceed the ordinary relaxation gap since slow spectral modes may be symmetric. It is not in general the largest decay rate of W, nor does the slow visible leading mode measure the magnitude of total microscopic entropy production. This gives the exact long-lag substitute for a universal sigmoid or single timescale assertion, not the source's fast-driving crossover formula.

## 3. Entire classification of sampling aliases

A time lag t>0 has σ(t)=0 if and only if E(t) is symmetric: by (1) every term is nonnegative and all vanish exactly when S=0. Define the closed subset of the real line

Z={t∈R: E(t)=E(t)^T}.

This definition for negative t is purely matrix theoretic; probabilities are only used at positive t. The set Z is a closed additive subgroup. E(0)=I; E(t) invertible and symmetric implies its inverse E(−t) symmetric; E(s),E(t) commute because both are functions of A, so if both symmetric then their product E(s+t) symmetric. By continuity it is closed. Therefore Z is exactly one of R, {0}, or hZ for some h>0. For completeness any nontrivial closed subgroup either has a least positive element h and division with remainder proves hZ, or has positive elements tending to zero, which approximate all real numbers by multiples and closure gives R.

The R case is exactly reversible A because the derivative at zero is symmetric. Thus a genuinely irreversible generator either has no positive reversible lag at all or has infinitely many exactly equally spaced reversible lags, with no others. A pair of positive lags of irrational ratio cannot both be reversible unless W itself is reversible. These conclusions apply to all finite irreducible generators, not merely simple spectra.

An entirely finite spectral criterion determines which alternative holds and the least h. If A is nondiagonalizable there is no positive reversible lag: the exponential of a nontrivial Jordan block remains nontrivially Jordan (derivative t exp(tz) nonzero), so E(t) is never diagonalizable. To see this for arbitrary multiplicities, on a z-Jordan generalized eigenspace e^(tA)−e^(tz)I is N multiplied by an invertible polynomial with nonzero constant; thus its nilpotent index stays the same even if other eigenvalues exponentiate to the same number. A real symmetric E(t) would be diagonalizable, contradiction.

Now assume A diagonalizable over C, with complex eigenspaces V_z. For E(t) to be real symmetric it is necessary and sufficient that:

(a) t Im z ∈π Z for every z (all exponentiated eigenvalues real);

(b) for every pair of distinct eigenvalues z,z' for which V_z and V_z' are not orthogonal in the complex Hermitian inner product, e^(tz)=e^(tz').

Necessity follows from the orthogonality of distinct eigenspaces of a Hermitian matrix. Sufficiency: direct sum of the V_z's with the same exponent value forms one eigenspace of E(t). By (b) different groups are mutually Hermitian orthogonal, and each real scalar eigenvalue (a) acts on its block; hence E(t) is Hermitian. Since it is a real matrix it is symmetric.

If any nonorthogonal pair has different real parts, (b) is impossible for positive t; otherwise (b) becomes t(Im z−Im z')∈2πZ. Consequently the possible positive lags are exactly the simultaneous integer solutions of finitely many linear frequency-period congruences. Put real frequencies f in a finite list consisting of Im z/π for each z, and (Im z−Im z')/(2π) for each nonorthogonal equal-real-part pair. Zero frequencies are redundant. If there are no frequencies and no different-real-part obstruction, then A is diagonalizable with real spectrum and orthogonal distinct eigenspaces, so reversible. If the nonzero frequencies are not rationally commensurable, no positive t satisfies all. Otherwise, write their rational ratios using integer common denominators and reduce them to f_j=c n_j with c>0 and integers n_j whose greatest common divisor is one. The simultaneous congruences are exactly t c∈Z by integer Bézout combination; h=1/c. This is a complete explicit structural classification, including real spectra, repeated eigenvalues, complex phase collisions and nondiagonalizable cases.

For example the homogeneous three-state cycle with forward rate p>0 and reverse q>0, p≠q, has uniform π, nonzero eigenvalues −a±ib with a=3(p+q)/2, b=√3(p−q)/2. It is a real normal generator with orthogonal distinct complex eigenspaces. Thus zero entropy lags are exactly t∈π/|b| times positive integers; on all intervening intervals σ>0. There are infinitely many strict revivals, ruling out a universal monotone sigmoid shape absent the source's time-scale separation. This prior-adjacent example is transparent from the general criterion and standard circulant Fourier diagonalization. Here exact (2) gives σ(t)=(1+O(e^(−at))) (4/t)e^(−2at) sin²(bt), since the rank-two real skew quarter-turn has squared Frobenius norm 2. At its zeros the exact entropy is zero. For all irreversible generators any positive zero is an entire grid of zeros, not an isolated accidental cancellation.

## 4. Exact data-processing statements and non-identification

The microscopic Σ is strictly greater than σ(t) for every t>0 if W is irreversible and bidirectional. A finite irreducible generator fails detailed balance iff one directed cycle has nonzero affinity (Kolmogorov cycle criterion). In the conditional stationary path law given equal initial/final vertex on that cycle, the no-jump path has strictly positive mass and reversal likelihood ratio one; the paths making exactly one full oriented cycle and no other jump have strictly positive probability over interval t and ratio e^F≠1. These path likelihoods follow by cancellation of the residence-time integrals under exact time reversal and equal endpoints. The KL conditional information is therefore strictly positive on this endpoint class; the relative entropy chain rule gives strict loss on recording only the endpoints. This is the standard information-loss mechanism, not a new fluctuation theorem.

For integer m≥2, σ(mt)≤σ(t) by recording every m-th point of the t-sampled stationary discrete chain. Strict if σ(t)>0: positive P(t) with stationary π and broken detailed balance has a three-cycle of nonzero affinity, since complete support and zero affinities on all triangles imply gradient edge log-ratios and detailed balance. Given a fixed first and last state, compare an m-step path going directly between these states with m−1 self loops, and an m-step path going via the third vertex with m−2 self loops. Both strictly positive with distinct reversing likelihood ratios, so conditional KL loss is strict, as above. Thus integer coarse graining never increases entropy, consistent with nonmonotone behavior between nonnested lag values.

No universal method can infer the largest microscopic decay rate from the entire scalar profile σ(t). For independent finite stationary Markov chains, W on the product space is the Kronecker sum, P(t) the product, and forward/reverse paired endpoint laws factor. Thus σ_product(t)=σ_1(t)+σ_2(t) and Σ_product=Σ_1+Σ_2 by KL additivity. Adding a reversible two-state factor with arbitrary positive switching speed leaves the entire irreversible scalar profile and total entropy exactly unchanged but can set the largest spectral attenuation arbitrarily large. The complete-state product still has all states fully observed in σ. This demonstrates information loss in the single scalar curve, not indistinguishability of the full transition semigroup.

Even without a reversible factor or hidden states, arbitrary microscopic dissipation can be missed uniformly over all lags bounded away from zero. Fix δ>0 and desired ε>0. On three states take forward rate L and reverse rate ηL for 0<η≤1/2. The stationary law is uniform; eigenvalues as above, real attenuation a=3L(1+η)/2≥3L/2. For all t≥δ, P(t) is uniformly within C exp(−3L t/2) in entrywise norm of Π, independently of η. With L sufficiently large, all J_ij≥1/18 for t≥δ. Formula (1) then gives 0≤σ(t)≤C' exp(−3Lt)/t≤C'exp(−3Lδ)/δ<ε. But Σ=L(1−η)log(1/η)→∞ as η↓0, with all rates positive and bounded by the fixed L after ε,δ chosen. A uniform reversible comparison uses forward=reverse=L(1+η)/2 and exactly the same damping; its transition matrices and all t≥δ values are uniformly close to those of the driven chain, but its Σ=0. This is robust absence of a universal upper certificate from coarse-lag observations without lower rate/affinity constraints. It does not claim exact all-real-lag full propagators are identical; they would determine the generator by analyticity. The fixed-grid exact full-propagator entropy range is addressed separately in the source Bauer family companion.

## Scope

The precise source §5 beyond-fast-driven theoretical issue receives a general all-generator long-lag spectral law and reversal-alias classification. The source's intermediate-time full σ shape, statistical accuracy of finite-sample fitted parameters, and arbitrary observation coarsening eliminating states are not solved. The prior source's own diagonalizable spectral decomposition, standard logarithm/embedding theory, KL data processing, homogeneous three-cycle aliasing and additivity are credited. General theorem (4)–(5) includes nonnormal and defective generators, visible versus invisible modes, polynomial order, torus-frequency leading coefficient and exact finite-window envelope, with complete alias-set characterization beyond three states.

See [independent mathematical audit 1](Audit-Geometry.md) and [independent mathematical/source audit 2](Audit-Prior.md).