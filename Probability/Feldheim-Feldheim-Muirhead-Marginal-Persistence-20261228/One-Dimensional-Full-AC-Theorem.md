# Full one-dimensional marginal radial-mass persistence theorem: no spectral-density regularity assumption

Internally independently audited theorem; external novelty remains provisional. Source Naomi Feldheim, Ohad Feldheim and Stephen Muirhead, *Persistence and entropic repulsion of stationary Gaussian fields with spectral singularity at the origin*, arXiv:2605.20587v1 (current abstract checked: submitted 20 May 2026), §1.6.4 Question 3 / Eq. (1.22), https://arxiv.org/html/2605.20587v1. They assume a density and radial mass μ([-δ,δ])/δ~(log(1/δ))^β, β>0, predict capacity and exact persistence. The prior companion proves a restricted all-dimensional affirmative result for pointwise isotropic density with bounds and smooth minorants; another companion constructs a counterexample to the literal fixed constant in dimensions d≥2 by angular annular oscillation. We now prove the **entire one-dimensional density case of Question 3**, both continuous and discrete, under only the radial mass asymptotic, without any pointwise density envelope, smooth minorant, boundedness away from zero, origin dominance or other spectral regularity. No claim for singular spectral parts in persistence; capacity and the persistence lower probability bound below in fact need only symmetry and radial mass. Source subcritical results and the prior square-root-loglog entropic heuristic expressly credited. Current exact-source and marginal density searches in the other companions found no exact answer; no exhaustive priority certificate or external acceptance. No separate named-conjecture count beyond this program.

## 1. Statements

Let X be a real centered stationary Gaussian field on R or Z, with finite symmetric absolutely continuous spectral measure μ (on [-1/2,1/2] for Z), using Fourier e^{−2π i ξx}, total mass m>0. In continuous setting assume a.s. continuous paths as in source. Fix β>0, C>0 and suppose

μ([-δ,δ]) ~ C δ (log(1/δ))^β as δ↓0. Set A=C/2.

Let D_T=[−T,T] (or intersect Z), H_T=√(loglog T), S_T=T(log T)^−β loglog T. For u_T/H_T→b∈R, write p_T=P(X(x)≥u_T for all x∈D_T). Then

Cap_X(D_T) ~ (2/A) T/(log T)^β,

−log p_T / S_T → (b+√(2mβ))_+²/A.          (1)

In particular source normalization C=1 gives A=1/2 and c'=4; zero-level result −log p_T ~ 4mβ T(log T)^−β loglog T, exactly Eq.(1.22) in d=1. Fixed levels included. When b≤−√(2mβ), statement only says normalized limit zero. No finer tail scale claimed. No assumption that original spectral density is pointwise comparable to the logarithmic envelope, positive at every point, continuous or locally bounded. The proof's new step is an independent Gaussian correction of the small bad spectral subspace in the sampled covariance, **with coordinate-dependent margins whose mean tends to zero**, using Gaussian correlation to ensure subleading probability cost. It avoids needing a uniform lower covariance bound on original samples.

## 2. Vague spectral scaling and capacity

Put Λ_T=T/(log T)^β and let μ_T be the measure on rescaled frequency z=Tξ with μ_T(B)=Λ_T μ(B/T). In the lattice case regard μ_T as extended by zero outside [−T/2,T/2]. By symmetry and the radial mass assumption, μ_T([−R,R])→C R for every fixed R>0; restrictions to symmetric half-intervals and differences give convergence of distribution functions on all bounded intervals. Thus μ_T converges vaguely to A dz. Moreover uniformly large T and every R≥1,

μ_T([−R,R])≤K R.                                (2)

For R/T≤δ0 with δ0 chosen within radial asymptotic range, use Λ_T C' (R/T) log^β(T/R) ≤ C' R. For R/T>δ0 use Λ_T m≤(m/δ0)R once log T≥1. This bound uses no local density estimates at translated points.

