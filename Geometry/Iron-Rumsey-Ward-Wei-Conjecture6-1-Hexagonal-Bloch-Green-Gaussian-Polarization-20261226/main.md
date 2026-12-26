# Hexagonal lattice maximizes the least Bloch Green regular part: affirmative Iron–Rumsey–Ward–Wei Conjecture 6.1 via Gaussian polarization

**Status: Independently internally mathematically audited.** External expert review and novelty remain unconfirmed. Frozen pre-publication proof SHA256: `68a5dd3f4c56de52d66f9a0e7c6245cd723f669d76572e74859f7cb967ce98a4` (status/attribution edits below).

Internally audited prior-derived application, 26 Dec 2026. Original source D. Iron, J. Rumsey, M. J. Ward, J. Wei, Logarithmic Expansions and the Stability of Periodic Patterns of Localized Spots for Reaction-Diffusion Systems in R², arXiv:1312.2057v1 (2013), https://arxiv.org/pdf/1312.2057, §6 Eqs (6.1),(6.2), §6.1 Conj6.1 printed p37. It conjectures that at fixed primitive-cell area the minimum of the regular part of the Laplacian Bloch Green function over nontrivial real Bloch vectors is largest for the hexagonal lattice. Principal Results 3.2, 4.2 and 5.1 respectively optimize this number, or positive multiples of it minus positive multiples of the regular part of the periodic neutral Green function. Source numerical Table2 for hexagonal lattice lists −0.079124 and −0.21027 for the two regular parts. S. Luo, C. Wang, J. Wei, On the regular part of Bloch Green's function for the Laplacian: analytical formula and critical points, Anal.Math.Phys.11 (2021), https://personal.math.ubc.ca/~jcwei/BlochGreen-2020-11-05.pdf, Thm1.5 gives a strict local saddle at hexagonal lattice; not global conjecture proof. We give a direct application of the **prior** major Gaussian theta comparison due to L. Bétermin, M. Faulhuber, S. Steinerberger, A variational principle for Gaussian lattice sums, arXiv:2110.06008v2 (5 Oct 2026), https://arxiv.org/pdf/2110.06008, Theorem2.1, with Baernstein and Montgomery classical inputs. No novelty claimed for underlying theta theorem. Conventional source-title and cross-author queries, exact Bloch Green/Faulhuber/Steinerberger and polarization phrases found no direct global result; repo exact source IDs zero matches, provisional only. 

## 1. Theorem and proof

Fix area A>0 and full-rank Bravais lattice Λ⊂R² of covolume A. Write Λ*={q:q·l∈Z for all l∈Λ}. For k∈R²/(2πΛ*) nonzero and m≥0 let G_{Λ,k,m} be the twisted Green function of −Δ+m² with source at origin in one cell and quasiperiodicity G(x+l)=e^(−ik·l)G(x). When m>0 allow k=0 as well. Set
R_{Λ,k,m}=lim_{x→0}(G_{Λ,k,m}(x)+(2π)^−1 log|x|),
B_m(Λ)=min_k R_{Λ,k,m}
where k spans these admissible classes. For m=0 this is exactly the original source regular part and minimum (the reciprocal zero vector is excluded or assigned +∞). Then B_m(Λ) is strictly maximized, uniquely up to Euclidean congruence, by hexagonal Λ_h of covolume A, for *every* m≥0. At Λ_h one minimizing k satisfies k·e1=2π/3, k·e2=−2π/3 modulo 2π for a positive equal-length 60° basis e1,e2. The opposite sign also minimizes. We do not need to classify all minimizing vectors of other lattices.

Define twisted heat kernel from the source:
K_{Λ,k}(t,x)=(4πt)^−1∑_{l∈Λ} exp(−|x+l|²/(4t)) e^{ik·l}.
Poisson summation gives
K_{Λ,k}(t,x)=A^−1∑_{q∈Λ*} exp(−t|2πq−k|²)e^{i(2πq−k)·x}.
The first series proves the exact twisted boundary phase and local free-space heat singularity; the second proves diagonal positivity, exponential decay as t→∞ when the twist is nontrivial, and heat equation. The Green function is ∫_0^∞ e^(−m²t)K(t,x)dt for x away from lattice points. On testing with smooth twist-compatible functions, integrating the heat equation identifies its resolvent (−Δ+m²)^−1; uniqueness follows since all eigenvalues |2πq−k|²+m² are positive under the stated admissibility. At small t, uniformly for |x|≤half nearest lattice distance, the nonzero direct-lattice terms are bounded by C_Λ t^−1 e^(−c_Λ/t), by lattice-point counting. Large t is exponentially bounded in a neighborhood of x=0 by the absolute reciprocal series times e^(−m²t). The free part ∫_0^1(4πt)^−1 exp(−|x|²/(4t))dt equals (4π)^−1∫_{|x|²/4}^∞e^(−u)du/u and hence its regular part is C0=(log4−γ_E)/(4π). Subtract this same free kernel for all lattices; the factor e^(−m²t)−1=O(t) has integrable quotient near zero. Dominated convergence gives
R_{Λ,k,m}=C0+∫_0^1[e^(−m²t)K_{Λ,k}(t,0)−1/(4πt)]dt+∫_1^∞e^(−m²t)K_{Λ,k}(t,0)dt.  (1)
One could choose any common positive cutoff instead of 1. Continuity in k away from excluded zero follows uniform exponential reciprocal bound near each admissible point; for m=0 as k→0 the q=0 reciprocal term contributes A^−1 e^(−|k|²)/|k|² to the last integral, while the first is uniformly bounded in k by direct-lattice representation. Thus R→+∞ and minimum attained; for m>0 compactness and continuity suffice.

