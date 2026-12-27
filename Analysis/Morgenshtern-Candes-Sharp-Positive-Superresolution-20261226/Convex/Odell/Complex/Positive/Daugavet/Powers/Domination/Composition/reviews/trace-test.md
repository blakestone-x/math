# Audit of sparse gaps and finite stars

The linear scale works even with exact normalization at every integer bandwidth. A small orthogonal rotation between two fixed, possibly distant spectral tests samples their divided difference exactly.

Use the notation of the universal band theorem with I=[−1,1]. A single selfadjoint contraction A on ℓ₂(ℕ) with K=A−diag(A) in every Schatten class Sₚ, p>0, can satisfy, for every continuous complex g on I,

* Eₘ(A)=1/(m+1) for every m≥1,
* Eₘ(g(A))≤Ωᵍ(1/(m+1)) for every m≥1,
* lim (m+1)Eₘ(g(A))=‖g‖_{OL(I)}, with +∞ allowed.

The trace norm ‖K‖₁ may even be taken arbitrarily close to 1 from above. Use dyadic stars only from some very large b onwards and start with a single initial star covering [2,b−1]. Its trace norm is 1. Start the rotation blocks sufficiently late as well.

## The rotation tests

Enumerate a countable dense list of distinct-in-each-pair finite selfadjoint contraction pairs (Sᵢ,Tᵢ) in all dimensions dᵢ. Write δᵢ=‖Sᵢ−Tᵢ‖>0. At integer time j≥1 let w=⌈exp(√j)⌉ and take i=1+v₂(j). Skip this stage unless 2dᵢ≤w, dᵢ≤j and wδᵢ≥2. Each fixed pair is used eventually at every j in a single progression of spacing 2ⁱ. Along that progression w grows to infinity and the ratio of consecutive widths tends to one.

Write S,T,d,δ for this pair's data. Choose nonnegative c,s with c²+s²=1 and cs=1/(wδ). Conjugate diag(S,T) by the block rotation with rows (cI,−sI),(sI,cI). The resulting operator is

    [ c²S+s²T       cs(S−T) ]
    [ cs(S−T)       s²S+c²T ] .

Conjugate by a further block diagonal unitary diagonalizing the two diagonal blocks separately. Use the first and last d coordinates of an interval of w+1 sites, with zeros between. The matrix B has bandwidth ≤w and ‖B−diag(B)‖=1/w. Its off-diagonal part has rank ≤2d. The cross corner of g(B) is unitarily equivalent on the two sides to cs(g(S)−g(T)), including for complex g. Its norm is exactly

    ‖g(S)−g(T)‖ / (wδ).

The minimum distance across this corner is w−2d+2. Thus for m≤w−2d+1 the last display is a lower bound for Eₘ(g(B)), by compression. For m≥w the error is zero, and otherwise g(diag(B)) costs at most Ωᵍ(1/w)≤Ωᵍ(1/(m+1)). Note that g(B) can have nondiagonal entries inside the end blocks. The upper bound uses g(diag(B)), not the diagonal of g(B).

## The finite stars

For every dyadic b=2,4,8,… let r=2b−1. On an interval with coordinates 0,…,r use the real symmetric star C with C₀ₖ=Cₖ₀ equal to

    √(k⁻²−(k+1)⁻²)  if b≤k<r,
    1/r              if k=r,

and all other entries zero. Its norm is 1/b and its nonzero singular values are 1/b repeated twice. For b≤m+1≤r the tail of the zeroth row on k>m has ℓ₂ norm exactly 1/(m+1). This forces Eₘ(C)≥1/(m+1). For every m, delete the edges longer than m to obtain Cₘ. Its norm is ≤1, its distance from C is ≤1/(m+1), and g(Cₘ) has bandwidth ≤m because its only possibly nondiagonal part is supported on coordinates 0 through min(m,r). Consequently Eₘ(g(C))≤Ωᵍ(1/(m+1)). These statements hold for arbitrary intervals [b,r] as well.

## Assembly

Take the orthogonal sum of all blocks on successive intervals of the half-line. The upper estimates hold by taking direct sums of the stated approximants, uniformly bounded by ‖g‖∞. Each star lower bound survives by compression. For every p>0 the p-th power sum of singular values of K is bounded by

    2 Σ_{b dyadic,b≥2} b^(−p) + 2 Σ_{j≥1} j exp(−p√j) < ∞.

For a fixed pair i and m→∞ take the next retained width with w≥m+2dᵢ−1. Then w/(m+1)→1, and the corner bound yields

    liminf (m+1) Eₘ(g(A)) ≥ ‖g(Sᵢ)−g(Tᵢ)‖/δᵢ.

Take the supremum over i. Density suffices in each dimension by polynomial approximation. Finite matrix pairs recover the full norm by the common finite-power span compression in the universal band proof. The bound from above follows at once from the modulus estimate.

## Scope

The stars enforce exact Eₘ(A) but their first orbit derivative norm usually exceeds one. Dropping them gives L_{m,1}(A)≤1 and the same exact limit, now with (m+1)Eₘ(A)→1 instead of exact equality at every m. The first-commutator lower estimate with b=m then gives convergence L_{m,1}→1. The construction makes no pointwise lower comparison to the operator modulus.
