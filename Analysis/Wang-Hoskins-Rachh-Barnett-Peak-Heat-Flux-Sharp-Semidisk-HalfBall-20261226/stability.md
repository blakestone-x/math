# Quantitative eigenfunction stability at the maximal first-mode boundary flux

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [stability-formal-audit.md](stability-formal-audit.md), [stability-geometry-audit.md](stability-geometry-audit.md). Frozen pre-status SHA-256 f255a84fc6056b6789eb2c809db5768fe91209b27ab18a3613144d0c5bad6095. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

**Private companion to the exact global semidisk/half-ball candidate.** This deduction uses the supporting-plane Bessel comparison from the main frozen note. It is not another named source problem, nor a claim about domain distance, higher norms, or measured cooling.

Let Ω⊂Rᵈ be bounded open convex, u the positive first Dirichlet eigenfunction normalized in L², and λ its eigenvalue. Write
g=||∂νu||∞/λ^((d+2)/4), ν=d/2,
j=j_{ν,1}, f(r)=r^(-(d−2)/2)J_ν(r), b=f'(0)=1/[2^ν Γ(ν+1)],
B=∫_{S+}ω_d²dσ=|S^{d−1}|/(2d),
and C_d=b√(2/B)/(j|J_{ν+1}(j)|).
Scale Ω by √λ and normalize its function U(x)=λ^(−d/4)u(x/√λ), zero extended, so ||U||₂=1 and eigenvalue one. At a good boundary point p with inward normal N (the almost-everywhere trace and first-order blowup points from the main proof), write a for its inward derivative after scaling. Choose an orthogonal R with Re_d=N. Define the zero-extended half-ball profile V_{p,R} by
V_{p,R}(p+Rrω)=(C_d/b) f(r)ω_d for 0<r<j, ω_d>0,
and zero elsewhere. This function is the positive normalized first eigenfunction of the aligned half-ball of radius j and eigenvalue one; it is a unit vector in L²(Rᵈ) by the radial and angular Bessel integrals established in the main note.

The projection comparison gives
m_p(r)=∫_{S+} U(p+Rrω)ω_d dσ ≥ (a B/b) f(r), 0<r<j.
Hence, using that f>0 in this range,
⟨U,V_{p,R}⟩=(C_d/b)∫_0^j r^(d−1)f(r)m_p(r)dr
≥(a C_d B/b²)∫_0^j r^(d−1)f(r)²dr
=a/C_d.
The last equality is exactly the normalization
(C_d² B/b²)∫_0^j r^(d−1)f²dr=1.
Consequently
**||U−V_{p,R}||₂² ≤ 2(1−a/C_d).**

To state this at the essential supremum g rather than a fixed point, take a sequence of good boundary points with a_k→g. Compactness of the closed scaled domain and orthogonal group gives a subsequence p_k→p*, R_k→R*. Each plane through p_k normal R_ke_d supports the domain, hence so does the limiting plane. The corresponding V_{p_k,R_k} converge strongly in L² to V_{p*,R*}: translations and orthogonal transformations act strongly continuously on L², or directly use continuity and compact support of the reference profile. It follows that some aligned supporting half-ball profile satisfies
**||U−V_{p*,R*}||₂ ≤ √[2(1−g/C_d)].**
No differentiability at the limiting support point is required. Returning to original coordinates, multiply by λ^(d/4) and use the inverse √λ rescaling; L² distance is unchanged, the comparison half-ball radius is j/√λ and its eigenvalue is λ. In particular, relative peak deficit δ implies L² profile discrepancy at most √(2δ). When δ=0 this recovers the eigenfunction and domain rigidity of the main proof because the positive zero-extended profiles then coincide.

The original source Wang–Hoskins–Rachh–Barnett arXiv:2603.16452 Conjecture 3 is the planar maximization and not this quantitative L² statement. The source half-disk constant/shape and first-variation work are credited in the main note. This companion is a direct consequence of the same proof, not a separate novelty claim. It supplies no Hausdorff, symmetric-difference, uniform-temperature, derivative, or actual heat-flux stability estimate. In particular a small L² difference of eigenfunctions is not itself a quantitative estimate for physical thermal performance.
