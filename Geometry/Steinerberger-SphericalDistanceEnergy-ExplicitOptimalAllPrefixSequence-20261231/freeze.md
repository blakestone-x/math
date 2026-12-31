# A single explicit spherical sequence with optimal energy at every prefix
## Shifted digital grids and reflected equal-area charts

### Source and scope
Stefan Steinerberger, *Some Open Problems*, updated March 31, 2026, §15 p18, https://faculty.washington.edu/steinerb/openproblems.pdf#page=18 , explicitly distinguishes two spherical-distance problems: constructing good fixed-n point sets, and finding a single sequence (x_k) whose first n points are good uniformly in n. The target on S² is sum_{i,j≤N}|x_i−x_j| ≥ (4/3)N²−O(sqrt N). The source also discusses the hypothesis that greedy maximization of the distance sum might achieve this; the theorem below constructs a different explicit sequence and makes no assertion about actual greedy sequences.

The fixed-cardinality explicit construction was solved by Carlos Beltrán, Jordi Marzo and Joaquim Ortega-Cerdà, *A set of points with optimal L² spherical cap discrepancy*, arXiv:2609.27708v1, Sept 23 2026, actual Theorem 1 and Corollaries 1–2 pp2–3, https://arxiv.org/pdf/2609.27708 . Their deterministic Diamond configurations achieve optimal fixed-N Riesz-distance sums for every power in (0,2) and H^s worst-case integration error for 1<s<2. The present result credits that prior and addresses the separate all-prefix nesting condition. Further classical antecedents are Stolarsky's invariance principle and Beck/Wagner sharp bounds; Brauchart–Saff–Sloan–Womersley, *QMC designs: optimal order Quasi Monte Carlo integration schemes on the sphere*, Math. Comp. 83 (2014), 2821–2851, arXiv:1208.3267, explicitly equates distance energies with Sobolev quadrature error (actual Eqs (38)–(42), p13, and Eq (50), p16) and proves the sharp general lower order. The term "sequence of N-point sets" as used in that literature normally allows entirely unrelated sets at each N, whereas here X_N is literally the prefix of one sequence of pairwise distinct points.

### Theorem
For d=2 and d=3 there is an explicit single infinite sequence (x_j) of pairwise distinct points of S^d such that for every real 1<s<2 if d=2, and 3/2<s≤2 if d=3,
  sup_{||f||_{H^s(S^d)}≤1} |(1/N) Σ_{j=1}^N f(x_j) − ∫ f dσ_d| ≤ C_{d,s} N^{-s/d}             (1)
for all N≥1, where σ_d is normalized surface area and H^s is the ordinary L² Sobolev space.

Consequently:
- On S², for every 0<α<2, the *same* sequence simultaneously satisfies
  0≤I_{d,α} N²−Σ_{i,j≤N}|x_i−x_j|^α≤C_{d,α} N^{1−α/d},
  I_{d,α}=∫∫|x−y|^α dσ_d(x)dσ_d(y).
- On S³ the same statement holds for every 0<α≤1, for its one sequence.
- In particular, on both S² and S³ the L² spherical cap discrepancy of every prefix is optimal in order, ≤C_d N^{−1/2−1/(2d)}, with the matching classical lower order. On S² the requested distance sum is ≥(4/3)N²−C sqrt N.

There is no optimization, probabilistic choice, or dependence on the eventual prefix length in the construction. All parameters below can be calculated by elementary binary digits and one-dimensional monotone integral inversion. The constants need not be explicit to give the stated sharp orders.

## 1. Shifted-grid cubature on the cube

Let Q=(0,1)^d, d=2 or 3, c=(1/2,...,1/2), and d/2<s≤2. Write s=1+t, 0<t<1 when s<2. Use the fractional Sobolev seminorm of the gradient
  |f|_{s,Q}²=∫_Q∫_Q |∇f(x)−∇f(y)|²/|x−y|^{d+2t} dxdy.
For s=2 use |f|_{2,Q}=||D²f||_{L²(Q)} instead. These are the standard top-order seminorms for H^s(Q), and their sums over disjoint subcubes are bounded in square by the corresponding seminorm on all Q. For s<2 this follows simply by positivity of the integrand and restricting both variables to each subcube; for s=2 it is the additivity of the Hessian integral.

