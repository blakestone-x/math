# Universal exact critical terminal population power law for exterior catalytic branching

28 December 2026. Two independent cold internal mathematical/source audits passed. Companion to 19743B Grebenkov–Ye–Chaigneau critical all-moment transient manuscript, not another independent solve count of original mean question.

## 1. Source and scope

D. S. Grebenkov, *Diffusion-Driven Surface Autocatalysis in Exterior Domains*, arXiv2606.14133v2 (19 Oct 2026), J Phys A59 465004 (Nov20 2026), DOI10.1088/1751-8121/aebf3b, https://arxiv.org/html/2606.14133v2 §5 lines448–490 formulates general exterior steady nonlinear equation and explicitly proposes universal k^-3/2 large-population prefactor with geometry-dependent exponential cutoff. At critical rate cutoff disappears; current source lines 491–493 state the expected power law and leave the general exterior proof open. §3 already proves exact spherical distributions/coefficients, not claimed new. We establish rigorously the critical part for all smooth exterior geometries d≥3 and arbitrary smooth nonnegative spatial catalytic profile, including exact amplitude and point probabilities, not merely a tail bound. The noncritical exponential cutoff for arbitrary geometry remains separate; no general sub/supercritical exponent claim.

This is the same pure binary, no-death, reflected Brownian boundary-local-time process in preceding companion, with Γ compact smooth boundary of connected exterior, d≥3, q=θ a, a smooth nonnegative nonzero, θ=θ_* critical weighted rate. Critical means B=Λ0−q nonnegative with simple kernel span φ, φ>0 L²(Γ)-normalized, U=P0φ>0 decaying harmonic. All spectral facts and actual first-event operator established in companion; below repeat necessary boundary renewal details. Source Grebenkov–Ye arXiv2512.05637v3, Grebenkov–Chaigneau2407.09864v3, and general catalytic branching/analytic combinatorics techniques credited. No novelty of the classical Galton–Watson 3/2 exponent or transfer theorem; the contribution is rigorous extension of source's conjecture to spatial boundary continuum and exact amplitude.

## 2. Theorem

N(t) starts from one at x∈clΩ; it grows monotonically. Let N∞=lim N(t)∈N∪{∞}, counts all permanently escaped particles (no removal). At critical q,
 N∞ finite a.s. for every x, but E N∞=∞. Put
                C = [ (∫Γ q φ)/(∫Γ q φ³) ]^(1/2).
Then
 P_x(N∞=k) ∼ C U(x)/(2√π_geom) · k^(-3/2),
 P_x(N∞>k) ∼ C U(x)/√π_geom · k^(-1/2).          (1)
In particular the *point probability* pure power prefactor holds for every starting location, and the terminal distribution is proper. Amplitude invariant under positive rescaling φ, because C scales inversely and U scales proportionally. For constant catalytic sphere radius R, φ=(surface area)^-1/2, C=√(surface area), so C U(x)=(R/|x|)^(d−2); at boundary amplitude 1/(2√π_geom), matching exact critical binary Catalan distribution in the source.
This is a terminal-in-time statement, not a finite-t population scaling. Critical all transient moments in prior companion coexist with a.s. finite random terminal population and infinite terminal moments k≥1.

## 3. Positive compact first-reaction operator

Let Λ=Λ0 and K=(Λ+q)^−1 q on C(Γ), multiplication by q on the right. It is the first reaction location kernel for a boundary-started particle with eventual reaction before escape; first reaction time may be ∞. Standard elliptic regularity yields compactness on continuous boundary functions: (Λ+q)^−1 is inverse of a positive elliptic first-order operator, maps L^r to W^{1,r} for finite r>1 on compact smooth boundary, hence maps bounded C data into C^γ if r>d−1. Alternatively use local Neumann regularity as in transient companion. It is positivity preserving; for any nonnegative h with qh not identically zero, Kh>0 everywhere by positivity of Robin solution, maximum principle and Hopf. Put a0=1−K1; this is escape-without-reaction probability. It is strictly positive everywhere because d≥3 reflected Brownian leaves compact sets eventually and total boundary local time finite a.s. (can also prove directly a0 solves harmonic Robin on Γ with limit1 at ∞, strong maximum principle and Hopf giving a0>0). Since Γ compact, min a0>0. Also K1>0 everywhere since q not identically zero.

