# Adjacent-pair-shock reliability: strict tree removal, finite kernel stabilization, exact corank three, and sparse almost regularity

We study Romero's model: every unordered pair of adjacent edges independently occurs as a shock with probability (1-p), deleting both edges. All comparisons use connected simple graphs of fixed order and size, and (0<p<1).

Four results:

1. Every graph of positive corank with vertices outside its 2-core is strictly dominated at every survival probability by a leafless graph of the same order and size.
2. At each fixed corank (c\ge2), the normalized pointwise optimal reliability stabilizes for (n\ge8(c-1)+1). A finite list of marked kernels gives an exact envelope and decides eventual uniform-optimum existence.
3. At corank three, for every (n\ge5), all pointwise and uniform optimizers are exactly the single-edge subdivisions of (K_4), with reliability (p^{n+8}(1+12q+20q^2+2q^3)), (q=(1-p)/p). The (n=4) case is (K_4).
4. Romero's almost-regularity conjecture holds for the whole average-degree-at-most-three range. For corank (c\ge2), the exact minimum first-order failure coefficient is (n-2(c-1)), and its minimizers are the leafless cubic-kernel realizations with every branch shock admissible. Actual near-one optimizers belong to this class.

The source, arXiv:2612.20479v1, already settles coranks zero, one and two (path, cycle and theta); those results are credited. The present work does not resolve the unrestricted dense conjecture, assert a uniform optimum exists in all sparse classes, or imply that all first-order minimizers are global optimizers. It is specific to the adjacent-pair-shock model, not independent edge failures.

See manuscript.tex, VERIFICATION.md, and the two exact diagnostic scripts.

## Companion
[Near-complete exact matching-complement optimum](Near-Complete-Matching-Complement/README.md): independently audited separate theorem, valid near survival probability one. It does not assert a full conjecture resolution.

[Even-floor average degree companion](Even-Floor-Average-Degree/README.md): proves every near-one optimum almost regular throughout every feasible even floor average-degree band ≥4; Vasilev prior credited. Odd-degree bands remain open in this packet.

[Odd-floor ≥5 companion](Odd-Floor-Average-Degree-At-Least-Five/README.md): exact near-one almost-regularity for every odd floor average degree ≥5; independent analytic and exact finite verification. The final cubic-floor companion below completes coverage.

## Complete resolution of Romero's almost-regularity conjecture

[Final cubic-floor band and full conjecture corollary](Final-Cubic-Floor-Complete-Conjecture/README.md). Together with the sparse, even-floor and higher odd-floor companions, this proves every sufficiently-near-one pointwise optimum in every feasible connected simple class is almost regular and consequently every uniform optimum is almost regular. Three independent nonauthor analytical reviews passed the last band. This does not assert uniform-optimum existence, identify every optimum, or imply external peer review.

[Near Zero Nonexistence Floor Three Capacity](Near-Zero-Nonexistence-Floor-Three-Capacity/README.md): Uniform-optimum nonexistence via spanning-tree high-failure exponent and leaf capacity; floor-three n≥7 and much broader stated moderate density ranges. This complements the full near-one necessity theorem.

[Dense two-band uniform nonexistence](Dense-Two-Bands-Uniform-Nonexistence/README.md) extends the capacity criterion to the dense bands, hence no uniform optimum for n≥12, ceil(3n/2)≤m≤C(n,2)−3.

[Sparse corank at least five uniform nonexistence](Sparse-Corank-Five-Uniform-Nonexistence/README.md) proves no uniform optimum at mean degree≤3 and corank≥5. Both independently audited; existence in the remaining ranges is not inferred.

[Corank-four complete pointwise optimal envelope](Corank-Four-Complete-Pointwise-Envelope/README.md): exact optimal reliability for every order and every p. Unique uniform optima at n=5 (K5 minus a two-edge matching) and n=6 (K3,3); n≥7 two explicit curves switch once, so no uniform optimum exists. Independent marked-kernel integer certificate and separate analytic nonexistence proof.

[Two missing edges: exact fixed-survival reversal](Dense-Two-Missing-Edges-Fixed-Survival-Reversal/README.md) shows no uniform optimum for n≥9 and matching complement exact all-p for n≤7; exact n8 is resolved in the complete classification below.

[Fifteen small gaps and two six-vertex uniform optima](Fifteen-Small-Parameter-Gaps-And-N6-Optima/README.md) closes all remaining moderate orders by spanning-tree witnesses and exact finite polynomial certificates.

[Fixed missing-edge graph exact polynomial asymptotics](Fixed-Complement-Exact-Polynomial-Asymptotic/README.md) gives a structural asymptotic law for arbitrary fixed missing-edge pattern and fixed-p eventual optimizer. Does not assert a universal finite-order uniform optimizer.

## Complete uniform-optimum existence classification

**[Every feasible (n,m): complete classification and final exact n=8 certificate](Complete-Uniform-Optimum-Existence-Classification/README.md).** The final order-eight two-missing-edge comparison has two independent exact full Boolean Möbius evaluations, each covering 134,217,728 masks across both graph types, with identical integer coefficients. Combined with the separate audited regimes, the theorem determines every parameter class in which a uniform optimum exists and all such graph types. For every other feasible class, none exists. This concerns Romero's dependent-shock model, not classical independent-edge reliability.

[Uniform low-survival first crossover](Uniform-Low-Survival-First-Crossover/README.md): exact first-root scaling for two missing edges, later sign-changing zero tends one.

[Exact balanced missing-double-star near-zero optimum](Near-Zero-Balanced-Missing-Double-Star-Optimizer/README.md): unique high-failure optimizer at fixed missing-edge count with explicit sufficient n; three distinct limiting regimes for f≥3.

[Sharp polynomial-survival envelope](Fixed-F-Polynomial-Survival-Global-Envelope/README.md): exact n-growth exponent at p=c n^(−α), all fixed f and α>0, every pattern bound sharp.
