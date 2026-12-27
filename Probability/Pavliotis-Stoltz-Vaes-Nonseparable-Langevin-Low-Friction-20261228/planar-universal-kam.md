# Universal 1/friction scaling for all smooth planar periodic Langevin potentials via high-energy KAM barriers

## Scope and source

For every real-valued smooth periodic potential V on the two-dimensional torus, every inverse temperature β>0, and the ordinary kinetic Langevin diffusion of Pavliotis–Stoltz–Vaes, the rescaled diffusion tensor γDγ has a positive-definite limit as γ↓0. In particular **every fixed nonzero direction has exact asymptotic exponent 1**, even for the source's analytic nonseparable example. This is specifically a planar theorem (two configuration dimensions). No assertion for arbitrary d≥3, where fixed-energy KAM tori do not give codimension-one barriers. No claim about uniformity as temperature or V varies, practical crossover scales, or finite-friction regressions. It builds on the exact variational coefficient in companion [paper](paper.md), 16043 bytes, already independently cold audited. This companion passed two independent internal mathematical/source reviews. Priority remains provisional.

Primary source G. A. Pavliotis, G. Stoltz, U. Vaes, Mobility Estimation for Langevin Dynamics Using Control Variates, MMS 21 (2023), DOI 10.1137/22M1504378, arXiv:2206.09781v1, https://arxiv.org/pdf/2206.09781 . Introduction Eq1.11 describes Roussel's earlier V(q)=−(cos q1+cos q2)+δ exp(sin(q1+q2)); the actual Figure5 uses Eq4.1, V(q)=−(cos q1+cos q2)/2−δ cos(q1)cos(q2). Both are covered. PDF p29 after Figure5 explicitly asks to identify classes of nonseparable potentials with universal weak-friction scaling. Figure5 shows finite-range numerical fitted exponents for δ=0,.04,.08,.16,.32,.64, namely .97,.88,.83,.73,.61,.52. The present theorem includes every fixed real δ, indeed every smooth planar periodic potential, and proves the ultimate asymptotic exponent is always 1. This does not contradict finite-range measurements: the high-energy equilibrium weight responsible here may be extremely small. Source model includes all momentum energies in a Gibbs distribution, crucial for the argument.

The variational coefficient and zero-kernel atom underlying this companion are prior-derived from a general spectral setting, credited to Pavliotis (2010), arXiv1002.4103 §3 Eq3.8 under bounded conjugate skew operator; parent companion supplies the correct degenerate kinetic setting. The mechanism of KAM invariant tori and their ordered barriers in two degrees of freedom is classical, not a new KAM theorem. New connection proposed here is globally defined Lipschitz *invariant* observable with a nonzero momentum correlation, sufficient in the actual variational limit; merely selecting a positive-measure Cantor family or extending its smooth actions by arbitrary interpolation would not suffice.

## 1. Exact KAM input, fully adequate for nonanalytic smooth potentials

Abed Bounemoura, Positive measure of KAM tori for finitely differentiable Hamiltonians, J. École polytechnique — Mathématiques 7 (2020), 1113–1132, DOI 10.5802/jep.137, primary https://www.numdam.org/item/10.5802/jep.137.pdf . Theorem A, printed p1116, and Theorem B, printed pp1118–1119, specifically part (2) and the immediately following proof of Theorem A, give the following special case. We state it explicitly because plain persistence of a single KAM torus is insufficient.

Use unit-period torus T²=R²/Z², Hamiltonian Hε(Q,P)=|P|²/2+εW(Q), P in a fixed bounded open ball B, e.g. radius 3. Fix τ>1 and ℓ>2(τ+1) (for instance τ=2, ℓ=7). Let Ω=∇h(B)=B for h(P)=|P|²/2 and let

Ω_{a,τ}={ω∈B: dist(ω,∂B)>a, |k·ω|≥a|k|^-τ for all k∈Z²\{0}}.

For fixed small a>0 and sufficiently small |ε|·||W||_{C^ℓ}, there is a Lagrangian invariant graph T_ω={(Q,P_ω(Q)): Q∈T²} for every ω∈Ω_{a,τ}. The family can be written

P_ω(Q)=ω+Rε(Q,ω),

