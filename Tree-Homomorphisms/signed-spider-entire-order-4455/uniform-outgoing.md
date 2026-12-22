# Exact signed outgoing comparisons for paths and uniform spiders

Continuation of [proof](../signed-spider-classification-4428/theorem.md) and [proof](../signed-spherical-and-spider-4436/spider-large-support.md). Uses same spectral and finite Gram realization. Here target is ANY spider, not only path.

**Theorem A (path source).** A path of E edges never signed-dominates a nonpath spider. Its path-target classification in main note is complete outgoing order.

**Theorem B (uniform source).** Let S have w≥3 equal arms of length ℓ. Its outgoing signed domination relations to any spider Q are as follows.
- If w odd, only S itself.
- If w even, exactly:
  (i) paths of m≤2ℓ edges;
  (ii) uniform spiders with the same arm length ℓ and q≤w arms;
  (iii) nonpath spiders with q copies of length ℓ and exactly one other arm of length c<ℓ, where 2≤q≤w/2.
No other comparisons.

## Rare-atom exponent test
Use union of source/target lengths and fixed large R near-orthogonal spectral Gram from main note. In the distinguished-coordinate construction choose one coordinate with e-weight u→0 and vector entries x_i=ε_i u^{1−s_i} for any fixed positive tiny ε_i and real s_i≤1 (including negative s_i). These entries stay in allowed small box; pair/private Gram and e means vary continuously and converge. Choose η fixed sufficiently tiny, so all other e coordinates stay bounded away from zero (private means g_i>0 and leftover norm positive uniformly). All outside distinguished walk functions and densities are uniformly bounded, with positive products (x_i, pair/private coords nonnegative). At distinguished atom probability u², function f_i has value b_i ε_i u^{−s_i}, b_i fixed spectral norm. Thus any spider with multiplicities p_i has density equal a positive constant times u^{2−Σp_i s_i}+O(1). In particular if Σp_i s_i≤2 its density is bounded; if >2 it diverges positively with the exact indicated exponent. More generally a signed domination S→Q fails whenever
(Σ q_i s_i−2)_+/E_Q > (Σ p_i s_i−2)_+/E_S
for such s with target exponent positive. This is a necessary test for any spiders. Realization uses bounded kernels for each u>0, and positive homogeneous scaling if necessary.

For Theorem A the source path density is a fixed spectral moment M_E independent of realization. Set s_i=1 for all target lengths. Nonpath target has w_Q≥3 and density→+∞, so comparison fails independent of E parity. Path-target result already in main note.

## Uniform source w even

Source density P=E f_ℓ^w≥0. For arbitrary target put s_ℓ=2/w if present (also include ℓ in union), all other s_i=1. Source bounded. Thus signed domination requires q_ℓ/w + (Σ_{i≠ℓ}q_i)/2≤1. If target omits ℓ, this restricts it to a path (at most two arms), already classified. If target has ℓ and at least two arms of any other length, it fails. Same-length target q≤w necessary by test and sufficient by ordinary L^p norm monotonicity (w even, source edge total even, target possibly odd sign taken absolute). If target has exactly one different arm c and q copies of ℓ, then q≤w/2 required. For q=1 path classification applies.

Suppose q≥2. If c>ℓ take spectral dimension2 eigenvalues 1,R with weights 1−R^{-2ℓ},R^{-2ℓ}; realize f_ℓ supported on one atom via main note's support construction. Write B=M_ℓ,V=M_{2ℓ},C=M_{ℓ+c}. Atom probability B²/V, f_ℓ value V/B, f_c=C/B. Source P=V^{w−1}/B^{w−2} stays bounded since B→1,V→2. Target density V^{q−1}C/B^{q−1} diverges positively because c>ℓ. Thus must c<ℓ.

