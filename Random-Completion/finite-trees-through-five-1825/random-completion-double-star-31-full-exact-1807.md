# Exact all-p random completion of unbalanced five-edge double star (3,1)
Core endpoints of degrees 4 and 2. ZWZ Conj6.1 finite case, primary arXiv:2612.25514v1. Cold audit requested. Pure analytic moment inequality and exact trivariate Bernstein certificate (230 total nodes, no numerical optimization).

Use same notation as balanced double-star 1804: ρ=EW, β=1−ρ, R=ρβ, f=d−ρ, V=Ef²≤R/2, μ_j=E f^j, W ANOVA ρ+f_x+f_y+Z, ||Z||HS²≤R−2V. C=1+q+q²+q³+q⁴, A=q⁴−Cρ, B=pq³+2q⁴ρ−Cρ², E=p²q²+3pq³ρ+3q⁴ρ²−Cρ³, h(ρ)=(p+qρ)^5−ρ⁵. Let a=A/C,b=B/C,d0=E/C.
Tree density t=∫ W d_x³ d_y=ρ E d^4+V E d³+<g3,Zf>, where g3=d³−E d³=3ρ² f+3ρ(f²−V)+f³−μ3. Expanding:
 t=ρ⁵+7ρ³V+4ρ²μ3+ρμ4+3ρV²+μ3 V+<g3,Zf>.
Completion centered scaling f,Z→qf,qZ gives
 (Ψ−h)/p=7E V+4Bμ3+Aμ4+3AV²−C μ3 V+<g,Zf>,
 g=3Bf+3A(f²−V)−C(f³−μ3).
Cauchy and Young with α=2/(3C):
 <g,Zf>≤(3C/4)(R−2V)V+||g||²/(3C)
 ≤(3C/4)(R−2V)V+(C/3)E[f²(3b+3a f−f²)²].
For V>0 let spectral-like degree law weighted f²/V, expectation E_*. Then
 (Ψ−h)/(p C V)≤7d0+3aV+3(R−2V)/4+E_*F(f),
 F(t)=(4b−V)t+a t²+(3b+3a t−t²)²/3.
For t∈[L,U]=[−ρ,β], chord ℓ(t)=F(L)+(F(U)−F(L))(t−L) (interval length1). Exact quartic factorization ℓ−F=(t−L)(U−t)Q(t), where, writing D0=L+U=1−2ρ,
 Q(t)=F2+F3(t+D0)+F4(t²+D0 t+L²+LU+U²),
 F2=a+3a²−2b, F3=−2a, F4=1/3.
Global quadratic minimum by completing square is
 Qmin=2ρ a−2b+1/4−2R/3=1/4−2R/3−2q³(p+qρ)/C.
Hence F(t)≤max(F(L),F(U))+γ/4, γ=max(0,−Qmin), because (t−L)(U−t)≤1/4. No additional constraints on weighted degree moments necessary.

Parametrize V=R w/2, 0≤w≤1, z=q^(1/4)∈[7/12,1]. As before N=1+z+z²+z³, D=N+z⁴, H=h/p, scalar Λ/p=N⁴/D⁴, Δ=N⁴−D⁴H. It suffices to check four modes: t=L or U, γ=0 or (2R/3+2q³(p+qρ)/C−1/4), taking maximum. Multiply bound on normalized defect G=(Ψ−h)/(pV) by 48C to clear denominators:
 K=336CE+72CA Rw+36C² R(1−w)+192CB t−24C²Rw t+48CA t²+16(3B+3At−Ct²)²,
 plus gamma-mode increment 8C²R+24Cq³(p+qρ)−3C².
Then Ψ/p≤H+RwK/(96C) for the maximizing mode. Either K<0 (strict for irregular V>0) or gap polynomial P=96CΔ−D⁴RwK>0 certifies strict scalar gap.
Exact checker random-completion-double-star-31-checker-1807.js uses z=(7+5u)/12, ρ=v, w=t', rational to Bernstein conversion with degree factorial scaling; exact midpoint de Casteljau subdivisions. For four modes in order t=β,-ρ without gamma, then β,-ρ with gamma, nodes43,67,43,77, negative leaves11,16,11,18, positive leaves11,18,11,21, max depths11,14,11,14, zero failures. Thus every closed box strict K<0 or P>0, no numerical error. V=0 regular; scalar maximizing degree unique.
For q≤(7/12)^4 use universal finite entropy theorem mq≤(1−q)^{m−1} (1759 §3 proof), m=5 endpoint verified by exact integer inequality in 1804. Full all p.