Now apply the exact stronger form of Gaussian polarization, NOT merely comparison of separately minimized theta values. Write L=A^−1/2Λ, covolume one. The BFS Theorem2.1 says there is a point b_L, independent of α>0, such that
∑_{v∈L}e^(−πα|v|²)e^(2π i det(v,b_L))
≤∑_{v∈L_h}e^(−πα|v|²)e^(2π i det(v,b_h)),
strict for nonhexagonal L for every α>0. Its explicit reduced upper-triangular basis M=y^−1/2[[1,x],[0,y]], 0≤x≤1/2,x²+y²≥1, has b_L=M(b1,b2), b1=[x+4(1−x)y²]/(8y²), b2=(4y²−1)/(8y²); b_h coordinates (1/3,1/3). In particular b_L is not a lattice point, since b2∈[1/3,1/2) for y²≥3/4. Reflection of lattice causes no issue (conjugate phase, real diagonal). Choose k_L so that k_L·l=2π det(l/√A,b_L). Take α=A/(4πt). Directly from K formula,
K_{Λ,k_L}(t,0)≤K_{Λ_h,k_h}(t,0) for every t>0, strict except for hexagonal. (2)
The hexagonal b_h is a deep hole. Baernstein's theorem, as cited in BFS §2.1 and Figure2, implies it minimizes the shifted Gaussian sum on the hexagonal lattice for every scale. Symplectic Poisson summation on determinant-one lattices (BFS Eq2.8, or ordinary Poisson plus quarter turn) implies it also minimizes the charged theta diagonal for every scale. Equivalently use reciprocal representation and the fact Λ_h* is a rotated rescaled hexagonal lattice: k_h/(2π) is a deep hole of Λ_h*. Thus
K_{Λ_h,k_h}(t,0)=min_k K_{Λ_h,k}(t,0) simultaneously for all t>0. (3)
This common optimizing point is essential; interchanging unrelated minimum and integral would be invalid.

Subtract Eq(1) between fixed-area lattices, whose local free singularities and C0 cancel. By (2) the difference R_{Λ_h,k_h,m}−R_{Λ,k_L,m} is integral of a strictly positive continuous diagonal difference times e^(−m²t) for nonhexagonal Λ. It is finite by the short- and long-time bounds. By (3) the left hexagonal R is its minimum over k. Since B_m(Λ)≤R_{Λ,k_L,m}, the strict assertion follows. The massless result proves the exact source Conj6.1, as a prior-derived geometric application. The argument also works for any common nonnegative heat-integral weighting provided the same small-time renormalization, finite admissible integrals and weight positive on a positive-measure set, but no more general operator statement is needed.

## 2. The exact relation between optimal hexagonal twisted and periodic constants

For massless neutral periodic source set K_{Λ,0}=K_p, and define G_p=∫_0^∞(K_p(t,x)−A^−1)dt, of cell mean zero and satisfying −ΔG_p=δ_0−A^−1. It is the source G0p of Eq3.6; its regular part P(Λ) equals
C0+∫_0^1[K_p(t,0)−A^−1−(4πt)^−1]dt+∫_1^∞[K_p(t,0)−A^−1]dt. (4)
Montgomery 1988 (as also cited BFS p1) says unshifted Gaussian sum at fixed covolume uniquely minimized by hexagonal for every positive scale. Therefore K_p(t,0) ≥ K_{p,h}(t,0) at all times, with strict inequality for nonhexagonal. Subtract (4), proving independently that P(Λ) is strictly minimized by hexagonal at fixed A.

More explicitly at the optimal hexagonal k_h, in basis e1,e2 the complex phase real part equals 1 when n1−n2≡0 mod3 and −1/2 otherwise. The kernel sublattice {n1 e1+n2 e2:n1−n2≡0 mod3} has basis e1+e2, −e1+2e2 (index3 determinant3), both length √3|e1| and angle60°. Hence a rotation of √3Λ_h. By pairing l and −l and grouping phases in the direct heat sum,
K_{h,k_h}(t,0)=(1/2)[K_{p,h}(t/3,0)−K_{p,h}(t,0)].
Subtract the periodic zero mode, write F(t)=K_{p,h}(t,0)−1/A, and J(ε)=∫_ε^∞ F(t)dt. Then
∫_ε^∞ K_{h,k_h}(t,0)dt = (3/2)J(ε/3)−(1/2)J(ε).
For ε↓0, J(ε)=(4π)^−1 log(1/ε)+P(Λ_h)−C0+o(1) from (4). Using the same cutoff renormalization in (1) yields the exact identity
B_0(Λ_h) = P(Λ_h) + 3 log 3/(8π). (5)
The difference ≈0.131137 agrees with original Table2 numerical values. This identity is independent of the fixed cell area; simultaneous dilation shifts both regular constants by the same constant. It is an elementary hexagonal sublattice consequence, no separate priority claim.

## 3. Consequences for the exact source optimization

Principal Result3.2 states objective K_s=B_0; its global maximizer is hexagonal. Principal Result4.2 Eq4.37 gives K_gm=4π B_0−2π P; both terms now separately uniquely optimized by hexagonal. Principal Result5.1 Eq5.28 gives K_gs=πμ B_0−2πP with μ=2πD0/A>0; again exact same maximizer. This confirms global optimization of all three *source reduced asymptotic objectives* rather than validating physical spot dynamics or proving the independent formal spectral asymptotics §7 flags as open, a finite-ε optimum, or Hopf threshold. Original paper had numerical evidence and noted the periodic regular-part minimization prior; our proof connects the later Gaussian polarization result to the still-discussed twisted regular-part conjecture and exact constants. No priority claim, no external acceptance.
