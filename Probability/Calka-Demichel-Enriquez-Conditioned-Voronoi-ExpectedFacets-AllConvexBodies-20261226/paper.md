# Expected facets of the prescribed-body Poisson–Voronoi cell in every dimension: weighted polar approximation and nucleus mixing

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed with the finite-hull Efron convention clarified, as in this editorial version. A prior-derived application with an explicit transfer to the actual conditional model, not a claimed new random-polytope universality theorem.

## 1. Exact source and prior

P. Calka, Y. Demichel, N. Enriquez, arXiv:1612.03029v1 *The Poisson-Voronoi cell around an isolated nucleus*, https://arxiv.org/pdf/1612.03029#page=43, Section 7.1, printed p.43: the authors give an all-dimensional flower Efron identity and explicitly discuss the difficulty of obtaining mean hyperface and defect-volume asymptotics for d≥3, with smooth and polyhedral cases distinguished. Their Theorem 1.1(iii) gives exact planar smooth mean vertex count; Theorem 1.2(iii) planar polygon log count. The published version *Large planar Poisson–Voronoi cells containing a given convex body*, Annales Henri Lebesgue 4 (2021),711–757, DOI10.5802/ahl.86, covers the planar model. This manuscript gives the facet (not all face dimensions) expected-value limit at the smooth-body scale in every d. It also gives the normalized limit for arbitrary convex bodies, possibly zero (so no nonzero leading logarithmic coefficient for polytopes is claimed).

The principal asymptotic tool is already proved by K. J. Böröczky, F. Fodor and D. Hug, *The mean width of random polytopes circumscribed around a convex body*, J. Lond. Math. Soc. 81 (2010),499–523, direct publisher-author copy https://publikationen.bibliothek.kit.edu/1000134240/118274371, Theorem 3.1 and Corollary 3.2, Eq. (2.2), and generalized curvature polarity Lemma 6.2. Their Theorem 5.3 gives the corresponding expected facets for finite iid circumscribed hyperplanes with general near-boundary density. Besau–Ludwig–Werner, arXiv:1611.04132, https://arxiv.org/pdf/1611.04132#page=3, reproduces this weighted theorem as Theorem1.2 and Corollary1.3. Thus the fixed-centered truncation, polar identity and weighted constant are deliberately credited as applications of established methods. Related high-density empty-ball Voronoi models have also used inversion and random hull methods; no novelty of inversion itself is claimed. New candidate application content is exact adaptation to the CDE arbitrary prescribed K Poisson process with singular interior polar intensity, no artificial cutoff, and the actual random conditional nucleus, with uniform transfer and rare exterior-anchor control.

Companion nucleus theorem, independently audited, /agent_notes/Calka-Demichel-Enriquez-AllDimensional-Conditioned-Poisson-Voronoi-Exact-Nucleus-FlowerCenter-Gaussian-Correction-RareEvent-Prefactor-Companion-20261226.md 14232 B SHA8a4907fee3e8bb0c1a3fba31cf3ce33686aa92b6e65c8cf03c5a6db90e7924cf: covering event exact conditional nucleus law, unique interior minimizing center and Gaussian concentration/prefactor. This is same CDE program, no extra named solve count. Conventional source/higher-dimensional conditioned cell, weighted vertices and polar approximation searches returned BFH and related work above; no exact stochastic prescribed-body random-nucleus facet asymptotic found in retrieved literature. Priority provisional, not claiming first fixed-nucleus formula.

## 2. The statement

Let K be any full-dimensional compact convex body in R^d, d≥2. A point x∈int K is fixed, an additional nucleus at x is inserted in a PPP of intensity λ on R^d, and its Voronoi cell C_{λ,x} is conditioned to contain K. Write f_{d−1} for its number of facets, κ_K(p) for generalized Gaussian curvature at almost every boundary point p, n_K(p) the exterior normal, and h_x(p)=(p−x)·n_K(p)>0. Put α=(d−1)/(d+1). With β_d the BFH constant

    β_d = [(d²+d+2)(d²+1)/(2(d+3)(d+1)!)] 
          Γ((d²+1)/(d+1)) [(d+1)/κ_{d−1}]^{2/(d+1)}

(where κ_j is volume of the j-dimensional unit ball), one has

    lim_{λ→∞} λ^−α E[f_{d−1}(C_{λ,x}) | K⊂C_{λ,x}]
       = C(K,x)
       = β_d 2^{dα}∫_{∂K} κ_K(p)^{d/(d+1)} h_x(p)^{(d−1)²/(d+1)} dH^{d−1}(p).