We use the standard Sobolev embedding H^s(Q)↪C(closure Q) when s>d/2 (bounded cube extension), and equivalence of these norms with the ordinary chart Sobolev spaces on smooth compact manifolds. These classical functional-analytic inputs concern neither discrepancy nor the construction.

For ξ∈[0,1]^d define the linear error
  L_ξ(f)=f(ξ)−∫_Q f−(ξ−c)·∫_Q∇f.
It vanishes identically on affine functions. We claim
  |L_ξ(f)|≤C_{d,s}|f|_{s,Q}                        (2)
uniformly in ξ. Indeed take the affine polynomial P(x)=∫_Q f + (x−c)·∫_Q ∇f. Then g=f−P has mean zero and mean gradient zero. If s=1+t<2, subtracting its gradient mean gives
  ||∇g||²_{L²}= (1/2) ∫_Q∫_Q|∇g(x)−∇g(y)|² dxdy
             ≤(diam Q)^{d+2t}|f|²_{s,Q}/2.
If s=2 we instead use ordinary cube Poincaré on each zero-mean gradient component to get ||∇g||_2≤C||D²f||_2. Ordinary Poincaré on g controls ||g||_2 in both cases. The top-order seminorm is unchanged by subtracting P. Consequently ||g||_{H^s(Q)}≤C|f|_{s,Q}; embedding yields |g(ξ)|≤C|f|_{s,Q}. This is (2), since L_ξ(f)=g(ξ). The same argument by density applies to all H^s functions; point evaluations use their continuous representatives.

For integer m≥1 let h=1/m and choose one point h(k+ξ) per cube Q_k=h(k+Q), k∈{0,...,m−1}^d, with the same offset ξ in every cube. Applying (2) to f_k(z)=f(h(k+z)) gives
  f(h(k+ξ))−h^{-d}∫_{Q_k}f
   =h(ξ−c)·h^{-d}∫_{Q_k}∇f + ε_k,
  |ε_k|≤C h^{s−d/2}|f|_{s,Q_k}.                  (3)
The scaling factor follows by the chain rule and substitution in the double integral: its squared factor is h^{2+2t−d}=h^{2s−d}, also h^{4−d} in the integer Hessian case. Multiplying by h^d and summing over k yields
  h^d Σ_k f(h(k+ξ))−∫_Q f = h(ξ−c)·∫_Q∇f + E,
  |E|≤C h^s |f|_{s,Q},                            (4)
because Σ_k|f|_{s,Q_k} ≤ m^{d/2}(Σ_k|f|²_{s,Q_k})^{1/2} ≤ h^{-d/2}|f|_{s,Q}. Importantly the error bound is uniform in ξ, including offsets approaching a grid edge. The potentially much larger first-derivative term is explicitly displayed and will be canceled, not ignored.

The central reflection R(z)=1−z maps Q to itself and preserves Lebesgue measure; for any f∈H^s(Q), ∫_Q∇(f∘R)=−∫_Q∇f. Also |f∘R|_{s,Q}=|f|_{s,Q}. Thus applying (4) to f and f∘R and averaging cancels the first derivative term exactly, and we obtain
  |(h^d/2) Σ_k [f(h(k+ξ)) + f(R(h(k+ξ)))]−∫_Qf|
      ≤C h^s |f|_{s,Q}.                           (5)
No condition on traces on opposite cube faces is needed. The same shifted grid supports both point lists.

## 2. Explicit smooth equal-area charts for the sphere

The sphere S^d is the radial image of the boundary of the cube [−1,1]^{d+1}. Its 2(d+1) patches are the radial images of cube facets; patch interiors are disjoint, boundaries have surface measure zero, and all patches have equal area by orthogonal symmetry. For each facet a chart can be built from the map
  G(y)=(1,y_1,...,y_d)/sqrt(1+|y|²), y∈[−1,1]^d,
after the appropriate coordinate permutation and sign. G extends smoothly and injectively to an open neighborhood of the closed cube, with smooth inverse on its image. Its surface Jacobian is
  J(y)=(1+|y|²)^{−(d+1)/2}.
For example the Gram matrix of the derivative equals (1+|y|²)^{-1} I−(1+|y|²)^{-2} yy^T, with eigenvalues (1+|y|²)^{-1} on y⊥ and (1+|y|²)^{-2} on the remaining line, giving the claimed square-root determinant (also at y=0).

