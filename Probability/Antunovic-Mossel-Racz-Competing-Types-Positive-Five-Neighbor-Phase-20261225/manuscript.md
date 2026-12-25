# Robust nonconvergence and an exact logarithmic phase law in preferential attachment with competing types

Internally reviewed manuscript, 25 December 2026. Two independent mathematical reviews (Recovery4 and director) passed the proof; the attribution-only revision credits Haslegrave–Jordan's logarithmic circling result explicitly. These are internal AI reviews, not external expert review or formal verification. Priority remains provisional.

## 1. Prior and exact scope

Tonći Antunović, Elchanan Mossel and Miklós Z. Rácz (AMR), *Coexistence in preferential attachment networks*, Combin. Probab. Comput. 25 (2016), 797–822, DOI 10.1017/S0963548315000383, arXiv:1307.2893v2, Section 3 Conjecture 3.2, originally conjectured almost sure convergence of the vertex-type proportions in their nonlinear competing-types model, under positive initial total degree in each type. That conjecture was already disproved by John Haslegrave and Jonathan Jordan, *Non-convergence of proportions of types in a preferential attachment graph with three co-existing types*, Electron. Commun. Probab. 23 (2018), paper 54, DOI 10.1214/18-ECP157, arXiv:1805.10071, using two-neighbor rock-paper-scissors type assignment and the neutral family of periodic ODE trajectories. We do not claim a first counterexample to Conjecture 3.2. Haslegrave–Jordan also establish the logarithmic circling scale in Section 3.2, Theorem 7 (arXiv:1805.10071v2, physical PDF pp. 10–12): with high probability, a circuit from a large starting time is completed at an asymptotically multiplicative time factor depending on their random orbit parameter M. Thus logarithmic-scale circling is prior. In contrast, our explicit attracting orbit is deterministic, and the phase has a deterministic logarithmic frequency with an almost surely convergent residual random phase; we also identify the vertex-count phase and amplitude explicitly.

In a follow-up, Ben Andrews and Jonathan Jordan, *Fragility of nonconvergence in preferential attachment graphs with three types*, Involve 14 (2021), DOI 10.2140/involve.2021.14.531, arXiv:2102.00704, established convergence for two alterations of that RPS model, including adding an arbitrarily small chance of choosing a uniformly random type, and a four-neighbor knockout variant. Their results demonstrate fragility of those specific mechanisms, not a general theorem that every nonconvergence example is destroyed by strictly positive type probabilities. We construct an explicit strictly positive five-neighbor adoption rule with a hyperbolically attracting interior periodic orbit, and prove robustness to arbitrary sufficiently small perturbations of the adoption table. The exact rule also has an explicit almost sure logarithmic phase law for both the degree proportions and the vertex proportions.

The model is exactly AMR's independent-neighbor linear preferential attachment, allowing repeated choices of the same old vertex: each new vertex attaches five edges to old vertices, each chosen independently with probability proportional to its degree just before that birth. Conditional on the count vector u=(u_1,u_2,u_3) of the types of those five endpoints, the new vertex receives type i with fixed probability p_u^i. This is not a distinct-neighbor or sequential within-birth preferential attachment model.

Let x_n denote the vector of normalized total degrees of the three types after n births; let a_n denote the normalized vertex-type counts. Let e=(1/3,1/3,1/3), let E be the Euclidean tangent plane {z_1+z_2+z_3=0}, and equip E with complex coordinates using an oriented orthonormal basis specified below. The initial finite graph may be any graph whose total degree in every type is positive.

**Theorem 1.** There is an explicitly specified rational adoption table with five neighbors and three types, all p_u^i≥1/24000, such that for some finite random phase Θ,
\[
x_n=e+r_*\,\exp(i(\Omega\log n+\Theta))+o(1),
\quad
a_n=e+r_*\,\frac{1+2i\Omega}{1+i\Omega}
                  \exp(i(\Omega\log n+\Theta))+o(1)
\quad\text{almost surely},
\]
where complex plane values are interpreted in E, \(r_*=1/\sqrt{24}\) and \(\Omega=\sqrt3/9600\). In particular the degree and vertex proportion limit sets are entire interior circles, neither converges, and each type persists at a positive proportion. There is a nonempty relatively open neighborhood of this table, in the space of all stochastic adoption tables with five neighbors and three types, on which both proportion vectors fail to converge almost surely. All probabilities can be kept bounded away from zero. The exact phase formula is asserted only for the explicit central table, not all perturbations.

## 2. A strictly positive table realizing the desired polynomial drift