For the original uninserted PPP conditioned on the event S_λ that some cell contains K, write C_λ for that unique cell and x_*(K) for the flower-volume minimizing center (companion theorem). Then

    lim_{λ→∞} λ^−α E[f_{d−1}(C_λ) | S_λ]= C(K,x_*(K)).

For smooth C² positive-curvature K these limits are strictly positive, so the claimed exact leading expectation asymptotic follows. The formulas are finite for every convex body by the cited weighted theorem; if the integral vanishes they assert little-o on the displayed power scale. In particular they do not give the leading smaller order for polyhedral K. The fixed-nucleus limit is a prior-derived application of BFH; transfer to the original random nucleus uses the exact companion conditional law.

## 3. Polar inversion of actual conditional PPP

Translate x to zero and set L_x=(K−x)°; because x∈int K, L_x is compact full-dimensional and contains zero interior. The conditional environment is a PPP of intensity λ on the complement of the forbidden flower 2(F_K(x)−x). In translated coordinates y, its permitted points satisfy |y|≥2 h_{K−x}(y/|y|), modulo Lebesgue-null boundary. The inversion z=2y/|y|² is a bijection away from zero, with inverse y=2z/|z|² and absolute Jacobian 2^d|z|^{−2d}, so the image is a PPP on L_x\{0} with intensity measure λρ(z)dz, where ρ(z)=2^d|z|^{−2d}. Indeed the radial upper bound becomes |z|≤1/h_{K−x}(z/|z|), precisely the polar. The Voronoi halfspace inequality for competitor y is w·y≤|y|²/2 in coordinates relative to x, i.e. w·z≤1. Thus C_{λ,x}−x is the polar of the closed convex hull of the image process together with zero.

This image has infinite total intensity near zero, but is finite on sets bounded away from zero. Its closed hull H almost surely contains a positive-radius ball, as established in Section 4. On that event all sufficiently small image points lie strictly inside H, and finitely many points outside some smaller ball generate the hull; hence H is an ordinary full-dimensional polytope with zero interior. One way to see finiteness rigorously is to choose a deterministic scale in the countable sequence used in Section 4 for which a finite set of occupying balls already has hull containing B(0,r)>0. Then every point of norm<r is redundant. Hence polarity gives equality of facets of C and vertices of H. All arguments below refer to this literal polytope, not a countably infinite formal facet sum.

## 4. Removing the infinite inner polar intensity, with explicit error control

The following holds on any fixed convex body L containing zero interior, with ρ(z)=2^d |z|^{−2d}; write H_λ for hull of the singular PPP (including zero). Choose r0>0 with r0 B⊂L and take r1=r0/20. Fix finitely many unit directions u_i so each unit v has v·u_i≥3/4 for some i (compactness). For any 0<s≤r1 the balls B(4s u_i,s/4) are contained in L and bounded away from zero. If each contains a selected point z_i, then for each v some has v·z_i≥3s−s/4>2s. By supporting-function order their convex hull contains 2sB. Each ball has ρ-measure at least c s^−d (because its volume is constant times s^d and |z|≤17s/4). Therefore

    P(H_λ does not contain 2sB) ≤ C exp(−cλ s^−d).

Taking a geometric sequence s→0 and Borel–Cantelli implies finite-polytope property almost surely for each λ>0. In particular for any z with 0<|z|=s≤r1, P(z∉H_λ)≤C exp(−cλ s^−d).

The exact Poisson vertex identity here is

    E f_0(H_λ)=λ∫_L ρ(z) P(z∉H_λ)dz.                         (E)

Indeed adding a point outside the original compact polytope makes it an extreme point of the new hull (strict separating supporting functional), and adding a point in the old hull cannot give a new vertex except in the null coincidence with an existing vertex. For a deterministic z the boundary event need not be analyzed: insertion inside old boundary but not coincident with an old extreme point never creates a new extreme point. Coincidence has intensity-zero by simplicity. Apply Mecke on L\{0} (σ-finite), using the finite-hull property a.s.; otherwise work by increasing punctured domains and nonnegative integration. This proves (E), whose RHS finite: the singular part within r1 bounded by

    Cλ ∫_0^{r1} s^{−d−1} exp(−cλ s^−d)ds = O(exp(−c λ r1^−d)),

by substitution t=s^−d. The outer part has finite intensity.

