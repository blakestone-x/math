# Exact heavy tails for random finite-metric matching distortion

## Source and scope
Benjamini–Braverman–Tzalik–Zakharov, *Matching Random Point Sets with Minimum Distortion*, arXiv:2611.06845v1 (4 Nov 2026), p.2 defines c(X,Y) as minimum over bijections of Lip(f)Lip(f^{-1}), invariant under independent metric scaling. Main Theorem1.1 gives n^{2/3} up to polylog factors for typical independent uniform n-point intervals. Appendix B Claim B.1 proves E c(X,Y)=∞ for every fixed n≥3 in that model, by a lower tail of order ≥1/t. The present theorem gives the exact fixed-n tail asymptotic, its coefficient, every moment threshold, and the conditional rare-collision law for broad compact metric probability spaces. We do NOT claim the high-n typical exponent in other spaces or removal of source polylogs. Own repo exact arXiv ID search zero and targeted current/historical exact random-matching tail terms return source and unrelated embedding distortion; WRS/AIRR gate requested.

## 1. Statement
Let (S,d_S,μ), (T,d_T,ν) be compact metric probability spaces. Assume small-ball exponents a,b>0:
  μ(B(x,r))≤C r^a uniformly x∈S,r>0,
  ν(B(y,r))≤C r^b uniformly y∈T,r>0,
and almost-everywhere limits (open or closed balls)
  θ_S(x)=lim_{r↓0}r^{-a}μ(B(x,r)), θ_T(y)=lim_{r↓0}r^{-b}ν(B(y,r))
exist, finite, and strictly positive a.e. (The proof only needs nonzero θ on a set of positive mass and finite uniformly bounded limits.) These assumptions imply atomlessness. Take independent ordered iid samples X=(x_1,…,x_n), Y=(y_1,…,y_n), n≥3 fixed. Distinct within samples a.s. The statistic c(X,Y) is the source minimum product distortion, i.e.
  c=min_{π∈S_n} [max_{i<j} d_T(y_{πi},y_{πj})/d_S(x_i,x_j)] [max_{i<j} d_S(x_i,x_j)/d_T(y_{πi},y_{πj})].
Fix D>max(diam S,diam T) positive.

For a collapsed configuration X^0=(z,z,x_3,…,x_n) and distinct Y, define
  H_S(X^0,Y)=min_{π∈S_n} d_T(y_{π1},y_{π2}) max_{(i,j)≠(1,2), i<j} d_S(X^0_i,X^0_j)/d_T(y_{πi},y_{πj}).
Define H_T by interchanging S,T and X,Y. Values outside nondegenerate configurations can be arbitrarily assigned because they are null for the integrals below. Define finite numbers
  K_S=binom(n,2) ∫ θ_S(z) H_S((z,z,x_3,…,x_n),Y)^a dμ(z)dμ^{⊗(n−2)}(x_3,…,x_n)dν^{⊗n}(Y),
and similarly K_T with ν,b,θ_T and the reversed samples. Then both K_S,K_T strictly positive, and with m=min(a,b),
  lim_{t→∞} t^m P(c(X,Y)>t)= K_S 1_{a=m}+K_T 1_{b=m}.       (1)
In the iid same-space case this is 2K_S. It also holds with ≥ in place of >. Consequently E c^p finite exactly for 0≤p<m (and all negative p since c≥1), with logarithmic critical truncated moment:
  E[min(c,R)^m] ~ m K log R as R→∞,
where K is the RHS of (1). For p>m, E[min(c,R)^p] ~ p K/(p−m) R^{p−m}; quantile Q_{1−ε} ~ (K/ε)^{1/m}. For n=2, c=1 identically, so n≥3 essential.

Moreover, conditioning on c>t, asymptotically exactly one unordered pair collapses at distance O(1/t); all other within-sample distances stay away from zero in probability in the double-limit sense δ↓0 after t→∞. The collision-side label is supported on sides with exponent m, with probability K_S/K or K_T/K respectively; pair index uniform by exchangeability. On a contributing side S (a=m) and pair(1,2), the conditional law of (x_1,x_2,x_3,…,x_n,Y,t d_S(x_1,x_2)) converges to the following probability: set x_2=x_1=z and weight the law dμ(z)dμ^{n−2}dν^n by θ_S(z) H_S^a, normalize; conditional on this configuration the final scaled distance has distribution H_S U^{1/a} for independent U uniform[0,1]. The exact symmetric statement applies to side T when b=m. Thus this is a single-collision asymptotic, not only a moment bound.

