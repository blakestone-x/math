# Joint critical first-loss time and species identity for coupled immigration diffusions

Companion to the reversible and stationary-current extinction-time theorems in this packet. All assumptions and notation are those theorems: target set J, ε_i→0, a_i→a_i*≥1 for target indices, r_i=c_i κ_i(a)/I_i, I_i=∫_{ε_i}^1 x^(−a_i)dx, and r=Σ_{i∈J}r_i. Use the explicit reversible box or orthant parameter classes (including the linear gamma example), or either explicit nonreversible class from the second companion. In particular the nonreversible unbounded case retains a_i(k)>1 for every index; no additional assertions for arbitrary general potentials or nonconservative currents.

## Theorem

Let C_k be the index of the first target species with X_i(τ_k)≤ε_i, resolving ties by choosing the smallest index. On the event of starting below threshold choose the smallest such index as well. Then for every fixed t≥0 and i∈J,

  P_{π_a}(r τ_k≤t, C_k=i) − (r_i/r)(1−exp(−t)) →0.

In particular P(C_k=i)−r_i/r→0, and simultaneous first losses have probability tending to zero. For every fixed integer m≥0,

  E[(r τ_k)^m 1_{C_k=i}] − (r_i/r)m! →0.

If r_i/r converges for every i then the limiting first-loss label and rate-normalized time are independent, with label law given by those limiting proportions and time Exp(1). Even without convergence of the rate ratios the displayed errors vanish. Thus leading stationary circulation invisibility extends to the species identity as well, not just the total first-loss lifetime, in the specified nonreversible class.

## 1. Smooth cutoff and coordinate flux allocation

Let U be the pre-loss region. Fix δ∈(0,1/3), and a smooth taper χ_δ(x) equal to 1 for x≤δ/2, equal to 0 for x≥δ, with 0≤χ≤1. For i∈J put

  D_i=∫_{ε_i}^δ χ_δ(x)x^(−a_i)dx,
  g_i(x)=D_i^(-1)∫_{ε_i}^x χ_δ(y)y^(−a_i)dy    (x≥ε_i).

Then g_i(ε_i)=0, g_i=1 beyond δ. On the pre-loss region define the product cutoff f_0=∏_{j∈J}g_j and boundary lift

  ψ_i=(1−g_i) ∏_{j∈J\{i}}g_j.

The cutoff f_0 is extended by zero outside U; the ψ_i may instead be smoothly extended below each target threshold, with bounded derivatives for fixed k and eventually constant near zero. Such extensions exist because all ε_i>0 and g_i is smooth there. Only values on the closure of U matter. Both f_0 and ψ_i take values in [0,1] there. The normalized zero-trace cutoff is f=f_0/||f_0||₂. Let E be the reversible weighted gradient form and E_j its j-th coordinate contribution.

Choose δ=δ_k↓0 sufficiently slowly by a diagonal argument, as in the nonreversible companion. For fixed δ, D_i/I_i→1 and ∫_{ε_i}^δ χ_δ² x^(−a_i)dx/I_i→1 because I_i→∞ and the omitted portions lie in a fixed compact interval bounded away from zero. For every fixed positive x_i, g_i(x_i)→1. The slowly varying diagonal can preserve all the limits below for every i,j, since their number is finite.

The one-coordinate variance contributions satisfy

  E_i(f_0)=r_i(1+o(1)),         ||f_0−1||₂→0.

To see the first estimate, substitute g_i'=χ_δ x^(−a_i)/D_i. The energy is

  c_i D_i^(-2)∫_{ε_i}^δ χ_δ(x_i)^2 x_i^(−a_i)
   [∫ π_a(x)x_i^(1−a_i) ∏_{j≠i, j∈J} g_j(x_j)^2 dx_{−i}]dx_i.

When x_i∈[0,δ], the inner bracket approaches κ_i(a) in the two-step limit k→∞ then δ↓0, uniformly in x_i: on a compact range of x_{−i} use uniform continuity of exp(−V), and on the orthant use the same dominating tail as in the baseline. The product g_j² tends to one almost everywhere with uniform integrable domination. This proves the relative claim, including when r_i is much smaller than r. The L² assertion follows by the same domination, since π(U)→1. Consequently E(f)∼r, f→1, and the normalized cutoff inherits the estimates E(f−u)=o(r) and E(f,z)=o(√r)√E(z) for z⊥f, where u is the reversible principal eigenfunction, exactly as in the nonreversible proof.

We also have

  E(ψ_i) = O(r),     E(f,ψ_i)=−r_i+o(r),    ||ψ_i||_{L²(U,π)}→0.

Indeed the i-derivative of ψ_i is minus the i-derivative of f_0; hence that energy pairing is −E_i(f_0). For j≠i, j∈J, the pairing of derivatives has factor g_i(1−g_i) times g_j'² and other g factors of modulus ≤1. After integrating x_j, the coefficient of 1/I_j tends to zero, because g_i(1−g_i)→0 almost everywhere on the face integral, and the compact-plus-tail uniform dominated convergence just used applies again. The bound E(ψ_i)=O(r) follows by bounding all other factors by one and integrating the same derivative squares. The L² assertion is direct dominated convergence. These estimates hold with normalized f as well, since ||f_0||₂→1.

