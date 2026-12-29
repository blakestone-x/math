# Anchored two-point Wasserstein determination of all bounded-support laws in spaces of p-negative type

Frozen December 29, 2026. Primary Mohammad Alattar, Mauricio Che, David Lenze, *Two-point measures and isometric rigidity of Wasserstein spaces*, arXiv:2612.25660v1, December 16, https://arxiv.org/html/2612.25660v1. Their §3 Lemma 3.2 gives difference-law reconstruction already on general Polish spaces, and Proposition 3.1 determines finite-support laws for geodesic bases under standing 1<p<∞; we credit both. Earlier separately audited companion the companion proof establishes finite-support recovery without negative-type or geodesic assumptions using a diameter peeling argument. The present result concerns arbitrary, possibly diffuse, bounded-support laws on p-negative-type spaces, requiring only the TWO-POINT TARGETS WITH ONE FIXED ATOM, rather than all two-point targets. A companion exponential moment statement permits unbounded support with explicit integrability on both laws. No assertion for all arbitrary unbounded laws or arbitrary metric isometric rigidity.

Classical antecedents: I. J. Schoenberg, *Metric spaces and positive definite functions*, Trans. Amer. Math. Soc. 44 (1938), 522–536, DOI 10.1090/S0002-9947-1938-1501980-0, Hilbert squared-distance embedding of conditionally negative definite kernels. Closest direct kernel antecedent: Johanna Ziegel, David Ginsbourger and Lutz Dümbgen, *Characteristic kernels on Hilbert spaces, Banach spaces, and on sets of measures*, Bernoulli 30(2) (2024), 1441–1457, DOI 10.3150/23-BEJ1639, arXiv:2206.07588, Theorem 3.1 proves the Gaussian kernel is integrally strictly positive definite on a separable Hilbert space for all finite signed measures. Their Lemma 3.3 addresses Hilbert Laplace transform determination. Our proof can use their Gaussian theorem by a simple reweighting, explained below, or the elementary tensor expansion; the kernel determination itself is not new. The source-specific connection from a fixed-anchor Wasserstein probe profile to an exponential dot-product kernel, including bounded-support inference for the competing law, is the claimed corollary. No first characteristic-kernel or Hilbert moment technique.

Prior gate: already searched current/historical indexed “two-point Wasserstein negative type Hilbert determination”, “distance differences measure determination”, anchored probes and related exact phrasing; source and conventional characteristic kernels, no exact bounded-support anchored theorem found. Prior worker provisional clear source IDs and topic, direct WRS exact source prior zero from earlier companion; final precise scope/registry gate pending. Own exact source companion known as stated, not duplicated. No publication until dual hard independent review.

## 1. Statement

Let (X,d) be a nonempty Polish metric space, p>0, and suppose d^p is a conditionally negative definite kernel: for every finite x_1,...,x_N∈X and real c_i with Σ c_i=0,
 Σ_{i,j} c_i c_j d(x_i,x_j)^p ≤0.
Equivalently X admits an injective map φ into a real Hilbert space H such that
 ||φ(x)−φ(y)||²=d(x,y)^p.
This is called p-negative type; strong negative type is not required. Fix any one anchor o∈X; it need not lie in either support. Define
 h_x(z)=d(z,x)^p−d(z,o)^p     (x,z∈X).
Let μ,ν be probability laws with equal one-dimensional pushforward laws
 (h_x)#μ=(h_x)#ν for every x∈X.                         (A)

The following each suffices to conclude μ=ν:
(a) μ has bounded support (no boundedness assumption on ν is initially required).
(b) There exists a>0 such that both μ and ν satisfy
 ∫ exp(a d(o,z)^p) dμ(z)<∞ and ∫ exp(a d(o,z)^p) dν(z)<∞.    (B)
No compactness, finite support, geodesicity, finite-dimensional Hilbert realization, or density assumption. The moment condition in (b) is a genuine extra assumption on both laws, not inferred from (A).

