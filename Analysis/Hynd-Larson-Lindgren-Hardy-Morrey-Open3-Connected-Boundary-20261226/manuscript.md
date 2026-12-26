# Connected-boundary and connected-complement Hardy–Morrey inequalities: affirmative answer to Hynd–Larson–Lindgren Open Problem 3, with sharp universal bound

Research manuscript, 2026-12-26. The argument has passed independent internal mathematical reconstruction and director review. It has not undergone external peer review or formal kernel verification; priority remains provisional.

## Source and scope

Ryan Hynd, Simon Larson and Erik Lindgren, *On a Hardy–Morrey inequality*, Journal of Functional Analysis **289** (2025), article 111002, arXiv:2401.05781v2, https://arxiv.org/html/2401.05781v2. Section 12 Open Problem 3 asks whether a bounded proper open set Ω with boundary homeomorphic to S^{n-1} has λ_p(Ω)≥λ_p(C^n_π), where n≥2, p>n and C^n_π is the whole space minus a closed ray (Example 7.4). The authors remark that the result holds for star-shaped domains by the support-domain comparison Proposition 5.3; our answer needs neither star-shapedness nor any supporting ray in the actual domain. We prove the full inequality, even for bounded open sets with connected boundary, or unbounded sets under a precise radial-intersection condition (in particular, unbounded connected complements). The universal bound is sharp already among bounded open sets with sphere boundary.

Source definitions §2:
  D^{1,p}(R^n) = {u locally integrable: weak gradient in L^p(R^n)}.
Every function is identified with its continuous Hölder representative (p>n).
  D_0^{1,p}(Ω) = {u∈D^{1,p}(R^n): u=0 at every point outside Ω}.
  d_Ω(x)=dist(x,R^n\Ω).
  λ_p(Ω)=inf_{u∈D_0^{1,p}(Ω),u≠0} E(u) / [sup_{x∈Ω}|u(x)|/d_Ω(x)^{1−n/p}]^p,
  E(u)=∫_{R^n}|∇u|^p=∫_Ω|∇u|^p.
Use the source Lemmas 2.3–2.4, valid for all proper nonempty open Ω: C_c^∞(Ω) is dense in this gradient norm and suffices for λ. The equality of energies above follows since weak gradient of a Sobolev function vanishes almost everywhere on its zero level. Source Proposition 2.1 gives a positive uniform Hardy–Morrey constant from Morrey's inequality. Source Lemma 2.5 gives upper semicontinuity under increasing open exhaustion. The proof below only uses these elementary facts.

## Theorem

Let n≥2 and p>n. Let Ω be nonempty proper open. Assume:
(R) For every x∈Ω and every r≥d_Ω(x), the sphere {y:|y−x|=r} meets the complement of Ω.
Then λ_p(Ω)≥λ_p(C^n_π).
There is no regularity, convexity, connectedness of Ω, or boundedness requirement in this theorem.

Corollary A: (R) holds if Ω has connected unbounded complement. In particular it holds if Ω is bounded and its complement is connected.
Corollary B: (R) holds if Ω is bounded and its boundary is connected. In particular it holds in the exact setting of Open Problem 3, since S^{n−1} is connected for n≥2.
Corollary C: The lower bound is the exact infimum over bounded domains with spherical boundary (homeomorphic to S^{n−1}), and hence over the larger classes in the preceding corollaries.

## 1. Compact spherical-polarization lemma

Let f≥0 be a continuous compactly supported W^{1,p}(R^n) function. Fix a unit vector e. There exists a nonnegative continuous compactly supported g∈W^{1,p}(R^n) with:
(i) g(0)=f(0);
(ii) E(g)≤E(f);
(iii) min_{|y|=r} g(y)=min_{|y|=r}f(y) for every r≥0;
(iv) on each sphere of radius r, if y·e>z·e then g(y)≥g(z). In particular g(−re)=min_{|y|=r}f(y).
No general spherical rearrangement theorem is needed.

Proof. Choose R>0 so supp f⊂B_R(0). For a unit a with a·e>0, let H_a={y:y·a≥0} and let σ_a y=y−2(y·a)a be reflection through the boundary hyperplane. The polarization P_a v uses max(v(y),v(σ_a y)) on H_a and min(v(y),v(σ_a y)) on its complement. Its values coincide on the reflecting hyperplane, so it is continuous. The two Sobolev pieces glue with equal traces (or use local max/min weak-gradient chain rule); therefore P_a v∈W^{1,p}. At each mirrored pair the pair of function values is merely sorted. Almost everywhere the pair of gradient magnitudes is merely sorted as well, since ∇(v∘σ_a)=σ_a ∇v(σ_a y), and on the equality set the gradients of v and v∘σ_a agree a.e. (weak gradient vanishes on the zero set of their difference). Pairwise integration gives E(P_a v)=E(v). The L^p norm likewise stays fixed. Since |σ_a y|=|y|, support stays in the same closed ball; the minimum on each sphere is unchanged: every pair retains its smaller value on one of its two points, and the union of pairs is the sphere. At the origin it fixes the value.