Use cyclic indices i+1,i+2 modulo 3. Define the skew map
\[
Jz=(z_2-z_3,z_3-z_1,z_1-z_2).
\]
The map takes E into E, satisfies \(J^2=-3I\) on E, and \(z\cdot Jz=0\). Choose any unit tangent vector \(v_1\in E\) and put \(v_2=Jv_1/\sqrt3\). Thus J acts on the complex plane in coordinates \(v_1,v_2\) as multiplication by \(i\sqrt3\). Define constants \(r_*^2=1/24,\ \omega=1/48,\ \epsilon=1/100\) and, for y in the probability simplex,
\[
F(y)=(r_*^2-\|y-e\|^2)(y-e)+\omega J(y-e),\qquad
f(y)=y+\epsilon F(y).
\]
The sum of the coordinates of F is zero. Equivalently, using \(\|y-e\|^2=\sum_j y_j^2-1/3\) on the simplex,
\[
F_i(y)=\left(\frac38-\sum_j y_j^2\right)\left(y_i-\frac13\right)
+\frac{y_{i+1}-y_{i+2}}{48}.
\]

We realize f as the adoption expectation in the AMR model with m=5 by degree-five multivariate Bernstein polynomials. Write \((u)_2=u(u-1)\). For each nonnegative integer triple u with sum five, define
\[
p_u^i={1\over24000}
\left[
4800u_i+18u_i-30
+4\sum_{\ell=1}^3 (u_\ell)_2(1-u_i+2{\bf1}_{\{\ell=i\}})
+u_{i+1}-u_{i+2}
\right]. \tag{1}
\]
All values are rational. Their sum over i is exactly 1: the first term contributes 24000, the next two contribute \(18\cdot5-3\cdot30=0\); for each \(\ell\) the inner multiplier sums to \(3-5+2=0\), and the final differences sum to zero.

The Bernstein identity
\[
\sum_{|u|=5}{5\choose u} y^u\,\frac{(u)_\alpha}{(5)_{|\alpha|}}
=y^\alpha
\]
for multiindices of total degree at most five follows by counting distinct ordered sample positions assigned the specified types in five independent draws from y. Here \((u)_\alpha=\prod_j (u_j)_{\alpha_j}\) and \((5)_d\) denotes a falling factorial; we use it only for d≤3. In particular the Bernstein coefficient of \(y_\ell^2 y_i\) is \((u_\ell)_2(u_i-2{\bf1}_{\{\ell=i\}})/60\), including i=ℓ where it is \((u_i)_3/60\). Expanding F shows that (1) gives exactly
\[
\sum_{|u|=5}{5\choose u}y^u p_u^i=f_i(y).
\]

We verify strict positivity without relying on numerical approximations. If u_i>0, the first Bernstein contribution y_i is u_i/5≥1/5. Each monomial's Bernstein coefficient is between zero and one. The sum of absolute weights in the displayed polynomial F_i is at most
\[
(3/8)(1+1/3)+3(1+1/3)+2/48=109/24.
\]
Thus \(p_u^i\ge1/5-(109/24)/100>1/24000\) whenever u_i>0. If u_i=0, the two other entries of u sum to five. Formula (1) reduces to the numerator \(-30+4[(u_{i+1})_2+(u_{i+2})_2]+u_{i+1}-u_{i+2}\). The unordered pairs (0,5), (1,4), (2,3) have smallest possible numerators respectively 45, 15, and 1 accounting for both cyclic signs. Hence all p_u^i≥1/24000. Together with normalization this proves they are valid strictly positive probabilities (every one is also strictly below one). This is an explicitly constructible table of 21 triples, with exact integer numerators. It is nonlinear in AMR's sense because f−y is a nonzero polynomial.

For reference an independent exact evaluator of the numerator formula over the 21 triples gives min 1 and max 23900, in agreement with the analytic lower bound; no computation is necessary for positivity. At the boundary, all components of f are at least 1/24000 because the Bernstein weights sum to one. In particular F points strictly inward in every missing coordinate, and the simplex is invariant under the ODE.

## 3. Exact stochastic approximation and noise condition

