# Exact all-p random completion of balanced five-edge double star (2,2)
This is one of six unlabeled trees on six vertices, core two adjacent degree-three vertices. ZWZ Conj6.1 finite case. Primary arXiv:2612.25514v1. Cold audit requested; external novelty provisional. Exact moment bound plus rational Bernstein certificate.

Let ρ=E W, β=1−ρ, f=d_W−ρ, V=E f²≤ρβ/2, μ3=Ef³, μ4=Ef⁴. W ANOVA kernel ρ+f(x)+f(y)+Z; Z rowzero and HS norm ≤s=sqrt(ρβ−2V). Put g2=f²−V. Double star t=∫ W d_x²d_y²; d² centered part 2ρ f+g2, so
 t=ρ⁵+6ρ³V+5ρ V²+2ρ²μ3+2Vμ3+<2ρf+g2,Z(2ρf+g2)>.
For p=1−q, C=1+q+q²+q³+q⁴, A=q⁴−Cρ, B=pq³+2q⁴ρ−Cρ², E=p²q²+3pq³ρ+3q⁴ρ²−Cρ³, h(ρ)=(p+qρ)^5−ρ^5. Completion scales centered degree f and residual Z by q. Exact normalized gain deviation:
 (Ψ−h)/p=6E V+5A V²+2B μ3−2C Vμ3 +4B<f,Zf>+4A<g2,Zf>−C<g2,Zg2>.
Complete square h2=g2−(2A/C)f:
 operator part = (4B+4A²/C)<f,Zf>−C<h2,Zh2>.
First coefficient positive since B+A²/C=p q³+q⁸/C. Thus ≤s[(4B+4A²/C)V + C||h2||²]. Pointwise f²(f+ρ)(β−f)≥0 gives μ4≤(1−2ρ)μ3+ρβ V, so
 ||h2||²≤V[ρβ+4(A/C)²−V+(1−2ρ−4A/C)t], t=μ3/V∈[−ρ,β].
If V=0 regular; if V>0 normalized deviation ≤V(K0+Kt t), with
 K0=6E+5AV+s[4B+8A²/C+C(ρβ−V)],
 Kt=2B−2CV+s[C(1−2ρ)−4A].
It suffices to consider t endpoints β and −ρ (linear). Set R=ρβ, 2V=R−s², 0≤s≤1/2, feasibility R−s²≥0. Let K=2C(K0+Kt t), polynomial:
 K0tilde=12CE+5CA(R−s²)+s[8CB+16A²+C²(R+s²)],
 Kttilde=4CB−2C²(R−s²)+2Cs[C(1−2ρ)−4A],
 K=K0tilde+Kttilde*t.
If K<0 strict scalar deficit; otherwise certify gap H+[(R−s²)K/(4C)]<Λ_5/p where H=h/p.

Exact checker random-completion-double-star-22-checker-1804.js uses z=q^(1/4)∈[7/12,1], N=1+z+z²+z³, D=N+z⁴, Λ_5/p=N⁴/D⁴, Δ=N⁴−D⁴ H. For each endpoint t, P=4CΔ−D⁴(R−s²)K. Certify boxes by all Bernstein coefficients K<0 OR P>0 OR R−s²<0 (infeasible). Rational domain substitutions z=(7+5u)/12, ρ=v, s=w/2, common denominator 12^{deg_z}2^{deg_s} and factorials; exact midpoint de Casteljau integer subdivision. Modes endpoint β and -ρ: nodes815 and123 respectively, negative K leaves159/28, positive gap leaves174/28, infeasible leaves75/6, max depths26/17, zero failures. Strict signs and closed boxes yield exact global bound/equality.
For q≤(7/12)^4=2401/20736, universal low-q theorem mq≤(1−q)^{m−1} applies because at endpoint 5*(2401/20736)≤(18335/20736)^4 (integer check), and LHS increases, RHS decreases. Universal proof self-contained in 1759 §3 (entropy/centered forest expansion). Hence all q, equality iff V=0 and scalar maximizing ρ. No numerical optimization in certificate.