For continuous interval [-T,T], its normalized uniform probability ν has scaled Fourier transform sin(2π z)/(2π z), bounded by K min(1,|z|^-1). For lattice interval, let N_T=2 floor T+1 and ν uniform on those sites. Its scaled Fourier transform is sin(N_T π z/T)/(N_T sin(π z/T)); on |z|≤T/2, denominator bound |sin(π z/T)|≥2|z|/T gives same uniform K min(1,|z|^-1). On every fixed compact z-interval it converges to the continuous interval transform. If T is replaced by T R_T with R_T→R>0 (while rescaling by T), the same statements hold with limiting uniform interval [-R,R], constants uniform when R_T stays bounded away from zero. By (2), dyadic decomposition gives

∫_{|z|>M} min(1,|z|^-2) dμ_T(z) ≤ K' / M for M≥1.

Thus integration against μ_T of the squared Fourier transforms converges to A∫|hatν_lim|² dz=A/(2R) by compact vague convergence and uniform tail bound. This gives limsup normalized minimum energy ≤A/(2R).

Conversely let ν_T be minimizing or near-minimizing probability on [-T R_T,T R_T] scaled to [-R_T,R_T]. By weak compactness take subsequence ν_T⇒ν on [-R,R]. Fourier transforms converge uniformly on each compact z interval by common compact support equicontinuity, and μ_T have bounded mass there. Therefore for any nonnegative compactly supported continuous cutoff ω≤1, integral ω|hatν_T|²dμ_T→A∫ω|hatν|² dz. Exhausting cutoffs gives liminf bound A∫|hatν|². If this is infinite the lower bound trivial, else Plancherel in the distributional sense implies ν has L² density supported in [-R,R], whose squared norm≥1/(2R) by Cauchy–Schwarz. Thus normalized minimum tends A/(2R), and capacity scaled by Λ_T tends 2R/A. This actually proves source regular capacity growth (1.5) and exact coefficient even without AC, since only symmetric radial mass and finite μ were used.

## 3. Vague-measure RKHS majorants and lower bound on persistence probability

Given η>0 take real even bandlimited Schwartz function ψ≥1 on [-1,1] with ||ψ||₂²≤2+η and smooth compact Fourier support: take smooth plateau on a slightly longer interval, then smooth compact frequency truncation and uniform approximation followed by division by 1−uniform error. Put w(z)=hatψ(z)/A, real even smooth compactly supported. Define

h_T^0(x)=∫ e^{2π i z x/T} w(z) dμ_T(z).

The functions h_T^0(Ty) converge uniformly to ψ(y) for |y|≤1 by vague convergence on the fixed frequency support of w, since exponentials indexed by |y|≤1 form an equicontinuous compact family. Actual RKHS representative is Λ_T w(Tξ), since h_T^0(x)=∫ e^{2πiξx} Λ_T w(Tξ) μ(dξ). Its RKHS squared norm ≤Λ_T∫|w|²dμ_T ∼ Λ_T A∫|w|² dz = Λ_T ||ψ||₂²/A. No inverse spectral density or positivity on a frequency interval is used. This representation also works in lattice setting; fixed compact support lies inside rescaled torus for large T. Divide by 1−uniform error to get deterministic h_T≥1 on D_T with squared norm ≤(2+η+o(1))Λ_T/A.

Fix ε>0 and let cβ=√(2mβ), ell=(b+cβ+2ε)_+. The shift ell H_T h_T promotes the event ||X||_{∞,D_T}<(cβ+ε/2)H_T to persistence above u_T for large T (including ell=0). That symmetric event has negative log-probability o(S_T): cover by O(T) unit intervals in continuous case, or individual sites in lattice. Continuous a.s. paths and Fernique give finite expected one-interval absolute supremum. Borell–TIS with variance m yields failure probability at stated threshold (log T)^(-β−δ+o(1)), δ>0. Gaussian correlation inequality for finitely many symmetric convex constraints, followed by dense countable limits using continuity and slightly smaller closed threshold, lower bounds probability by product. The absence of covariance sign assumptions is harmless. Hence if a_T denotes its negative log-probability, a_T=o(S_T).