Let \(X_n^i\) be the total degrees of the type-i vertices and \(S_n=\sum_i X_n^i=S_0+2mn\), m=5. Given the graph history \(\mathcal F_n\), draw \(U_{n+1}\sim\operatorname{Multinomial}(m,x_n)\), and conditional on its outcome choose type \(I_{n+1}\) with probabilities \(p_{U_{n+1}}^i\). With \(\mathbf e_i\) denoting a standard coordinate vector (different from the barycenter e), the degree and vertex count recursions are
\[
X_{n+1}=X_n+U_{n+1}+m\mathbf e_{I_{n+1}},\qquad
A_{n+1}=A_n+\mathbf e_{I_{n+1}}.
\]
These are precisely AMR (9)–(10). Put \(Q_{n+1}=(U_{n+1}+m\mathbf e_{I_{n+1}})/m\). Its expectation given \(\mathcal F_n\) is \(x_n+f(x_n)\). Define
\[
\gamma_n=\frac{m}{S_n+2m},\qquad
\xi_{n+1}=Q_{n+1}-\mathbb E(Q_{n+1}\mid\mathcal F_n).
\]
The exact recurrence, with no approximation remainder, is
\[
x_{n+1}-x_n=\gamma_n[\epsilon F(x_n)+\xi_{n+1}]. \tag{2}
\]
The tangent martingale differences \(\xi_{n+1}\) have uniformly bounded norms, and \(\gamma_n\sim 1/(2n)\), \(\sum\gamma_n=\infty\), \(\sum\gamma_n^2<\infty\). All three degree counts remain strictly positive given the initial hypothesis.

We also need nondegenerate noise in every tangent direction. Let \(\delta=\min_{u,i}p_u^i>0\). For any unit \(v\in E\), conditional on \(U_{n+1}=u\) and \(\mathcal F_n\), the projected randomness in Q consists of an additive constant plus the random value \(v_{I_{n+1}}\), each of the three possibilities having probability at least δ. Its variance is at least \(\delta^2(\max v_i-\min v_i)^2\), since the usual paired formula for variance includes the squared difference of the extremes with that weight. For a zero-sum unit vector at least one absolute component is ≥1/√3, and its opposite sign occurs among the components, so the range is at least 1/√3. The conditional variance decomposition therefore gives
\[
\mathbb E[(v\cdot\xi_{n+1})^2\mid\mathcal F_n]\ge \delta^2/3
\]
uniformly in n and all such v. With a uniform bound B on \(|v\cdot\xi|\) and conditional mean zero, \(\mathbb E[(v\cdot\xi)^+\mid\mathcal F_n]=\mathbb E[|v\cdot\xi|\mid\mathcal F_n]/2\ge\delta^2/(6B)\).

We shall use Pemantle's classical nonconvergence theorem, *Nonconvergence to unstable points in urn models and stochastic approximations*, Ann. Probab. 18 (1990), 698–712, Theorem 1. It applies to an affine-state-space stochastic approximation near a linearly unstable equilibrium when the drift is sufficiently smooth, step size comparable to 1/n, actual noise increments bounded by C/n, and the conditional expected positive projection of the actual noise increment is at least c/n in all unit tangent directions. These exact conditions follow from (2), the preceding estimates and smooth polynomial F. This is not an invocation of an unchecked general assertion that unstable equilibria cannot be limits; the quantitative martingale noise condition is essential and satisfied here. The original article's Theorem 1 is also available through Berkeley technical-report full text https://digicoll.lib.berkeley.edu/record/85682/files/193.pdf, p. 6. All approximations remain in the relative interior of the simplex, an open subset of its affine plane.

## 4. Exact radial convergence and the phase law

The only zero of F on the simplex is e. Indeed on E the linear maps I and J have orthogonal action directions at each nonzero z; the nonzero coefficient ω forces F(e+z)≠0 if z≠0. The derivative at e is \(r_*^2I+\omega J\) on E, with eigenvalues \(r_*^2\pm i\sqrt3\,\omega\). They have strictly positive real part, so e is a hyperbolic repeller for the drift εF. Pemantle thus gives \(\mathbb P(x_n\to e)=0\).

Put \(z_n=x_n-e,\ \rho_n=\|z_n\|^2,\ V_n=(\rho_n-r_*^2)^2\). All these are bounded. By (2) and Taylor expansion of this degree-four polynomial on the compact simplex,
\[
\mathbb E[V_{n+1}-V_n\mid\mathcal F_n]
=-4\epsilon\gamma_n\rho_n(\rho_n-r_*^2)^2+O(\gamma_n^2)
\]
uniformly. Here \(\nabla_z V=4(\rho-r_*^2)z\), and its dot product with F is \(-4\rho(\rho-r_*^2)^2\), because \(z\cdot Jz=0\). Apply the Robbins–Siegmund nonnegative almost-supermartingale convergence theorem (or add a deterministic compensating tail of the summable error to form a nonnegative supermartingale). It follows almost surely that V_n converges and
\[
\sum_n\gamma_n\rho_n(\rho_n-r_*^2)^2<\infty.
\]

