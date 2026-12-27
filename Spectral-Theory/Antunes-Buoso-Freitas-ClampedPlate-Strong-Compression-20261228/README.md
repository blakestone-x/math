# Strong clamped-plate compression in every dimension: optimal global exponent by Fourier restriction, and exact all-box paraxial limit

Independently internally audited pure mathematical spectral geometry. Companion to the planar rectangular strong-compression graph-limit theorem, and independent of nonnegative-tension cube/square results. No engineering, device or empirical claims.

## 1. Exact source and priority

Antunes–Buoso–Freitas, *On the behaviour of clamped plates under large compression*, arXiv:1907.05052v1, https://arxiv.org/pdf/1907.05052v1, SIAM J. Appl. Math.79(5) 1872–1891 (2019), DOI10.1137/19M1249606. Problem(1.1) Δ²u+αΔu=λu with clamped traces, α>0, quadratic form (2.1). Their (1.4), Theorem3.3 and comparison with inscribed/circumscribed balls provide the −α²/4 leading fixed-domain term and order-α correction, with their §4 translated square explicitly prior, and §6 numerical varying-domain exploration includes loss of disk optimality. We do not claim novelty for those. New scope is the exact **global optimized correction exponent** for every d and every finite-volume open set (including domains that vary with α and become arbitrarily elongated), and the all-dimensional box aspect scale and exact limiting variational law. This answers the quantitative strong-compression geometry issue, not the source's full unknown exact optimal domain.

The essential external theorem in the global lower bound is the classical endpoint Stein–Tomas sphere restriction estimate, not claimed new: P.A. Tomas, *A restriction theorem for the Fourier transform*, Bull. AMS81 (1975) 477–478, DOI10.1090/S0002-9904-1975-13790-6 (original subendpoint development), endpoint by E.M. Stein, *Some problems in harmonic analysis*, Proc. Sympos. Pure Math.35 (1979) 3–20, DOI10.1090/pspum/035.1/545235; see exact endpoint formula in *The endpoint Stein–Tomas inequality: old and new*, DOI10.1007/s40863-024-00422-x. Standard Knapp-type anisotropic frequency localization and virial are also classical mechanisms, explicitly credited. No restriction-theorem improvement claimed.

Exact source ID current repository search zero before planar compression proof; conventional targeted compression+Fourier restriction, α^{2/3}, α^{2/(d+1)}, optimizing rectangles/boxes queries found the source and engineering approximation studies, not the global optimized exponent. Source and specialist prior gate same as parent compression candidate, with additional direct exact topic checks; priority provisional. The preceding planar theorem /agent_notes/Antunes-Buoso-Freitas-ClampedPlate-StrongCompression-AllRectangles-Exact-AspectRatio-AlphaOneThird-OptimalEigenvalue-AlphaTwoThirds-Paraxial-GraphLimit-Companion-20261228.md (13568B) proved d=2 all-rectangle graph limit. We provide here general dimensions and the new global all-domain Fourier lower. No separate named-conjecture count.

## 2. Exact global correction order

Fix dimension d≥2 and volume V>0. For any open Ω⊂R^d of volume V (possibly unbounded or disconnected), define
\[
 \Lambda_\alpha(\Omega)=\inf_{\substack{u\in H_0^2(\Omega)\\\|u\|=1}}
 \big(\|\Delta u\|^2-\alpha\|\nabla u\|^2\big),\qquad k=\sqrt{\alpha/2}.
\]
No minimizer existence assumed. All norms L²; real and complex infima coincide by splitting. Then for fixed V and α→∞ there are constants 0<c_d<C_d<∞ depending only d such that
\[
 \boxed{\ c_d V^{-4/(d+1)}(\alpha/2)^{2/(d+1)}
 \le \inf_{|\Omega|=V}\Lambda_\alpha(\Omega)+\alpha^2/4
 \le C_d V^{-4/(d+1)}(\alpha/2)^{2/(d+1)}.\ }\tag{2.1}
\]
Both inequalities hold uniformly once k V^{1/d} sufficiently large depending only d. Upper already within ellipsoids (smooth strictly convex, connected, simply connected), also within boxes, so same sharp order for any such class. No exact leading coefficient claimed over all domains. For near-optimal Ω of bounded diameter, the diameter necessarily at least c_{d,C} V^{2/(d+1)} k^{(d−1)/(d+1)} whenever correction ≤C V^{-4/(d+1)} k^{4/(d+1)} (large k at fixed volume). Thus all uniformly bounded-diameter families fail to reach the optimum order for d≥2. This does not imply that every optimizer is an ellipsoid or box.

