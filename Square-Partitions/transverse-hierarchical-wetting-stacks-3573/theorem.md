# Analytic wetting stacks with genuinely transverse tension variation

**Theorem (ordered graph ray).** Let 0,…,m be labels and let u_1≤…≤u_m be Lipschitz graph heights on (0,r), in a cone with interval vertical sections containing |y|≤a x for some a>0. Suppose u_i=o(x) and ess sup_(0,t)|u_i'|→0 for every i. Write S(v)=sqrt(1+v²). For each a<b let σ_ab(x,y)>0 be analytic on an open disk centered at (0,0), and assume the pairwise prices form a metric at each point of the disk. Let ρ(x,y)>0 be real analytic there, G(x,y)=∫_0^y ρ(x,s) ds, and Δ_i constant pressure jumps. An actual jump associated with a maximal coincident block B={a+1,…,b} of thresholds at y_B contributes σ_ab(x,y_B)S(y_B'). The pressure-adjusted graph energy has density the sum of these actual jumps minus Σ_i Δ_i G(x,u_i). Assume compactly supported ordered Lipschitz edits in the cone satisfy E(u)≤E(v)+C(Σ_i∫|u_i−v_i|)², using the energy difference on the edit interval.

For each k and each a<k<b put T_{a,k,b}=σ_ak+σ_kb−σ_ab. For a fixed cut k assume either every T_{a,k,b} is identically zero, or every such defect has the same finite positive total Taylor degree ν_k at (0,0), and its homogeneous leading polynomial is strictly positive at (1,0). Assume distinct ν_k for active cuts. Put λ_i=σ_{i−1,i}(0,0), and require strict descent in i of the effective normalized forces

    (ρ(0,0)Δ_i − ∂_y σ_{i−1,i}(0,0))/λ_i .

Then on some shorter ray each gap is either everywhere zero or everywhere positive, and each resulting graph is the restriction of a real-analytic germ across the tip. No equal-exterior-pressure requirement is imposed. The hypotheses are on the extracted graph problem; the theorem does not assert existence of such graph coordinates for arbitrary cluster minimizers.

## Local defect and pressure estimates

Each defect vanishes at the origin and is nonnegative on a two-sided disk by the metric inequalities. Consequently its first derivatives at (0,0) vanish. Hence the frozen price and its transverse derivative both add over any ordered block:
σ_ab(0,0)=Σ_{a<i≤b} λ_i and ∂_yσ_ab(0,0)=Σ_{a<i≤b}∂_yσ_{i−1,i}(0,0). A nonzero defect evaluated at any height Y=o(x) is x^ν_k times its leading coefficient at (1,0) plus o(x^ν_k), uniformly on any strip |Y|≤x ε(x) with ε→0. This is Taylor's formula, evaluating the homogeneous term at (1,Y/x); there are only finitely many triples. In particular, a defect of a subordinate cut is o of the dominant cut defect even when each is evaluated at a different graph height in the strip. Merely knowing the x-axis orders without the total-degree hypothesis would not imply this assertion.

## Pooling a positive excursion

Contract previously settled permanently coincident cuts into contiguous blocks and separate at permanently open cuts. Within a remaining segment choose an unresolved cut k of least active order, or any cut if all residual defects vanish identically. Let A, B be its adjacent contracted blocks with heights y≤z, and set h=z−y. On any component J of {h>0} with both endpoints interior to a sufficiently short ray, set

    a=σ_A(x,y), b=σ_B(x,z), θ=a/(a+b), w=θ y+(1−θ) z.