Consider the closure K, in the uniform topology on the closed ball, of the set of all finite compositions of these polarizations applied to f, including f. All functions are extended by zero outside the closed ball. They are uniformly bounded by ||f||_∞ and uniformly Hölder continuous with exponent 1−n/p and bound C(n,p)E(f)^{1/p}, by Morrey's inequality. Arzelà–Ascoli shows K compact. Uniform convergence preserves support, nonnegativity, value at zero and the minimum on every individual sphere since |min u−min v|≤||u−v||∞. Uniform convergence on the common compact support implies strong L^p convergence; a bounded-gradient subsequence converges weakly in W^{1,p}, and distributional uniqueness identifies its limit with the uniform limit. Thus each v∈K belongs to W^{1,p} and E(v)≤E(f). Polarization is continuous for the uniform norm (max/min are 1-Lipschitz in pair sup norm); in particular P_a(K)⊂K, by applying P_a to a sequence of finite compositions converging to v.

The continuous linear functional
  J(v)=∫_{B_R} (y·e) v(y) dy
has a maximizer g∈K. For any a·e>0, the improvement formula from pairing points is
  J(P_a g)−J(g)
   = ∫_{B_R∩H_a} 2(y·a)(a·e)[g(σ_a y)−g(y)]_+ dy ≥0.
Here [t]_+=max(t,0); reflection preserves the ball and measure. The left side is nonpositive by maximality, hence zero. For an interior point of H_a∩B_R the multiplier is strictly positive, so continuity implies g(y)≥g(σ_a y), else the integrand would be positive on a small open set of positive measure. On the hyperplane the two values equal; outside the ball both values zero. Continuity extends the inequality to every y∈H_a.

Now given y,z with |y|=|z| and (y−z)·e>0, choose a=(y−z)/|y−z|; then a·e>0 and y·a=|y−z|/2>0. Consequently σ_a y=z and g(y)≥g(z). In particular when z=−re and y≠z on the r-sphere, strict inequality (y−z)·e>0 holds. Thus g(−re) is the spherical minimum. The preceding closure argument gives (i)–(iii), completing the lemma. Note that existence of this maximizer over the compact orbit closure avoids any appeal to convergence of a prescribed infinite sequence of polarizations. It is not an averaging operation, and the point-value/radial-minimum invariants remain exact.

## 2. Proof of the theorem

Fix any u∈C_c^∞(Ω) and any x∈Ω. Put d=d_Ω(x)>0 and f(y)=|u(x+y)|, using zero extension of u. Then f belongs to the class of the lemma; E(f)=E(u) for real u, and ≤E(u) if one also allows complex u. If u(x)=0 the desired pointwise bound is trivial; otherwise f(0)>0.

Hypothesis (R) implies min_{|y|=r}f(y)=0 for all r≥d, since each sphere at such radius meets Ω^c, where the zero extension is zero. The polarization lemma constructs g with g(0)=|u(x)|, E(g)≤E(u), and g(−re)=0 for every r≥d. Let
  D = R^n \ {−re:r≥d}.
This is a translation and rotation of C^n_π, and d_D(0)=d. By source §2's pointwise-vanishing definition, g∈D_0^{1,p}(D) even if g's support touches the ray; no erroneous claim that g is a compactly supported smooth function *inside* D is needed. Isometries preserve the variational constant, so
  E(u) ≥ E(g) ≥ λ_p(C^n_π) sup_{z∈D} |g(z)|^p/d_D(z)^{p−n}
              ≥ λ_p(C^n_π)|u(x)|^p/d_Ω(x)^{p−n}.
Since x was arbitrary, taking the supremum over x gives E(u)≥λ_p(C^n_π) ||u/d_Ω^{1−n/p}||_∞^p. Then take the infimum of the Rayleigh quotient over nonzero u∈C_c^∞(Ω); source Lemma 2.4 identifies this with λ_p(Ω), proving the theorem. Note the exponent is p−n in the denominator of the pointwise bound, equivalently d^{p−n} multiplying energy in the quotient; scaling agrees exactly with the source definition.

## 3. Topology, without any smoothness assumptions

For Corollary A, fix x∈Ω and consider the continuous radius function h(y)=|y−x| on Ω^c. This closed, nonempty set contains a nearest point y_0 at distance d (minimize over a sufficiently large compact ball), so h takes the value d. If Ω^c is connected, h(Ω^c) is connected in R; if Ω^c is also unbounded then its image is unbounded above. Hence h(Ω^c)=[d,∞). This proves (R).

For Corollary B, Ω bounded implies ∂Ω nonempty compact. Its continuous distance image takes min d and max R_x. The equality min∂Ω=d follows because a shortest segment from x to a complement point first exits Ω at a boundary point. If ∂Ω is connected, its image contains every r∈[d,R_x]. For r>R_x, in fact every point on the sphere lies outside Ω: if y∈Ω lay beyond R_x, the outward ray y+t(y−x) must exit bounded Ω at some boundary point with distance at least |y−x|>R_x, contradicting maximality. Thus (R) also holds. No use of Jordan–Brouwer or Schoenflies is necessary (no assumption of local flatness). A boundary homeomorphic to S^{n−1}, n≥2, is connected, which yields the exact affirmative answer to Open Problem 3.