When p≥1, (A) follows from equality of distances
 W_p(μ,(1−t)δ_o+tδ_x)=W_p(ν,(1−t)δ_o+tδ_x)
 for every x∈X, 0≤t≤1,                              (W)
for μ,ν∈P_p(X). Thus on every bounded Polish p-negative-type space, for p≥1, the entire probability space is determined by this single-anchor probe family. Every isometric self-embedding fixing this probe family pointwise is identity. Indeed, even a non-surjective isometric embedding preserving all these probes fixes every bounded-support μ by (W) and (a), hence every measure by W_p-density of finite-support laws. This last conclusion is also a corollary of earlier finite-support determination if all two-point probes are fixed, but here the fixed-anchor family is strictly smaller in general. No claim arbitrary isometries preserve the anchored family.

For 0<p<1 we assert the distance-difference law theorem, not an order-p Wasserstein metric statement. Probability could be replaced by finite positive laws of equal mass by normalizing; zero common mass trivial.

## 2. Precisely prior difference-law reconstruction

For p≥1 and λ∈P_p(X) define F(t)=W_p(λ,(1−t)δ_o+tδ_x)^p. The target is a two-point measure (a Dirac at t=0/1 or x=o). Splitting λ into two nonnegative submeasures is equivalent to coupling λ to these two sites. For x≠o,
 F(t)=∫ d(z,o)^p dλ(z)+inf_{0≤η≤λ,η(X)=t}∫ h_x(z) dη(z).
The integrals are finite because λ has finite p-moment and fixed endpoints. Minimizing F(t)−u t over t∈[0,1] selects all λ on h_x<u, none on h_x>u, and an arbitrary fraction on h_x=u. Consequently its argmin set is the interval [λ{h_x<u},λ{h_x≤u}]. To see attainment for fixed t, choose a quantile threshold and split any atom of the level distribution (use suitably scaled restriction); optimization over all submeasures gives the stated global minimizers. Therefore F determines the CDF of h_x#λ exactly. Equality of (W) implies (A) for every x; x=o is trivial. This is source Lemma 3.2, reproduced only to specify the prior mechanism and the endpoint p=1, which follows from the same proof. No cost offsets used after (A).

## 3. Boundedness of the competitor inferred from the anchored laws

Assume (a). Because X is separable, each probability has full measure on its closed support (use the countable base to show complement has null measure). Let R=sup_{z∈supp μ}d(z,o)<∞. This radius is finite even if o is not in supp μ. Suppose x∈supp ν and d(x,o)>2R. For every z∈supp μ, the triangle inequality gives d(z,x)≥d(x,o)−d(z,o)>R≥d(z,o). Hence h_x(z)>0 on supp μ, so its μ-pushforward has no mass in (-∞,0). However h_x(x)=−d(x,o)^p<0. The function h_x is continuous in z, so an open neighborhood of x has h_x<0 and positive ν-mass, by x∈supp ν. This contradicts (A). Therefore supp ν⊂closed ball of radius 2R around o. This includes R=0 (then both measures are δ_o). The inference uses only the single anchor o and works for every p>0, without negative type. In particular the union of supports is bounded in assumption (a).

## 4. Fixed-anchor laws give exponential kernel cancellation

Use the classical Schoenberg map, translating to arrange φ(o)=0 and taking H to be the closed linear span of φ(X). For clarity the embedding follows directly from conditional negative definiteness: kernel
 K(x,y)=[d(x,o)^p+d(y,o)^p−d(x,y)^p]/2
is positive semidefinite, by adjoining the anchor with coefficient minus the sum of coefficients in any finite quadratic form. Its canonical Hilbert realization has K as inner product, which gives the desired squared distances. The map φ is continuous and injective, with continuous inverse onto its image since ||φ(x)−φ(y)||=d(x,y)^{p/2}. Separability of X implies separability of the closed linear span H; completeness of X makes the image closed in H since a convergent image sequence is d-Cauchy. Hence pushing measures forward and pulling them back via this map does not lose any Borel information.

Write α=φ#μ, β=φ#ν, σ=α−β finite signed measure on H. Now
 h_x(z)=||φ(x)||²−2⟨φ(z),φ(x)⟩.
