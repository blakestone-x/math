# Exact sign and rearrangement theorem for one-dimensional Fourier thermal rectification

Mathematical manuscript, 2026-12-27 UTC. Full proof for a source-free scalar stationary Fourier bar; two independent internal cold mathematical and source audits passed. No claim of hardware validation or definitive first priority. The all-subinterval quantifier is essential.

## 1. Source and prior

Go and Sen, On the Condition for Thermal Rectification Using Bulk Materials, Journal of Heat Transfer 132 (2010), 124502, DOI 10.1115/1.4002286; author-uploaded full text https://www.researchgate.net/publication/276944552_On_the_Condition_for_Thermal_Rectification_Using_Bulk_Materials. Section 2 establishes separability of position and temperature dependence as sufficient for no rectification; Section 4 discusses why nonseparability is necessary but not sufficient and expresses skepticism that an elegant sufficient condition exists. We do not label this informal discussion a numbered conjecture. We prove a nonperturbative sign condition and its exact converse under explicit stronger universal spatial-subinterval and bias quantifiers. The fixed whole-bar converse is false.

Dames, Solid-State Thermal Rectification With Existing Bulk Materials, DOI 10.1115/1.3089552 (2009), and Zhang–An–Guo–Chen, DOI 10.1103/PhysRevE.102.042106 (2020), develop low-bias/perturbation theory; credit this prior. Hoff, Physica A 131 (1985), 449–464, DOI 10.1016/0378-4371(85)90008-1, early related Fourier asymmetry; full text was not inspected. Pereira, Phys Rev E 83, 031106 (2011), DOI 10.1103/PhysRevE.83.031106, considers graded microscopic rectification; not the same quantified scalar theorem. Naso–Vuk–Zullo, IJHMT 143 (2019), 118520, DOI 10.1016/j.ijheatmasstransfer.2019.118520, studied graded composition optimization. Carillo–Naso–Vuk–Zullo arXiv:2012.03668 §2 discusses prior diagonal conductivity approximation and profile optimization; distinguish our exact fixed-histogram assertion. Huang–Liao, DOI 10.1016/j.applthermaleng.2024.122856 (2024), considers two-segment interface temperature optimization; we optimize permutations, not fractions. Roadmap DOI 10.15302/frontphys.2025.065500 notes geometric asymmetry caveats; our model is scalar source-free one-dimensional Fourier, not an arbitrary multidimensional device. Ordinary targeted searches and live repository commit searches for thermal rectification, Go Sen rectification, graded materials rectification, thermal rectifier revealed no matching theorem. Negative searches do not settle priority; direct specialty archive checks remain incomplete, and independent source review is required.

## 2. Definitions and theorem

On a spatial interval I and compact temperature interval J, let the conductivity k(x,T)>0 be C² on the rectangle, with resistance r=1/k. For any subinterval [a,b] of I, length L>0, and any Tc<Th in J, write D=Th−Tc. Let q_+>0 be the absolute stationary flux when cold is at a, hot at b, and q_->0 the absolute flux when hot is at a, cold at b. The actual signed heat flux to increasing x is −q_+ in the first case and +q_- in the second. In increasing-temperature coordinate, the problems are

T'=q_+ r(x,T), T(a)=Tc, T(b)=Th;
T'=q_- r(a+b−x,T), T(a)=Tc, T(b)=Th.

Theorem 1. The following are equivalent:
(i) mixed derivative ∂x∂T log r≥0 everywhere;
(ii) q_+≤q_- for every subinterval and every bias Tc<Th in J.
The reversed inequality similarly corresponds to mixed derivative ≤0. Equality for all subintervals and all biases holds if and only if r(x,T)=A(x)B(T) with strictly positive factors (equivalently k separable).

Theorem 2. For a fixed bar and bias where ∂x∂T log r≥η>0 throughout its rectangle, put m=min r, M=max r, K=max |∂T r|. Then

q_-−q_+ ≥ η m³/(6M²) q_+² L² exp[−K L(q_++q_-)]
        ≥ η m³ D²/(6M⁴) exp[−2KD/m].

In particular strict rectification follows at every positive bias in that rectangle. These constants are explicit but not asserted sharp.

Theorem 3. Let a scalar composition rank λ range over a compact interval, and r(λ,T) be jointly continuous, positive and uniformly Lipschitz in T. Suppose for every λ₂≥λ₁ the ratio r(λ₂,T)/r(λ₁,T) is nondecreasing in T. Given any finite collection of layers, each of arbitrary prescribed thickness and composition rank, the ascending order of λ minimizes the absolute cold-left/hot-right flux, and the descending order maximizes it. The same ordering extremizes among all measurable composition profiles with a fixed distribution of λ relative to normalized spatial Lebesgue measure, where ascending and descending mean the quantile profile and its reflection. Consequently the largest rectification factor max(q_+/q_-,q_-/q_+) over these rearrangements is attained by either monotone profile and equals q_desc/q_asc. There is no restriction on the bias, but the ratio condition must hold throughout its temperature range. For smooth r the condition follows from ∂λ∂T log r≥0, and is equivalent to that inequality when stated for all λ,T. Reversing the material ranking reverses the order.

