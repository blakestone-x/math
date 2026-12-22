# General two-sided tilted kernel heat, endpoint entrance and overshoot exit flux

Public component of the general exact stationary speed theorem. Assumptions and notation as in [theorem.md](theorem.md). Independent internal audit passed.

## 1. General two-sided kernel inputs (quantitative rates)

All-time tilted heat bound of upward kernel §1 applies unchanged to any finite centered support p0>0,gcd1: under small exponential tilt, characteristic |φ_q(u)|≤e^-c u² on [-π,π] uniformly q, since unique modulus1 at u=0 (p0 and gcd), compactness elsewhere. Halfline survival via quadratic exit estimate with overshoot ≤max(R+,R−); middle unrestricted sup and both-end survival under tilted and dual law yield point bound
 \[
 C(d_x+1)(d_y+1)(t+1)^{-3/2}(1+|x-y|/\sqrt{t+1})² e^{-c(x-y)^2/(t+1)}.
 \]
For opposite-wall distance~L optimize to C(d_x+1)(d_y+1)/L³; one-ended separated point bound C(d_x+1)/L². Upper Green at gap d≤H−x: force one fixed positive step; either immediate upper hit, or gambler optional on (y,H) gives probability upper before return to≤y ≥c/(d+R_+), so integrated visits≤C(d+1). Lower analog for dual. No exact upper hit required here.

KMT general compact interior killed LLT (5) from previous proof: reserve final \(r=\lfloor L^{8/5}\rfloor\) free steps, both-boundary final escape then interior target separated cδL cost exp(−cδ²L²/r), negligible when δ any inverse polylog. Original confined test coupled BM with survival mismatch O(ln L/L) (inner/outer analytic BM survival), test via Gaussian local CLT derivative O(1/r) and error O(1/r), so absolute point error O(L^-8/5 ln L) at difftime t∼bL², target distance≥δL. Works all starting sites, forward or reverse, no step skipfree. Short-block polynomial point lower by finite chaining of compact interior local LLT bands and gambler boundary escape (previous short-block lemma proof explicitly allowed overshoots on both sides), and near-wall fixed-gap return ≥c(t+1)^-3/2 from three-block split.

**Exact quantitative near-wall entrance using renewal V.** Consider either walk killed below0, harmonic \(V(d)=d+E O_d=d+c_{\rm wall}+O(e^{-c'd})\) on d>0 with V=0 below (appropriate descending ladder). Fix starting gap j in a finite positive range. Stop at ≤0 or ≥m, m=floor L^.6. Optional harmonic gives \(P(\mathrm{inward})=V(j)/(m+O(1))\), overshoot bounded. E exit time≤C(j+1)m via centered quadratic optional and bounded overshoot; probability of τ>L^1.6 ≤C(j+1)L^-1, relative O(L^-.4) to inward. At early inward hit y=m+O(1), remaining t−τ∼bL². Bulk-target LCLT error O(L^-1.6 ln L) relative to principal m/L²=L^-1.4 is O(L^-.2 ln L); Brownian Taylor at starting y/L~L^-.4, time shift≤L^-.4, yields uniform \(L² p_{t-\tau}(y,z)/m=\partial_x p_b^{BM}(0,z/L)+O(L^{-c_0}\mathrm{poly}(l))\) for target z/L in bulk δ-away, any fixed polylog δ. Late inward event contribution kernel ≤C(m+1)/(δL)² (all-time one-side separated bound), normalized L² error O((j+1)m²/(L^1.6 δ²))=O(L^-.4 polylog). Thus
 \[
 L² p_t(j,z)=V(j)\,\partial_x p_b^{BM}(0,z/L)+O(L^{-\eta}\mathrm{poly}(l)),
 \tag{1}
 \]
for fixed j, σ²-Brownian heat, some η>0 (e.g. <.2), uniformly n=t perturb polylog and bulk δ. Same halfline without upper; all y bound L² p_t≤C(j+1) at diffraction. Reflection exchanges upper/lower.

**Actual upper overshoot flux.** Forward Q killed below lower and at/above H; exit at H+o (o=0,..,R_+−1) at time t has probability
 \(h_{t,o}(x)=\sum_{d\ge1} p_{d+o} \,p_{t-1}^{kill}(x,H-d)\),
sum d+o≤R_+. By transpose and (1), each term normalized L²→\(p_{d+o} V_{\rm dual}(d)\) times inward BM derivative upper, arbitrary inverse-polylog error. Here V_dual is harmonic renewal for **reverse** walk distance to upper (equivalent Q killed below0). Set \(\lambda_o=\sum_{d\ge1}p_{d+o}V_{\rm dual}(d)\). The exact sum \(\sum_o\lambda_o=\sigma²/2\) proved by general signed-curvature flux (foundations §5). Thus aggregate upper density same σ²J_{σ²b}(depth/L) as prior. All-time bulk upper exits ≤C δ^-2/L² by one-side heat bound into d fixed, parent near seam z similarly sup≤C(z+1)/(δ L)². No Kemperman needed. This is the exact quantitative new non-skipfree gate.

