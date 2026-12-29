# Pointwise quantum random-access decoding: counterexamples at every success probability above 3/4

Candidate December 29, 2026. Source H.-H. Lin and R. de Wolf, *Getting almost all the bits from a quantum random access code*, arXiv:2506.01903v1, https://arxiv.org/html/2506.01903v1, Definition 1 and §7 Conjecture 1. It asks for one word measurement whose error at EACH input and EACH coordinate is ≤2p(1−p) whenever all separate bit decoders have success at least p on every input. Their averaged Hamming theorems are not in question. Mandatory exact prior Rico Brinch Rødgaard, *A counterexample to the pointwise decoding conjecture for quantum random access codes*, December 15, 2026, immutable manuscript https://github.com/FSD-roedgaard/fsd-research/blob/0374dd45f23959222b0469d307cbab23ee851732/papers/pointwise-qrac/main.pdf, Theorems 2.1 and 3.1. He disproves the conjecture at p=3/4 and determines the exact guaranteed bias region for separate biases <=1/2. Brett Kuprel's Lean verification of these prior statements is at https://github.com/Kuprel/oqm-c24/tree/d1830acbfd0310c01cd5891875596ade60c889b3/lean (December 25). The current literature-reviewed Open Quantum Problems mirror https://open-quantum-problems.vercel.app/p/C24 expressly lists the residual p>3/4 as open, as well as compressed pure-state and smaller-dimension codes. We disprove the conjecture for EVERY fixed 3/4<p<1, with fewer qubits than encoded bits, and even obtain a linearly compressed family at each fixed p. This is not the first disproof of the original conjecture; it answers the entire remaining nontrivial high-success range using a new direct-sum augmentation of the prior construction. The proof concerns mixed states, one copy, and ordinary word POVMs; no pure-state claim or physical device claim. Direct WRS exact source ID0, topical pointwise decoding4 unrelated, internal source ID0, conventional exact post-Rødgaard no match, verified by prior lane. Two independent cold audits passed; historical priority remains provisional.

## Theorem

For every fixed p∈(3/4,1) there exist integers n,m with m<n and an (n,m,p) quantum random access code (density matrix encoding with separate input-and-bit success at least p) such that every word-output POVM Q has an input x and bit coordinate i for which
 L_{x,i}(Q)=Σ_{y:y_i≠x_i} Tr(Q_y ρ_x)>2p(1−p).
More quantitatively, for every such p there is a sequence of codes on n=2t bits in m=n−1 qubits, t→∞, whose minimum over all word POVMs of the worst input–coordinate error has liminf at least 2(1−p). For each fixed p the strict refutation can also be achieved along a sequence with m≤(1−c_p)n+1 for some c_p>0. No assertion of optimal universal pointwise error for all codes is made.

Together with Rødgaard's prior results for p∈(1/2,3/4], this refutes the conjectured pointwise inequality for every nontrivial fixed p∈(1/2,1) when dimensions may grow. At p=1/2 random output trivially satisfies the bound; p=1 implies perfect distinguishability of different code words and hence perfect joint decoding (a brief proof below). We do not claim first resolution of the source conjecture, which was already refuted.

## 1. Exact prior obstruction and source definitions

Rødgaard Theorem 3.1 (primary PDF p.3) gives, for any t>=5 and individual biases b_i∈(0,1/2], a full code in t−1 qubits attaining the obstruction to any simultaneous bias vector outside the Euclidean region Σ_i(t_i/b_i)^2<=1. His explicit construction specializes to b_i=1/2 (p0=3/4). For clarity, let x(j,s)∈{±1}^t have sign s at j, −1 at j+1 cyclically, and +1 elsewhere; the 2t special words are distinct. Let Γ_j be pairwise anticommuting traceless Hermitian involutions on dimension D=2^{floor(t/2)}. Special state x(j,s) puts mass 1/2 on the classical flag |j><j| and mass 1/2 on (I+s Γ_j)/D in the shared Clifford block. On ordinary words he uses groups of at most three bits encoded by the Pauli states T(a,b,c)=(2I+aX+bY+cZ)/4 (zeros padding absent bits). All states positive since a²+b²+c²<=3. Each separate signed bias is at least 1/2, in fact exactly 1/2 for this choice: on a special pair's varying coordinate the shared block supplies the signal, other coordinates the flag supplies it. The total needed dimension is d_t=t+2^{floor(t/2)}+2^{ceil(t/3)}<=2^{t−1}, as given in Theorem 3.1.