For boundary generating function G(z)=E[z^{N∞};N∞<∞], |z|<1, first-branch decomposition gives
                      G(z)=z a0+K(G(z)^2).        (2)
No-reaction count is one; after first reaction two independent children yield product. This is same source nonlinear integral equation. For x interior, use escape probability a_x and first-reaction kernel K_x=P0 K (evaluation at x), G(z,x)=z a_x+K_x(G(z)^2), with a_x=1−K_x1. Equivalently G(z,x)=z+P0(G(z)|Γ−z) since decaying harmonic extension, or algebra by K_x expression. Formula holds for starting boundary too.

The critical eigenfunction satisfies Kφ=φ/2 by Λφ=qφ. Consequently ∥2K∥_φ=1 in weighted sup norm ∥h∥_φ=max |h|/φ. The nonnegative left eigenfunctional is
 ℓ(h)=∫Γ q φ h,
with ℓ(Kh)=ℓ(h)/2 by selfadjoint Λ+q and (Λ+q)^−1(qφ)=φ/2. Even if q vanishes on some boundary region, ℓ(φ)>0. Kernel of I−2K is exactly span φ: any continuous kernel vector solves Λh=q h, initially distributionally then smooth by elliptic bootstrapping. The simple spectral ground at zero proves geometric simplicity. Algebraic simplicity also follows because ℓ((I−2K)h)=0 but ℓ(φ)>0, so no generalized eigenvector. Fredholm index zero for compact K implies range exactly {h:ℓ(h)=0}. The restriction of I−2K to this hyperplane is boundedly invertible onto it.

## 4. Critical a.s. finiteness and real asymptotic

For real 0≤z<1 put ε=1−z, v(z)=1−G(z)|Γ. Then v∈[0,1] and substitution into (2) gives
                    (I−2K)v+K v²=ε a0.           (3)
The boundary generating functions are continuous: even if initially constructed as bounded measurable functions by a probabilistic sum, equation (2) and compact smoothing K on bounded data imply continuity and uniform equicontinuity in real z∈[0,1). As z↑1, each G(z,x) increases to mass of the event N∞ finite. Compactness yields uniform limit along subsequences, which must equal the pointwise limit by monotonicity; hence full uniform limit v0. Apply ℓ in (3), using ℓ(a0)=ℓ(1)/2:
                    ℓ(v²)= ε ℓ(1).              (4)
At ε=0, v0≥0 implies q v0²=0 everywhere by continuity and qφ≥0, so K v0²=0. Then (3) gives v0=cφ and (4) gives c=0. Accordingly N∞ is finite a.s. at every boundary start and, by first-event relation, every interior start. v→0 uniformly.

For real small ε, decompose v=tφ+w with ℓ(w)=0 and t=ℓ(v)/ℓ(φ), positive for ε>0. Invert complementary equation using bounded inverse to obtain ∥w∥∞=O(ε+∥v∥∞²); uniform smallness gives ∥v∥∞=O(t+ε). The analytic argument below proves sharper expansion v=C√ε φ+O(ε) directly. Already (4) indicates exact amplitude: if w=o(t), t² ℓ(φ²)∼ε ℓ(1), yielding C specified. No reliance on moment divergence for finite-population probability.

## 5. Holomorphic square-root singularity

Work in complex Banach C(Γ). Let P(h)=φ ℓ(h)/ℓ(φ), Q=I−P. The polynomial equation (3) is analytic in complex t,ε,w. On complementary subspace Q C, derivative in w at (t,ε,w)=(0,0,0) is invertible restriction of I−2K. Analytic implicit function theorem gives unique analytic w=w(t,ε) near origin, w(0,0)=0, ∂_t w(0,0)=0, hence w=O(|ε|+|t|²), solving Q(3). Full scalar condition by ℓ is exactly
 F(t,ε)=ℓ((tφ+w(t,ε))²)−ε ℓ(1)=0.
