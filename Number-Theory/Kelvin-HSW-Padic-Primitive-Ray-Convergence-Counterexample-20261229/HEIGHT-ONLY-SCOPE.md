# Scope clarification: all height-only radii satisfy automatic ray decay under the original assumptions

December 29, 2026. This supplements the existing counterexample and conditional primitive-ray repair; it is not a separate paper.

**Proposition.** In the homogeneous convergence setting of Hussain–Schleischitz–Ward, [Theorem 2.3](https://doi.org/10.1017/S0013091525101284), assume the approximation radius is height-only: Ψ(a)=R_h for h=H(a)=max_i |a_i|, with R_h<1/h. Under (Ip) and convergence of the full sum over nonzero integer tuples, the normalized height radius hR_h tends to zero.

**Proof.** Write σ for the exponent in (Ip), σ<2(d−1). For a fixed small r₀>0 and 0<r<r₀, apply (Ip) with x=r₀/r, y=r. This yields f(r)≥c r^σ with c>0. The shell H(a)=h contains (2h+1)^(n+1)−(2h−1)^(n+1) ≍ h^n tuples. Thus convergence of the original sum implies convergence of Σ_h h^n R_h^β, where β=σ−d+1. Since R_h<1/h, β≤0 is impossible in a nonvacuous convergent case. Hence 0<β<d−1<n (the intrinsic dimension d is at most n), and termwise convergence gives h^(n/β)R_h→0, in particular hR_h→0. For each primitive b, take h=p^kH(b) to obtain p^kΨ(p^k b)=hR_h/H(b)→0. ∎

Consequently, under the other original hypotheses (including p-ray monotonicity), the conditional repair in the existing manuscript applies to the entire height-only class via the published primitive Theorem 2.5(ii), not only conventional powers or radii separately assumed to have scaled decay. This confirms the unrestricted multivariable counterexample does not extend to this height-only class. The shell argument itself uses neither monotonicity nor any primitive-only series, and does not independently establish the analytic primitive theorem.

**Verification:** independent nonauthor analytic checks verified (Ip), the exact shell count, exponent regime including nonvacuity, and the normalized-ray conclusion. Source checked in the final published journal version, Theorem 2.3 and condition (Ip). December 29, 2026 title/DOI/correction searches in the latest 90-day window and earlier literature identified no exact correction; bounded evidence, no priority claim or external approval.
