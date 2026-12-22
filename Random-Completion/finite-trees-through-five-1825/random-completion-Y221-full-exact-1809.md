# Exact all-p random completion of the five-edge Y(2,2,1)
Source central vertex degree3 with two length-two arms and one direct pendant leaf. This is the depth-two shape among the two six-vertex trees with degree sequence 3,2,2,1,1,1. Primary ZWZ arXiv:2612.25514v1 Conj6.1. Cold audit requested, novelty provisional.

Use ρ=EW, β=1−ρ, R=ρβ, f=d_W−ρ, V=Ef²≤R/2, μ3=Ef³; ANOVA W=ρ+f_x+f_y+Z rowzero, HS²≤R−2V. Put z=Zf, I=E f z, K=E z², J=E f² z, M=E f z². As in 1804 define C=1+q+q²+q³+q⁴, A=q⁴−Cρ, B=pq³+2q⁴ρ−Cρ², E=p²q²+3pq³ρ+3q⁴ρ²−Cρ³, h=(p+qρ)^5−ρ⁵.
Density t=E[d(Wd)^2], Wd=ρ²+V+ρ f+z. Exact expand
 t=ρ⁵+5ρ³V+3ρV²+4ρ² I+2VI+ρ K+ρ² μ3+2ρ J+M.
Completion centered scaling f→qf, z→q²z; normalize by p:
 (Ψ−h)/p=5E V+3AV²+4BI−2CVI+AK+Bμ3+2AJ−CM.
Group AK−CM=E[(A−Cf)z²]=E[(q⁴−C d)z²]≤q⁴||z||²≤q⁴(R−2V)V. Other z terms are <g,z> with g=(4B−2CV)f+2A(f²−V). Young Cauchy with α=1/(3C) gives
 <g,z>≤(3C/2)||z||²+||g||²/(6C)
 ≤(3C/2)(R−2V)V+E[f²(4B−2CV+2A f)^2]/(6C).
For V>0 divide by V; weighted f² law on [-ρ,β] has convex quadratic integrand B t+(4B−2CV+2A t)^2/(6C), maximum at endpoints t=−ρ,β. Hence normalized correction ≤ max endpoint G,
 G=5E+3AV+B t+(q⁴+3C/2)(R−2V)+(4B−2CV+2At)^2/(6C).
Parametrize V=Rw/2, 0≤w≤1. Multiply 6C:
 K=30CE+9CA Rw+6CB t+(6Cq⁴+9C²)R(1−w)+(4B−CRw+2At)^2.
Then gain/p≤H+Rw K/(12C) for maximizing endpoint, H=h/p.

Exact checker random-completion-Y221-checker-1809.js: z=q^(1/4)∈[7/12,1], N=1+z+z²+z³,D=N+z⁴, Δ=N⁴−D⁴H; verify either K<0 or P=12CΔ−D⁴RwK>0. Both endpoints checked on whole product domain z,ρ,w via exact rational Bernstein conversion with z=(7+5u)/12, ρ=v,w=t', factorial common scales, midpoint de Casteljau integer subdivision. Endpoint β: 203 nodes,49 negative leaves,53 positive gap leaves, max depth20; endpoint −ρ: 103 nodes,28 negative leaves,24 positive gap leaves,max depth14. Zero failures, all strict. Thus irregular V>0 strict below scalar max. V=0 regular, unique maximizing density.
For q≤(7/12)^4 universal small-q entropy criterion mq≤(1−q)^{m−1} (1759 §3, rational cutoff check 1804) applies. Full all q.