Thus (A) means that the real projection laws of α and β along φ(x) coincide for every x∈X. For every t>0 for which the integrals exist we obtain
 ∫ exp(t⟨w,φ(x)⟩) dσ(w)=0       for all x∈X.             (C)
Under (a) both measures' supports are bounded by §3, so the integral exists for every fixed x and t. Under (b), (B) translates into ∫exp(a||w||²)d(α+β)<∞; linear exponentials are integrable for every fixed x,t by completing the square. Also choose 0<t<2a to ensure
 ∫∫ exp(t|⟨w,v⟩|) d|σ|(w)d|σ|(v) <∞,
because 2|⟨w,v⟩|≤||w||²+||v||² and |σ|≤α+β. In the bounded case this double integrability is automatic for every t>0. Since σ is supported on φ(X), integrate (C) in v=φ(x) against σ and apply Fubini (justified by this absolute bound):
 ∫∫ exp(t⟨w,v⟩) dσ(w)dσ(v)=0.                         (D)

## 5. Recovery from the cancelled kernel: prior-derived and direct arguments

The already known Gaussian kernel theorem of Ziegel–Ginsbourger–Dümbgen (2024), Theorem 3.1, is enough. Define finite signed τ by dτ(w)=exp(t||w||²/2)dσ(w). This is finite under (a) or t/2<a under (b). The exact identity
 exp(−(t/2)||w−v||²) exp(t||w||²/2) exp(t||v||²/2)=exp(t⟨w,v⟩)
turns (D) into zero Gaussian-kernel energy of τ. Their theorem (with Hilbert scaling to arbitrary positive bandwidth) gives τ=0, hence σ=0 since the weight is strictly positive. This shows the kernel step is a direct corollary of the prior integrally strictly positive definite Gaussian result, not a new characteristic-kernel theorem.

For an elementary independent derivation, form the Hilbert tensor moments
 M_k=∫ w^{⊗k} dσ(w), k=0,1,2,...
where the tensor product is the ordinary Hilbert tensor power, H^⊗0=R and w^⊗0=1. These Bochner integrals exist since σ has all finite norm moments (bounded support or (B)); H is separable, and w↦w^⊗k continuous. The signed double integral of ⟨w,v⟩^k equals ||M_k||² by the Hilbert tensor product inner product and Fubini. Absolute domination of the exponential series by exp(t|⟨w,v⟩|), already checked in §4, yields from (D)
 0=Σ_{k=0}^∞ t^k ||M_k||²/k!.
Every term nonnegative and t>0, so every M_k=0.

Choose an orthonormal basis of separable H (the finite-dimensional or zero-dimensional cases use the corresponding finite or empty basis), and projections P_N onto its first N coordinates. All monomial moments of the finite-dimensional laws P_N#α and P_N#β agree by pairing M_k with tensor products of basis vectors. In bounded-support case (a), these finite-dimensional laws are supported in a common compact box. Polynomial density in continuous functions on that box by Stone–Weierstrass implies equality of the laws. In case (b), they have exponential norm-square moment, so their ordinary characteristic functions agree by the absolutely convergent power series for exp(i⟨u,w⟩) at each u∈R^N: domination by exp(|⟨u,w⟩|) follows from (B) and completing the square. Uniqueness of characteristic functions gives equality. For infinite-dimensional H, P_N w→w in norm for every w, so for any bounded continuous function f:H→R the integrals of f(P_N w) agree for α,β and converge by dominated convergence to the integrals of f. Thus α=β. The finite/zero-dimensional conclusion is immediate from the same projection argument. Pulling back by the embedding establishes μ=ν under (a) or (b).

The bounded-support statement includes all laws on bounded bases, even infinite-dimensional and noncompact. The extra exponential-moment statement (b) assumes both laws have that integrability; it does not infer it for ν from (A). All conclusions use the fixed-anchor probes only. No arbitrary unbounded-support claim or rigidity implication beyond embeddings already pointwise fixing these probes. Final priority and dual hard review required. AI disclosure in standalone.