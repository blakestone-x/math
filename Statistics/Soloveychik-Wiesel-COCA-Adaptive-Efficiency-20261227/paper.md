# Actual constrained COCA: an efficient adapted norm and the Frobenius positive-cone limit

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## Primary source and priority

I. Soloveychik and A. Wiesel, Tyler's Covariance Matrix Estimator in Elliptical Models with Convex Structure, IEEE TSP 62(20), 2014, DOI 10.1109/TSP.2014.2348951, https://arxiv.org/pdf/1404.1935. Printed p.6 Eq.(20) is the actual convex objective: minimize norm(Θ−n^{-1}Σd_i x_i x_i*) over Θ in the shape-normalized convex family S0, with Θ≥(d_i/p)x_i x_i* and d_i>0. Following Theorem 2 the authors explicitly leave constrained efficiency open and suggest that tuning the norm might get close; subsection C specifies freedom of norm, and p.7 uses Frobenius in numerical work. We prove exact asymptotic efficiency with a particular adaptive norm, and derive a distinct rigorous cone-projection limit plus strict Frobenius counterexample. Scope is fixed dimension, relative interior of a regular affine trace-normalized family, not arbitrary boundary points, nonlinear constraints or high-dimensional regimes.

Priority significant: Mériaux, Ren, El Korso, Breloy and Forster, Robust-COMET for Covariance Estimation in Convex Structures, CAMSAP 2017 DOI 10.1109/CAMSAP.2017.8313081, direct author paper https://abreloy.github.io/publication/c13_camsap17/C13_CAMSAP17.pdf. Introduction already states that COCA is not asymptotically efficient, and Fig.2 compares this empirically. Their distinct RCOMET criterion (3), minimizing a weighted Frobenius distance from the unconstrained Tyler estimate with an extra scale parameter, is proved efficient in Theorem 2. Thus neither generic claimed Frobenius inefficiency nor efficient structured Tyler estimation in general is asserted new here. The result below concerns the actual COCA Eq.(20) optimization with unchanged LMIs, including its limiting nuisance slack and a specific norm that gives exact efficiency. The classical adaptive GMM/COMET idea is prior and acknowledged by both sources. Current repo search 1404.1935 returned zero at initial screen; conventional direct prior search found the cited RCOMET, not the norm or cone limit below. Priority not certified.

## Model and results

Fix p≥2, complex Hermitian matrices with real Frobenius inner product tr(AB). Θ0 positive definite, tr Θ0=p. Let V be a real linear subspace of tracezero Hermitian matrices, with basis D_j (j=1,...,k). The known affine model is (Θ0+V) intersected with PSD; Θ0 represents the true point, not knowledge of its value. The same proof works with additional locally inactive convex constraints. Observations X_i=R_i Θ0^{1/2}U_i, U_i iid uniform on the complex unit sphere and nonzero radial factors. Since the program rescales each d_i inversely with |R_i|², these observations have exactly the same COCA estimates as their Euclidean angular normalizations. No radial moments required. Statistical efficiency below is for the complex angular elliptical (CAE) model, not any separately specified radial likelihood.

Put ΠA=A−(tr A/p) I, γ=p/(p+1), W=Θ0^{-1/2}VΘ0^{-1/2}, J_j=Π(Θ0^{-1/2}D_jΘ0^{-1/2}), Γ_{ij}=tr(J_iJ_j). Then Γ is positive definite for k>0, since the trace constraint excludes a nonzero scalar direction in W.

Theorem 1. For a consistent SPD pilot P_n→Θ0 in probability and any fixed C>1, use the norm
N_n(R)=||Π(P_n^{-1/2}RP_n^{-1/2})||_F+C |tr(P_n^{-1}R)|.
This is a norm, not a gauge or seminorm. The pilot is fixed during the optimization, so the objective remains convex in the actual Eq.(20) variables. Every feasible solution with objective within o_P(n^{-1/2}) of the infimum obeys
√n(Θhat−Θ0)=Σ_j D_j t_{nj},
(t_{nj}) converges in law to N_k(0,(γΓ)^{-1}).
This is exactly the per-observation CAE Fisher-inverse covariance. The convergence is stable under bounded deterministic n^{-1/2} local parameter shifts in the sense of the same centered limiting distribution when the pilot is consistent under those alternatives (automatic by CAE contiguity for a consistent angular pilot). The unconstrained trace-normalized Tyler estimator is one possible consistent pilot, but only consistency is used.