## 4. Sharpness across bounded topological-ball domains

Set φ_j=π−1/j and Ω_j=C^n_{φ_j}∩B_j(0), j≥1. These are bounded nonempty open domains increasing to C^n_π. Their boundaries are homeomorphic to S^{n−1}: in polar coordinates the spherical cap A={ω∈S^{n−1}:ω·e_n≥cos φ_j} is a closed (n−1)-ball (parametrize by geodesic radial coordinates φ∈[0,φ_j] about e_n, since φ_j<π). The closure of Ω_j is the truncated cone over A, namely the quotient of A×[0,j] collapsing A×{0} to the apex, with boundary equal to the union of the cap at radius j and cone over ∂A. A cone over S^{n−2} is a closed (n−1)-ball, including n=2 where S^0 has two points and the cone is an interval. Gluing two closed (n−1)-balls along their boundary via the natural identification yields S^{n−1} (identify each with a closed hemisphere). Equivalently Ω_j is the interior of a topological closed n-ball. No smoothness is claimed at the apex.

Theorem gives λ_p(Ω_j)≥λ_p(C^n_π) for every j. Source Lemma 2.5 gives limsup_j λ_p(Ω_j)≤λ_p(C^n_π) since Ω_j exhaust C^n_π. For completeness, its variational upper-semicontinuity argument is immediate: for any u∈C_c^∞(C^n_π), its support eventually lies in Ω_j; at any x where u(x)≠0, d_{Ω_j}(x)→d_{C^n_π}(x), because the closure of any ball of radius below the limiting distance is a compact subset of the union and hence lies in some Ω_j. Therefore limsup λ(Ω_j)≤E(u)d_C(x)^{p−n}/|u(x)|^p; then infimize over x and u. This gives the exact limit λ_p(C^n_π). Thus any larger constant fails as a universal bound even in the original topological class.

## 5. Conditional nonattainment at equality

If Ω is bounded and satisfies (R), equality λ_p(Ω)=λ_p(C^n_π) implies that Ω admits no extremal. Indeed if an extremal u existed, take |u|; as Ω bounded, its zero extension belongs to W^{1,p}(R^n) with compact support (continuous on a compact ball and gradient in L^p). By source Lemma 2.2, its normalized value attains a maximum at x∈Ω. Repeat the above polarization proof directly on u. The compactly supported g would then attain equality in the Rayleigh quotient on D, i.e. be a nonzero compactly supported extremal on the connected unbounded slit domain D. Source Corollary 3.2 states that a nonnegative extremal in a connected open domain is positive throughout it (equivalently its p-harmonic Green potential is positive off its pole by the strong maximum principle, and positive at the pole). This contradicts the zero values outside the fixed support ball. This is a conditional statement about equality, not a strict bound for every bounded set; cuspidal domains may approach ray geometry in blow-up.

## 6. Prior and limitations

Literature review dated December 26, 2026:
- Exact source arXiv 2401.05781v2 §12 confirms OP3 still listed; JFA 289 (2025), article 111002, publisher-author PDF p59 also confirms. Searches of “Hardy-Morrey open problem 3 spherical rearrangement Hynd”, “Hardy–Morrey ray complement spherical symmetrization topology”, “Hardy-Morrey connected complement cone rearrangement extremal”, “Hardy-Morrey sphere boundary cone bound symmetrization 2026” returned original paper or unrelated works; no exact solution located.
- Hynd and Seuffert, *On the symmetry and monotonicity of Morrey extremals*, Comm. Pure Appl. Anal. 19 (2020), 5285–5303, doi:10.3934/cpaa.2020238, is directly relevant prior for spherical cap symmetrization and Morrey extremals. Classical polarization/Dirichlet energy preservation is not a new tool. The specific application to moving all radial zeros to one ray, avoiding geometric support, is the candidate contribution, and the independent proof above is self-contained given standard Sobolev facts. We do not assert first use, priority or peer acceptance.
- The literature review is not exhaustive; original priority is not asserted.
- Does not answer OP1, OP2, OP4, quantify λ numerically, or give shape stability. The original topological statement itself is fully addressed by the theorem.

## 7. Verification and references

Independent mathematical review checked the Sobolev gluing, compact orbit closure, pointwise minima, monotone functional, passage to the slit domain, quotient exponent, connected-boundary argument, sharpness exhaustion and conditional nonattainment. These are internal checks, not external peer review. The proof relies on standard Sobolev theory and the explicitly cited source lemmas.

1. R. Hynd, S. Larson, E. Lindgren, *On a Hardy–Morrey inequality*, Journal of Functional Analysis 289 (2025), article 111002, [arXiv:2401.05781](https://arxiv.org/abs/2401.05781), especially Section 12, Open Problem 3, Proposition 5.3 and Example 7.4.
2. R. Hynd, F. Seuffert, *On the symmetry and monotonicity of Morrey extremals*, Communications on Pure and Applied Analysis 19 (2020), 5285–5303, [DOI: 10.3934/cpaa.2020238](https://doi.org/10.3934/cpaa.2020238).