Examples: for compactly supported bounded Euclidean density f in dimension d, θ(x)=κ_d f(x) by Lebesgue differentiation and a=d. This holds for measurable f, no continuity or connected support assumed, and general compact subset with induced Euclidean norm distance has same exponent since μ is defined by its ambient density. On any compact connected smooth d-dimensional Riemannian manifold without boundary with its geodesic distance and bounded density f relative to volume, θ=κ_d f almost everywhere by local smooth ball volume and differentiation (direct chart comparison); uniform ball bound from positive injectivity radius and compact charts. The same holds for compact embedded submanifold with ambient metric by local chart/metric comparison and compactness. With a snowflake metric d^s, 0<s≤1, exponent changes to a/s because balls are original radius r^{1/s}; formula (1) automatically yields the corresponding threshold. In particular independent Euclidean samples in dimensions≥2 have finite expected distortion; on the source interval they have exact positive finite t^{-1} tail, sharpening Claim B.1.

## 2. Deterministic matching and collapsed-pair limit
For any distinct labeled n-point metric samples n≥3, write x_(1)≤x_(2) for the two smallest distances over *distinct unordered pairs* in X (count ties with multiplicity), and similarly y_(1),y_(2). Write D_X,D_Y for actual diameters. Choose any bijection mapping a closest pair of X to a closest pair of Y. All other unordered pairs are mapped to other pairs and satisfy denominator at least x_(2) or y_(2), respectively. Hence
 Lip(f)≤max(y_(1)/x_(1), D_Y/x_(2)),
 Lip(f^{-1})≤max(x_(1)/y_(1), D_X/y_(2)).
Expanding the product as max of four products and using x_(1)≤x_(2), y_(1)≤y_(2) gives
 c≤max(1, D_X/x_(1), D_Y/y_(1), D_XD_Y/(x_(2)y_(2)))
   ≤max(1,D/x_(1),D/y_(1),D²/(x_(2)y_(2))).                  (2)
This does not assume triangle geometry, ordering, or uniqueness of closest pairs. In particular, extreme distortion can occur only through a single first distance or product of second distances.

If x_1,x_2 approach the same z and all other distances in collapsed X^0 and all Y distances stay positive, write ε=d_S(x_1,x_2)>0. For every fixed permutation π, ε Lip(f) tends to d_T(y_{π1},y_{π2}), since the other ratios have bounded numerators and positive limiting denominators. The inverse Lip tends to the maximum over other pairs in H_S, since the contribution of (1,2) goes to zero. There are finitely many permutations, and min is continuous, so ε c→H_S. This also holds uniformly if all other distances and all Y distances≥δ>0: ε Lip equals the pair term for sufficiently small ε uniformly (pair numerator≥δ, competitors≤D/δ), and the inverse maximum over other pairs dominates the collapsing contribution for ε small (at least δ/D). Replacing x_2 by x_1 changes any other distance by ≤ε, so the other-ratio maximum changes by ≤ε/δ. Thus ε c differs from H_S on that collapsed list by O(D ε/δ), uniformly. In fact equality of the selected product expression holds before replacing distances by their collapsed values, for all sufficiently small ε. No directional derivative is needed.

H_S>0 for nondegenerate collapsed lists: the pair image distance is positive and some other pair has positive X^0 distance (n≥3), for every π. Min over finite permutations is positive. To bound H_S, map the collapsed pair to a closest pair of Y. Inverse maximum over all other pairs≤diam(X^0)/y_(2); multiplying by y_(1)≤y_(2) gives H_S≤diam(X^0)<D. The same for H_T. H continuous on nondegenerate collapsed configurations by finite maxima/minima and positive denominators. This proves finiteness and positivity of K_S,K_T.

## 3. Probability of multiple collisions
Uniform small-ball upper bounds imply for either sample an unordered pair distance≤r with probability ≤C' r^a (or b), including closed balls by radius enlargement. For any two distinct unordered pairs, probabilities of simultaneous respective distances≤r and ≤s bounded by C'^2 r^a s^a: disjoint pairs independent; when one shared vertex, condition on that vertex, the remaining sampled points are independent, each satisfying the radius bound. Sum over finitely many labels (n fixed) to get
 P(x_(1)≤r)≤C_n r^a,
 P(x_(2)≤r)≤C_n r^{2a},
 P(x_(1)≤r, x_(2)≤s)≤C_n r^a s^a  for r≤s.
