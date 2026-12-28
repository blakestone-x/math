# Quantitative resource obstruction for stationary subextremal Kerr mimics
27 December 2026. Analytic candidate, no priority claim. Extends prior static spherical acceleration witness (thirtythird26/nonext54.md) in a different direction.

Fix M>0, |a|<M, J=Ma, r_h=M+sqrt(M²-a²), r_-=M-sqrt(M²-a²), Ω_H=a/(r_h²+a²), κ=(r_h-r_-)/(2(r_h²+a²)). Assume smooth stationary Einstein–Vlasov spacetime with stationary maximal spacelike slices (tr K=0), positive lapse N=-g(ξ,n), n future normal and ξ normalized time Killing field. Compact smooth domain D has no other boundaries/ends, and boundary S_R on exact vacuum Kerr BL exterior r>=R>r_h; smooth matching, same exterior slice, normalized time. No thin shell or inner horizon boundary.

e=T(n,n), j=-T(n,.), S=tr spatial stress; EV gives 0<=S<=e and |j|<=e. P=∫_D e dV (proper energy, not rest mass or ADM), Q=∫_D |K|² dV. On S_R set Δ=R²-2MR+a², Σ=R²+a²cos²θ, A=(R²+a²)²-a²Δ sin²θ, n_R=sqrt(Δ/(R²+a²)). Define F_R=∫_S ν(N)dA_S. Exact theorem:
    F_R=π∫_{-1}^1 [Δ'+Δ(2R/Σ-A_R/A)] dx, x=cosθ,
    Q+8πP >= F_R/n_R,
    ∫_D R^(3) dV >= F_R/n_R.
Proof: stationary maximal trace evolution Δ_h N=N(|K|²+4π(e+S))>=0. Maximum principle gives N<=max_S N=n_R, using A=(R²+a²)Σ+2Ma²R sin²θ. Divergence theorem gives F_R=∫N(|K|²+4π(e+S))<=n_R(Q+8πP). Maximal Hamiltonian R^(3)=16πe+|K|². On Kerr ν=√(Δ/Σ)∂_R, dA_S=√A sinθ dθdφ; ν(N)=[Δ'+Δ(2R/Σ-A_R/A)]/(2√A). QED.

For fixed subextremal spin F_R→4πsqrt(M²-a²)>0, n_R=O(sqrt((R-r_h)/M)). Hence integrated scalar curvature grows at least as order M sqrt(M/(R-r_h)); P or Q must diverge. Bounded spatial volume and scalar curvature cannot coexist; bounded particle rest mass and boosts imply bounded P and divergent Q. For fixed detector r_d>r_h the causal external gate L_R=∫_R^rd sqrt((r²+a²)²-a²Δ)/Δ dr=(2κ)^(-1)log(M/(R-r_h))+O(M). Thus resource cost grows at least c exp(κ L_R). Not an observable itself, not an existence or general dynamical theorem.

## Circular stationary bound, no corotation or sign assumption
Additionally suppose ξ=Nn-ωψ for axial Killing ψ and smooth axisymmetric scalar ω. Then K=-(ψ⊗dω+dω⊗ψ)/(2N) (sign K=-L_n h/2), |K|²=w|∇ω|²/(2N²), w=|ψ|². Define b_R=max_S|ω-Ω_H|, J_abs=∫|j·ψ|, E2²=∫e², C_w any finite Dirichlet weighted Poincare constant ∫w v²<=C_w∫w|∇v|² for axisymmetric Lipschitz zero-trace v. No division by w at axis. If C_w infinite inequality trivial. Then
    sqrt(M²-a²) <= 2n_R P + 2b_R J_abs + 2 E2 sqrt(2 C_w n_R F_R).
Proof: Komar volume identity with no inner boundary gives
    M-2Ω_H J=∫ [N(e+S)+2(ω-Ω_H) j·ψ]dV,
since χ=ξ+Ω_Hψ=Nn+(Ω_H-ω)ψ and integrand=2(T(n,χ)-T g(n,χ)/2). Exterior vacuum fixes Komar charges M,J; M-2Ω_HJ=M-a²/r_h=sqrt(M²-a²). For v=(|ω-Ω_H|-b_R)_+, |∇v|<=|∇ω| and v zero on boundary. ∫w|∇ω|²=2∫N²|K|²<=2n_R F_R by lapse identity. Bound ∫|ω-Ω_H||j·ψ| <=b_R J_abs+∫v sqrt(w)e <=b_R J_abs+E2 sqrt(2C_w n_R F_R) by weighted inequality and Cauchy–Schwarz. QED. Kerr ω=2MaR/A equals Ω_H on horizon with bounded radial derivatives fixed spin, so b_R=O(R-r_h).
If P,J_abs uniformly bounded, first terms vanish; then C_w E2² >= (M²-a²)/(32 n_R F_R) for small R-r_h. If e_max and P bounded, E2²<=e_max P; hence geometric weighted Poincare degeneration is necessary. J_abs bounded if P and circumferential orbit radius bounded, not from net J alone. This is a tradeoff, not automatic uniform geometry.

If χ causal on material support only, |β_H|<=N there (χ=Nn+β_H); Komar identity immediately P>=sqrt(M²-a²)/(4n_R), even without circularity/Poincare. Not general EV.

## Falsification and prior art
Kerr vacuum with horizon inner boundary is not counterexample; missing boundary flux and Komar terms. Stationary nonmaximal slice alters equation; circular axial shift ensures maximal. Ergosphere irrelevant: N positive lapse, not norm of ξ. Extremality excluded (F_R→0 there). Integrated curvature may mean large volume, not pointwise spacetime curvature divergence. No stability, existence, or unrestricted horizon inference. Prior work Meinel CQG 23 (2006) DOI 10.1088/0264-9381/23/4/016 (rigidly rotating perfect fluid extremal limit); Lemos-Zaslavskii arXiv:0901.3860 (rotating quasiblack-hole Komar limit); Ames, Andréasson, Logg arXiv:1803.11224 (numerical toroidal Vlasov extreme Kerr); DOI 10.1088/1361-6382/ad29e7 review of stationary axisymmetric EV. Finite-radius inequalities use standard identities and explicitly quantify geometry/density even under counterrotation. Not exhaustive novelty review. Script checks algebra and sample asymptotics only.