Its derivative wrt ε at origin is −ℓ(1)<0, derivative wrt t zero, second derivative wrt t is 2ℓ(φ²)>0. Therefore there is analytic ε(t)=a t²+O(t³), a=ℓ(φ²)/ℓ(1)>0, with F=0 exactly. Factor ε(t)=t² H(t) where H analytic H(0)=a, choose analytic square root near t=0. Then ρ=t√H(t) is analytic local coordinate with derivative √a≠0 and its analytic inverse t=T(ρ)=ρ/√a+O(ρ²). Thus actual positive real branch for ε>0 small is t=T(√ε) (not negative branch, since t=ℓ(v)/ℓφ≥0 and v not zero). This gives a convergent Puiseux expansion in ρ, analytically extended to a slit neighborhood of z=1:
                   G(z)|Γ=1−Cφ (1−z)^(1/2)+O(1−z).       (5)
Identity with actual PGF on overlap follows analytic uniqueness from positive real interval. Each term in O(1−z) is analytic in √(1−z): after subtracting the linear analytic term the next nonanalytic order O((1−z)^(3/2)). For x interior use G(z,x)=z+P0(G(z)|Γ−z), a bounded linear evaluation on C, giving coefficient C U(x) and same Puiseux expansion.

It remains essential to rule out other unit-circle singularities, not merely appeal to Tauberian for point probabilities. The proper PGF series of boundary densities has uniformly summable coefficients: finite partial sums continuous by first-branch recursive coefficient equations, monotonically increasing pointwise to1, uniform by Dini on compact Γ (or uniform real-limit from §4 plus positivity). Thus G(z)|Γ extends continuously in C norm to |z|≤1. Moreover P_x(N∞=1)=a0(x)≥a_min>0 on Γ, and P_x(N∞=2)=K(a0²)(x)≥a_min² K1(x) has positive minimum. For z=e^{iθ}≠1, triangle inequality retaining those two terms gives uniformly
 |G(z,x)| ≤ |a0(x)z+p_2(x) z²| +1−a0(x)−p_2(x) ≤1−δ_z
for some δ_z>0 by strict triangle inequality and compact boundary. This uses probabilities of consecutive values and excludes periodic lattice support. The Fréchet derivative of (2) in G is I−2K(G(z)·), invertible by Neumann series because in φ-weighted sup norm its subtracted operator has norm≤1−δ_z. The analytic implicit function theorem therefore extends G through each unit-circle point z≠1. The local branch patches to original disk by continuity and uniqueness. Finite covering of arcs away from1, together with the slit neighborhood expansion at1, produces a standard Δ-domain: analytic on |z|<1+η outside a fixed narrow cone issuing rightwards from1, for some η>0 and acute angle. For each fixed interior x the same extension follows from linear evaluation as before. This is sufficient for classical singularity transfer.

By the ordinary square-root transfer theorem (equivalently binomial coefficients and standard Darboux contour, Flajolet–Odlyzko), [z^k](1−z)^(1/2) ∼ −k^-3/2/(2√π_geom). Constant and linear analytic terms do not affect k≥2; next Puiseux nonanalytic order gives smaller O(k^-5/2) via transfer. Equation (5) yields exactly the first assertion of (1); summing positive probabilities gives second by integral comparison. Since amplitude positive, mean infinite and all positive moments of order≥1/2 infinite (tail exponent1/2). In particular all integer moments infinite as stated. This is not only a tail Tauberian theorem; no uncontrolled oscillatory coefficient assumption.

## 6. Prior gate and limitations

Direct later source §5–6 exact generic open prediction verified above, original spherical Catalan law explicitly credited. Its general stationary nonlinear operator is the starting point, not claimed new. General Galton–Watson total progeny tail and square-root singularity analytic combinatorics are canonical priors; spatial continuum proof uses positive compact first-reaction and Fredholm kernel, not finite-type reduction. Classical reference Flajolet–Odlyzko, *Singularity analysis of generating functions*, SIAM J Discrete Math 3 (1990), 216–240, and Flajolet–Sedgewick *Analytic Combinatorics*, Chapter VI. No new singularity-transfer theorem claimed.

Specialty gate same direct current source ID checks as transient companion: WRS 2606.14133 and 2512.05637 0 matches, direct Diderot and Luminary autocatalysis 0, live repo both IDs no match, broad conventional source/catalytic branching searches found the expressly credited source/prior. Additional broad terms multitype/infinitely many types square-root total progeny are relevant prior methods; exact generic exterior amplitude/proper PGF and nonspherical analytic continuation not found, historical priority provisional. Scope smooth geometry/profile, no discontinuous patches, no killing, no d2, no noncritical exponential-cutoff theorem here; generic *critical* prediction proved. No external action or device claim.