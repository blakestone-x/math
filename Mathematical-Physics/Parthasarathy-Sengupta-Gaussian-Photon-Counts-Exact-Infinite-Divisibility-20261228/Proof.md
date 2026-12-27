# Gaussian total photon counts: exact infinite-divisibility classification and mixed-Poisson dichotomy

Candidate; two independent mathematical audits and final priority gate required. Not a claim of the first non-infinitely-divisible squeezed count distribution (classical sub-Poisson statistics already imply counterexamples). The proposed contribution is the exact all-mode, all-displacement criterion with certified finite sign termination and source-specific correction. No apparatus or experimental claim.

## Source and priority

K.R. Parthasarathy and Ritabrata Sengupta, *From particle counting to Gaussian tomography*, https://arxiv.org/abs/1504.07054 (current v1, 27 April 2015), Infin. Dimens. Anal. Quantum Probab. Relat. Top. 18(4):1550023 (2015), DOI10.1142/S021902571550023X. Direct arXiv PDF https://arxiv.org/pdf/1504.07054 p.1 abstract explicitly leaves general infinite divisibility open; p.9–10 Theorem3.1 Eq.(3.2) gives total count PGF, pp.11–12 Eqs.(3.6)–(3.13) specialize pure states; p.12 last paragraph of §3 asks whether total count in every Gaussian state is infinitely divisible and connects it with mixed Poisson. Publisher full text unavailable via web tool (not circumvented); institutional original preprint https://www.isid.ac.in/~statmath/2015/isid201504.pdf printed p.12 has the same wording. Thus correction of Eq.(3.13) interpretation applies to verified original arXiv/institutional version, not unverified journal typography.

Classical prior strongly credited: nonnegative-integer infinite divisibility with positive mass at zero is exactly compound Poisson (Feller, *An Introduction to Probability Theory and Its Applications*, vol. I). Sub-Poisson squeezed-light counts are standard, so the universal assertion has long had prior-derived counterexamples. I.M. Dremin, https://arxiv.org/abs/hep-ph/9506234 (1995), §4 Eq.(4.1) gives a mixed one-mode squeezed-state PGF and Eq.(4.6) its normalized factorial cumulants (at z=1), with oscillations; no new claim for those formulas or sub-Poisson examples. Classical positive Gaussian Glauber–Sudarshan P representation for covariance S≥I/2, coherent-state Poisson number law, and pure-state squeezing are standard. Avagyan–Knill–Glancy, *Multi-Mode Gaussian State Analysis with Total-Photon Counting*, direct https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=935269 , identify exactly the covariance eigenvalues and displacement magnitudes in eigenspaces from the total count law; their later *Multi-mode Gaussian State Analysis with one Bounded Photon Counter*, https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=957765 , proves these already determined by p0,...,p_{8n}. We credit both; the finite-data identifiability observation below is a direct consequence, not a new estimation result. Recent Lin Tao Hexagon2612.04634v1 https://hexagonmath.org/pdf/2612.04634v1 gives a sharp same-mean mixed-Poisson distance hierarchy for circular-noise weakly squeezed vacuum; its specific centered one-mode nonclassicality is prior. Our scope is exact classification at arbitrary covariance and displacement, not their distance asymptotics. Conventional, recent and indexed WRS/Hexagon/aiXiv/certXiv/AIProofWatch/LeftToSolve searches of the exact source and topic revealed no matching general sign criterion, provisional only. Live exact ID 1504.07054 and title gate returned no result at main3bd2e565e44cf0161e8bb2b26791b824c64bc7e1 before work.

## 1. The classification

Use source units [Q,P]=i, symplectic J orthogonal and skew-symmetric, vacuum covariance I/2. Let S be any real symmetric covariance of an n-mode Gaussian state, so S+iJ/2≥0 (the opposite sign convention equivalent). Let λ_i>0 be its ordinary eigenvalues, τ_i the components of the displacement vector in an orthonormal real eigenbasis, and
  a_i=(λ_i−1/2)/(λ_i+1/2) ∈(−1,1),
  u_i=τ_i²(1−a_i)² ≥0.