Theorem 2. For ordinary Frobenius COCA, define G_n=(p/√n)Σ_i(U_iU_i*−I/p), G_n→G where G is isotropic Gaussian on the tracezero Hermitian space with covariance γ times identity. The local profiled objective (multiplied by √n), uniformly for H in compact subsets of W, equals
||[Θ0^{1/2}(γΠH−G_n)Θ0^{1/2}]_+||_F+o_P(1),
where A_+ denotes the positive spectral part. All near minimizers above are root-n tight. In cases where the limiting objective has an a.s. unique minimizer, their local parameter converges to that minimizer. No general uniqueness claimed.

Theorem 3. In the explicit admissible affine shape family p=3, Θ(t)=I+tD, D=diag(1,1,−2), t∈[−1,1/2], t0=0, ordinary Frobenius COCA has a limiting distribution √n t_hat→t_*(G) whose variance is strictly larger than the angular CRB 2/9. In particular liminf n E t_hat²>2/9. This proof does not require finite-sample unbiasedness or moment convergence. The pilot-adaptive norm in Theorem 1 instead gives N(0,2/9).

## Profiling and consistency, including singular limit

Whiten in the proof by Θ0, Q=Θ0^{-1/2}ΘΘ0^{-1/2}; set w_i=d_i|R_i|². Feasible Q satisfies tr(Θ0 Q)=p, Q≥0 and Q≥(w_i/p) U_i U_i*. For SPD Q the Schur/rank-one equivalence gives 0<w_i≤c_i(Q)=p/(U_i*Q^{-1}U_i). Define saturated residual
B_n(Q)=Q−(1/n)Σ_i c_i(Q)U_iU_i*.
The total whitened residual is B_n(Q)+S, S=(1/n)Σ_i (c_i−w_i)U_iU_i*≥0. Every choice of slack 0≤s_i<c_i is feasible. At Q=I the saturated residual is −n^{-1/2}G_n, so the feasible true parameter gives objective O_P(n^{-1/2}). Strict positive weights are retained throughout; an infimum need not be attained. Approximate minimizers exist and the theorem applies to any measurable feasible near minimizer including exact minimizers where attained. Closing the weight intervals to include zero leaves the local asymptotic result unchanged, but is not necessary.

Both ordinary Frobenius and pilot norm are uniformly equivalent to whitened Frobenius with deterministic constants in a probability tending to one event (pilot consistency suffices). Thus any considered near minimizer has residual tending to zero. We first show its consistency, without assuming that the sequence remains uniformly SPD.

The whitened trace-p PSD section is compact. Along any pathwise convergent subsequence Q_n→Q suppose Q singular, and fix a unit vector v in ker Q. The LMIs with test vector v give w_i|v*U_i|²≤p v*Q_n v. Also w_i≤p||Q_n|| by testing U_i. Hence for any ε>0, the norm of n^{-1}Σ_i w_i U_iU_i* is bounded above by p v*Q_n v/ε² plus a fixed constant times the empirical mass of {|v*U|≤ε}. Empirical angular measures converge weakly almost surely, and the closed-set bound applies pathwise even to the subsequently chosen v; the limiting spherical mass tends to zero as ε↓0. The sum tends to zero. Total residual tends to zero and thus Q=0, contradicting tr(Θ0Q)=p.

Every possible limit is therefore SPD. Near any SPD Q, capped residuals converge uniformly to the continuous population expression
B(Q)=Q−p E[UU*/(U*Q^{-1}U)].
This follows from compactness and equicontinuity of the capped integrands on a small compact SPD neighborhood and weak convergence of the sphere empirical measure. Total residual tending to zero with PSD slack implies B(Q)≤0. But tr(Q^{-1}B(Q))=0 exactly, so B(Q)=0. Its only solutions are scalar: if q is the largest eigenvalue and Q is not scalar, U*Q^{-1}U>1/q almost surely, and in a largest eigenvector direction the fixed-point right side is strictly less than p q E|U_1|²=q, contradiction. The scale constraint gives Q=I.

To transfer pathwise argument to convergence in probability: from every subsequence take a further subsequence on which the residual and pilot errors tend to zero almost surely (and empirical weak convergence already holds); compactness and the limit argument force consistency there. This is the subsequence characterization of convergence in probability. Same reasoning applies when the source strictly positive weights imply sample Q SPD once the sample spans, or for the closed relaxation.

## Root-n localization