Cameron–Martin shift inequality: for deterministic RKHS shift h with squared norm O(S_T), write Gaussian linear functional L_h of variance ||h||² in the change of measure. Exclude event L_h>√(2||h||²(a_T+log2)), whose probability ≤e^-a_T/2. Shifted event has probability ≥(e^-a_T/2) exp[−||h||²/2−o(S_T)] (zero shift trivial). Since shift norm squared ≤ell²(2+η+o(1))S_T/A, we obtain limsup (−log p_T/S_T)≤ell²(2+η)/(2A). Send ε,η→0 to get upper bound on normalized negative log as in (1). This side works even with singular spectral measure provided paths continuous, since m is total variance and RKHS construction does not need AC.

## 4. Samples with optimal average energy and almost-diagonal bounded-density part

For upper probability estimate we use AC of μ and no other density regularity. Given η∈(0,m), choose real even bounded nonnegative g≤ρ=dμ/dξ of finite support and mass m_g≥m−η/2: simply truncate density by a large bound and frequency support, or truncate density in compact torus. Then g∈L² and K_g=Fourier(g)∈L²(R) (or convolution sequence ℓ²(Z) by Plancherel). Smooth minorant is NOT required.

Fix c with 0<c<β and L=(log T)^c. In continuous interval choose n=floor(2T/L) consecutive disjoint full intervals of length L, centered as a collection in D_T, whose union I_T is an interval of length nL~2T. Independently choose one uniform point x_i in each. In lattice take integer block length l=floor L, consecutive disjoint blocks of l sites from D_T, n full blocks with union a consecutive interval of N=nl~2T sites; choose one uniform site per block. We use L for l up to asymptotic equivalence. No enforced separation or collars needed. Let ν=(1/n)Σ δ_{x_i}, barν its expected measure, uniform in union I_T. Then E_rho(barν)∼ (A/2)Λ_T^-1 by section 2 (the union center discrepancy ≤O(L), translation does not affect Fourier modulus). Independence of the chosen positions yields

E_samples E_rho(ν) ≤ E_rho(barν)+m/n=(A/2+o(1))Λ_T^-1,

since 1/n=O(L/T)=o(Λ_T^-1). Meanwhile every sample energy is at least deterministic minimum E_min(D_T)=(A/2+o(1))Λ_T^-1 from section 2. Thus the nonnegative random energy excess above minimum has expectation o(Λ_T^-1). 

Let Σ_g be the sampled covariance from g. Its diagonal entries are m_g. Define F_T=||Σ_g−m_g I||_F²/n = n^-1 Σ_{i≠j}|K_g(x_i−x_j)|². The sampling expectation is bounded by

E_samples F_T ≤ (1/(n L²)) ∫_{I_T}∫_{I_T}|K_g(x−y)|² dx dy ≤ ||K_g||₂²/L.

Indeed the double integrals over distinct full intervals form a subset of the nonnegative double integral over the union; total measure nL. Same proof with sums over sites and ℓ² covariance in lattice. Thus E_samples F_T→0. Markov inequality applied to both nonnegative quantities above, choosing thresholds tending to zero sufficiently slowly, shows there exists a deterministic sample with

E_rho(ν)≤(A/2+o(1))Λ_T^-1 and F_T=o(1).            (3)

For example if normalized excess mean and F_T mean are a_T,b_T→0, choose thresholds √a_T and √b_T (zero means imply zero a.s.). Union bound gives both positive-probability for all large T. Sample picked before the Gaussian field. This simultaneous step uses lower capacity bound to ensure energy excess is nonnegative and small; an unqualified independent choice of two favorable sample events is not used.

## 5. Independent Gaussian correction with coordinate-dependent margins

Set v=m−η>0, let Π be the orthogonal spectral projection of Σ_g onto eigenvalues <v. Since m_g−v≥η/2,

rank Π/n ≤ (4/η²) F_T=o(1).