Analogously Y with b. Constants fixed, uniform for all radii by enlarging. Independence of X,Y gives
 P(x_(2)y_(2)≤D²/t)=O(t^{-2m}(1+log t))=o(t^{-m}).         (3)
For detail: normalize the second distances by D into (0,1]. Each lower tail bounded by C u^{2m}. For z∈(0,1), split U≤z, probability O(z^{2m}); on dyadic U ranges (2^k z,2^{k+1} z] for k=0,…,ceil(log2(1/z)), require V≤2^{-k}, and each range contributes at most C (2^{k+1}z)^{2m}(2^{-k})^{2m}=O(z^{2m}), using independence. Sum proves (3).

Fix δ∈(0,D). For t>D/δ and t>D²/δ², define isolated-side S events E_{S,ij}(t,δ) by d_S(x_i,x_j)≤D/t, all other within-X distances≥δ, all within-Y distances≥δ, and c>t; likewise T. These are pairwise disjoint across sides and indices, since δ>D/t. On c>t, (2) implies either x_(1)<D/t, y_(1)<D/t, or product of second distances <D²/t. Unless the last rare event occurs or one isolated event holds, we have x_(1)<D/t and (x_(2)<δ or y_(1)<δ), or y_(1)<D/t and (y_(2)<δ or x_(1)<δ). The probability of all these exceptions is bounded by
 C (t^{-a}δ^a+t^{-a}δ^b+t^{-b}δ^b+t^{-b}δ^a)+o(t^{-m}).
Here the first and third terms use the two-distinct-pair bound, the other two independence. Consequently
 limsup_{t→∞} t^m |P(c>t)- Σ_{ij} [P(E_{S,ij})+P(E_{T,ij})]|
 ≤ C (δ^a+δ^b).                                             (4)
In particular configurations with two vanishing pair distances (same or different samples) do not contribute to the leading tail. This comprehensively controls double-collision interactions, even when closest-pair matching itself is not optimal.

