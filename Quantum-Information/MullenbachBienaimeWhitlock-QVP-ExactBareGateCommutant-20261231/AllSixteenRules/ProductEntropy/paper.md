# Sharp logarithmic product-state entanglement in the asymmetric circuit

Companion to *Sharp constant, quadratic and exponential operator-Schmidt trichotomy for all sixteen nearest-neighbor quantum update rules*. Use exactly its controllable gate family and open virtual-zero boundary convention: arbitrary finite sequences of individually addressable gates with arbitrary single-qubit activations. The primary source Müllenbach–Bienaimé–Whitlock arXiv:2612.48726v1 (30 December 2026), Supplement II.D, gives the uniform upper bound log(L+1) on entanglement entropy of any product input evolved under the singleton asymmetric controls QVP or its mirror. We prove that the upper bound is sharp in logarithmic order and leading coefficient, by an explicit input and independently selectable segment phases, not by numerical generic-gate evidence.

## Statement

For either asymmetric singleton rule, define S_f(L) to be the supremum over product pure inputs, allowed finite circuit products, and physical bipartition cuts, of the final von Neumann entanglement entropy (natural logarithms). Then

  log floor(L/8) ≤ S_f(L) ≤ log(L+1)    (L≥8),

and in particular S_f(L)=log L+O(1). More precisely for every L≥8 and every η>0 there exists a finite allowed circuit and a product input with entropy at least log floor(L/8)−η across the displayed middle cut. The same construction gives final pure-state Schmidt rank at least floor(L/8) for some finite circuit. Combining this lower bound with the preceding companion gives the complete product-input entropy trichotomy over all sixteen rules: identically zero for the two constant controls, log L+O(1) for the two asymmetric singletons, and Θ(L) for the other twelve. This is a worst-case controllable-model statement, not a claim about one fixed gate, a prescribed initial product state, a random circuit ensemble, or a fixed depth.

## Proof

By reflection assume QVP with f enabled only on 10. Let m=floor(L/2), q=floor(L/8), cut between sites m and m+1. The q isolated candidate occupied positions on the left and right are

  u_j=2j−1, j=1,...,q,
  v_k=m+2k+1, k=1,...,q.

For L≥8 these are valid physical sites in their respective half-chains, spaced by two positions, with substantial zero gaps to the cut. All other physical sites begin in |0〉. On the left candidate sites independently prepare the pure states

  √(1−p_j)|0〉+√p_j |1〉,   p_j=1/j,

and on the right candidate sites independently prepare

  √(1−p'_k)|0〉+√p'_k |1〉,   p'_k=1/(q−k+1).

This defines one product state of all L qubits. The last occupied candidate index on the left has exactly uniform computational-basis probability: p_1=1 guarantees existence, and

  P(last=j)=p_j ∏_{l=j+1}^q(1−p_l)=(1/j)(j/q)=1/q.

On the right the first occupied candidate also exists (p'_q=1), and

  P(first=k)=p'_k ∏_{l=1}^{k−1}(1−p'_l)=1/q.

Let |A_j〉 be the normalized projection of the left product factor onto the event last occupied index j, and |B_k〉 the analogous vector on the right for first occupied k. The |A_j〉 are orthonormal, being supported on disjoint computational events, as are the |B_k〉. With the real positive product amplitudes chosen above the initial state is exactly

  (1/√q) Σ_j |A_j〉 ⊗ (1/√q) Σ_k |B_k〉.

Every computational word in |A_j〉⊗|B_k〉 has an invariant 01 wall at positions u_j−1,u_j and another at v_k−1,v_k. These are the walls nearest the cut because all candidate positions are isolated zeros-and-ones, there are no later occupied positions on the left and no earlier occupied positions on the right, and the intervening other physical bits are zero. This includes u_1=1 with virtual wall at (0,1). Consequently its unique segment crossing the cut has active sites

  I_{jk}=[u_j+1, v_k−2],

and its segment kink coordinate is x=0: every segment site between the two wall pairs is zero. Any extra wall configurations within either half-chain are arbitrary, but they do not change this crossing interval or kink position. The q² intervals I_{jk} are distinct; each crosses the middle cut and has length at least one.

By the independent segment special-unitary controllability theorem proved in section 3 of the operator-Schmidt companion, the closure of the attainable segment tuples contains all simultaneous choices of G_I∈SU(|I|+1). Choose for I_{jk} the diagonal segment matrix with entry

  ω^(jk),   ω=exp(2πi/q),

on kink basis state |0〉, inverse entry ω^(−jk) on kink basis state |1〉, and unit entries elsewhere. This has determinant one. Set all other segment matrices to identity. Every chosen matrix is diagonal in the segment kink basis, so the corresponding limit physical operator is diagonal in the full computational basis; wall configurations remain fixed and the sector product formula applies. Each word contributing to |A_j〉⊗|B_k〉 is multiplied by **exactly** ω^(jk), regardless of all other occupied positions. The resulting limit state is therefore

  |Ψ〉=(1/q) Σ_{j,k=1}^q ω^(jk)|A_j〉⊗|B_k〉.

Tracing out the right half gives ρ_left=(1/q)Σ_j |A_j〉〈A_j|, because Σ_{k=1}^q ω^((j−j')k)=q δ_{j,j'}. Hence the entanglement entropy is exactly log q and Schmidt rank q. This state is unconditionally obtained in the closure, with no measurement or postselection. When q=1 the claimed lower bound is simply zero and this Fourier identity still holds.

The physical operator corresponding to a tuple depends continuously on its finitely many segment matrices: for each fixed wall sector it is their tensor product, and the full operator is the finite block direct sum. Thus the finite gate sequences approximating the chosen tuple give output states converging in norm to |Ψ〉. For fixed L the reduced density matrix varies continuously, and finite-dimensional von Neumann entropy is continuous. This proves the claimed finite-circuit entropy arbitrarily near log q and hence the lower bound on the supremum. The q nonzero Schmidt singular values of |Ψ〉 also imply a nonzero q×q minor of its coefficient matrix; that minor remains nonzero for sufficiently close finite approximations. No limit-time physical gate is required for this rank or entropy approximation.

The primary source's uniform product-state upper bound log(L+1) finishes the sharp coefficient claim. For the other twelve rules the constructions in the operator-Schmidt companion give at least floor(L/2) or floor((L−1)/4) Bell pairs for appropriate finite products and product inputs, and the physical Hilbert-space bound gives entropy at most floor(L/2) log 2; for the constant rules the output remains a product. This proves the full entropy trichotomy.

## Scope and novelty

The wall tiling, fixed-kink segment form and uniform entropy upper bound are the source's contributions. Independent controllability of the segment tuples is from the immediately preceding companion. The distinct corollary is the explicit probability-uniform nearest-wall product state and Fourier-conditioned diagonal phases, giving a matching logarithmic leading coefficient without introducing initial entanglement. We do not claim the exact finite-L entropy maximum, an efficient time to synthesize the independent phase tuple, a lower bound for fixed homogeneous activation gates, or hardware feasibility. In particular the construction is not a claim of unrestricted universal computing in the asymmetric circuit.