### Proof lower

Extend u by zero, so u∈H²(R^d), \|u\|₂=1 and support in Ω up to null sets. The exact square completion
\[
 \|\Delta u\|²-\alpha\|\nabla u\|²+\alpha²/4
 =\|(\Delta+k²)u\|²=\int_{\mathbb R^d}(|\xi|²-k²)^2|\widehat u(\xi)|²d\xi
\]
uses unitary angular-frequency Fourier convention and density from C_c^\infty(Ω). Set p=2(d+1)/(d+3). Hölder gives \|u\|_p≤V^{1/p−1/2}=V^{1/(d+1)}. Endpoint Stein–Tomas at radius1 says
\[
 \int_{S^{d-1}}|\widehat f(\omega)|²d\sigma(\omega)\le C_d\|f\|_p².
\]
Scale with g(x)=u(x/r): \widehat g(ω)=r^d \widehat u(rω), \|g\|_p=r^{d/p}\|u\|_p. Hence
\[
 r^{d-1}\int_{S^{d-1}}|\widehat u(r\omega)|²d\sigma
 \le C_d V^{2/(d+1)}r^{(d-1)/(d+1)}.
\]
The restriction statement applies rigorously to our u: H_0² approximation by compact smooth functions with support in Ω gives convergence in L1 and Lp by finite volume, hence Fourier transforms converge uniformly as well. This argument does not require Ω bounded.

Let δ=c V^{-2/(d+1)} k^{-(d−1)/(d+1)}. For sufficiently large k V^{1/d}, δ≤k/2. Polar integration over k−δ≤|\xi|≤k+δ gives Fourier mass at most C'_d V^{2/(d+1)}k^{(d−1)/(d+1)}δ≤1/2 by fixed small c. On complement, ||\xi|²−k²|=||\xi|−k|(|\xi|+k)≥kδ, and Plancherel total mass1. Thus residual squared ≥(kδ)²/2=c_d V^{-4/(d+1)}k^{4/(d+1)}, uniformly in Ω and u. Infimum gives lower. The endpoint exponent, rather than a mere volume-of-annulus bound, is essential.

### Proof upper and diameter

It suffices first V=1. Take a fixed C_c^\infty normalized bump f supported in a fixed unit-volume ball (or unit cube), with coordinates (X,Y)∈R×R^{d−1}. Set L=k^{(d−1)/(d+1)}, w=k^{-1/(d+1)}, so Lw^{d−1}=1, and
\[
 u(x_1,x')=e^{ikx_1}f(x_1/L,x'/w).
\]
It is supported in a determinant-one anisotropic image of the ball (or box), norm1. In scaled coordinates, residual norm is at most
\[
 2k L^{-1}\|\partial_X f\|+L^{-2}\|\partial_X² f\|+w^{-2}\|\Delta_Y f\|
 =O_d(k^{2/(d+1)}).
\]
Hence squared upper matches. For arbitrary volume V, dilate by V^{1/d}, compression changes to α V^{2/d}, squared eigenvalue scaling V^{-4/d}; combining exponents gives V^{-4/(d+1)} as in (2.1). Smooth strictly convex ellipsoid upper is purely mathematical admissibility, not a manufactured structure.