The choice of basis within a repeated eigenspace does not change sums below. Let N total photon number. Then
  (i) N is infinitely divisible iff for every even k≥2,
      K_k:=Σ_i a_i^k + k Σ_i u_i a_i^{k−1} ≥0.          (1)
All odd inequalities are automatically nonnegative by quantum uncertainty. When ID holds, the exact unique finite Lévy mass at positive integer k is K_k/(2k), using the same expression for odd k. Here 0^0=1 at k=1.

  (ii) The infinite even test is equivalent to an explicitly terminating finite procedure below, for every fixed covariance and displacement. In particular every centered Gaussian state has ID total count (not just covariance ≥vacuum and not just pure). Every Gaussian state with S≥I/2 has ID total count at arbitrary displacement.

  (iii) N has a mixed-Poisson law iff S≥I/2, irrespective of displacement, and its mixing law is explicit below. Thus ID is strictly weaker than being mixed Poisson for Gaussian total counts.

  (iv) In the pure single-mode case with squeezing a∈(0,1) and a_i=±a, ID holds exactly when
      τ_+²(1−a)² ≥ τ_-²(1+a)².                         (2)
The same formula resolves pure multimode states with all nonzero squeezing magnitudes equal, after summing u_± over equal eigenspaces. In the nonsqueezed covariance I/2 case N is Poisson of mean ||τ||²/2.

  (v) For a mixed single mode with a_+=a>0 and a_-=-b<0, admissibility implies a≥b. If a>b>0, let u_± as above. Then ID iff
      u_- ≤ min over even k≥2 of [(a^k+b^k)/(k b^{k−1})+u_+(a/b)^{k−1}].   (3)
This minimum is attained at some finite k since base a/b>1 implies divergence; equality is permitted. Pure a=b is (2), and a_-≥0 is automatically ID. These are exact thresholds, not approximate noise or low-order moment conditions.

## 2. Proof of (1): exact coefficient calculation

Source Eq.(3.2) reads
  G(x)=E x^N = Π_i [(1−a_i)/(1−a_i x)]^{1/2}
       exp[−(τ_i²/2)(1−x)(1−a_i)/(1−a_i x)] .
The source statement initially indexes a_i only to n on p.9, but both Eq.(3.2) and its derivation use all 2n eigenvalues. We use that intended formula, which also follows immediately from the thermal overlap Eq.(3.1) by putting every argument equal to x. In particular G(0)>0, G(1)=1, and the expression is analytic around the closed unit disk away from poles (all |a_i|<1). Taking the log branch real at zero and using
   −(1−x)(1−a)/(1−ax)=−(1−a)+(1−a)² Σ_{k≥1}a^{k−1} x^k
gives absolutely convergent
   log G(x)=Σ_{k≥1} c_k(x^k−1),
   c_k=Σ_i [a_i^k/(2k)+u_i a_i^{k−1}/2].
The normalization constant follows by x=1. The sequence is absolutely summable and real. The classical discrete compound Poisson criterion gives precisely c_k≥0 for every k; sufficiency directly constructs independent Poisson variables of means c_k, with almost surely only finitely many nonzero, and N distributed as Σ k Z_k. Necessity follows from that criterion and uniqueness of the Taylor coefficients.

For completeness, uncertainty entails reciprocal eigenvalue dominance. S positive definite: if v≠0 with vᵀSv=0, positivity of Hermitian S+iJ/2 forces (S+iJ/2)v=0 for real v, contradicting invertible J. Realification of the Hermitian PSD matrix yields block PSD [S,−J/2; J/2,S]. Its Schur complement gives
   S ≥ (1/4) Jᵀ S^{-1} J.