Normalize J to probability density p(y)=J(y)/∫_{[-1,1]^d}J. It is strictly positive and smooth up to and beyond the cube boundary. There is a smooth triangular bijection T:[0,1]^d→[−1,1]^d taking uniform Lebesgue to p(y)dy. To construct it, for each i successively fix y_1,...,y_{i−1}, take the conditional marginal density p_i(y_i | y_1,...,y_{i−1}) obtained by integrating p over the remaining coordinates and dividing by the positive integral over y_i,...,y_d; choose y_i by
  z_i=∫_{−1}^{y_i} p_i(v | y_1,...,y_{i−1})dv.
All these densities are smooth, uniformly bounded above and below away from zero on their compact domains. Strict monotonicity, the implicit function theorem including local extension at endpoints, and induction give a smooth inverse with bounded derivatives and nonvanishing Jacobian on the closed cube. Its pushforward law follows directly from the conditional distribution construction. It maps cube interior onto facet parameter interior.

Composing G∘T and the facet coordinate isometries gives charts Φ_1,...,Φ_F, F=2(d+1), each smooth with smooth inverse on a neighborhood of its closed cube, and
  ∫_{S^d} f dσ_d = (1/F)Σ_{j=1}^F ∫_Q f(Φ_j(z))dz.         (6)
All maps are deterministic, fixed once d is fixed, and independent of N. 

By standard smooth-chart Sobolev localization, restriction and pullback give
  ||f∘Φ_j||_{H^s(Q)}≤C_{d,s} ||f||_{H^s(S^d)}.             (7)
For clarity the derivative estimates for s<2 also follow from the chain rule: on the compact chart, Φ and its inverse are Lipschitz with bounded Jacobian, so fractional difference quotients of ∇f in local coordinates are controlled after change of variables. The difference of the smooth coefficient DΦ between two points is O(|z−w|); the resulting extra integral against |z−w|^{−d−2t+2} is bounded for t<1. A finite smooth atlas and cutoff on neighborhoods of the chart images give the usual equivalence with spectral H^s. For s=2 the ordinary second chain rule and bounded derivatives suffice. This avoids any claims about nonsmooth global sphere-to-cube maps or matching boundary traces.

Now apply (5) to every f∘Φ_j and combine using (6),(7). For any shifted grid of side m in Q, its 2F m^d chart images, counting both reflected and unreflected nodes, have normalized integration error ≤C_{d,s} m^{-s}||f||_{H^s(S^d)}. This is a statement about a list of nodes; distinctness is proved next for our sequence.

## 3. Digital sequence and every prefix

Fix a binary sequence (e_ℓ)_{ℓ≥0} with infinitely many ones and zeros, for example e_ℓ=1 if ℓ+1 is a perfect square and 0 otherwise. Put B=2^d. For n=0,1,... write n=Σ_{ℓ≥0} a_ℓ(n) B^ℓ, a_ℓ∈{0,...,B−1}, eventually zero. Write each digit as a_ℓ=Σ_{i=1}^d b_{ℓ,i}2^{i−1}, each b_{ℓ,i}∈{0,1}. Define the digital point z_n∈Q by
  (z_n)_i=Σ_{ℓ≥0} (b_{ℓ,i}(n) XOR e_ℓ) 2^{−ℓ−1}, i=1,...,d.       (8)
The binary expansion in each coordinate has tail eventually equal to e, hence never eventually zero or one, giving unique expansions and z_n strictly in Q. The map n↦z_n is injective: any differing base-B digit changes a binary digit in some coordinate, and XOR with e is invertible. Also no z_n equals R(z_m) for any n,m: for sufficiently large ℓ both have tail e before reflection, whereas the unique binary expansion of a reflected coordinate has complementary tail 1−e, which cannot agree. The identity 1−Σa_ℓ2^{−ℓ−1}=Σ(1−a_ℓ)2^{−ℓ−1} verifies the reflection assertion without a carry ambiguity.

For each n, append (in a fixed order) the following block of Q0=2F=4(d+1) points:
  Φ_1(z_n), Φ_1(R(z_n)), ..., Φ_F(z_n), Φ_F(R(z_n)).
