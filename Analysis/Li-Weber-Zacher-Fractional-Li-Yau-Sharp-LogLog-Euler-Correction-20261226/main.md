# Exact logarithmic-logarithmic and linear corrections to the optimal fractional Li–Yau constant

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `9bd31d97cc74d89880846a811a6e84e6f964dec423637723f84a3ef73d2fead8`. No external review or settled priority.

Internally audited mathematical theorem, 26 December 2026; comprehensive priority provisional.

F. Weber, R. Zacher, *Li–Yau inequalities for general non-local diffusion equations via reduction to the heat kernel*, Math Ann 385 (2023), DOI10.1007/s00208-021-02350-z, arXiv:2012.12974v2, Remark3.4 asks if C_LY(β,d)→d/2 as β↑2. IMPORTANT PRIOR: Huaiqian Li, *The limit of the optimal Li–Yau constant for the fractional heat equation*, arXiv:2609.34700v1, 28 Sep2026, already answers YES in Theorem1.1 and gives d/β<C≤d/β+K_d(2−β)log(e/(2−β)), proves exact maximizer at origin in Lemma2.2 via concavity of subordinated log radial profile, and proves stable tail lower bound retaining factor 2−β in Lemmas2.5–2.6. Directly inspected full prior source, including §3 Eq3.1–3.4; it does not give a log-log asymptotic or linear correction. Do not claim original Remark3.4 solution, origin maximizer or tail proof. Here we establish a distinct sharper two-term correction beyond the classical limit, using those prior results with explicit credit.

**Theorem.** For every fixed integer d≥1, with δ=2−β↓0 and γ_E Euler's constant,
    C_LY(2−δ,d) = d/2 + (d/4) δ [log log(1/δ)+γ_E+1] + o_d(δ).   (1)
In particular C_LY−d/β∼(d/4)δ log log(1/δ), improving Li's upper error order by log(1/δ)/log log(1/δ) and establishing both its exact leading coefficient and the next linear term. Remainder o(δ), not an analytic Taylor expansion. Fixed dimension only.

## 1. Prior radial reduction and bounds