To infer the radial limit precisely, let v be the limit of V_n. If v=0 then \(\rho_n\to r_*^2\). If v>0, the possible limits of \(\rho_n\) are among the at most two nonnegative roots of \((\rho-r_*^2)^2=v\). Distinct roots are separated by a fixed positive distance, and \(|\rho_{n+1}-\rho_n|=O(\gamma_n)\to0\). The convergence of V_n therefore eventually confines \(\rho_n\) to one of any two sufficiently small disjoint neighborhoods, with no subsequent jump between them. Hence \(\rho_n\) converges to one of the roots. Since the weighted decay sum above is finite while \(\sum\gamma_n=\infty\), its limit must satisfy \(\rho(\rho-r_*^2)^2=0\). With v>0 this forces \(\rho=0\), equivalent to \(x_n\to e\), a null event. We conclude
\[
\|z_n\|\to r_*\quad\text{almost surely}.
\]
The circle lies strictly inside the simplex: the Euclidean distance of e to the three sides is \(1/\sqrt6>r_*\).

We now obtain the exact moving phase rather than only a set of accumulation points. In the oriented orthonormal plane coordinates of Section 2, on the event of radial convergence, for all sufficiently large n the nonzero z_n lies in a fixed compact annulus around r_*. Consecutive z's differ by O(γ_n), so choose a lifted real angle θ_n for large n by adding the principal small-angle increments from step to step. The angle has gradient \((-z_2,z_1)/\|z\|^2\) in these plane coordinates and uniformly bounded second derivatives on the annulus (local angle branches suffice; the increments are small). Its gradient annihilates the radial part and evaluates on Jz to √3. Therefore Taylor's formula gives
\[
\theta_{n+1}-\theta_n
=\epsilon\omega\sqrt3\,\gamma_n
+\gamma_n G(z_n)\cdot\xi_{n+1}+O(\gamma_n^2),
\]
where \(G(z)=\nabla\arg(z)\) on the annulus. For a global martingale justification, extend G to a bounded measurable function of all tangent z by a smooth cutoff near zero, leaving it unchanged on the final annulus; the martingale sum of \(\gamma_n G(z_n)\cdot\xi_{n+1}\) converges almost surely by square summability. On each sample path the extended gradients agree with the displayed increments from some finite index onward, so no predictable stopping assumption about the last entrance time is needed. The O(γ_n²) terms also sum absolutely. Finally
\[
\sum_{j<n}\gamma_j=\frac12\log n+C_{S_0,m}+o(1),
\]
by comparison of the harmonic series with its integral. Hence for some finite random real Θ (defined modulo 2π if desired),
\[
\theta_n=\Omega\log n+\Theta+o(1),\qquad
\Omega=\epsilon\omega\sqrt3/2=\sqrt3/9600.
\]
Combining with radial convergence yields the first exact asymptotic formula in Theorem 1. The phase constant is not claimed to have any particular distribution.

## 5. Vertex proportions: exact filter law and nonconvergence

The degree and vertex count recursions give the identity
\[
X_n=X_0+\sum_{j=0}^{n-1}U_{j+1}+m(A_n-A_0).
\]
The differences \(U_{j+1}-mx_j\) have conditional mean zero and uniformly bounded absolute values, so the martingale strong law yields their cumulative sum o(n) almost surely. Dividing by \(S_n=2mn+S_0\), and using \(a_n=A_n/(n+N_0)\) for fixed initial vertex count \(N_0\), yields
\[
a_n=2x_n-\frac1n\sum_{j=0}^{n-1}x_j+o(1). \tag{3}
\]

For the exact table we have \(x_n=e+r_*\exp(i\Theta)n^{i\Omega}+o(1)\). The bounded complex function \(t\mapsto t^{i\Omega}\) on (0,1] is continuous there and has only a possible discontinuity at zero (define its value there arbitrarily); it is Riemann integrable. Hence
\[
\frac1n\sum_{j=1}^{n}j^{i\Omega}
=n^{i\Omega}\left[\frac1n\sum_{j=1}^n(j/n)^{i\Omega}\right]
=\frac{n^{i\Omega}}{1+i\Omega}+o(1).
\]
Cesàro averaging also sends the o(1) errors to zero, and shifting the last endpoint from n to n−1 has error O(1/n). Inserting into (3) gives the second phase formula. Its amplitude is \(r_*\sqrt{(1+4\Omega^2)/(1+\Omega^2)}\), strictly positive and less than the simplex inradius (indeed it is strictly less than \(2r_*=1/\sqrt6\)). The logarithmic angle is unbounded with consecutive increments tending to zero, which gives every phase modulo 2π as a subsequential limit by first crossings of large target levels. Thus both accumulation sets are the entire stated interior circles. In particular both fail to converge, and every type's limiting inferior vertex proportion remains positive.