Replace all thresholds in A∪B by w on J. This fits the cone by its interval sections, preserves order and fixes endpoint traces. At a.e. x where other graphs coincide with y or z, their slopes agree with y' or z' by the zero-level derivative property of Lipschitz functions. Since y<w<z on J, the only detached interfaces are the possible coincident left run L beside A and right run R beside B. The primitive reference count treats L,A,B,R separately at the old heights. Relative to it the original cost subtracts D_L(x,y)S(p)+D_R(x,z)S(q) for p=y', q=z'; the new cost moves only the A and B contributions to w and subtracts D(x,w)S(w'), where D=σ_A+σ_B−σ_{A∪B} and D_L,D_R are the left/right ordered triangle defects, zero if absent. Thus the exact geometric gain is

    a S(p)+b S(q)−(a+b)S(w')
    +[a+b−σ_A(x,w)−σ_B(x,w)]S(w')
    +D(x,w) S(w')−D_L(x,y) S(p)−D_R(x,z) S(q).

The latter three defect terms sum nonnegatively for small x. Indeed possible detached cuts are other unresolved cuts in the same segment (settled open cannot coincide and settled closed were contracted); they have higher order or zero, and slopes are bounded, while S(w')≥1. If no active cuts remain then all three defects vanish.

All price functions have bounded first derivatives, all graph slopes are bounded and prices are bounded below, so θ is Lipschitz on the ray with bounded a.e. derivative. We have w'=θp+(1−θ)q−θ'h. The first three terms aS(p)+bS(q)−(a+b)S(w') are at least c|p−q|²−o(1)h, uniformly on the short ray. Strong convexity gives the positive term using θp+(1−θ)q, and the derivative error is o(1)h because both intermediate slopes tend to zero and S'(0)=0. For the additional transverse price term, the mean-value estimate gives, uniformly as x→0,

    [a+b−σ_A(x,w)−σ_B(x,w)] S(w')
    = h[−(1−θ)∂_yσ_A(0,0)+θ ∂_yσ_B(0,0)] + o(h).

The pressure part of old-minus-new energy is

    Δ_A [G(x,w)−G(x,y)] + Δ_B [G(x,w)−G(x,z)]
    = ρ(0,0) h[(1−θ)Δ_A−θ Δ_B]+o(h),

where Δ_A and Δ_B are sums of their constituent jumps. At x=0 their sum after dividing by h is (λ_A λ_B/(λ_A+λ_B)) times the difference of the normalized block forces, strictly positive: the block forces are positively weighted averages of the strictly decreasing individual forces on disjoint successive blocks. The positive margin is uniform over finitely many A,B and absorbs the o(1)h terms. The pooling edit therefore gains at least c∫_J |h'|². Its L¹ edit size is at most m∫_J h, so the required quadratic repair costs at most C m²|J|³∫_J|h'|² by the zero endpoint traces and Cauchy–Schwarz. For small enough r this contradicts quasi-minimality. The computation allows simultaneous left and right detaches along arbitrary contact sets and does not assume they are locally finite.

With no such bounded component the selected gap is identically zero or strictly positive on a possibly smaller ray: the only potential positive components can reach one end, at most one each. Mark the cut settled and repeat at most m−1 times, shrinking the ray. Each comparison is an edit with support a positive distance from the ray's endpoints, and the genuine energy differences were used rather than the arithmetic reference alone.

## Analytic branches

After settlement, separated blocks permit ordinary compact branch variations on the ray, because on compact subintervals there is a positive gap to adjacent blocks; the cone condition is automatic sufficiently close to the tip. The quadratic repair has zero first variation. The block equation is
P=σ_B(x,u_B)u_B'/S(u_B'),  P'=∂_yσ_B(x,u_B) S(u_B')−ρ(x,u_B)Δ_B
in distributions. Its right side is bounded, so P is locally Lipschitz and extends continuously down to 0 with P(0)=0 by the slope assumption. Also u_B(0)=0. Inverting velocity gives the analytic first-order system near (x,u_B,P)=(0,0,0),

    u_B'=P/sqrt(σ_B²−P²),
    P'=∂_yσ_B · σ_B/sqrt(σ_B²−P²) − ρ Δ_B.

The distributions give an absolutely continuous integral solution. Analytic ODE existence and local uniqueness identify it with the analytic germ extending through the tip.

## Nontrivial metric example and surface scope

Take σ_ab=Σ_{a<i≤b}(1+i y) − Σ_{a<k<b} ε_k (x²+y²)^k with ε_k>0, ρ=1 and every Δ_i=0. Its ordered triangle defects are precisely ε_k(x²+y²)^k, of distinct total degrees and positive axial coefficients. Other triangle inequalities have positive frozen slack, and each price remains positive on a small disk. The effective normalized forces are −i even though all pressures are equal. The adjacent tension ratios vary in y, so this is not a common-factor or an x-only case. More generally the graph formulation includes weights on an analytic surface in an analytic isothermal chart: multiply physical jump prices by the positive conformal length factor and the volume density by its square. Apply the stated metric, Taylor and force tests to those coordinate prices and density.

The closest project comparator is [3570](https://github.com/blakestone-x/math/tree/9a13b065ada231eee87a045463ee705dea128a2d/Square-Partitions/hierarchical-nonpersistent-wetting-stacks-3570), with x-only tensions and ordinary pressure-order condition. The transverse forces and valuation estimates above are additional. [Savin–Yu](https://arxiv.org/abs/2109.10182) study an ordered planar membrane system without these discrete metric-defect swaps; no novelty priority or claim about unrestricted surface-cluster regularity is made.