## 4. General small-ball scaled collision measure
For side S consider finite measures λ_t on S×S×[0,D], defined by integrating t^a dμ(x)dμ(x') restricted to t d_S(x,x')≤D, and appending r=t d_S(x,x'). They converge weakly to
 dλ(z,z',r)= θ_S(z) dμ(z) δ_z(dz') a r^{a−1} dr   (0≤r≤D).  (5)
Proof: total masses bounded by small-ball upper bound. On this support d_S(x,x')≤D/t, so for a continuous test on compact product replacing x' by x causes uniform error tending to zero in the integral. For any bounded continuous h(x) and r interval [0,R], 0<R≤D, integrate h(x) t^a μ(B_closed(x,R/t)) dμ(x)→∫h θ_S R^a dμ by dominated convergence. If original limit for open balls, closed balls squeezed between radii r and (1+η)r and then η↓0; same for upper bound. These radius cumulative integrals determine integrals for radius intervals by subtraction. Approximate an arbitrary continuous test of (x,r) uniformly by piecewise constant radial slices with continuous x-functions, proving (5); r=0 mass null (atomlessness). Product with the independent remaining coordinates converges weakly as well, by compactness and finite products of continuous functions.

## 5. Asymptotic isolated event and exact constant
By exchangeability suffice E_{S,12}. Under (5) times the product law of x_3,…,x_n,Y, impose the isolation restrictions all other within-X and within-Y distances≥δ. Choose δ outside the countable set of atoms in the distributions of these finitely many positive distances under the limiting finite collision measure; such δ↓0 exist. This makes the isolation-set boundary null for the limit; collapsed (1,2) pair is excluded. For r∈(0,D] on the isolated set, ε=r/t, and Section2 gives the uniform estimate
  ε c = H_S((x_1,x_1,x_3,…),Y)+O(D ε/δ).
For the purpose of this estimate, collapsed other distances may be ≥δ−D/t rather than δ; for large t they are ≥δ/2, so uniform continuity and constants remain valid. Hence c>t is equivalent, up to an indicator uncertainty strip |H_S−r|≤O(D²/(tδ)), to H_S>r. On the isolation neighborhood H_S is continuous and finite; it can be extended continuously to full compact product by cutting off outside the region of other distances≥δ/3, since denominators stay positive there. The boundary H_S=r has zero limiting measure because the radial measure a r^{a−1}dr is atomless and independent conditional on all other coordinates; r=0 boundary also null. The vanishing uncertainty strip has zero limit by weak convergence and continuity (bound by each fixed closed strip, then shrink to zero). Thus weak convergence of finite measures proves
 lim_{t→∞} t^a P(E_{S,12}(t,δ))
 = ∫ θ_S(z) 1_{all noncollapsed distances≥δ} ∫_0^D 1_{r<H_S} a r^{a−1}dr dμ(z)dμ^{n−2}dν^n
 = ∫ θ_S(z) 1_{isolation} H_S^a dμ(z)dμ^{n−2}dν^n,         (6)
using H_S<D. The same proof works with bounded continuous functions of the entire marked configuration times the event; simply carry the function as test in (5). For T analogous with t^b. As δ↓0, no other coincidences a.s. under θ_S μ and product laws (bounded θ_S and atomless sampling), so monotone or dominated convergence gives K_S/binom(n,2) and K_T/binom(n,2). Multiply by t^m: when a>m the S contribution tends to zero by (6), similarly T. Combine with (4) and send δ↓0 to prove (1). For ≥ instead of > repeat null-boundary argument or sandwich between >t and >(1−η)t and take η↓0.

The same marked-test version of (6) and exceptional probability estimate (4) prove the stated conditional collision law. To be fully precise, define side and pair as the unique pair of distance≤D/t in either sample on isolated events; ambiguity/nonexistence under c>t has probability tending to zero by (4) (first t→∞ then δ↓0). Define arbitrarily elsewhere. Divide marked limits by t^m P(c>t)→K>0. Conditional radial measure on each surviving collapsed configuration has density a r^{a−1} 1_{0≤r≤H_S}/H_S^a, yielding H_S U^{1/a}; side weights and uniform pair label follow from exchangeability and (6).

## 6. Moment and geometric consequences
Since c≥1, the layer formula E[min(c,R)^p]=∫_0^R p t^{p−1}P(c>t)dt for p>0 yields every claimed moment threshold and truncated asymptotic directly from (1): at p=m logarithm; p>m elementary integration of t^{p−m−1}; p<m convergent integral. The quantile formula follows by comparing tail bounds (1±η)K t^{−m} for large t and sending η→0, without continuity of the distribution. For sample cardinality 2 any bijection has expansion ratio and inverse reciprocal, so c=1.

For Euclidean bounded density f, uniform ball upper bound C=κ_d||f||∞; Lebesgue differentiation gives θ=κ_d f>0 μ-a.e. The result holds for different dimensions, bounded measurable densities and compact supports, including [0,1]. For compact connected smooth Riemannian manifold without boundary, compactness gives uniform small geodesic ball volume ≤C r^d (e.g. normal-coordinate Jacobian with uniform injectivity radius); volume differentiation gives μ(B(x,r))/vol(B(x,r))→f(x) a.e., and volume r^{-d}→κ_d. For an embedded compact smooth submanifold with ambient Euclidean metric, local graph charts show ambient-metric balls shrink to tangent Euclidean balls with uniform O(r^d) bounds from finite charts and local embeddedness, and differentiation follows via comparable coordinate balls and smooth positive Jacobian. Snowflake balls exactly transport the density limit, as noted in statement. These examples are consequences of the abstract small-ball proof, not extra hidden smooth hypotheses.

## 7. Exact interval normalization at n=3
For n=3 the collapsed list has all nonzero distances equal to L=d_S(z,x_3). If the three Y distances sorted are A≤B≤C, choosing an image pair with distance A makes H_S=L A/B; choosing B or C instead gives L B/A or L C/A (ties allowed). This verifies H_S=L A/B. In particular, for source uniform iid [0,1], θ=2 almost everywhere, E|z−x_3|=1/3, and the ratios of the smallest and second-smallest pair distances are exactly the ratio of the two consecutive internal spacings. Source Proposition2.1 gives normalized independent Exp(1) variables E_1,E_2 for those spacings; their ratio is independent of the common normalization. U=E_1/(E_1+E_2) is uniform [0,1] by the change of variables (E_1,E_2)=(sU,s(1−U)), Jacobian s and joint density e^{−s}. Hence
 E[A/B]=2∫_0^{1/2} u/(1−u)du=2 log2−1.
The two sides each have binom(3,2)=3 collision pairs, so (1) becomes the explicit exact constant
 lim_{t→∞} t P(c>t)= 2·3·2·(1/3)·(2 log2−1)=4(2 log2−1).
This is a check and a quantitative sharpening of source Claim B.1 for the smallest nontrivial sample size, not a separate high-n claim.