For Q=I+K with K small, expand inverses and reciprocals uniformly over the sphere. Define G_n above. We get
B_n(I+K)=γ ΠK−n^{-1/2}G_n+E_n(K),
||E_n(K)||≤O(||K||²)+o_P(1)||K||
uniformly on a fixed small neighborhood, where the stochastic linear coefficient is a finite-dimensional empirical-moment error. Indeed p E[UU*(U*KU)]=(K+tr(K)I)/(p+1), using the complex uniform-sphere fourth moments E[U_i conj(U_j) U_k conj(U_l)]=(δijδkl+δilδkj)/(p(p+1)). The derivative of c is p U*KU and γ=p/(p+1). Uniform Taylor remainder follows by eigenvalues bounded away from zero. The same fourth moments give Cov(tr(AG_n),tr(BG_n))=γ tr(AB) for traceless A,B. Finite-dimensional bounded iid CLT gives the stated G.

For any Hermitian R and S≥0, ||R+S||_F≥dist(R,negative PSD)=||R_+||_F. Positive-part spectral projection is 1-Lipschitz in Frobenius. A traceless Hermitian matrix has ||A_+||_F≥c_p||A||_F by compactness and the fact that a traceless negative semidefinite matrix is zero. Also Π is injective on W because tr(Θ0H)=0; by finite dimension ||ΠK||≥c_W||K|| on W. Therefore a total residual of order n^{-1/2} forces
c||Q−I||≤O_P(n^{-1/2})+O(||Q−I||²)+o_P(1)||Q−I||.
Consistency absorbs the last two terms, proving root-n tightness. If W={0} the estimation problem is trivial. With H=√n(Q−I), on bounded H,
√n B_n(I+H/√n)=γΠH−G_n+o_P(1)
uniformly, and its trace is o_P(1). Bounded H in W are all feasible as shapes once n is large since Θ0 is strictly positive and other constraints inactive.

## Efficient norm: exclusion of unwanted PSD slack to first order

Write L_n(R)=P_n^{-1/2} Θ0^{1/2}RΘ0^{1/2}P_n^{-1/2}, a linear congruence converging in operator norm to identity in probability. For bounded H, Y_n=√n L_n(B_n(I+H/√n))=γΠH−G_n+o_P(1) uniformly (G_n tight); tr Y_n=o_P(1). Let S'=√n L_n(S)≥0. For any PSD S', ||Π S'||_F≤||S'||_F≤tr S'. Thus
N_n(total residual)√n
=||Π(Y_n+S')||_F+C|tr(Y_n+S')|
≥||ΠY_n||_F+(C−1)tr S'−C|tr Y_n|.
This bound is uniform even for huge slack. Conversely the admissible saturated choice S'=0 has scaled norm ||ΠY_n||_F+C|tr Y_n|. Hence the profiled objective is uniformly asymptotic to ||γΠH−G_n||_F on compact H. The unique minimizer in W corresponds to t_n^0=γ^{-1} Γ^{-1}(tr(J_j G_n))_j. Near minimizers differ by o_P(1) in local parameter: tightness restricts to arbitrarily high probability compact H and G_n; strict injectivity gives a uniform positive gap outside any fixed-radius neighborhood of the projection minimizer. Explicitly squared Euclidean least-squares objective difference is γ²(t−t_n^0)^TΓ(t−t_n^0), and on compact sets the unsquared and squared gaps are equivalent up to bounded constants. This proves the CLT and covariance.

The CAE spherical likelihood is proportional to det(Θ)^{-1}(x*Θ^{-1}x)^{-p}, for ||x||=1. Its score at Θ0 in tangent D_j is p U*W_j U−tr W_j=p U*J_j U. The fourth-moment formula gives covariance γ Γ, agreeing with source Eq.(12). For local shifts Θ_n=Θ0+Σ h_jD_j/√n, CAE likelihood is differentiable with bounded derivatives in a fixed SPD neighborhood and hence product experiments contiguous (standard LAN, or bounded second likelihood-ratio moment since single-observation likelihood ratio is 1+O(n^{-1/2}) uniformly with mean 1). Thus consistency of angular-dependent pilot transfers locally, and approximate optimization tolerance in probability transfers likewise for angular-dependent estimator. Alternatively assume these local properties expressly if auxiliary randomness or radial pilot data are used. Repeating the argument with true Θ_n whitening gives the same limiting centered law, since all finite-dimensional maps, tangent injectivity constants and moment Taylor terms vary continuously. This establishes the ordinary regular angular efficiency statement. No all-moment convergence is asserted.

## Frobenius cone profile