Indeed the two possible Schur complements agree since Jᵀ=−J. J orthogonal, so by min-max, sorted ordinary eigenvalues λ_1≥...≥λ_{2n} obey λ_i≥1/(4λ_{2n+1-i}). The transformation a(λ) is strictly increasing, and a(1/(4λ))=−a(λ); hence a_i≥−a_{2n+1-i}. For every odd k, powers preserve the ordering, sum paired terms nonnegative; also u_i a_i^{k−1}≥0. Thus c_odd≥0, including k=1 where zero a_i may contribute u_i. Even k displacement may be negative from negative a_i; centered states automatically positive in every even coefficient. This proves (1),(ii) except termination, and the claimed Lévy law. If all a_i=0 the formula gives c1=Στ_i²/2 and all higher zero.

## 3. A genuinely finite criterion for arbitrary multimode covariance

If all a_i=0, return ID. Otherwise group the positive magnitudes q distinct in (0,1). For each q define n_q=# {i: |a_i|=q}>0 and d_q=Σ_{a_i=q} u_i−Σ_{a_i=−q}u_i. For even k≥2,
   K_k=Σ_q q^{k−1}(q n_q+k d_q).
Let Q=max q. If d_Q<0, then K_k<0 for all sufficiently large even k: divide by k Q^{k−1} to obtain limit d_Q, since smaller ratios decay. Return not-ID immediately. If d_Q≥0, its contribution to K_k/Q^{k−1} is at least Q n_Q>0 for all k. Put rho=max_{q<Q}(q/Q), with rho=0 if the smaller-magnitude group is empty; and D=Σ_{q<Q}|d_q|, C=Σ_{q<Q}q n_q. If rho=0, no smaller contribution, all K_even positive. Otherwise
   |K_k/Q^{k−1}−(Q n_Q+k d_Q)| ≤ (C+kD) rho^{k−1}.
This bound eventually decays to zero; choose integer L≥max(2,1/(-log rho)) such that (C+L D)rho^{L−1}<Q n_Q. The function (C+x D)rho^{x−1} is nonincreasing for x≥L because D−(C+xD)(−log rho)≤0. Thus K_k>0 for every even k≥L. Exactly check the finitely many even k<L and return ID iff all nonnegative. This is an explicit mathematically finite algorithm for given exact parameters; not a uniform bit-complexity claim for arbitrary real coefficients or exact comparison without oracle. Algebraic/rational input eigenvalues and eigenspace displacement coefficients permit exact algebraic comparison; one can avoid logarithms in choosing L by rational certified estimates and increasing integers until (C+LD)rho^{L−1}<Q n_Q and rho(1+1/L)≤1, which ensures monotonicity on integer arguments. In fact for all x integers≥L,
   (C+(x+1)D)/(C+xD) ≤ 1+1/x
whenever denominator nonzero, and if C=D=0 no residual. This arithmetic version terminates for exact Q,rho<1.

No universal finite truncation of even coefficients suffices even for fixed pure squeezed one mode: for a fixed a in (0,1), choose u_-−u_+=a/(M+1)>0. For even k≤M, 2a/k>a/(M+1) so all these coefficients positive; nevertheless eventually fail. Hence our adaptive cutoff and dominant-sign decision are essential. By Avagyan–Knill–Glancy prior 8n finite exact count probabilities determine the normal parameters; given n and these probabilities, one may reconstruct them and apply the above criterion. This is a prior-derived finite-observable identifiability consequence, no noisy/sample-complexity claim; it is different from checking only their initial Lévy coefficients.

## 4. Single-mode thresholds and original source correction

For a_+=a and a_-=-a in a pure squeezed state, equation (1) is a^{k−1}(2a+k(u_+−u_-))≥0 for every even k. This is equivalent to u_+−u_-≥0 and proves (2). For a>b>0, (1) rearranges separately as (3); since a/b>1, a^k/(k b^{k−1})→∞, so minimum is finite. Equality gives a legitimate zero Lévy mass at one or more k. In pure multimode equal magnitudes, count of positive and negative eigenvalues in that group agrees and the same argument gives total u_+≥total u_-. If squeezing magnitudes differ, use Section 3, which permits compensation across groups. A sufficient but not necessary condition is d_q≥0 for all q.