For a nonreversible drift b denote Bψ=b·∇ψ. The derivative estimate in the preceding companion applies to ψ_i too, giving ||Bψ_i||_{L²(U,π)}=o(√r), since its derivatives are sums of the same single-coordinate cutoff derivatives times factors bounded by one. A stronger L¹ estimate holds:

  ∫_U |Bψ_i|dπ = o(r).

In fact |b_j|≤C x_j on the box, or ≤C x_j(1+Σx_l) for the explicit orthant currents. Multiplying |b_j g_j'| times the weight x_j^(a_j−1) leaves ≤C χ_δ(x_j)/D_j (times a uniformly bounded marginal integral of 1+Σx_l in the orthant). Integrating over the layer bounds the contribution by Cδ/D_j. Summing and using that δ→0 proves the L¹ claim. For b=0 all these claims hold trivially.

## 2. Adjoint killed evolution and integrated transverse energy

Use the adjoint killed evolution v(s)=(P_s^U)^*1_U in L²(π). Its value is the density relative to π of the unnormalized distribution at time s of paths from π initially in U that survive up to time s. The reversible case is self-adjoint; the compact-box current is reversed in the adjoint, by skewness. The same energy identity and contraction hold regardless of the sign of the current:

  ||v(s)||≤1,      ∫_0^T E(v(s))ds≤1/2.

On the nonreversible orthant initially do this on U_R, the bounded exhausting rectangles from the preceding companion. The adjoint has reversed current on U_R, since testing functions vanish on its whole boundary. Take the normalized f_R described there, approximating f both in gradient energy and advection derivative norm as R→∞ at fixed k. Below write F=f or F=f_R, e=E(F), v the corresponding adjoint evolution, and

  a(s)=〈v(s),F〉,    z(s)=v(s)−a(s)F.

As proved in the preceding companion, E(z)≥(G/2)||z||² for z⊥F and there is a coefficient η=o(1) such that

  |E(F,z)|+|〈BF,z〉|≤η√r√E(z),
  a'(s)=−e a(s)+d(s), |d(s)|≤η√r√E(z(s)).

The same estimates apply for either current sign. In the exhausted case η means an η_{k,R} with limsup_R η_{k,R}≤η_k→0. In the reversible orthant with accessible non-target zero faces there is no such exhaustion: directly use the reversible closed-form killed semigroup, so these faces remain reflecting.

The additional observation is the integrated smallness of the orthogonal component. Weakly differentiating its squared norm yields

  ½ (d/ds)||z||² = −E(z)−a E(F,z) ± a〈BF,z〉
                   ≤ −½ E(z)+½ a²η² r.

The derivative of a(s) disappears because z⊥F, and the skew self term vanishes. This is justified by the same standard weak-evolution energy differentiation with F in the form domain; the functions z inherit the integrated form norm and their time derivatives lie in the dual. It may equivalently be proved first for smooth regularized initial data and then in the contraction limit. Since |a|≤1, for T=t/r, fixed t,

  ∫_0^T E(z)ds ≤ ||z(0)||²+η² t = o(1).

Here ||z(0)||→0 because 1_U and F both approach 1 in L², at first letting R→∞ when exhausted. Also the projection estimates of the preceding companion give, uniformly for 0≤s≤t/r,

  a(s)−exp(−rs)→0.

Indeed the error bound η√(rs)√(1+2es), the fact a(0)→1, and e/r→1 are uniform on that interval. In the exhausted case the limit R→∞ at fixed k is taken before k→∞, as always. In particular

  r∫_0^(t/r) a(s) ds → 1−exp(−t).

These bounds do not require an eigenbasis of the non-self-adjoint generator.

## 3. Stopped Green identity for a nonzero boundary test

We explain the needed identity to avoid treating ψ_i as a zero-trace part-form test. For fixed k first consider the reversible orthant or the compact models. Extend ψ_i smoothly to the whole state space as above with its derivatives zero near target zero faces; it is independent of all non-target coordinates and constant in each target coordinate above δ. Thus it has zero normal derivative on reflecting upper faces, and at all lower faces its own normal derivative is zero. It is in the full reflecting gradient form domain: boundedness, bounded derivatives for fixed k, and the radial tail (on the orthant) justify upper cutoff approximation. The interior generator applied to it is in L²(π), because derivatives are bounded for fixed k and supported in bounded ranges of the target coordinates, and the explicit potentials and drifts have at most polynomial growth. Integration by parts on the reflecting domain gives that generator as its full weak generator; core tests suffice, and no reflecting-face flux remains. In the orthant the exponential tails justify upper cutoff removal. It therefore has the stopped Dynkin formula for the continuous diffusion, for almost every start under π. For the bounded box this is also the standard reflected diffusion formula; at accessible non-target faces its derivative is zero.

