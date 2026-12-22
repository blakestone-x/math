# Exact all-p random completion of five-edge broom (core path degrees 3,2,2)
Source has two direct leaves at one end of its nonleaf core path of length2, and one pendant leaf at other end. Distinct from Y(2,2,1) where core center degree3. Completes all six unlabeled five-edge trees with 1801/1804/1807/1809 and known star (all paths already established previously). Primary ZWZ arXiv:2612.25514v1 Conj6.1; standalone finite new candidate. Cold audit requested, external novelty provisional.

Use ρ=EW, β=1−ρ, R=ρβ, f=d_W−ρ, V=Ef²≤R/2, μ3=Ef³, μ4=Ef⁴. ANOVA W=ρ+f_x+f_y+Z rowzero. Z on centered functions self-adjoint norm ≤1/2 by sign-split inequality (P6 1801), so spectral λ∈[−1/2,1/2]. Define z=Zf, g=f²−V, I=<f,Zf>, K=<f,Z²f>, J=<g,Zf>, L2=<g,Z²f>. Define C=1+q+q²+q³+q⁴, A=q⁴−Cρ, B=pq³+2q⁴ρ−Cρ², E=p²q²+3pq³ρ+3q⁴ρ²−Cρ³, h=(p+qρ)^5−ρ⁵.
Tree density t=<Wd²,Wd>. In constants⊕mean-zero block decomposition Wd=(ρ²+V,ρ f+Zf), Wd²=(ρ³+3ρV+μ3,(ρ²+V)f+2ρ Zf+Zg). Exact inner product
 t=ρ⁵+5ρ³V+4ρV²+ρ²μ3+Vμ3+3ρ²I+VI+2ρK+ρJ+L2.
Completion scales f,Z by q, V q², μ3 q³, I q³,K q⁴,J q⁴,L2 q⁵. Hence normalized defect
 (Ψ−h)/p=5E V+4A V²+Bμ3−CVμ3+(3B−CV)I+2AK+AJ−CL2.
Last cross term AJ−CL2=<g,Z(A−CZ)f>. Young with α=C/4:
 AJ−CL2≤(C/8)||g||²+(2/C)||Z(A−CZ)f||².
Pointwise f²(f+ρ)(β−f)≥0 gives μ4≤(1−2ρ)μ3+R V, so ||g||²≤V[R+(1−2ρ)t−V], t=μ3/V∈[−ρ,β] when V>0. The spectral law of Z weighted f/√V then gives
 (Ψ−h)/(pV)≤E_spectral G(V,t,λ),
 G=5E+4AV+(B−CV)t+(3B−CV)λ+2Aλ²+(2/C)λ²(A−Cλ)²+(C/8)[R+(1−2ρ)t−V].
This is affine independently in V∈[0,R/2] and t∈[−ρ,β] (bilinear term Vt included, maxima still at rectangle corners). Thus upper bound by max over four modes V=0,R/2 and t=−ρ,β, with spectral λ∈[−1/2,1/2]. Defect ≤R/2 max(0,sup G) or strict negative for V>0 if all G<0.

Exact checker random-completion-broom5-checker-1810.js. Let z=q^(1/4)∈[7/12,1] (notation z here scalar, not earlier Zf), N=1+z+z²+z³, D=N+z⁴, H=h/p, Δ=N⁴−D⁴H. For each of four modes multiply G by 16C to polynomial K, using V2=2V=0 or R:
 K=80CE+32CA V2 +8C(2B−CV2)t+8C(6B−CV2)λ+32CAλ²+32λ²(A−Cλ)²+C²[2R+2(1−2ρ)t−V2].
Check every (z,ρ,λ) box either K<0 or P=32CΔ−D⁴ R K>0. Exact rational Bernstein substitution z=(7+5u)/12,ρ=v,λ=w−1/2, factorial common scales, midpoint subdivision. For modes (t=β,−ρ at V2=0, then β,−ρ at V2=R), nodes7,21,1,13 respectively; negative K leaves1,1,0,2; positive gap leaves3,10,1,5; max depths2,8,0,5; zero failures. Strict coefficient signs cover closed domains. Thus if V>0 strict scalar deficit, otherwise graphon regular and unique scalar maximizing density. For q≤(7/12)^4 use universal finite entropy inequality mq≤(1−q)^{m−1}, m=5 (1759 §3 and 1804 exact cutoff). Full all q.

This plus audited earlier all paths/stars and the other four finite-shape modules establishes full exact ZWZ for every tree with at most five edges, conditional on fresh independent audits of nonpath modules.