## 3. Endpoint formulation and stability

Extend r beyond the bias interval by clamping T to [Tc,Th], preserving positivity, Lipschitz bound, and pairwise ratio monotonicity. For bounded measurable spatial profiles, ODE existence/uniqueness is Carathéodory; on any finite interval, the solution from Tc is strictly increasing in x at q>0. Its endpoint E(q) is continuous, strictly increasing in q≥0, with E(0)=Tc and E(q)≥Tc+qmL. In detail for q₂>q₁, the difference solves v'=q₂(r(x,T₂)−r(x,T₁))+(q₂−q₁)r(x,T₁); scalar comparison and integrating factor give v(x)>0 for x>a. Thus unique q gives E(q)=Th and D/(ML)≤q≤D/(mL). Endpoint convergence follows by Gronwall if profiles converge in ∫ sup_T |r_n−r|. Inverse flux convergence follows by bracketing the unique root at two nearby fixed q values. Profiles may have discontinuities in x and still satisfy these assertions.

## 4. Exact two-layer exchange

Let two material fields r_i(T), r_j(T) be positive Lipschitz, with r_j/r_i nondecreasing. Define y=∫_{Tc}^T ds/r_i(s), a strictly increasing globally onto coordinate using the clamped extension. The i-layer of thickness h_i translates y by c=qh_i. The j-layer of thickness h_j has flow Ψ_j of the autonomous equation y'=qG(y), where G(y)=r_j(T(y))/r_i(T(y)) is nondecreasing. Given starting y and y+c, uniqueness preserves order and their difference has nonnegative derivative, so

Ψ_j(y+c)−Ψ_j(y)≥c.

Accordingly the endpoint for i followed by j is at least that for j followed by i at the same q and starting temperature. Any fixed following layers preserve order, since scalar flows are increasing in their initial state. The result is independent of the individual thicknesses. Bubble sorting a sequence by inversion swaps proves the endpoint ordering for all permutations. Since the flux is the inverse of the endpoint map, the endpoint maximum is the flux minimum.

For smooth r(x,T) satisfying condition (i), for x_j>x_i the ratio r(x_j,T)/r(x_i,T) is nondecreasing because its logarithmic derivative is ∫_{x_i}^{x_j} ∂x∂T log r(s,T) ds≥0. Approximate the continuous profile by midpoint layers on equal uniform cells. Section 3 convergence proves q_+≤q_- for every bar and bias. Reflection proves the opposite orientation. This proves sufficiency in Theorem 1.

## 5. Necessity and separability

Fix T0 in the interior of J. For a fixed interval and q sufficiently small, using the original r near T0, Picard integration and Taylor expansion give uniformly in x,

T(x;q)=T0+q∫_a^x r(u,T0)du
 +q²∫_a^x r_T(v,T0)∫_a^v r(u,T0)du dv+O(q³).

Indeed T−T0=O(q) by boundedness on a compact neighborhood, substitution once gives the uniform O(q²) first-order remainder, and Taylor with bounded second derivative yields O(q³). Write R=∫_a^b r(x,T0)dx and A_+=∫_a^b r_T(v,T0)∫_a^v r(u,T0)du dv. Reflection gives A_-=∫_a^b r_T(u,T0)∫_u^b r(v,T0)dv du. Hence

A_+−A_- = ∫_{a<u<v<b} r(u,T0)r(v,T0)[g(v)−g(u)]du dv,
g(x)=∂T log r(x,T0).

The inverse flux expansion for boundary T0 and T0+D is q_±=D/R−A_±D²/R³+O(D³). If q_+≤q_- for every small positive D, then A_+−A_-≥0 on each subinterval. If g'(x0)<0, continuity gives a short interval on which g strictly decreases, contradicting this sign because r>0. This proves the converse at every interior point; extend to rectangle boundary by continuity. More explicitly for shrinking intervals containing x0, (A_+−A_-)/L³→r(x0,T0)²g'(x0)/6, since the triangular integral of v−u is L³/6.

Equality of all fluxes gives both signs, hence ∂x∂T log r=0. Integrating yields log r(x,T)=f(x)+h(T); exponentiate. Conversely separable r gives equality by the two inequalities, or directly by separation of variables. A fixed bar does not have this converse: r(x,T)=exp[(x−1/2)²T] on [0,1] is nonseparable but invariant under spatial reflection, therefore has q_+=q_- at all biases. This example is strictly positive and smooth.

## 6. Nonperturbative quantitative strictness