Source (3.11)–(3.12) defines for a pure pair γ=τ_+²(1−a) and δ=τ_-²(1+a). Its (3.13) is algebraically the correct rational representation of displacement logarithm, but the subsequent assertion that γ≥δ suffices for ID is false as printed in both accessible 2015 versions. In fact the even displacement coefficients have sign of (1−a)γ−(1+a)δ, not γ−δ, because the negative constant terms multiply the geometric denominator series. Explicit strict counterexample: a=1/2 so S=diag(3/2,1/6) is admissible pure covariance; choose squared components τ_+²=4, τ_-²=1. Then γ=2>δ=3/2, yet u_+=1, u_-=9/4, and c2=(2a²+2a(u_+−u_-))/4=−3/16<0. This directly corrects the displayed sufficient condition in the verified preprint; no novelty claimed for sub-Poisson counterexamples generally. A simpler covariance-preserving non-ID family displaces only the squeezed quadrature, arbitrarily small nonzero displacement. It can still have variance larger than mean: at zero displacement, Var−mean=½Tr(S−I/2)^2>0, continuous in displacement by source Eq3.4–3.5. Thus the full ID criterion is strictly stronger than merely asking whether count statistics are sub-Poisson.

## 5. Exact mixed-Poisson characterization

Let b_i=λ_i−1/2, so a_i=b_i/(1+b_i). The same Eq.(3.2) rewritten for t=1−x has
   G(1−t)=Π_i (1+b_i t)^{-1/2}
     exp[−τ_i² t/(2(1+b_i t))].                      (4)
If b_i≥0 for all i, independently take standard real normal Z_i and intensity
   I=(1/2)Σ_i (τ_i+√b_i Z_i)^2.
Gaussian completion of the square gives E exp(−t I) exactly (4) for t≥0, including b_i=0 where the term is deterministic. Hence mixed Poisson with this mixing law, also positive Glauber–Sudarshan construction in source units. All such counts ID by (1). Conversely assume some b_i<0 and put b_min=min b_i<0, t*=−1/b_min>0 (in fact >2 since λ_i>0). If N is mixed Poisson by a finite nonnegative random variable I, its PGF on x∈(0,1) has transform L(t)=E e^{-t I}. This is real analytic for t>0, strictly positive and ≤1 at every finite t, with continuity by dominated convergence. Equation (4) holds on (0,1) and is real analytic on (0,t*) where all denominators positive. The identity theorem extends equality to this entire interval. As t↑t*, all factors with b_i>b_min tend to finite strictly positive values. The b_min group with multiplicity m has combined multiplier
   (1+b_min t)^{−m/2} exp[−t Σ_{b_i=b_min} τ_i²/(2(1+b_min t))].
If any displacement component there is nonzero this tends to zero, contradicting strict positivity of L(t*). If all zero, the multiplier diverges, contradicting L(t*)≤1. Thus b_min<0 impossible. No continuation of Laplace transform through a pole assumed; only its ordinary analyticity on positive real t. This gives the all-mode equivalence and uniquely identifies mixing law when possible.

Centered squeezed vacuum has a pure pair ±a and satisfies ID by (1) but is not mixed Poisson by (4), equivalently photon number only even with a nonzero positive pair probability, impossible under a nondegenerate nonnegative Poisson mixture. Consequently the implication from ID to mixed Poisson in the source's last §3 paragraph is incorrect in its literal ordinary probability meaning. Neither squeezed-vacuum even-count phenomenon nor classical P positivity is claimed as new.

## Scope and reproducibility

All formulas follow from one supplied PGF and standard probabilistic and matrix tools; exact examples above involve rational covariance, rational squared displacement projections, and rational Lévy coefficients. No need for numerical optical simulations. Mathematical finite verification is adaptive, not uniform computational complexity or physical tomography. Discussion covers total count only, not joint mode-count vector divisibility (which depends on mode basis), infinite-mode systems, or non-Gaussian states. Priority remains provisional and external review pending.