Replace ρ by ρ_reg(z)=min(ρ(z), 2^d r1^{−2d}) on L, a bounded strictly positive continuous density including zero. Couple by thinning singular process to obtain finite regular PPP, identical on |z|≥r1. The same occupying-ball event at scale s=r1 uses points entirely outside r1, and ensures both hulls identical with all points inside r1 redundant. Its failure probability is O(e^{−c'λ}). On |z|≥r1, the expected integrals of the missing indicator in (E) for the two models differ by at most λ times finite ρ-measure times that failure probability. On |z|<r1, singular missing mass contribution is exponentially small by the preceding tail bound, and regular contribution at most λ times finite ρ_reg-measure times the same failure probability. Define H_λ^reg as the ordinary convex hull of the finite regular PPP alone, omitting the deterministic zero. On the common occupying-ball event this convention makes no difference because zero is strictly interior. On the empty-process event take its hull empty and f_0=0. Under these conventions the finite regular model has ordinary Efron identity even on degenerate/empty hull events; if an inserted point coincides with an existing vertex the coincidence is null, and all other insertions counted exactly as before. Thus

    |E f_0(H_λ) − E f_0(H_λ^reg)|=O((1+λ)e^{−c'λ})

for large λ; no comparison of number of vertices by monotonicity is presumed.

Conditional on the regular PPP cardinality N, the points are iid with distribution φ=ρ_reg/M, M=∫_Lρ_reg. BFH Corollary3.2 gives

    n^−α E f_0(H_n^iid) → β_d ∫_{∂L} κ_L(z)^{1/(d+1)} φ(z)^α dH^{d−1}(z),

for any convex body L and continuous positive boundary density. Poissonize with N mean λM. Since 0<α<1 and E(N/(λM))^α→1 (concentration and moment control), the limit also holds when averaging over N: for N≥N0 use the deterministic asymptotic with any prescribed ε, and finitely many smaller N contribute o(λ^α). The normalization M cancels from (λM)^α and φ^α. Because ρ_reg=ρ at boundary, and the singular-to-regular count error is exponentially small,

    λ^−α E f_0(H_λ) → β_d∫_{∂L} κ_L(z)^{1/(d+1)} (2^d |z|^{−2d})^α dH^{d−1}(z).

No differentiability or positive curvature assumption was required for this argument, and zero coefficient is allowed.

## 5. Transform back to original body

For smooth positive-curvature K-x, write p∈∂(K−x), u=n_K(p), h=p·u. The corresponding polar point is z=u/h and its outer normal v=p/|p|. The surface Jacobian is

    dH^{d−1}(z) = |p| h^−d κ_K(p) dH^{d−1}(p),

because the Gauss map p↦u has Jacobian κ_K, while radial parametrization z=u/h gives factor h^{−(d−1)}/(u·v)=|p|h^{−d}. The Gauss curvature of L is the surface Jacobian of its Gauss map z↦v. The radial projection p↦p/|p| has Jacobian h/|p|^d, giving

    κ_L(z)= h^{d+1}/[κ_K(p)|p|^{d+1}].

Substituting in the polar integral gives the displayed original-body integrand: curvature exponent d/(d+1) and h exponent 1−d+2dα=(d−1)^2/(d+1). For every nonsmooth convex K exactly the same equality follows from BFH Lemma 6.2, which states for any nonnegative measurable f(t,u) the polar integral of f(|z|^−1,z/|z|)|z|^{−d+1}κ_L^{1/(d+1)} equals the original integral of f(h_K(u),u) κ_K^{d/(d+1)}. Here use f(t,u)=2^{dα} t^{(d−1)^2/(d+1)}, since d−1+(d−1)^2/(d+1)=2dα. This proves the fixed-nucleus result without pretending the classical smooth Gauss-map derivation applies to singular boundaries. In d=2, β_2 2^{2/3}=4·3^{−4/3}Γ(2/3), with κ_K=1/r, so the source exact planar coefficient in Theorem1.1(iii) is recovered.

## 6. Uniform transfer to an anchor near the minimizing flower center

Translate the companion center x_* to zero and write L=K°. If |x|≤δ with δ sufficiently small, all x lie in int K and L_x=(K−x)° is the projective image of L under

    T_x(z)=z/(1−x·z).

The denominator is positive throughout L for δ<1/(2 max_{z∈L}|z|), and this map has inverse w↦w/(1+x·w) on L_x. The polar inequality h_K(z)≤1 transforms exactly to h_K(w)−x·w≤1. Projective map preserves segments as sets, hence convex hulls, extreme points and closed hulls on these compact regions. Its Jacobian is (1−x·z)^{−d−1} by the rank-one determinant formula. Pull back the singular intensity from L_x to L:

    ρ_x(z) = ρ(z)(1−x·z)^{d−1}.

In particular for fixed sufficiently small δ one has a_δρ≤ρ_x≤b_δρ on L\{0}, uniformly |x|≤δ, with a_δ=(1−δ max_L|z|)^{d−1}>0 and b_δ=(1+δ max_L|z|)^{d−1}. Both tend to one as δ↓0.

Couple PPPs of these three intensities λa_δρ, λρ_x, λb_δρ on the punctured L by standard marked thinning, so their hulls H_a⊂H_x⊂H_b. Let N_0(t)=E f_0(H_t) for singular density ρ on L, and N_x(λ)=conditional expected facets for actual anchor x. Important: vertex counts themselves are not monotone under hull inclusion. Apply exact identity (E) instead:

    (a_δ/b_δ) N_0(b_δ λ) ≤ N_x(λ) ≤ (b_δ/a_δ) N_0(a_δ λ).

For example lower bound uses ρ_x≥a_δρ and missing set L\H_x⊃L\H_b, followed by the identity at intensity b_δλ. This also proves all those expectations finite. Thus normalized limits in a shrinking neighborhood of x_*=0 are uniform in the needed sense: liminf over |x|≤δ at least a_δ b_δ^{α−1} C(K,0), and limsup at most b_δ a_δ^{α−1} C(K,0). Send δ↓0. This argument avoids assuming the fixed-parameter BFH convergence uniformly over a family of changing bodies.

## 7. Rare exterior and distant anchors: global expected-facet bound

For any x in R^d (not necessarily in K), the exact conditional environment given insertion and covering is PPP of intensity λ outside forbidden flower, which is contained in B(x,2M_x), M_x=max(1, sup_{p∈K}|p−x|). The conditional cell radius R= sup_{w∈C}|w−x| has tail

    P(R>r) ≤ C_d exp(−c_d λ r^d),    r≥8M_x.

To prove, take finite directions u_i as in Section 4 and balls B(x+(r/2)u_i,r/16). They are outside forbidden B(x,2M_x) at r≥8M_x, since their minimum distance ≥7r/16>2M_x. If all occupied by competitors, then any direction v meets a point y with v·(y−x)≥(3/8−1/16)r=5r/16, while |y−x|≤9r/16. The point x+rv therefore violates that competitor's Voronoi inequality strictly, since r·(y−x)·v>|y−x|²/2, and further ray distances do as well. Consequently C⊂B(x,r). Finite union void probability bounds the stated radius tail. This yields bounded full-dimensional polytope a.s.: radius finite; nearest competitor distance positive a.s. ensures interior; only finitely many points within 2R+1 may constrain the cell.

For an inserted potential competitor y in the permitted region, creating a facet requires that the original cell before insertion reach radius at least |y−x|/2. If this fails the new halfspace strictly contains original cell and contributes nothing. Apply Mecke to the actual conditional PPP: expected number of active competitors (at least the number of facets and equal except redundant coincident constraints, a null event) bounded by λ times integral of that radius-tail probability for each y. For r=|y−x|/2≥8M_x use the just proved bound; otherwise probability ≤1. Radial integration yields uniformly in x, λ>0,

    N_x(λ) ≤ C_d λ M_x^d + C_d,

because λ∫_{R^d} exp(−c λ |y−x|^d)dy is a dimension-dependent constant. Using ≥ rather than > in the tail is harmless by considering a slightly smaller radius or by strict containment from occupied-ball inequalities. This supplies the bound even for anchor outside K, where compact polar inversion is unavailable.

## 8. Averaging with the exact conditional nucleus

The audited CDE nucleus companion gives conditional density of x proportional to exp(−λΨ(x)), minimum x_* interior, and global bound Ψ(x)−Ψ(x_*)≥c_K |x−x_*|². Its normalization after multiplying by exp(λΨ_*) is of exact order λ^−d/2. Thus for any fixed δ>0 and finite q, the conditional expectation of (1+|x|^q) 1_{|x−x_*|>δ} is O_{K,δ,q}(e^−c'_{K,δ}λ) for λ≥1, by Gaussian-tail integral and normalization. The global bound Section 7 makes the contribution from exterior of this fixed δ neighborhood negligible even after normalization λ^−α. On the neighborhood, Section 6 traps the normalized conditional expected facets between bounds with the same limit as δ↓0; the probability of that neighborhood tends to one. This proves λ^−α E[f_{d−1}(C_λ)|S_λ]→C(K,x_*), including zero coefficient.

This answers the mean-hyperface aspect of the source higher-dimensional discussion for smooth K and gives the general convex-body power-normalized limit. No full face-vector, variance, CLT, support-point or polytope logarithmic leading asymptotic is claimed. The weighted approximation theorem and curvature duality are prior; the exact conditional transfer is the contribution, and priority is not asserted settled.