Let Φ_β(x) be time-one stable heat kernel with Fourier transform exp(−|ξ|^β), radial profile F_β(r). Set Ψ_β(r)=log(F_β(0)/F_β(r)), r≥0 (Li's ψ_β(r²)). The Weber–Zacher Eq26 and Li Lemma2.2 give exactly
    C_LY(β,d)=c_{β,d}|S^{d−1}| ∫_0^∞ Ψ_β(r) r^(−1−β) dr,      (2)
    c_{β,d}=2^β Γ((d+β)/2)/(π^(d/2)|Γ(−β/2)|).
Indeed origin maximizes. Li Lemma2.1 gives nonnegative Ψ and concavity of s↦Ψ_β(√s) with value0, via Gaussian subordination log of Laplace transform. Therefore
    0≤Ψ_β(r)≤a_β r²,  a_β=lim_{r↓0} Ψ_β(r)/r².
By the radial Hessian at0 computed by Fourier inversion (or Li Eq2.4 negative subordinator moments),
    a_β=Γ((d+2)/β)/[2d Γ(d/β)].                       (3)
Li Lemma2.6 gives for β∈[1,2), r≥1,
    0≤Ψ_β(r)≤B_d+log(1/δ)+(d+β)log r.               (4)
These are the only nontrivial stable-profile prior estimates used, and we credit their author fully. For clarity exact origin formula also follows because radial profile in squared variable ψ is nonnegative concave subadditive: ψ(|x+h|²)+ψ(|x−h|²)−2ψ(|x|²)≤2[ψ(|x|²+|h|²)−ψ(|x|²)]≤2ψ(|h|²).

## 2. Uniform Gaussian approximation and small radius

Let G(x)=(4π)^(-d/2) exp(−|x|²/4) = Φ_2(x). For every fixed derivative order k≥0 we have
    sup_x |∂^η Φ_β(x)−∂^η G(x)| ≤ C_{d,k} δ,   |η|≤k,  β∈[3/2,2).   (5)
Fourier inversion gives difference ≤(2π)^−d ∫|ξ|^k|e^{−|ξ|^β}−e^{−|ξ|²}| dξ. By mean-value theorem in exponent, bounded by δ times supremum over q∈[3/2,2] of r^q|log r| exp(−r^q) times r^k. For r≥1 the integrand ≤r^{k+2}log r exp(−r^{3/2}); r≤1 ≤r^{k+3/2}|log r|. Both radial integrals finite; include all derivatives ≤k likewise. In particular F_β(0) bounded above and below positive, and on [0,1] the profile is uniformly positive and its logarithm uniformly C⁴. Even radial restriction to a line gives zero odd derivatives at0. Taylor expansion yields
    |Ψ_β(r)−a_β r²|≤C_d r⁴, 0≤r≤1.
For each fixed r, (5) and (3) imply Ψ_β(r)−a_βr²→0. Multiply by r^(-1−β), bounded by C r^(3−β)≤C r when r<1, use dominated convergence to obtain
    ∫_0^1 Ψ_β(r) r^(−1−β)dr = a_β/δ + o_d(1).        (6)
This retains exact linear-order accuracy after multiplying by c_{β,d}=O_d(δ).

Formula (3) independent check: ∂_{x_1}² Φ(0) is −(2π)^−d/d times radial ∫ |ξ|² exp(−|ξ|^β) dξ. Divide −∂²/(2Φ(0)) and apply ∫_0∞r^(s−1)e^−r^β dr=Γ(s/β)/β. Gives a_2=1/4 and analytic dependence near2.

## 3. Intermediate and far radii: sharp transition at 2√log(1/δ)

Write ℓ=log(1/δ)→∞ and R=2√ℓ. Define clipped Gaussian profile b_δ(r)=min(r²/4,ℓ). We prove
    ∫_1^∞ [Ψ_β(r)−b_δ(r)] r^(−1−β)dr →0.          (7)
A uniform lower bound on difference follows from (5) k=0: for all r≥1,
    F_β(r)≤C_d(e^(−r²/4)+δ)≤2 C_d exp(−min(r²/4,ℓ)).
Since F_β(0)≥c_d>0, Ψ_β(r)−b_δ(r)≥−C'_d. At each fixed r≥1 difference tends0 by Gaussian convergence and b_δ(r)=r²/4 eventually. Thus its negative part weighted by r^(-1−β) has integral→0 by dominated convergence (β≥1 and r^-2 integrable). This argument is valid even at/after the moving crossover, with no relative local estimate near tail required.

For positive part on 1≤r≤R, (3) smooth at2 gives |a_β−1/4|≤C_dδ; concavity bound gives Ψ−b≤C_dδ r². Its weighted integral ≤C_dδ(R^δ−1)/δ=C_d(R^δ−1)→0 because δ log R→0. For r≥R use (4): Ψ−b ≤B_d+(d+β)log r. Its positive weighted integral ≤C_d R^-β(1+log R)→0. Together proves (7). In particular exact moving transition need not be modeled pointwise beyond these bounds.

Compute clipped integral exactly:
    ∫_1^∞ b_δ(r)r^(-1−β)dr
      = (R^δ−1)/(4δ)+ ℓ R^-β/β
      = (1/4)log R + 1/8 + o(1)
      = (1/8)log ℓ + (1/4)log2 + 1/8 + o(1).        (8)
Here δ(log R)²→0 bounds exponential Taylor remainder; R²=4ℓ and R^δ→1 make second term R^δ/(4β)→1/8. By (7), true far integral equals (8)+o(1). Combined with (6), entire radial integral equals
    a_β/δ+(1/8)log ℓ+(1/4)log2+1/8+o_d(1).         (9)

## 4. Exact normalization expansion and cancellation

Put D=d/2 and denote digamma by ψ=Γ'/Γ. Since |Γ(−β/2)|=Γ(1−β/2)/(β/2) and Γ(1+δ/2)=(δ/2)Γ(δ/2), define
    K(δ)=c_{2−δ,d}|S^{d−1}|/δ
        =(2−δ)2^(1−δ) Γ(D+1−δ/2)/[Γ(D)Γ(1+δ/2)].
Smooth near δ=0, K(0)=2d. Logarithmic derivative at0 is
    k_1 = K'(0)/K(0)
        = −1/2−log2−ψ(D+1)/2+γ_E/2.                 (10)
Equation (3) yields
    a_(2−δ)=1/4+δ a_1+O_d(δ²),
    a_1=[(d+2)ψ(D+1)−dψ(D)]/16.                    (11)
Using ψ(D+1)−ψ(D)=1/D,
    2d a_1+(d/2)k_1
       = d γ_E/4−(d/2)log2.                        (12)
Explicitly 2d a_1=d[(d+2)ψ(D+1)−dψ(D)]/8; combine −dψ(D+1)/4 term from second piece to obtain d²(ψ(D+1)−ψ(D))/8=d/4, cancelling −d/4. Thus no dimension-dependent digamma remains.

Multiply (9) by δ K(δ) in (2):
    C = K(δ)a_β + δK(δ)[(1/8)logℓ+(1/4)log2+1/8+o(1)].
As δ logℓ→0, cross error O(δ²logℓ)=o(δ). First term is d/2+δ[dγ_E/4−(d/2)log2]+Oδ². Second equals (d/4)δ logℓ+δ[(d/2)log2+d/4]+oδ. Sum cancels log2 and proves (1).

## 5. Significance and priority

Source ID2012.12974 live repository exact search returned no matching packet. Conventional source/Remark3.4/aiXiv/TrueTuring indexed search found Li 2609.34700, so original limit is a PRIOR STOP. Direct primary Li PDF Theorem1.1, Lemmas2.1,2.2,2.5,2.6, and §3 final bounds examined: his rate O(δ log(e/δ)), no occurrence of log log in source search and no two-term coefficient. The present proof explicitly takes his key exact reduction and tail bound as prior, adding uniform Fourier Gaussian approximation, clipped crossover comparison preserving o(1) integral error, and exact gamma derivatives. Further priority incomplete; not claiming source problem first solution. No physical device interpretation or external review claim. No repo edits.