Conversely if q≤w/2 and c<ℓ, Hölder yields |t(Q)|≤P^{q/w}||f_c||₂ (conjugate exponent w/(w−q)≤2). Since ||f_c||₂≤A_{2ℓ}^{c/(2ℓ)}≤P^{c/(wℓ)}, we have |t(Q)|≤P^{(qℓ+c)/(wℓ)}, proving comparison after cross-powers. This completes w even.

## Uniform source w odd

If Q has same-length uniform arms q≠w, choose rank-one PSD T=g⊗g with g two-valued +u,−v, 0<u<v, probabilities proportional v^w,u^w. Then Eg>0, E g^w=0 while E g^q≠0 for q≠w (even q positive; odd q cancellation is unique at w). Thus t(S)=0, t(Q)≠0. If t(Q) is negative and source edge total wℓ odd, then target q must be odd and ℓ odd, so replacing T by −T changes t(Q) sign and keeps t(S)=0. Right cross-power positive. Hence fails.

Otherwise Q includes a different length. Use the near-orthogonal family for union of lengths including ℓ. Build the positive pair/private coordinates and one distinguished all-length coordinate with tiny positive vector entries and tiny fixed positive e weight (as in prior Gram construction). This ensures t(Q)>0 even when its support arity≥3. Leave the private coefficient a_ℓ of v_ℓ split between two private coordinates, positive √(a_ℓ²−d²) and negative −d, with d>0 tiny, while all other v_i are zero on both. Exact Gram unchanged. Give negative private coord e-weight u∈(0,u₀], positive private weight adjusted by solving mean: (g_ℓ−fixed pair and distinguished mean contributions + du)/√(a_ℓ²−d²). All others fixed, extra coordinate completes norm. For fixed small u₀ and d sufficiently tiny, all these e weights positive, norm remainder positive uniformly in u. The odd source moment is a continuous function of u and tends to −∞ as u↓0 because of −d^w u^{2−w} (times fixed walk normalization). At u=u₀ it is positive for sufficiently small d, by continuity from d=0 where all source-support nonzero values positive (an unused negative coordinate with positive e weight causes no issue). By IVT choose u with source moment exactly zero. Target has some other length, so its product is zero at the negative private coordinate, and nonnegative everywhere else, strictly positive on the all-length distinguished coordinate. Thus comparison fails. Identity is the only outgoing relation. All counterexamples finite PSD except the harmless sign flip in same-length odd/odd case.

## Two distinct source lengths toward targets with ≥3 lengths: partial classification

Let source lengths a>b multiplicities p,q≥2, target with ≥3 distinct lengths. Rare-atom test implies target must include both source lengths and exactly one arm of exactly one extra length c. Indeed set missing lengths s_i=1; set shared s_i positive tiny keeping source exponent≤0; if missing multiplicity≥2 with any shared arms target exponent grows, and if no shared then missing≥3. Write α,β≥1 target a,b counts. With s_a=2/p,s_b=0 (or vice versa), s_c=1, necessary α≤p/2, β≤q/2. Stronger let t=min(α/p,β/q), and δ=the excess multiplicity of the other length beyond t times its source count. Set s_other=1, s_c=1, s_min=(2−source_other_count)/source_min_count≤1, possibly negative. Then source exponent zero; target exponent 2t+δ−1, so necessary **2t+δ≤1**.

If source multiplicities even, r=a+b even, p≥q, t=α/p≤β/q (target's residual arms are of short type b), c≤r/2, this necessary exponent budget is sufficient: Hölder
|t(Q)|≤P^t ||f_b||₂^δ ||f_c||₂,
because t+δ/2+1/2≤1. Main theorem gives P≥A_r^{E/r}, controlling both short absolute L² moments by P^{b/E}, P^{c/E}. Thus target≤P^{t+(δ b+c)/E}=P^{E_Q/E}. This includes nonproportional counts and genuinely positive comparisons to three distinct arm lengths. The remaining two-length cases are decided in [two-to-three.md](two-to-three.md) and [two-to-two.md](two-to-two.md).