where sup|Rε|→0, sup_ω||∂_Q Rε||→0, and sup_Q Lip_ω Rε(Q,·)→0 as ε→0 for fixed a. This follows directly from Theorem B(1),(2): the graph over Q is Γ_ω(Q), the corrected frequency-to-center map is φ(ω), with Lip(φ−Id)→0, Lip(Γ)→0 and Γ uniformly small with angle derivatives. The proof of Theorem A constructs the graph by adding Γ (with the action rescaling restored if needed) to (∇h)^−1φ(ω)=φ(ω); hence the claimed deviation, its angular derivative, and its parameter Lipschitz difference are small. The map p0↦∇h(p0) here is the identity. Compact subsets of admissible frequencies may be used without uniformity at outer boundary. This is direct finite-differentiable KAM, not an appeal to general smooth action integrals on Cantor sets.

Related prior: Jürgen Pöschel, Integrability of Hamiltonian systems on Cantor sets, CPAM35 (1982), 653–696, DOI10.1002/cpa.3160350504, provides classical Whitney foliations. Broer–Huitema, A Proof of the Isoenergetic KAM-Theorem from the Ordinary One, JDE90 (1991), 52–60, https://pure.rug.nl/ws/portalfiles/portal/3336258/1991JDiffEqBroer.pdf , printed pp57–59 theorem constructs fixed-energy near-identity Whitney equivalences maintaining frequency ratios and remarks on energy dependence. This could alternatively supply the needed regularity in analytic case. Bounemoura's explicit Lipschitz graph theorem is sufficient even for smooth nonanalytic potentials, and we derive fixed-energy parameterization directly below rather than assume an unstated smooth isoenergetic theorem.

## 2. High-energy scaling and common Diophantine angular family

The original Hamiltonian is H(q,p)=|p|²/2+V(q), on q modulo 2π. Choose a large R>0. With Q=q/(2π), P=p/R and new deterministic Hamiltonian time t'=Rt/(2π), the transformed deterministic flow is exactly generated by Hε(Q,P)=|P|²/2+ε W(Q), ε=R^-2 and W(Q)=V(2πQ). Invariance of observables transfers under this coordinate and time rescaling. The C^ℓ norms of εW tend zero since V smooth. Fix any unit vector e in R². Choose a small lifted angular interval J of length less than π/4, centered on e's angular direction, so e·v(s)>0.9 for v(s)=(cos s,sin s), s∈J after restricting to sufficiently small width. Choose compact J0 in interior J of positive length. Select a small a>0 and a compact subset C⊂J0 of positive one-dimensional Lebesgue measure such that |k·v(s)|≥a|k|^-τ for all nonzero k∈Z², s∈C. Existence elementary: excluded arc length for each k is O(a|k|^-(τ+1)); since count of lattice k of size N is O(N), sum finite for τ>1, so choose a small relative to J0 length. For every s∈C and r∈[1,2], ω=r v(s) belongs to Ω_{a,τ}, including the distance condition to ∂B. Consequently the single KAM graph family is defined with the same compact angular set C on all these radii.

Write P_{r,s}(Q)=r v(s)+Rε(Q,r v(s)). Each graph is an invariant quasi-periodic torus with dense orbits (nonresonance). Thus Hε restricted to it is constant. Denote its energy by

Kε(r,s) = |P_{r,s}(Q0)|²/2+ε W(Q0)=r²/2+ρε(r,s)

for a fixed base point Q0. From graph bounds, sup|ρε|+Lip_{r,s}(ρε)→0 on [1,2]×C: expand P² and use bounded r, Lipschitz v, small sup and Lip_ω Rε. No differentiation in Cantor s is needed. In particular for r'>r,