Use the equal-cell midpoint discretization with N cells of length h=L/N, representatives x_i, and ascending profile flux q_N. Every sequence in the inversion-sorting procedure from descending to ascending has endpoint at most Th at the fixed q_N; all temperatures of such paths therefore remain in the thermal bracket, because each ODE is increasing in x. For an inverted pair j,i with x_j>x_i, its exchange uses the y-coordinate of §4. Inside the thermal bracket,
dG/dy = r_i(T) [r_j(T)/r_i(T)] ∂T log[r_j(T)/r_i(T)]
≥ (m²/M) η(x_j−x_i).
This deliberately conservative bound follows from r_i≥m and r_j/r_i≥m/M (indeed the product is r_j). Along the two j-flows started c=qh apart in y, order holds. Both trajectories stay in the bracket: the larger is the j-stage of the ascending exchange, the smaller is the j-stage of the old order. Thus their difference after duration h is at least c exp[q_N h (m²/M)η(x_j−x_i)], by the mean value theorem and Gronwall. The exchange gain in y at its endpoint is at least q_N² h² (m²/M)η(x_j−x_i), using exp z−1≥z. In T it is at least m times this gain, since dT/dy=r_i≥m between the endpoints, which are both inside the bracket. Fixed following layers may contract differences but by at most an exp(−q_N K L) factor: their scalar ODE difference has lower derivative −q_N K times the difference. Thus the gain at the final endpoint is at least η (m³/M) exp(−q_N K L) q_N² h²(x_j−x_i).

Any adjacent inversion-sorting procedure from complete reverse to ascending exchanges each unordered pair once. The exact sum is
h² sum_{i<j}(x_j−x_i)=h³ N(N²−1)/6=L³(1−N^−2)/6.
Therefore at q_N the difference between sorted ascending and descending endpoints is at least
η (m³/M) exp(−q_N K L) q_N² L³(1−N^−2)/6.
Pass to the continuum using §3. At q_+, ascending endpoint Th and descending endpoint below Th by at least the limit bound. Finally the difference of descending endpoints at q_- and q_+ is bounded above by (q_-−q_+) M L exp(q_- K L), by scalar ODE subtraction and Gronwall; these trajectories both remain in the bracket. Divide to give Theorem 2. The simpler bound follows from q_+≥D/(ML) and q_±≤D/(mL). No derivative of a spatial step profile is needed.

## 7. General measurable fixed inventory

The two-layer exchange proof applies also to composition rank λ and arbitrary finite layer thickness, establishing the permutation result. For a measurable rank profile λ(x) on [a,b], approximate by interval-step λ_n in L¹ with values in the compact rank interval; for example cell averages converge in L¹. Let μ_n and μ be their normalized spatial distributions. Coupling via the same x gives W1(μ_n,μ)≤L^−1∫|λ_n−λ|. The increasing quantile coupling realizes W1 on the real line (equivalently use the integral of the absolute difference of CDFs), so the increasing quantile arrangements converge in L¹, and so do their reflections. Joint continuity of r on compact λ,T, together with the L¹ convergence and boundedness, gives ∫ sup_T|r(λ_n,T)−r(λ,T)|→0, and similarly for sorted arrangements. Apply §3 flux convergence to pass both inequalities to all measurable profiles. Finally the reverse-bias problem is exactly the reflected rank profile and has the same inventory, hence every pair of orientation fluxes lies between q_asc and q_desc. The rectification factor is bounded by q_desc/q_asc and attains equality for the ascending or descending arrangement. This completes Theorem 3.

## 8. Interpretation and limits

The mechanism is the rank ordering of temperature-dependent resistances, not merely nonseparability. Stronger relative resistance sensitivity later along the cold-to-hot coordinate increases the endpoint at a given absolute flux; hence less absolute flux is required in that orientation. The sorting solution requires a scalar rank with consistent pairwise ratio ordering over the entire operating temperature range; crossing ratio derivatives are not covered. The converse is all spatial subintervals and all biases, not a single bar. The fixed inventory result optimizes order only, not material fractions, interfaces with additional Kapitza resistance, transient heat capacity, multidimensional topology, or non-Fourier transport. A positive x-only cross section can be incorporated into scalar resistance for total heat current by defining r=1/(A(x)k(x,T)); for a material rearrangement with variable cross section, do not infer the same fixed spatial histogram result without changing the inventory measure accordingly. No hardware or commercial claim. Independent audits and further direct primary priority checks remain required.


Prior clarification: Go–Sen cite Hoff's earlier treatment and Heinrich Hoff's sole-authored 1988 Parts I and II (DOIs [10.1063/1.454610](https://doi.org/10.1063/1.454610) and [10.1063/1.454611](https://doi.org/10.1063/1.454611)); the latter's abstract (J. Chem. Phys. 88(1), 375–379) explicitly claims necessary and sufficient rectification conditions. Full texts were not obtained, so overlap with the present all-subinterval/all-bias formulation and rearrangement criterion remains unresolved. No priority claim is made.