The following simple implication of (3) is useful for perturbations, where an exact phase formula is not needed. Define \(b_n=n^{-1}\sum_{j=0}^{n-1}x_j\). If \(a_n\to a\), then (3) implies \(x_n=(a+b_n)/2+o(1)\). The averaging recurrence \(b_{n+1}-b_n=(x_n-b_n)/(n+1)\) becomes
\[
b_{n+1}-a=\left(1-\frac1{2(n+1)}\right)(b_n-a)+\frac{o(1)}{n+1}.
\]
This forces \(b_n\to a\): the product of the contraction coefficients tends to zero, and any eventual bound ε on the o(1) term bounds the eventual norm of the residual by 2ε by iteration. Let ε↓0. Consequently \(x_n\to a\). Thus for all adoption rules in the source model, on the full-probability martingale-law event, convergence of vertex proportions implies convergence of degree proportions.

## 6. Robustness to arbitrary small adoption-table perturbations

Consider the finite-dimensional space of all degree-five table arrays with each three-entry row in the probability simplex. Our table is an interior point. In a sufficiently small neighborhood all coefficients remain ≥δ0>0. The polynomial drift \(D(y)=f(y)-y\), obtained by the same Bernstein expansion, depends continuously on the table in C^k on the compact simplex for every fixed k. At the central table its sole zero is e, with invertible derivative on E and strictly positive real parts of both eigenvalues. The implicit function theorem gives, for every sufficiently close table, a unique zero near e and continuous dependence of its position and derivative. To be explicit about global uniqueness, take a small closed ball around e within the IFT neighborhood; the central polynomial has a positive minimum of its norm on the complementary compact simplex. Small uniform perturbation cannot have zeros there, and local uniqueness from the IFT excludes all other zeros within the ball. The perturbed zero remains interior and hyperbolically repelling. The drift is smooth and the perturbed coefficients uniformly positive, so the projection-noise estimate and Pemantle theorem still apply and rule out convergence to that zero.

Any almost sure convergence of \(x_n\) for such a table must converge to a zero of its drift. A direct proof uses the recurrence with whichever \(D\) corresponds to the table, and the convergence of the square-summable martingale series \(\sum_n\gamma_n\xi_{n+1}\). If \(x_n\to x\) but \(D(x)\ne0\), projection onto \(D(x)\) eventually makes the deterministic drift sum diverge because \(\sum\gamma_n=\infty\), while the martingale part is convergent; this contradicts convergence. The only possible limiting point is therefore the unique repeller. Its convergence event is null by Pemantle. Equation (3) then also prevents vertex-proportion convergence. Hence the entire open neighborhood consists of almost-sure nonconvergent rules with full adoption support. This directly says that strict positivity and small random-type mutation are not general mechanisms guaranteeing convergence, despite the specific convergence phenomena studied by Andrews–Jordan. The phase law and exact circle shape outside the explicit table have not been asserted.

## 7. Proof ingredients, priority screening and limitations

The AMR recurrence and its stochastic-approximation perspective are source results. Haslegrave–Jordan's original neutral RPS counterexample and its logarithmic circling-scale theorem are expressly prior, and the specific two models shown convergent by Andrews–Jordan are not challenged here. Pemantle's Theorem 1, the Robbins–Siegmund almost-supermartingale theorem and Bernstein/multinomial identities are standard ingredients, not new general results. Our proposed contribution is a strictly positive rational five-neighbor table with an attracting orbit, robust a.s. nonconvergence throughout an open set, and an exact almost sure logarithmic phase law for both degree and vertex proportions at that explicit table. We do not claim the first disproof of AMR 3.2, a theorem about arbitrary multi-type rules, an optimal number of neighbors, a law for the random phase, or any externally peer-reviewed conclusion.

Internal exact source-ID GitHub search 1307.2893 returned no matches. Direct WRS checks for 1307.2893, 1805.10071, 2102.00704, and the attracting-cycle competing-types query returned zero at the 12,447-work index on 25 December 2026. Conventional primary source and related-phrase searches identified the two cited antecedents. Supplemental site-restricted indexed Hexagon and EvidencePress searches for preferential attachment competing types and nonconvergence did not return an exact match; these indexed screens are not full direct catalog searches. No exact overlap was found with this positive full-support and exact phase-law construction, but priority remains provisional.