At bounded H and G_n, the local whitened saturated residual is as above. The attainable scaled slack cone approximates every bounded PSD target T uniformly in H with high probability. To prove this, for fixed δ>0 choose a finite δ-net of unit sphere vectors. Each net-centered spherical cap of radius δ has positive probability; by empirical convergence all have at least cδ n sample indices simultaneously with high probability. Decompose T=Σ_{j≤p}λ_j v_j v_j*. For each v_j select a net center within δ; allocate total raw slack √n λ_j evenly among the sample U_i in its cap. The allocations may overlap and are added, still with each s_i≤p max λ_j/(cδ√n)=O(n^{-1/2}) uniformly. Local caps c_i(Q)≥p/2 for bounded H eventually; hence s_i<c_i strictly and all weights positive. The scaled resulting slack is Σ_i s_iU_iU_i*/√n, whose distance from T is ≤Cδ tr T because all selected U_i are within 2δ of the desired direction and the rank-one map is Lipschitz. For every prescribed error tolerance choose δ sufficiently small, then n large. This proves uniform approximability in probability, not only pointwise. Congruence by Θ0^{1/2} maps the PSD cone onto itself and preserves uniform boundedness up to constants.

With unrestricted PSD correction T' in original coordinates, the minimum norm of A+T' is exactly ||A_+||_F, attained at T'=A_- where A=A_+−A_-. This follows by orthogonality of positive and negative spectral parts, or projection onto the negative semidefinite cone. The uniform bounded-target approximation implements T' with vanishing error on compact H and G_n. The lower bound follows for all attainable PSD slack by the same projection identity. This proves the local profile in Theorem 2. Standard uniform-on-compacts argmin with tightness gives convergence whenever the limit minimizer is almost surely unique: one may use the continuous dependence of unique minimizers on G via coercivity near any fixed G with uniqueness, and the uniform positive gap outside any ε-ball on bounded parameter sets.

## Strict inefficiency witness

Here Θ0=I, p=3, D=diag(1,1,−2), Γ=tr(D²)=6 and γ=3/4. The limit objective squared is f_G(t)=||(γtD−G)_+||_F². It is convex, continuously differentiable and coercive uniformly for bounded G, by the traceless positive-part bound, and thus has a minimizer. It is unique for each traceless G. To see this, for two distinct minimizers t1,t2, put R_i=γt_iD−G and P_i=(R_i)_+. Differentiating gives f'_G(t_i)=2γ tr(DP_i)=0 (the squared norm of projection onto the PSD cone has gradient 2P_i). Consequently tr((P_1−P_2)(R_1−R_2))=0. Orthogonal metric projection onto a closed convex cone is firmly nonexpansive, giving ||P_1−P_2||²≤0. Hence P_1=P_2=P. Since R_i=P−N_i where N_i≥0 and N_iP=0, subtraction gives (R_1−R_2)P=0. But R_1−R_2=γ(t1−t2)D invertible, so P=0. Both R_i are traceless negative semidefinite, hence zero, a contradiction. Uniqueness and uniform coercivity give continuity of t_*(G), and comparison to t=0 yields |t_*|≤C||G||. Thus finite moments of limit.

Let g=tr(GD)/6 and G_perp=G−gD. The Gaussian g and G_perp are independent by isotropic covariance. Exact translation equivariance gives
t_*(G)=g/γ+φ(G_perp),
φ the minimizer on the orthogonal traceless subspace. At G_perp=diag(−1,1,0), orthogonality to D holds, R(0)=diag(1,−1,0) and tr(D R(0)_+)=1, so derivative f'_G(0)=2γ≠0. Hence φ there is nonzero, whereas φ(0)=0. The continuous φ is nonconstant on a space carrying a full-support Gaussian, yielding Var φ>0. Independence therefore gives
Var(t_*)=1/(γ·6)+Var φ = 2/9+Var φ > 2/9.
The pointwise lower bound on asymptotic MSE comes from weak convergence and lower semicontinuity of square: liminf n E(t_hat)^2≥E t_*²≥Var t_*>2/9. The adaptive norm gives the exact N(0,2/9) asymptotic law instead. This demonstrates that the convex relaxation can remove scientifically relevant first-order information under its natural ordinary norm, while the positive slack can be controlled entirely by a norm that penalizes its trace.

## Verification recommended

Independent review of cap orientation and normalization, sphere moment factor γ, consistency at singular limits, compact PSD-cone approximation uniformly with strict positive weights, interchange of random local pilot and slack, uniqueness proof and Gaussian independence. Independent priority check for any later exact weighted COCA cone-profile theorem distinct from RCOMET. No claim of novel general statistical efficiency method, high-dimensional result, computational complexity improvement, or external validation.

**Source citation clarification:** the Fisher-information expression is the unnumbered display following source Eq.(12), rather than Eq.(12) itself. No mathematical change.