For ANY word POVM let F_y be its compression to the Clifford block; F_y>=0 and Σ_y F_y=I_D. Define β_j the mean signed bias on the two scored pairs (x(j,s),j). Rødgaard proves Σ_j α_j β_j/b_j <= ||α||_2 for nonnegative α, by cancellation of the classical flags and the norm identity (Σ_j α_j y_j Γ_j)^2=||α||² I. Taking all α_j=1 and b_j=1/2 gives the average (1/t)Σ_j β_j<=1/(2√t). Thus at least one of the 2t input/coordinate pairs has signed bias <=1/(2√t), equivalently error at least
 q_t=1/2−1/(4√t).
We require only this universal lower bound and the separate p0=.75 success. No assumption that the observer uses separate decoding tests or a particular word POVM is made. This is the exact published prior proof mechanism (not ours). The source original p=.75, t=5 bound is attained, but attainment is not needed here. The full higher-bias region of Rødgaard does not cover p>3/4; that restriction is precisely what we remove by augmentation below.

The source Definition 1 allows arbitrary m-qubit density matrices. Conjecture 1 requests one word measurement; any extra classical or adaptive internal measurement protocol producing one output word is still a POVM on the single input system, and is covered.

## 2. Tensoring two prior codes preserves the obstruction and saves two qubits

Take two independent copies of the t-bit code from §1, and encode x=(x^{(1)},x^{(2)}) by the tensor product state ρ^{old}_x=σ_{x^{(1)}}⊗σ_{x^{(2)}}. Its dimension is at most 2^{2t−2}, i.e. n−2 qubits for n=2t. Every bit separately is readable with success at least .75.

For any word POVM Q on this tensor product outputting (y^{(1)},y^{(2)}), fix any second input z. On first outputs define
 R_{y^{(1)}} = Tr_2[(I⊗σ_z^{1/2})(Σ_{y^{(2)}}Q_{y^{(1)},y^{(2)}})(I⊗σ_z^{1/2})].
These are positive operators summing to I on the first system because Tr σ_z=1. For every first input x^{(1)}, the probabilities Tr(R_{y^{(1)}}σ_{x^{(1)}}) are exactly the first-output marginals of Q on σ_{x^{(1)}}⊗σ_z, by partial trace and cyclicity. Section 1 then supplies an x^{(1)} and first coordinate i whose marginal bit error is >=q_t. This is also the error of Q at (x^{(1)},z) and coordinate i. Thus tensoring preserves the lower bound even against arbitrary joint entangled or adaptive word decoding.

## 3. A high-success compressed classical code in the same dimension

For one t-bit block, if the input has even parity, retain it. If odd, choose one of its t coordinates uniformly and flip that bit to obtain an even-parity word. Encode the output as an orthogonal basis state indexed by the 2^{t−1} even words (for odd input the density is the uniform mixture of the t resulting basis states). Reading coordinate i in the basis makes an error 0 for even input and exactly 1/t for odd input. Using two such blocks independently gives a classical density-matrix code ρ^{new}_x on n=2t bits, dimension 2^{n−2}, with separate success at least p1=1−1/t for every input and coordinate. Classical randomness is part of the density matrix, not uncounted shared randomness.

## 4. Direct sum mixture refutes every high-success p

Fix p∈(.75,1). For all sufficiently large t, p1>p, and set
 λ_t=(p1−p)/(p1−3/4)∈(0,1).