In the case of nonreversible orthant, use bounded rectangles U_R and the ordinary stopped Itô formula for the smooth bounded-on-closure function ψ_i, with no requirement of zero boundary values. On U_R all coefficients are smooth and uniformly elliptic. In all cases initial law is π restricted to the pre-loss region used (not normalized). Let τ denote its exit time and let X stopped at τ be the continuous path, before killing. Then, for T>0,

  E_{π}[1_{X_0∈U} ψ_i(X_{τ∧T})] − ∫_U ψ_i dπ
   = ∫_0^T 〈v(s),L^{nr}ψ_i〉_{π,U}ds
   = ∫_0^T [−E_U(v(s),ψ_i)+∫_U v(s) Bψ_i dπ] ds.

In the exhausted case replace every U by U_R and τ by that bounded-region exit. The first equality is stopped Dynkin and killed-density duality. The second follows from the zero trace of v(s) at the killed faces; in the reversible orthant and compact cases its natural reflecting faces were already addressed by the full-generator identity. For U_R one integrates by parts directly with v(s) zero on every artificial face. These hold for almost every s>0 when v(s) is in the form domain, and the time integrals are finite by energy Cauchy–Schwarz and L² boundedness. Thus the identity is for the inhomogeneous boundary test by testing the generator against the killed density, not by putting ψ_i incorrectly in the part-form domain.

On U_R the left side converges to the desired actual stopped expression for each fixed k,T as R→∞: the conservative interior path remains in some finite rectangle away from non-target zero faces throughout [0,T] almost surely, and on survival or actual first hit the artificial boundaries eventually do not intervene. The bounded function ψ_i on closure U permits dominated convergence; initial points in U_R exhaust U. The fixed-k energy and advection pairings with F=f_R tend to those with f on U because f_R→f in the gradient norm and L², while ψ_i and Bψ_i have finite norms. Hence it suffices to estimate the right side uniformly after exhaustion.

## 4. Flux integral yields the label and time law

The initial and surviving-terminal contributions of ψ_i vanish in the limit: ∫_U ψ_i dπ→0 and |〈v(T),ψ_i〉|≤||v(T)|| ||ψ_i||_{L²(U,π)}→0. The same bounds hold after exhaustion. Thus the left side of the stopped Green identity equals the target weighted loss mass

  W_i(T)=E_π[1_{X_0∈U, τ≤T} ψ_i(X_τ)]

up to o(1) (after exhaustion as necessary).

Now decompose v=a F+z on the right. The principal gradient term is −E(F,ψ_i)∫_0^T a(s)ds, which by section 1 and the fixed-k exhaustion limit is (r_i+o(r))∫ a(s). Its limiting difference from (r_i/r)(1−exp(−t)) at T=t/r is zero. The transverse gradient term is bounded absolutely by

  √(T E(ψ_i)) [∫_0^T E(z)ds]^(1/2) = o(1),

because E(ψ_i)=O(r) and the transverse energy integral tends to zero. For the principal current term use the L¹ estimate, not merely the L² estimate: f is bounded by 1/||f_0||₂→1 (same after exhaustion). Thus |∫F Bψ_i|≤o(r), and integration over T=t/r contributes o(1). The transverse current term has absolute bound

  ||Bψ_i||₂ √T [∫_0^T ||z||² ds]^(1/2) = o(1),

by the uniform coercivity for z and section 1. These prove

  W_i(t/r) − (r_i/r)(1−exp(−t)) →0.

On an exit where exactly one target, say i, hits its threshold, ψ_i(X_τ)=∏_{j≠i}g_j(X_j(τ)) lies in [0,1], and ψ_j(X_τ)=0 for every j≠i. At a simultaneous exit all these boundary test values are zero, since at least two target factors vanish. In particular W_i≤P(X_0∈U,τ≤T,C_k=i), regardless of which tie-breaking rule is used. Summing W_i over i gives 1−exp(−t)+o(1), which is also the total loss probability from the lifetime theorem, up to initial excluded mass π(U^c)→0. The total nonnegative deficit therefore tends to zero. It follows that every individual W_i differs from its actual label probability up to T by o(1), and the total simultaneous-exit probability up to T tends to zero. Including the initially excluded mass changes each probability by at most π(U^c)→0. The t=0 conclusion is immediate from the same vanishing initial mass.

Finally the common exponential survival bound of the preceding theorems permits T=t/r and then t→∞. This gives P(C_k=i)=r_i/r+o(1) and negligible simultaneous exits over the full lifetime. For m≥1 use the identity E[(rτ)^m 1_{C_k=i}]=∫_0^∞ m t^(m−1)P(rτ>t,C_k=i)dt. At every fixed t the integrand probability differs from (r_i/r)e^(−t) by o(1), while both are bounded by exp(−t/2) for sufficiently large k. Dominated convergence proves the asserted moment difference even without convergence of the individual rate ratios. The m=0 case is the label probability. This proves the whole claim.

## Scope

The first loss is a first threshold crossing of the original conservative immigration diffusion. It is not a model of extinction cascades after permanently removing species. The result includes arbitrary threshold asymmetry and unequal critical parameters with rates on disparate scales. Both stationary Gibbs and small-target capacity techniques are classical; the distinct result is the explicit simultaneous critical rates and their allocation to the first observed loss in the coupled degenerate model, including the stated stationary currents. All related-work limitations of the two companions apply.