This defines the infinite sequence (x_j) independent of any requested prefix length. Distinctness across facets follows from disjoint interiors, and within each facet from injectivity plus the reflection argument above. In particular all finite prefixes are actual sets of exactly N distinct points.

For any aligned digital-index block
  n=q B^k,...,(q+1)B^k−1
the lowest k base-B digits run freely and the higher digits are those of q. Thus the digital points of this block form exactly the shifted grid
  { h(j+ξ): j∈{0,...,2^k−1}^d}, h=2^{-k},
where each coordinate's shift ξ_i∈(0,1) is determined by the common tail digits of the block after position k, including e_ℓ. Indeed the first k binary digits of each coordinate run independently over all k-bit words (XOR with fixed shift only permutes them), while the tail is independent of n in this block. This verifies exact grid equality, not only an asymptotic approximation.

Hence the normalized quadrature error over its Q0 B^k sphere nodes is ≤C 2^{-ks}||f||_{H^s}, by the uniform offset result of §2. Equivalently the unnormalized error (subtracting number of nodes times the common integral) is
  ≤ C B^{k(1−s/d)} ||f||_{H^s(S^d)},                         (9)
with Q0 absorbed into C.

For any number N of sphere nodes, write N=Q0 n+r with 0≤r<Q0. The first n complete digital blocks split into disjoint aligned index blocks with counts b_k≤B−1 of lengths B^k, by the ordinary base-B expansion of n: take digits in descending order, so each successive starting index is a multiple of the corresponding B^k. For n≥1 and K=floor(log_B n),
  Σ_k b_k B^{k(1−s/d)}≤C_{d,s} n^{1−s/d},              (10)
since 1−s/d>0 except at (d,s)=(2,2). Thus summing (9) by triangle inequality and dividing by N gives (1) for d/2<s≤2 with s<d. The remaining r points contribute unnormalized error ≤2r||f||_∞≤C_{d,s}||f||_{H^s}, so do not affect the rate; N<Q0 is also handled by the same embedding. For (d,s)=(2,2) the sum bound in (10) is O(log(2+n)); the bound we have proved there is O(log(2+N)/N), not O(N^-1). As stated, the sharp theorem excludes this single endpoint. All claimed Riesz powers on S² use s=1+α/2<2, so the endpoint issue does not affect them. On S³, s=2<d, so the sharp cap result is included.

## 4. Conversion to energies and discrepancy

For d/2<s<d/2+1, let α=2s−d∈(0,2). The classical generalized-distance reproducing kernel 2I_{d,α}−|x−y|^α induces an equivalent norm on H^s(S^d); its squared worst-case error of equal-weight quadrature at X_N is exactly
  I_{d,α}−N^{-2}Σ_{i,j≤N}|x_i−x_j|^α.
This is the actual Brauchart–Saff–Sloan–Womersley arXiv:1208.3267 Eqs (38)–(42) cited above, including the norm equivalence via its positive coefficients asymptotic to ℓ^{-2s}. Thus (1) with the established sharp s-range yields 0≤deficit≤C N^{2−2s/d}=C N^{1−α/d}. Matching lower order for arbitrary N-point configurations is classical Stolarsky/Beck/Wagner as credited in Beltrán–Marzo–Ortega-Cerdà (actual Eq (3)) and BSSW. When α=1 this same squared worst-case error is a constant multiple of squared L² spherical cap discrepancy by Stolarsky (BSSW Eq (50)). The S² mean I_{2,1}=4/3 follows by uniform cosine t on [−1,1] or from the source. This proves the exact exponents advertised and answers Steinerberger's second distinct construction question affirmatively, without addressing his greedy-sequence hypothesis.

## 5. Priority and scope
Initial exact priority screen: own repository arXiv2302.13067 exact zero, targeted title searches no own prefix theorem. Raw 14,045 WRS records and 5,021 AIRR searched for spherical cap discrepancy, greedy energy on sphere, source IDs and Steinerberger sphere; WRS-P013709 finite orthogonal/permutation orbit and AIRR Eriksson fixed energy asymptotic records adjacent, not this nested sequence. Targeted current/historical searches found exact fixed-N prior arXiv2609.27708 and earlier BSSW QMC design sequences (explicitly separately constructed N-sets), spherical digital sequences with near-optimal bounds and numerical evidence, but no all-prefix exact optimal bound. Further independent priority/cold check pending. No first deterministic fixed-N claim.