For bounded Ω diameter D, translate origin to any point of Ω so |x|≤D. Rellich dilation identity with A=x·∇+d/2 yields for normalized u and R=\|(\Delta+k²)u\|, G=\|\nabla u\|,
\[
 G²=-\operatorname{Re}\langle(\Delta+k²)u,Au\rangle
 \le R(DG+d/2),\quad |G²-k²|\le R.
\]
Prove on compact smooth functions then pass by density (position bounded on Ω). If R²≤C' V^{-4/(d+1)}k^{4/(d+1)}, large k at fixed V ensures G≥k/√2. Thus D≥G/R−d/(2G)≥c V^{2/(d+1)}k^{(d−1)/(d+1)}. Apply to approximate Rayleigh minimizers for Ω. Unbounded diameter already satisfies condition trivially.

## 3. All-box geometry and exact limiting coefficient

At volume1 restrict to rectangular boxes with ordered side lengths ℓ_1≥ℓ_2≥…≥ℓ_d>0, product1. If an approximate eigenfunction has residual norm R≤Ck^{2/(d+1)}, every side obeys ℓ_j≥c_C k^-1/(d+1), by partial Fourier in all other coordinates and 1D clamped virial estimate of planar parent:
\[
 \|f''+a f\|\ge4\ell_j^{-2}\|f\|\qquad(a\in\mathbb R),
\]
which follows \(\|f'\|²=-\Re\langle f''+af,xf'+f/2\rangle\) and Dirichlet Poincare. The box diameter ≤√d ℓ_1, so prior diameter lower gives ℓ_1≥c k^{(d−1)/(d+1)}. Product1 and all transverse lower bounds give ℓ_1≤C k^{(d−1)/(d+1)}. Conversely for any j≥2, use the long lower bound and other d−2 short lower bounds in product1 to get ℓ_j≤C k^-1/(d+1). Thus *one* long direction at sharp scale and every other direction at sharp transverse scale. This geometry statement is specific to boxes.

Let s=(s₂,…,s_d)∈(0,∞)^{d−1}; define \ell(s)=(∏s_j)^−1 and centered box Q_s with longitudinal side \ell(s), transverse sides s₂,…,s_d. Define
\[
 P_d=2i\partial_X+\Delta_Y,\quad
 \mathcal D_s=\{f\in L²(\mathbb R^d):\operatorname{supp}f\subset\overline{Q_s},P_df\in L²\text{ distributionally}\},
 \quad \mathcal C_d(s)=\min_{\|f\|=1,f\in\mathcal D_s}\|P_df\|².
\]
Then \mathcal C_d is positive continuous with compact sublevel sets and attained minimum \mathcal C_d^*>0. For every k→∞ and s_k→s positive, the box B_k of sides k^{(d−1)/(d+1)}\ell(s_k), k^-1/(d+1)(s_k)_j satisfies
\[
 k^{-4/(d+1)}(\Lambda_{2k²}(B_k)+k^4)\to\mathcal C_d(s).
\]
Consequently
\[
 \inf_{B\ \mathrm{box},\,|B|=1}\Lambda_\alpha(B)
 =-\alpha²/4+\mathcal C_d^*(\alpha/2)^{2/(d+1)}+o(\alpha^{2/(d+1)}).
\]
Every asymptotically optimal box has normalized transverse vector staying compact with distance to argmin tending0; conversely each argmin vector constructs some near-optimal boxes. The exact graph law, unlike global all-domain order, is conditional on class of boxes. We do not assert \mathcal C_d^* is the global all-domain coefficient.

## 4. Proof of graph-limit extension

The planar parent proof extends exactly, detailed for dimension d here. For all f∈\mathcal D_s, graph density of C_c^\infty(Q_s) follows anisotropic dilation \(S_r f(X,Y)=r^{-(d+1)/2}f(X/r²,Y/r)\), norm preserving with \(P_dS_r=r^{-2}S_rP_d\), r↑1; support shrinks strictly inside, mollification gives graph approximation. For partial Fourier ξ in X, \(P_d=\Delta_Y-2\xi\). Transverse dilation multiplier \(Y\cdot\nabla_Y+(d-1)/2\) gives
\[
 \|\nabla_Y f\|²\le\|P_df\|(R_Y\|\nabla_Y f\|+(d-1)\|f\|/2)
\]
where R_Y bounds transverse support radius. Inner product in Y at each ξ gives \(2|\xi|\|\hat f(\xi)\|²\le\|\nabla_Y\hat f(\xi)\|²+\|\widehat{P_df}(\xi)\|\|\hat f(\xi)\|\). Integrate, density, weak lower semicontinuity; graph-bounded sequences have bounded transverse H¹ and longitudinal first Fourier moment, hence L² translations and compact embedding on fixed bounded support by Kolmogorov–Riesz. Minima exist, C continuous as in planar proof: compact varying support for liminf, smooth compact trials admissible for nearby s for limsup.