Define independent centered Gaussian correction W=(W_i) with covariance matrix vΠ, independent of X at its sampled values. Then Σ_g+vΠ≽vI, because Σ_g PSD and bad eigenvalues lifted by v, good unchanged. Thus Σ+vΠ≽vI for actual sample covariance Σ (residual spectral measure ρ−g≥0). Exact distributional split of augmented observations X(x_i)+W_i=Y_i+√v Z_i in law, where Y is centered Gaussian covariance Σ+vΠ−vI and Z independent iid standard normals.

Write σ_i=√(vΠ_{ii}), barσ=n^-1 Σ σ_i. Jensen gives barσ≤√(v rank Π/n)=o(1). Crucially, no lower bound on original sample covariance and no deletion of coordinates is required. Choose constant K with K²/2>β+1 and consider correction event

C_T={ |W_i|≤K σ_i H_T for every i}.

If σ_i=0, W_i=0 a.s. and constraint automatically satisfied. For remaining coordinates each has same marginal standardized Gaussian threshold K H_T; GCI for these centered correlated symmetric strips yields P(C_T)≥[1−2Φ̄(K H_T)]^n, so −log P(C_T)=O(n(log T)^(-K²/2+o(1)))=o(S_T). Original full persistence event independent of W. On their intersection every augmented observation is ≥u_T−K σ_i H_T. Consequently

p_T P(C_T) ≤ P(Y_i+√v Z_i≥u_T−K σ_i H_T for all i).          (4)

This is why rare coordinates where Π has large diagonal are harmless: their larger deterministic negative margins enter only through average barσ, which tends zero. Using common uniform small margin, or discarding sites, would require stronger assumptions.

Conditional on Y, probability on right is product Φ((Y_i−u_T+Kσ_i H_T)/√v). Log-concavity of Φ and equal weights give upper bound Φ((barY−u_T+K barσ H_T)/√v)^n. Average Y variance is bounded by variance of average augmented observations:

Var(barY)≤E_rho(ν)+v/n ≤(A/2+o(1))Λ_T^-1; 

indeed vΠ op norm≤v, and subtracting vI only reduces variance. Let 0<r<√(2v(β−c)), and split by event barY < u_T−K barσ H_T+rH_T. There the conditional success is ≤exp[−n Φ̄(rH_T/√v)], whose exponent dominates S_T because n~2T/(log T)^c and by Mills ratio c+r²/(2v)<β. On complementary event, threshold/H_T→b+r since barσ=o(1). If b+r>0, Gaussian tail of barY at that threshold gives probability ≤exp[−((b+r)²/A+o(1))S_T]. If variance zero, positive threshold impossible; if b+r≤0 no positive lower exponent claimed. Summing, using (4) and −log P(C_T)=o(S_T), gives liminf −log p_T/S_T ≥(b+r)_+²/A. Send η,c→0 and r→√(2mβ) to get matching (1). All estimates for fixed η,c,K then limits; no need uniform rate of convergence of density truncation.

## 6. Conclusions and scope

Entire one-dimensional Question3 AC class has fixed predicted asymptotic with c'=4 under source normalized mass. The upper proof requires absolutely continuous total spectrum only to approximate mass by bounded L² density g and apply Plancherel; if genuine singular spectral parts are allowed the conclusion may differ and is not asserted. Continuous path assumption exactly source (nondegenerate follows m>0, density). This new correction method actually works in all dimensions whenever the rescaled spectral measure converges vaguely to constant Lebesgue density and minimum capacity energy has matching normalized uniform-volume limit, or with more general weights approximating an energy minimizer. For source d≥2 radial mass alone permits angular oscillations, and separate counterexample gives different subsequential constants. Thus no contradiction or claim full dimension-general affirmative. The additional assumption removed in d1 is genuinely substantial: radial mass allows spectral gaps, density spikes, unbounded behavior, arbitrary measurable supports, and even densities with no nonzero smooth minorant. Neither origin dominance, doubling nor smoothness needed for proof (radial doubling near zero follows asymptotic). No local entropic repulsion, singular-component persistence, or finer zero-exponent branch claim. Two independent mathematical and source audits passed.
