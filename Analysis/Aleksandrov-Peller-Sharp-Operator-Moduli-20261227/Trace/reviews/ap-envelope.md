# Sharp rearrangement budgets for the area Cauchy commutator

## Verdict

The full-gradient version with threshold W log L is false. The two exact exponents are 1 for a complex symbol with just a bound on |∂̄f| and 1/2 for the full gradient, with real-valued counterexamples in the latter case. A concrete separation is W(s)=1/(s log²(e²/s)) on (0,1) and zero from 1 to π, for which the gradient upper bound applies while the ∂̄ lower construction works. For real symbols ∂̄ controls the full gradient up to the factor two.

The upper bound for a bound solely on |∂̄f| requires care with the boundary. For f with support compactly contained in the disk D, the identity [M_f,C]=C[∂̄,M_f]C=C M_{∂̄f} C holds on test functions by distributional differentiation and the two Cauchy kernel identities, where [M_f,C]=M_f C−C M_f. Thus the L log L sufficient condition follows by localizing C to the disk with smooth cutoffs on a larger compact manifold and applying Ponge's critical pseudodifferential estimate. If compact support is dropped, bounded holomorphic symbols still give weak trace, via the matrix of the kernel (f(z)−f(w))/(π(z−w)) on the Bergman and anti-Bergman modes. It is a bounded Hankel matrix sandwiched by diag((j+1)^{-1/2}). The unrestricted estimate follows from the Cauchy–Pompeiu boundary formula in the manuscript section on the asymptotic coefficient.

## Simultaneous use of many amplitudes

Let W be decreasing nonnegative and integrable on (0,π). Let θ=1 or 1/2 and assume ∫ W(s) log^θ(e+W(s)) ds=∞. Let t_j=2^j, and let μ_j be a fixed small fraction of |{s:t_j≤W(s)<2t_j}|. Then ∑μ_j t_j j^θ diverges. Choose a small ρ>0 with |D(0,ρ)|≤|{W≥1}|/4.

For large j take R_j=t_j^{1/4} r_j. Partition the positive μ_j in a sufficiently late tail into successive finite batches B_l satisfying ∑_{j∈B_l} μ_j t_j j^θ≥l. Within each batch first specify a common small threshold δ_l>0, and let

    r_j² = δ_l/(t_j j^θ),
    N_j = floor(μ_j/(3π r_j²)).

Choose δ_l small enough that every floor costs at most half and also

    C t_j r_j ≤ 2^{-j} min(ω(r_j),ρ).

The finitely many constraints in each batch follow from ω(t)/t→∞. The area cost of the enlarged disks of radius 20 R_j, repeated N_j times, is at most C ∑μ_j t_j^{1/2}. By starting sufficiently late this is arbitrarily small. Pack them disjointly in D(0,ρ/4) by assigning dyadic squares with side in [40 R_j,80 R_j) in one fixed enclosing square. The sum of square areas fits, so assigning in decreasing order by side always leaves a free subdivision slot. The late-tail choice is independent of the thresholds. Pointwise rearrangement bounds follow by using at most 3πN_j r_j²≤μ_j of derivative support at level t_j and, if needed, one extra region of measure |D(0,ρ)| at amplitude ≤1.

All symbols summed at level j below have Lipschitz constant at most Ct_j and sup norm at most Ct_j r_j. Their moduli are at most C2^{-j}ω by subadditivity of ω at distances below r_j and monotonicity above. The series is uniformly convergent. Each finite partial sum is Lipschitz, hence its modulus is little-oh of ω, and the tail bounds prove the same for the limit. Distributional differentiation commutes with the sum, with derivatives of the prescribed type converging in L¹ by the area bounds.

## Real lower construction for the gradient

Take θ=1/2. Center on each packed disk a smooth radial bump equal to c t_j r_j on the disk of radius r_j/2 and zero outside radius r_j, with c fixed so the gradient norm is at most t_j. At center b use the input vector

    v_b(w) = (w−b)/|w−b|² 1_{r_j<|w−b|<R_j}.

Its squared norm is 2π log(R_j/r_j). The angular Fourier integral gives C_D v_b equal to −2log(R_j/r_j) in the disk of radius r_j and identically zero outside radius R_j. The latter follows by expanding 1/(z−w) in nonnegative powers of w−b and averaging. Also f v_b=0. Thus both the input vectors and their output vectors under [M_f,C_D] are mutually orthogonal across all centers. The singular values include the lower estimates c t_j r_j² sqrt(log(R_j/r_j))≥c′ δ_l once per center in batch l. In particular, for n_l=∑_{j∈B_l}N_j, n_l s_{n_l}≥c″ l. This verifies the proposed annulus-to-core mechanism, including the vanishing off-diagonal entries.

## Complex lower construction for the ∂̄ bound

Take θ=1. At each packing center b place three regularized Cauchy poles at b−4R_j, b, b+4R_j, with coefficients (1,−2,1) times m_j=c t_j r_j². Use H_r(z)=χ(|z|/r)/z, where χ is smooth, identically zero near zero and identically one from 1 on. Thus the ∂̄ support is confined to the core of radius r, its supremum is at most C/r², and ∫∂̄H_r=π by the boundary integral. Choose c sufficiently small.

Outside distance 10 R_j from a center the corresponding sum is bounded by C m_j R_j²/d³ and its derivative by C m_j R_j²/d⁴ at distance d, by the second finite difference of 1/z. Summing over the R_j-separated centers at that level gives a uniform bound Ct_j r_j for the function and Ct_j for the gradient, since numbers of centers in dyadic annuli grow at most quadratically. Three poles remove a potential logarithmic cost in the sup norm at very small r_j. Multiply the entire sum by one smooth cutoff equal to one on D(0,ρ/2) and supported on D(0,ρ), with Lipschitz constant C/ρ. Its extra ∂̄ is at most one by the imposed sup norm bounds. Within the cutoff plateau only individual pole cores contribute to ∂̄. This gives |∂̄f|*≤W.

For the leftmost pole in each cluster take u equal to one on the core of radius r_j, zero outside radius R_j, and logarithmic between. Then ∥∇u∥²₂=2π/log(R_j/r_j). The identity

    ⟨[M_f,C_D] ∂̄u, ∂̄*v⟩ = (∂̄f)(u v)

for real test functions is valid here by approximation in H¹ and uniformly for these Lipschitz cutoffs. The right side is π m_j when u=v at the same selected pole and zero between different ones. No other core or cutoff derivative lies in the chosen disk. The left and right gradient families are orthogonal within each family. Normalizing and compressing gives one lower bound c t_j r_j² log(R_j/r_j)≥c′δ_l per cluster in that batch. This proves the divergence as before.
