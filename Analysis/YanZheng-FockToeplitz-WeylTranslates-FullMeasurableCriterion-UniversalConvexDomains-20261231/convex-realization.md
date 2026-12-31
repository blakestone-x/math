# Exact universality of convex Weyl-difference domains

Companion to Yan–Zheng Question 4.2 full measurable-symbol criterion freeze12117B. Let m=2n and D_g={p∈R^m: N_{p,w}(g)<∞ for every w∈R^m}, with G_g and N as in main freeze. The set D_g is the allowable Weyl-difference set after rotation/rescaling p=J(a-b)/2, and is convex containing zero. We show that every closed convex C⊂R^m containing 0, and every open convex C⊂R^m containing 0, occurs as D_g for a nonzero bounded continuous uniformly almost periodic symbol g. If C=-C the symbol can be real-valued (indeed strictly positive by adding a sufficiently large positive constant, which preserves the domain in the positive-Fourier construction below). No assertion for arbitrary partially closed boundary configurations.

## 1. Gaussian Gram criterion for a positive Fourier series

Suppose a finite or countable sequence of frequencies ξ_j∈R^m has uniformly bounded local occupancy: some B<∞ such that each closed Euclidean ball of radius 1 contains at most B frequencies counted with multiplicities. In particular uniformly separated frequencies suffice. Take positive c_j with Σ c_j<∞ and define
    g(x)=Σ_j c_j e^{i ξ_j·x}.
Uniform convergence gives bounded continuous g and uniform almost periodicity (uniform limit trigonometric polynomials), hence g admissible in the source kernel class. It is nonzero since g(0)=Σ c_j>0. We prove the exact formula
    D_g = {p: Σ_j c_j² e^{2 p·ξ_j}<∞}.                 (1)

Indeed Gaussian Fourier integral and absolute c_j summability show for X,Y∈R^m
    G_g(X+iY)=π^{m/2} e^{|Y|²/4} Σ_j c_j
                         e^{-|X-ξ_j|²/4} e^{-i(X-ξ_j)·Y/2}.
Square modulus and integrate Y first at fixed X in N_{p,w}. The double-index series can be integrated term-by-term absolutely at this stage because its absolute sum is bounded by
    π^m (Σ_j c_j)² e^{|Y|²/2} e^{-|Y-w|²}
which is integrable in Y. Complete square
    |Y|²/2 - |Y-w|² = -|Y-2w|²/2 + |w|².
The resulting Y integral of the phase e^{i(ξ_j-ξ_k)·Y/2} is
    (2π)^{m/2} e^{|w|²} e^{- |ξ_j-ξ_k|²/8} e^{i(ξ_j-ξ_k)·w}.
For w=0 the resulting terms are all real nonnegative. Tonelli in X is therefore allowed without any a priori finiteness at p≠0. The X Gaussian identity is
    ∫ e^{2p·X} e^{-(|X-ξ_j|²+|X-ξ_k|²)/4} dX
       = (2π)^{m/2} e^{2|p|²}e^{p·(ξ_j+ξ_k)}e^{- |ξ_j-ξ_k|²/8}.
Thus
    N_{p,0}(g)=π^m(2π)^m e^{2|p|²}
               Σ_{j,k} c_j c_k e^{p·(ξ_j+ξ_k)} e^{-|ξ_j-ξ_k|²/4}.    (2)
In particular finiteness forces Σ_j c_j²e^{2p·ξ_j}<∞ from diagonal terms.

For sufficiency, local occupancy gives uniform bound M<∞ of every Gaussian row sum Σ_k exp(-|ξ_j-ξ_k|²/4). To see this, cover an annulus of outer radius r+1 by O_m((r+2)^m) unit balls via the integer lattice mesh 1/√m, then sum O_m(B(r+2)^m)e^{-r²/4} over integer r≥0. Thus for u_j=c_j e^{p·ξ_j} and u∈ℓ², nonnegative symmetry and 2u_j u_k≤u_j²+u_k² give
    Σ_{j,k} u_j u_k e^{-|ξ_j-ξ_k|²/4} ≤ M Σ_j u_j²<∞.
Now the already-integrated Y series for arbitrary w has phase modulus 1; integrate X absolutely by this finite bound (with extra factor e^{|w|²}). Therefore
    N_{p,w}(g)=π^m(2π)^m e^{2|p|²+|w|²}
      Σ_{j,k}u_j u_k e^{-|ξ_j-ξ_k|²/4}e^{i(ξ_j-ξ_k)·w},          (3)
an absolutely convergent series, proving (1). This avoids interchanging any potentially divergent oscillatory double integral.

## 2. Every closed convex domain

Let C closed convex containing 0. C=R^m occurs from g≡1 directly by main criterion. Otherwise for each point p∉C there is a unit v and finite b≥0 with p·v>b and C⊆{z:z·v≤b} by strict separation from a closed convex set (e.g. nearest-point projection). The strict violating open halfspaces cover complement C. Its second countability/Lindelöf property gives countably many such halfspaces; equivalently
    C=∩_{k} {p:p·v_k≤b_k},   |v_k|=1, b_k≥0.