Change variables x_1=k^{(d−1)/(d+1)}X, x'=k^-1/(d+1)Y, determinant1. Then with N=k^{2d/(d+1)},
\[
 k^{-2/(d+1)}(\Delta+k²)=L_N=N^{-1}\partial_X²+\Delta_Y+N.
\]
Upper by v=e^{i N X}f for normalized C_c^\infty(Q_s) trial: residual demodulates to \(P_df+N^{-1}\partial_X²f\to P_df\). Infimum and graph density yield limsup. Lower: normalized v_N with bounded L_N residual and support Q_{s_k}, apply transverse dilation multiplier after partial Fourier (real shift a_N=N−ξ²/N) to bound ∇Y v_N uniformly. Then
\[
 \int|N-\xi²/N|\|\hat v_N(\xi)\|²d\xi
 \le\|\nabla_Yv_N\|²+\|L_Nv_N\|\|v_N\|\le C.
\]
Since |N−ξ²/N|≥||ξ|−N|, split into sharp Π_± sign sectors, demodulate f_N^±=e^{∓iNX}Π_±v_N. Bounded transverse derivatives and longitudinal first Fourier moments give uniform translation continuity. Physical support tightness: replace sharp cutoff by χ((ξ∓N)/N), χ smooth compact (−1/2,1/2) and equal1 near0; difference squared O(1/N) by distance moment. Demodulated replacements are convolution in X by N K(NX) Schwartz kernel, uniformly negligible L² leakage outside any ε extension of support by its tail L¹ norm. Transverse support unchanged. Thus KR yields subsequential strong f_N^±→f^± supported in \overline{Q_s}, \|f^+\|²+\|f^-\|²=1. Weakly limit residual sectors
\[
 e^{\mp iNX}\Pi_\pm L_Nv_N=(\pm2i\partial_X+\Delta_Y+N^{-1}\partial_X²)f_N^\pm
\]
to \((\pm2i\partial_X+\Delta_Y)f^\pm\) in distributions and weak L². Orthogonal sectors and L² lower semicontinuity prove liminf at least \(\mathcal C_d(s)(\|f^+\|²+\|f^-\|²)=\mathcal C_d(s)\) by conjugation for minus. This completes limit, and at equality nonzero limiting envelopes individually minimize their graph costs.

Finally the finite box lower estimates in §3 passed to fixed-s limit give \(\mathcal C_d(s)\ge c_d\max\{\max_j s_j^{-4},\ell(s)^{-2}\}\) (for length lower, normalized virial for bounded diameter box; if R≥k²/2 the inequality is immediate asymptotically). Since \ell(s)^−2=(∏s_j)², any bounded sublevel bounds each s_j away from zero and product from above, hence each from above. Compactness, continuity and positive global all-domain lower ensure min over s exists. For optimizing boxes near-minimizers, §3 shows transverse vector in compact positive range, subsequential limit applies; reverse by fixed argmin recovery. This proves all-box variational coefficient and characterization. Volume V fixed scales exactly as in global case (coefficient V^-4/(d+1)) and side-ratio order Θ((V^{2/d}α)^{d/(d+1)}); no varying-volume assertion needed.

Scope: d≥2, unit isotropic constant-coefficient clamped Δ²+αΔ with exact compression α→∞, all finite-volume open domain lower and ellipsoid/box upper, all-box limiting variational law. No finite compression threshold, unrestricted optimal domain existence or shape, nonconstant/anisotropic actual material, buckling load ratio problem, other boundary conditions, or hardware claim.