On the direct sum of the old and new state spaces define the block-diagonal density
 ρ_x=λ_t ρ^{old}_x ⊕ (1−λ_t)ρ^{new}_x.
The dimensions sum to at most 2·2^{n−2}=2^{n−1}. Embed any unused dimensions as orthogonal padding in an (n−1)-qubit Hilbert space. A separate bit decoder measures the branch projection, then uses the corresponding branch bit readout; its success ≥λ_t(3/4)+(1−λ_t)p1=p on every bit and input. Thus this is a valid (n,n−1,p) QRAC with actual compression.

For any word POVM Q, compress its effects to the old subspace. They form a normalized word POVM there, regardless of arbitrary off-diagonal blocks or the effect of the newer branch (states of the code are block diagonal). By §2 there is an input x and coordinate i with old-branch error ≥q_t. For that SAME x,i, the total error is exactly the positive-weight mixture of the branch errors and hence ≥λ_t q_t. It is immaterial if different x,i would optimize the new branch, whose error is nonnegative. This holds for every Q, giving the desired min-over-Q / max-over-input-and-coordinate quantifiers.
 As t→∞,
 λ_t q_t → [(1−p)/(1−3/4)]·1/2 = 2(1−p).
Since p<1, 2(1−p)>2p(1−p). Thus for sufficiently large t, the strict claimed inequality fails for every Q. This proves the full high-success residual and the quantitative liminf. No threshold uniform as p↑1 is asserted.

## 5. Linear compression at each fixed p

The n−1 construction can be strengthened using the explicit prior dimension d_t. For fixed p∈(.75,1), choose a fixed integer L>=3 sufficiently large that p1=1−1/L>p and
 [(p1−p)/(p1−3/4)]/2 > 2p(1−p).
Such an L exists by the limit p1↑1 just proved and strictness at the limit. Take n arbitrarily large multiples of L. Use the single Rødgaard n-bit code of §1 (no tensoring necessary) in dimension d_n=n+2^{floor(n/2)}+2^{ceil(n/3)}, separate success .75 and word obstruction q_n. The new parity code uses n/L disjoint L-bit blocks. Its dimension is 2^{n−n/L}, separate success at least p1, by the same parity randomization on each block. Since L>=3, n−n/L>=2n/3 and for all sufficiently large n,
 d_n <= 2^{n−n/L}.
The direct sum therefore fits in m=n−n/L+1 qubits, and weight λ=(p1−p)/(p1−3/4). The same compression-of-POVM argument using the single old branch gives worst error ≥λ q_n. This tends to λ/2>2p(1−p), so all sufficiently large chosen n strictly violate the conjecture with m≤(1−c_p)n+1, c_p=1/L. In particular this answers the residual for mixed-state encodings on fewer than n−1 qubits, not just the padded special case.

## 6. Endpoints and limits of conclusion

For p in (1/2,3/4], Rødgaard Theorem 3.1 already excludes the conjectured simultaneous bias (2p−1)^2 for sufficiently large n by requiring n(2p−1)^2<=1, which fails at fixed positive bias. At p=1/2 simply output uniform random word: each bit error1/2=2p(1−p). At p=1, for any two different words there is a bit differing; the corresponding perfect two-effect measurement has one state supported on its effect-eigenvalue-one space and the other on eigenvalue-zero space. This follows because expectation of a positive operator vanishes iff it annihilates the support; apply also to the complementary effect. Thus all distinct codeword supports are mutually orthogonal, and the measurement onto these supports (allocate any leftover subspace arbitrarily) perfectly identifies the full word. Our new result covers the entire open nontrivial high-success range, but the original conjecture was already false. We do NOT assert the optimal guaranteed pointwise error for p>.75, a pure-state code, a finite universal n threshold independent of p, or any weakening of the source's correct averaged Hamming theorems.

Independent cold audits and direct primary priority gate passed. No claim of external peer review.