The family may be finite nonempty, then k has finite range. Enumerate all (k,j) pairs with j≥1 and select positive radial lengths L_{k,j} recursively, each at least j² and at least 2 larger than all previously selected lengths, starting ≥2. Put
    ξ_{k,j}=L_{k,j} v_k,
    c_{k,j}=2^{-k}j^{-2} e^{-L_{k,j} b_k},
with indices k≥1. These coefficients are positive ℓ¹ as b_k≥0. The reverse triangle inequality gives Euclidean distances between frequencies ≥2, hence (1). For p∈C, every diagonal term is ≤2^{-2k}j^{-4}, so their sum finite. If p∉C, some k has δ=p·v_k-b_k>0. Along j→∞ for that k the diagonal terms are
    2^{-2k}j^{-4} e^{2δ L_{k,j}}≥2^{-2k}j^{-4} e^{2δ j²}→∞,
so the sum diverges. Thus D_g=C exactly.

If C symmetric, adjoin the reflected frequency -ξ_{k,j} with the same c_{k,j}. Because C=-C, its points satisfy both ±p·v_k≤b_k, so positive and reflected diagonal sums both finite in C; outside C the original violating terms remain. Occupancy remains bounded (within each radial pair frequencies have distance≥4, distinct pairs at least 2 by radial norms). The symbol is then real by paired plane waves. Adjoin single frequency 0 with coefficient ℓ>Σ c_j, preserving positivity, ℓ¹, local occupancy and (1). Hence one may take strictly positive real bounded continuous g if C is symmetric.

## 3. Every open convex domain

Let C open convex containing 0; there is r0>0 with r0 B⊆C. Again C=R^m from g≡1. Otherwise denote support function b(v)=sup_{p∈C} p·v, allowing +∞, and Ω={v∈S^{m-1}: b(v)<∞}. Every b(v)≥r0, and Ω nonempty by separation of any exterior point from the open convex C. At each L_n=3n, n≥1, choose a maximal 1/L_n-separated finite net of unit vectors (Euclidean chordal distance), and partition sphere into Voronoi cells using deterministic tie resolution. Every cell consists of points within 1/L_n of its net center (maximality), has diameter≤2/L_n, and number cells ≤ const_m (1+L_n)^m by Euclidean volumetric packing. For every cell intersecting Ω, choose a unit representative v with
    b(v)≤inf{b(u):u∈cell∩Ω}+1/L_n;
possible by finiteness of some b and lower bound r0. Put ξ=L_n v and c=e^{-L_n b(v)}. One representative per hit cell gives Σ c≤Σ_n const_m (1+L_n)^m e^{-L_n r0}<∞. Frequencies have bounded local occupancy even when neighboring chosen representatives nearly coincide: at fixed n every ξ lies within 1 of its associated scaled net center, and these centers are ≥1 apart. A ball of radius 1 capturing ξ captures their associated centers within radius 2, hence O_m(1) many by disjoint radius-1/2 balls. Different radial levels spaced 3 apart, so any radius-1 ball intersects at most one level (their norms lie in an interval of length 2), and occupancy uniform. Multiplicities, if any, are harmless in §1.

For p∈C some p+δB⊆C with δ>0, so p·v-b(v)≤-δ for every finite-support v. Therefore the diagonal sum Σ c²e^{2p·ξ} is bounded by Σ_n const_m (1+L_n)^m e^{-2 L_n δ}<∞. Conversely if p∉C, separation of p from open convex C yields unit v0 with p·v0≥b(v0) finite (non-strict allowed at boundary). In each stage choose the selected representative v from the cell containing v0. Then
    p·v-b(v) ≥ p·v0-b(v0) - |p| |v-v0| - 1/L_n
              ≥ -(2|p|+1)/L_n.
So the corresponding diagonal term is at least e^{-2(2|p|+1)}>0 uniformly all n. Thus diagonal sum diverges and D_g=C.

For symmetric C adjoin reflected frequencies with equal positive coefficients exactly as §2 (occupancy at most doubled), and adjoin positive constant ℓ as above if desired. This proves the entire open/closed universality with no smoothness or boundedness assumptions on C other than respective openness/closedness, convexity and containing zero.

## 4. Scope and credit

The Gaussian Gram calculation is an instance of elementary time-frequency Fourier/Gaussian integration and is not a claim of first Gabor frame analysis or symbolic calculus. The application to realizing the complete set of permissible two-sided Weyl differences for all source-admissible Toeplitz symbols is our distinct structural result. Source Yan–Zheng2612.45845v1 Thm4.3 established Fourier condition with Schwartz input/output; main freeze handles all measurable kernel-admissible symbols, and this delta goes beyond eligibility to exact domain realizability by bounded continuous symbols. No maximal unbounded-domain equality; bounded g gives bounded T_g. Real positive symbols possible for symmetric domains. Neither theorem classifies partially open convex boundary possibilities; no such claim made.
