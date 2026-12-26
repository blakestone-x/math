# High-dimensional marked root star and geometric degree in the online nearest-neighbor tree

## Status and primary source

Candidate theorem, independent mathematical review and priority review required. Lichev and Mitsche, *New results for the random nearest neighbor tree*, arXiv:2108.13014v3 (https://arxiv.org/pdf/2108.13014), §7.2 following Theorem 7.2, conjecture that their fixed-dimensional limiting leaf fraction C_d approaches 1/2 as d grows (they additionally conjecture strict monotonicity and C_d<1/2; these latter statements are not asserted here). Their Theorem 1.8(i) provides the marked Poisson local limit; Theorem 1.4 gives concentration for edge-Lipschitz statistics. Prior Alishahi–Sharifitabar, *Volume degeneracy of the typical cell and the chord length distribution for high-dimensional Poisson–Voronoi tessellations*, Adv. Appl. Probab. 40 (2008), 919–938, already proves exponential variance degeneration of the typical Poisson–Voronoi cell. The elementary variance bound below is included for self-containment, not as a priority claim. Casse (arXiv:2302.10795) studies high-dimensional sibling intersections and limiting mean sibling count, consistent with the full law below. Internal repository checks found the Casse sibling-intersection and Lichev–Mitsche one-dimensional exact leaf/degree results, not a high-dimensional full marked degree law. Conventional author/title and exact-result searches were negative for the latter; priority remains provisional. No monotonicity, uniform growing dimension finite-n limit, or full-tree local law is asserted.

## The theorem

Let a unit-intensity space-time Poisson point process on R^d × [0,1] supply the vertices of the infinite online nearest-neighbor tree: each vertex attaches to the nearest spatial point with smaller time coordinate. Add an extra Palm root at spatial origin with independent uniform time T. Let A be its parent's time and let N be its children's point measure of arrival times. Define a comparison star by first drawing the same uniform T, then A uniform on (0,T), and, independently of A conditional on T, a Poisson point process M on (T,1) with intensity du/u.

The total variation distance between the laws of (T,A,N) and (T,A,M) is at most σ_d = sqrt(Var(V_d)), where V_d is the volume of the typical Palm cell of the unit-intensity Poisson–Voronoi tessellation in R^d. In particular σ_d ≤ C (4/(3sqrt(3)))^(d/2), with absolute C.

For D the degree of the Palm root, d_TV(Law(D), Geom_{1/2} on {1,2,...}) ≤ σ_d, where the comparison probability at j is 2^(-j). All positive integer moments of D converge to those of this geometric law as d increases. In the original finite random nearest-neighbor tree of Lichev–Mitsche, first let n→∞ at fixed d: the empirical degree distribution converges almost surely in total variation to Law(D). Consequently the iterated limit d→∞ after n→∞ is the geometric degree law, and the conjectured limiting high-dimensional leaf fraction is 1/2.

### Proof: the predictable child intensity

Fix T=t∈(0,1). Other points with mark <u project to a spatial PPP of intensity u. At time u>t, the region of possible points attaching to the Palm root is its Voronoi cell relative to strictly earlier points, with volume W(u). It is immaterial whether the measure-zero boundaries are included. The indicator of attachment at a potential spatial position x is
1{no other point lies in B(x,|x|) × [0,u)}.
For fixed x it is left-continuous and adapted, and joint predictability follows from spatial measurability and predictable approximation. Thus Poisson compensation (first on bounded spatial boxes, then monotone convergence) shows that the children's counting process has predictable intensity W(u). The cell is nested decreasing for u>t and finite almost surely, as also follows from its finite expectation. By scaling of the spatial PPP,
Law(W(u))=Law(V_d/u),  E W(u)=1/u,  Var(W(u))=σ_d²/u².
This uses the typical Palm cell, not the zero cell containing a generic spatial location. It does not presume that the actual child events are conditionally Poisson given the cell trajectory.

### Proof: explicit coupling of the entire process

Independently mark each other PPP arrival with a uniform variable in [0,1]. Retain an actual child at time u with probability min(1, λ(u)/W(u)), where λ(u)=1/u; if the denominator is zero there is no child event to retain. Use an additional independent PPP on (t,1)×R_+ to add events at time u when the auxiliary mark is less than (λ(u)−W(u))_+. The union M of retained and added events is simple almost surely: all individual times of PPP atoms in countably many bounded spatial boxes are distinct almost surely, and the independent auxiliary times do not collide. Its predictable intensity relative to the enlarged joint filtration is
min(W(u),λ(u))+(λ(u)−W(u))_+=λ(u).
Finite expectation of all counting processes on (t,1) follows by compensation since ∫_t^1 λ(u)du <∞. This construction need not yield independent retained and added processes separately.

For completeness, a simple counting process with this deterministic predictable intensity is a Poisson process relative to the enlarged filtration. For any deterministic t≤a<b≤1 and 0≤z≤1, set X(u)=z^{M((a,u])}, with 0^0=1. Its jump increment is (z−1)X(u^-), so the compensator identity and conditional expectation given F_a give
g(u)=1+(z−1)∫_a^u λ(v)g(v)dv,
where g(u)=E[X(u)|F_a]. The bounded integrands justify conditional Fubini; fixed times almost surely have no jumps. The unique bounded solution is exp((z−1)∫_a^u λ(v)dv). This conditional probability generating function implies a Poisson increment independent of F_a. Repeating for consecutive disjoint intervals identifies the full inhomogeneous Poisson process and its independence of F_t.

Let B count deleted actual children plus added auxiliary events. Their respective predictable rates are (W−λ)_+ and (λ−W)_+. Hence
P(N≠M | T=t) ≤ P(B≥1 | T=t)
≤ E[B | T=t] = ∫_t^1 E|W(u)−1/u|du
≤ σ_d log(1/t).
This is a coupling of whole finite point measures, not only counts.

The root's parent exists uniquely almost surely at t>0: its predecessors form an infinite homogeneous spatial PPP with continuous locations. Conditional on the earlier spatial configuration, its nearest point's mark is uniform on (0,t), because all these marks are independent uniform variables on (0,t). Thus A is uniform on (0,t), and A belongs to F_t. By the deterministic-intensity argument, the coupled M is independent of the whole F_t conditional on t. This proves that our comparison joint law is exactly the one in the statement, and preserves the same parent and birth time in the coupling. Finally integrate t uniform: ∫_0^1 log(1/t)dt=1. The total variation distance, defined as sup over measurable events, is bounded by the discrepancy probability ≤σ_d.

Conditional on t, K=M((t,1)) has mean log(1/t) and Poisson law. Therefore
P(K=k)=∫_0^1 t[log(1/t)]^k/k! dt = 2^(-k-1).
The last equality follows by s=−log t and the elementary gamma integral. The true root degree is one plus its child count. Total variation contracts under this measurable projection.

### Elementary exponential variance bound

Write κ_d for the volume of the unit d-ball. Take a unit-intensity homogeneous spatial PPP Π, add the origin and form its Voronoi cell. Its volume is the integral in x of the indicator that Π has no point in B(x,|x|). The expectation is 1 by radial integration with a=κ_d|x|^d, since dx=da times the uniform sphere probability measure. Similarly take b=κ_d|y|^d and denote by I the volume of intersection of B(x,|x|) and B(y,|y|). The Poisson void formula and Tonelli give
Var(V_d)=∫_0^∞∫_0^∞ E[e^(−a−b)(e^I−1)] da db.
Integrability holds since I≤min(a,b), so the joint second-moment integrand before subtraction is ≤e^(−max(a,b)). Nonnegativity and e^I−1≤I e^I show that the variance integrand is at most I e^(−max(a,b)).

Let R=max(|x|,|y|), c be the cosine between their independent uniform directions, and b_0(c)=sqrt((1+max(c,0))/2). For any intersection point z, expanding the squares and averaging the two ball inequalities yields
|z−(x+y)/2|²≤(|x|²+|y|²+2|x||y|c)/4≤R² b_0(c)².
Thus I≤max(a,b)b_0(c)^d. The double integral of max(a,b)e^(−max(a,b)) is 2∫_0^∞ u²e^(−u)du=4. Consequently
Var(V_d)≤4 E[b_0(c)^d].
For d≥4, c has density C_d(1−c²)^((d−3)/2) on (−1,1), with C_d≤C sqrt(d) by integrating over |c|≤1/sqrt(d). The part c≤0 contributes at most 2^(−d/2). On [0,1), write
b_0(c)^d (1−c²)^((d−3)/2)
=b_0(c)^3 exp((d−3)ℓ(c)),
ℓ(c)=(1/2)log(1−c)+log(1+c)−(1/2)log 2.
Here ℓ is maximized at c=1/3, ℓ(1/3)=log ρ with ρ=4/(3sqrt(3)), and ℓ''≤−1/2. Taylor's theorem gives ℓ(c)≤log ρ−(c−1/3)^2/4. Since b_0(c)≤1, Gaussian integration bounds the positive part by C sqrt(d/(d−3))ρ^(d−3). Also 2^(-1/2)<ρ. After enlarging C to cover d≤3 (where the variance already is bounded by 4), the claimed Var(V_d)≤Cρ^d follows. Changing C after taking square roots proves the displayed TV rate.

### Uniform moments (optional strengthening)

For fixed t and integer k≥1, the multivariate Mecke formula for the other PPP yields the k-th factorial moment of the true number N((t,1)) as an integral over k ordered distinct candidate arrival positions x_i and times u_i∈(t,1). All candidates attaching to the root implies that every other original PPP point avoids the union of cylinders B(x_i,|x_i|)×[0,u_i). Any candidate-candidate obstruction may only reduce this probability; dropping such obstructions gives the upper bound exp(−max_i u_i a_i), a_i=κ_d|x_i|^d. Integrating angles and substituting v_i=u_i a_i gives
E[(N)_k | T=t] ≤ [∫_t^1 du/u]^k ∫_{R_+^k} exp(−max_i v_i)dv
= k![log(1/t)]^k.
The last integral follows by layer-cake (max v≤s has volume s^k). Averaging over uniform t gives E[(N)_k]≤(k!)² uniformly in d. Hence for each integer r≥1 the (r+1)-st degree moment is uniformly finite, by ordinary powers as finite positive combinations of factorial moments. Uniform integrability and the previous total variation convergence identify all positive integer moments with those of the comparison geometric law in the limit.

### Return to the finite model

Use the fixed-d local weak convergence Theorem 1.8(i) of Lichev–Mitsche: for a uniformly chosen finite vertex, its radius-one degree distribution converges to the Palm root degree law. For integer j≥1, the fraction of finite vertices of degree j has expectation tending to P(D=j). The number of degree-j vertices is an edge-Lipschitz graph statistic with a fixed absolute constant (an edge addition or removal affects at most its two endpoints). Their Theorem 1.4 applied with deviation εn and auxiliary logarithmic parameter gives summable deviation probabilities for each fixed ε>0. Equivalently one may first apply their concentration statement to this count and then Borel–Cantelli. Taking countably many rational ε and integers j gives almost-sure convergence of every degree fraction for fixed d. Since the limiting probabilities sum to one, pointwise convergence of probability mass functions implies total variation convergence by a finite-tail truncation. (The single root with no parent does not change the empirical limit.) In particular the resulting C_d equals P(D=1), so |C_d−1/2|≤Cρ^(d/2). This establishes the limit part of their high-dimensional leaf conjecture. It neither addresses strict inequality in fixed dimensions nor monotonicity of C_d.

## References

L. Lichev and D. Mitsche, *New results for the random nearest neighbor tree*, arXiv:2108.13014v3, https://arxiv.org/abs/2108.13014.
K. Alishahi and M. Sharifitabar, *Volume degeneracy of the typical cell and the chord length distribution for high-dimensional Poisson–Voronoi tessellations*, Advances in Applied Probability 40 (2008), 919–938.
J. Casse, arXiv:2302.10795, https://arxiv.org/abs/2302.10795 (sibling-count comparison; direct source title and publication metadata to be verified editorially).