Kε(r',s)−Kε(r,s) ≥ (1−Lip ρε)(r'−r) ≥ (r'−r)/2

for small enough ε. The energy at r=1 is uniformly close to 1/2; at r=2 uniformly close to 2. Choose fixed compact energy interval I=[1,3/2]. For each E∈I, s∈C, the intermediate value theorem and strict radial monotonicity give the unique radius r(E,s)∈(1,2) with Kε(r(E,s),s)=E. Joint Lipschitz estimates follow by subtraction:

|r(E,s)−r(E',s')|≤2|E−E'|+2 Lip(ρε)|s−s'|.

Indeed compare Kε at same r and two s before using radial lower slope. In particular no holes in energy parameter despite the angular Cantor set, and no unjustified crossing of energy shells.

## 3. Ordered fixed-energy torus graphs and invariant global Lipschitz observable

For E∈I the entire shell of Hε is a smooth compact T²×S¹, parametrized by Q, θ, with P=sqrt(2(E−εW(Q))) v(θ), since ε||W||∞<1/2. Each selected torus is exactly the graph

θ=Θ(E,Q,s):=arg(P_{r(E,s),s}(Q)), s∈C,

with the real-valued branch in J for small ε. The graph family Θ is uniformly Lipschitz in E,Q,s (use preceding radial estimate and graph bounds). More strongly,

Θ(E,Q,s)=s+δε(E,Q,s), with sup|δε|→0 and sup_{E,Q} Lip_s δε→0.

To verify the latter explicitly, on an angular neighborhood of J with |P|≥1/2 set L(P)=arg(P). Uniform derivatives to order two bounded there on compact momentum sector. For every admissible ω, L(ω+R)−L(ω)=∫_0^1 DL(ω+tR)R dt. Thus its sup norm and Lip_ω norm are O(sup|R|+Lip_ω R), by the mean-value estimate for DL on the chosen compact smooth sector (or a smooth cutoff extension of L). Substitute ω=r(E,s)v(s), uniformly Lipschitz in s. This proves the claim. In particular, for small enough ε,

Θ(E,Q,s')−Θ(E,Q,s) ≥ (s'−s)/2 whenever s'>s in C.

This both strictly orders the graph family and bounds the slope from below without requiring derivatives of the Cantor parameter. All graphs lie in J where e·v(θ)>0.9. Set s_- = min C and s_+ = max C, distinct since measure positive. On each E shell, the two extreme invariant tori bound the closed angular band

B_E={ (Q,θ): Θ(E,Q,s_-)≤θ≤Θ(E,Q,s_+) },

inside J. The pair of disjoint continuous graph tori in T²×S¹ separates this shell into the open band and its complementary open band. Individual single graph does not separate the shell, a subtlety explicitly handled here. Uniqueness and continuity of the Hamiltonian ODE imply the interior, exterior and individual boundary tori are invariant both forward and backward: orbit crossing between these sets would hit an invariant torus, impossible by uniqueness. The same applies to each sub-band bounded by the lower extreme and any interior graph. Thus, along a trajectory starting in B_E, the comparison θ>Θ(E,Q,s) is invariant for each s∈C; equality trajectories remain on that torus. No assertion that the Hamiltonian flow is integrable or confined outside the band.

Define

F(E,Q,θ)=∫_C 1{θ>Θ(E,Q,s)} ds

on the chosen angular chart containing all B_E. Write m=Leb(C)>0. For fixed E,Q this is a nondecreasing continuous function of θ, from 0 at/below lower extreme to m at/above upper extreme (endpoint equality at s_+ removes at most one s). To bound joint Lipschitz, compare two triples (E,Q,θ),(E',Q',θ'). Their indicator disagreement is contained in

{ s∈C : |θ−Θ(E,Q,s)|≤ |θ−θ'|+L(|E−E'|+dist(Q,Q')) }.

By the lower slope 1/2, this set has diameter at most four times the right-hand threshold, hence measure at most that quantity. Therefore F is jointly Lipschitz with deterministic uniform finite constant. Define U(E,Q,θ)=min(F,m−F) on the chart and zero outside it, interpreted periodically in θ. Since F is 0 or m outside the extreme graphs, U vanishes on a fixed neighborhood of the chart ends and this extension is globally Lipschitz. It is invariant: in B_E every comparison is invariant, hence F and U; outside B_E, U=0 and outside is invariant. It is nonnegative and not identically zero: for any fixed E,Q, F continuous reaches m/2 at an intermediate θ and U there=m/2. Joint continuity implies a nonempty open region of positivity in full energy-position-angle coordinates, not merely a positive-measure set on a single energy surface.

Choose a nonnegative smooth nonzero energy cutoff χ supported in the interior of I, positive on an interval. Define

G(Q,P)=χ(Hε(Q,P)) U(Hε(Q,P),Q,arg P)

when Hε∈I, and zero otherwise. On support, P stays in compact annulus bounded away from zero. Smooth coordinate maps and U Lipschitz give globally Lipschitz G with compact P support; zero extension near energy endpoints and angle chart endpoints is legitimate. G is invariant under normalized Hamiltonian flow because energy and U are invariant. It is nonnegative, nonzero on an open set, and supported where e·P>0. Transfer back to physical q,p by G_phys(q,p)=G(q/(2π),p/R). Then G_phys is globally Lipschitz, compact p support and invariant under actual deterministic Hamiltonian flow A. In particular A G_phys=0 distributionally: Hamiltonian flow preserves Gibbs measure, and applying its change of variables to the invariant Lipschitz observable then differentiating a compactly supported smooth test at zero gives the distributional equality. This avoids relying on pointwise differentiability along every trajectory.

Finally define h_e(q,p)=G_phys(q,p)−G_phys(q,−p). Reversal is exact time reversal for A, hence h_e invariant. It is odd, globally Lipschitz, compact momentum support, mean-zero for the Gibbs density and belongs to H_p^1. Its current correlation with g_e=e·p satisfies

<g_e,h_e>=2∫(e·p)G_phys(q,p) μ(dqdp)>0,

by p symmetry, sector positivity and open positive-measure support. The energy E(h_e,h_e) is finite and nonzero (a nonzero odd function cannot have zero momentum energy by Gaussian Poincaré). This is the required global Sobolev invariant. This construction did not extend KAM invariance by Whitney interpolation across chaotic gaps; it uses actual invariant barriers so the extension by flat cumulative measure is invariant on all gaps.

## 4. Consequences for the source problem

For each nonzero e, use h_e as test in the parent variational theorem, allowing real multiples t h_e. Maximizing 2t<g_e,h_e>−t² E(h_e,h_e) gives

lim_{γ↓0} γDγ(e) = C(e) ≥ <g_e,h_e>²/E(h_e,h_e) >0.

The limiting quadratic form C(e) (from the parent theorem) is positive for every unit direction, hence by finite-dimensional continuity its symmetric matrix is positive definite. Its upper bound C(e)≤β^-1 |e|² remains. Therefore every diffusion eigenvalue scales as γ^-1 with a finite positive coefficient, and so does the mobility tensor under the Einstein relation with fixed positive temperature. This covers every original planar potential class, including both the earlier analytic example (1.11) and the Figure5 example (4.1) for all δ and every fixed β>0. For finite-friction apparent power laws the tiny high-energy tail means observable crossover can occur much later; no quantitative onset or bound sharp in β is asserted. The asymptotic and simulations are not logically inconsistent.

For d=1, universal inverse-friction scaling is prior (Hairer–Pavliotis, Pavliotis–Vogiannou). For d≥3, codimension-two or higher fixed-energy KAM tori do not isolate angular bands; a positive-measure collection of invariant tori alone does not yield a global Sobolev invariant, so no extension is claimed.

## 5. Prior gates and audit 

Direct original arXiv and publisher scope checked. Direct conventional targeted searches for KAM, small/low friction, actual Langevin diffusion coefficient and mobility, high-energy KAM barrier Sobolev invariant, exact original author/title ID yielded no matching planar universal theorem. Classical KAM and Whitney foliation, finite-differentiability Bounemoura decisive input, and Pavliotis spectral projection all explicitly credited. Prior Chierchia–Gallavotti Smooth Prime Integrals for Quasi-Integrable Hamiltonian Systems, Nuovo Cimento67B (1982)277–295, https://www.mat.uniroma3.it/users/chierchia/REPRINTS/NuC82.pdf, establishes smooth prime integrals on suitable regions occupied by quasi-periodic motions; not claimed new. It does not on the accessible primary abstract assert the present globally invariant Lipschitz barrier construction or diffusion law. Exact repo searches 2206.09781, Langevin KAM, Pavliotis Stoltz Vaes all zero immediately before freeze (current internal parent proof ongoing). Specialty direct registry gate not independently verified; indexed negative results provisional. No claim first priority. Two independent internal mathematical/source reviews reconstructed the KAM dependence, radial intersection, two-graph topology, and Sobolev invariant. See accompanying audits and priority-gate record. Historical numerical prior Chen–Baldan–Ying (1996), DOI 10.1103/PhysRevB.54.8856, and Braun–Ferrando (2002), DOI 10.1103/PhysRevE.65.061107, credited; finite-friction fits are not disproved by this asymptotic theorem.