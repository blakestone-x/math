# Cyclic simplex walks in every dimension: reciprocal-pair Fourier sums, sharp periodic amplitudes, and cylindric involutions

Prior-derived mathematical companion; two independent internal mathematical/source audits passed. Priority provisional. No claim to first all-dimensional enumeration or a new tableau/exclusion bijection.

## Source distinctions and prior

Mortimer–Prellberg, *On the Number of Walks in a Triangular Domain*, EJC22(1) (2015) #P1.64, DOI 10.37236/4125, arXiv:1402.4448v2, https://arxiv.org/pdf/1402.4448#page=13 . Their §3.2.4 says their kernel method leaves the general weighted endpoint problem in the triangle beyond its scope. Their §4.1 (PDF pp13–14) explicitly defines higher-dimensional steps using **all** ordered pairs of distinct coordinates; the cyclic-adjacent step subset is not that unrestricted problem when dimension≥3. Courtiel–Elvey Price–Marcovici, *Bijections between walks inside a triangular domain and Motzkin paths of bounded amplitude*, EJC28(2) (2021) #P2.6, DOI10.37236/9724, arXiv:2007.08868, §5.1 defines the cyclic-adjacent higher-dimensional model and §6 p42 leaves its higher-dimensional enumeration and lower-dimensional bijection questions. We give explicit spectral enumeration of this **cyclic** model, not the unrestricted all-pairs MP model or a new dimension-reducing bijection.

Substantial prior must be explicit:
- Grabiner, *Random walk in an alcove of an affine Weyl group, and non-colliding random walks on an interval*, JCTA97 (2002) 285–306, arXiv:math/0011218, determinant formulas for affine alcove endpoints including circle noncollision. Hence direct cyclic endpoint enumeration is classical in lifted form.
- Huh–Kim–Krattenthaler–Okada, *Bounded Littlewood identities for cylindric Schur functions*, Trans AMS378 (2025) 6765–6829, arXiv:2301.13117v3, Theorem1.2 and Cor8.9 p39 (equations8.10–13), already give all corner cylindric tableau counts via determinant identities and bounded crossing/nesting matchings (signed in even-even case). This is material prior to full corner enumeration.
- Elizalde, *Cylindric growth diagrams, walks in simplices, and exclusion processes*, EJC33(3) (2026) #P3.7, DOI10.37236/14467, arXiv:2507.01097, Theorems3.8 and 3.12 pp13–16, gives explicit all-d bijections among cyclic simplex walks, cylindric tableaux, and legal exclusion paths on a ring, including oscillating words. The named bijection is prior, not claimed new.
- Nakerst–Prosen–Haque, *Spectral boundary of the asymmetric simple exclusion process: Free fermions, Bethe ansatz, and random matrix theory*, Phys Rev E110 014110 (2024), arXiv:2402.00662, §III free fermion periodic chain and §VI A adjacency interpretation of U=0 TASEP, directly gives the free-fermion adjacency spectrum and its boundary. No novelty for spectrum itself.
- Dobner, *An RSK correspondence for cylindric tableaux*, arXiv:2603.09119, §10 Cor10.2 and Thms10.4–10.5 pp28–31, gives constrained pattern-avoiding involution ↔ single cylindric standard tableau and permutation ↔ pair with common shape, exact squared-count Fourier/Vandermonde sum and sharp permutation asymptotics. The maximal consecutive-roots argument for spectral radius is explicitly in his proof of Thm10.4. That squared-count result differs from our single-tableau/endpoint-free walk count, and the involution asymptotic below follows his already established correspondence. Related Ash arXiv:2507.22296 is a two-type exclusion specific count, not this one-type all-start formula.

Current repo main 384b0588ee73bae9c6fcab0b86731041bb12f2c6 exact 2007.08868 and Mortimer Prellberg queries zero. Conventional exact source/forward walk/reciprocal Fourier/cotangent and indexed certXiv/aiXiv queries located the above material prior but no exact all-start reciprocal-pair coefficients or explicit first-moment parity amplitude. Direct specialist catalog coverage unverified; priority provisional. The purpose is a concise new synthesis/sharpening of those known tools, not a first solution claim.

## 1. Definitions and explicit formula

Use d coordinates (geometric simplex dimension d−1), L≥1, N=d+L, and nonnegative gap coordinates x=(x_0,...,x_{d−1}) summing to L. Cyclic forward moves transfer one unit from x_i to x_{i−1} (indices modulo d), whenever x_i>0. Reversing the cyclic indexing gives the convention in CEM. Backward moves are inverses, with a separate direction label even when d=2. For d=1 the only legitimate forward move is the self-loop gap transfer, one per step. Degenerate L=0 has no legal move and is excluded.

On the length N circular lattice of sites 0,...,N−1, choose d occupied sites A={a_1<...<a_d}. Identify x_i with the number of holes after cyclically labeled particle i, labels initially in order 0,...,d−1. A forward move is precisely one particle hopping clockwise into its next empty site, decreasing its following gap and increasing its preceding gap. Labels are tracked dynamically in cyclic order, and a legal binary path from initial A uniquely tracks them, so it corresponds to a gap walk. Conversely each legal gap move identifies the particle and yields a unique legal binary path. This is the elementary gap realization of Elizalde Thm3.8 (and 3.12 for mixed types). Any gap vector x has such an A (choose first particle at0); different choices of origin give translated binary configurations and the same count.

Let W_n(A) count all n-step forward walks from A, endpoint unconstrained. Put p=floor(d/2), and define
- d even: Θ={ (2j−1)π/N : j integer≥1, 0<(2j−1)π/N<π };
- d odd: Θ={ 2jπ/N : j integer≥1, 0<2jπ/N<π }.
For each p-subset J={θ_1<...<θ_p}⊂Θ, list roots in pair order z=(e^{iθ_1},e^{-iθ_1},...,e^{iθ_p},e^{-iθ_p}), followed by z=1 when odd d. Set
λ_J=(d mod2)+2∑_{θ∈J}cosθ,
C_J(A)=N^{-p} i^p (∏_{θ∈J}cot(θ/2)) det[z_j^{a_i}]_{i,j=1}^d.
The determinant times i^p is real, because conjugation swaps the p column pairs and fixes the possible final column. Empty products for d=1 are one. Then
W_n(A)=∑_J C_J(A) λ_J^n,
F_A(t)=∑_{n≥0}W_n(A)t^n=∑_J C_J(A)/(1−t λ_J).           (1)
Use λ^0=1 including λ=0. This direct rational spectral formula has at most binomial(|Θ|,p) terms, often substantially smaller than the simplex state count. It works from every start, not just corners, and is real despite the compact complex determinant notation. For a word of prescribed forward/backward directions with n total steps, count is W_n(A); if forward and backward weights u,v are attached to steps and all words counted, multiply W_n(A) by (u+v)^n. This recovers prior direction-vector invariance and provides explicit counts.

## 2. Exterior adjacency and endpoint formulas

Let E=C^N with orthonormal basis e_a, and Ue_a=e_{a+1} for a<N−1, Ue_{N−1}=(-1)^{d−1}e_0. Define differential exterior action T=dΓ(U) on wedge^d E by applying U to each of the d slots and summing. On increasing-site wedge basis e_A, terms where destination occupied vanish; nonwrap moves preserve order and sign; wrap permutes final slot through d−1 positions and the twist exactly cancels the sign. Thus T is the unsigned forward adjacency acting on column vectors. It is not the stochastic continuous-time generator (no outdegree diagonal). T* is backward adjacency.

The roots z^N=(-1)^{d−1} give orthonormal eigenvectors f_z(a)=N^-1/2 z^{-a} of U, eigenvalue z. Their d-fold wedges form an orthonormal eigenbasis ψ_I for T with eigenvalue Λ_I=∑_{z∈I}z. Here I ranges over d-element root subsets and an arbitrary fixed order in each. In wedge coordinates
ψ_I(A)=N^-d/2 det[z_j^{-a_i}].
In particular T is normal and T,T* commute. For a word with f forward and b backward steps, the number of binary paths from A to B={b_1<...<b_d} is the exact spectral sum
N^-d ∑_I Λ_I^f conjugate(Λ_I)^b det[z_j^{-b_i}]det[z_j^{a_i}].   (2)
Order of f,b steps does not matter for this endpoint count. Weighted all-word counts replace the eigenvalue product with (uΛ_I+v conjugate Λ_I)^n. This is a direct finite spectral rendition of the prior circle endpoint enumeration.

For clarity this also yields actual fixed gap endpoint counts, not just unlabeled binary endpoints. Lift cyclically labeled initial particle positions to strictly increasing integers a_1<...<a_d<a_1+N. During moves clockwise increase one lifted coordinate by1, counterclockwise decrease by1; preserve strict cyclic order with final coordinate <first+N. Initial labels remain attached. For a specified binary endpoint B, all ordered lifts b'_1<...<b'_d<b'_1+N are obtained by cyclic rotations of the sorted endpoint tuple (moving first to last plus N) and common translations by N. Each one-position cyclic rotation changes total sum by N; performing d rotations yields common translation by N. Consequently if ∑ B ≡ ∑A+f−b mod N, exactly one lift has total ∑A+f−b. Otherwise no path to B, since total particle position mod N increments +1 or −1 at each hop. The unique lift determines the final labeled gap vector, so summing (2) over the corresponding B gives exact counts for every desired gap endpoint and any direction word. This also resolves the weighted triangle endpoint case (where cyclic forward/backward union equals all ordered pairs), as a prior-derived formula. No result for full higher-dimensional all-pairs transfer.

## 3. Endpoint sum cancellation

Endpoint-free W_n(A)=〈1,T^n e_A〉, where 1 is sum of all wedge basis states. Only I with nonzero sum of ψ_I(B) matter. We evaluate this sum explicitly, rather than merely summing the general endpoint determinant over all B.

For distinct roots y_1,...,y_d define column vectors c_a=(y_1^a,...,y_d^a) for a=0,...,N−1. Set skew pair matrix
M(y,z)=∑_{0≤a<b<N}(y^a z^b−z^a y^b).
For d even, ∑_{a_1<...<a_d}det[y_j^{a_i}] = Pf(M). For d odd, use the augmented skew matrix with final column s(y)=∑_{a=0}^{N−1}y^a and final row −s^T. Elementary proof: expand Ω^p/p! for Ω=∑_{a<b}c_a∧c_b; the coefficient of each ordered wedge of distinct c_a is the Pfaffian of the skew matrix with all entries1 above diagonal, which is1 by alternating-sign recursion on even order. Odd case wedge also Σc_a, and the alternating singleton sum over 2p+1 locations is1 (or use extra final coordinate). This is the standard determinant/Pfaffian minor-summation identity, included to track signs.

If d even all roots satisfy y^N=z^N=−1, and y,z≠1. Summing geometric series gives
M(y,z)=(1/(1−z)−1/(1−y))∑_{a=0}^{N−1}(yz)^a
=N(z−y)/[(1−y)(1−z)] · 1_{yz=1}.
Indeed the two unpaired geometric terms cancel, as ∑ y^a=2/(1−y). Thus the Pfaffian is zero unless every root is accompanied by its distinct reciprocal. A self-reciprocal root −1, if present, cannot be paired and gives zero. When d odd all roots satisfy y^N=1; singleton sum is N at y=1 and zero otherwise, so the augmented Pfaffian must include root1 paired with its dummy. On the remaining roots y,z≠1 the same displayed M formula holds (now ∑ y^a=0), so again only distinct reciprocal pairs survive, excluding −1. This establishes exactly the subset restriction in (1), possibly with additional cancellation if the starting determinant is zero.

Use y_j=z_j^-1 in the endpoint sum and the defined pair order. Within pair (z,z^-1) for θ>0, M(z^-1,z)=iN cot(θ/2). Off-pair entries vanish; in odd case root1 is ordered last and paired with dummy via N. Therefore Σ_B det[z_j^{-b_i}]=N^{p+(d mod2)} i^p ∏cot(θ/2). Multiplying the normalized start determinant from (2) and endpoint sum yields (1). For mixed words, all surviving Λ_I real, so product λ^f λ^b=λ^n. This gives the prior direction-count equality also directly from the linear algebra.

## 4. Sharp asymptotic and exact parity amplitude

For fixed d,L, let ρ=sin(πd/N)/sin(π/N). For each root subset I, |Λ_I|≤ρ, with equality exactly for d consecutive roots on the circle. This classical projection argument is also explicit in Dobner proof Thm10.4: for a maximizing nonzero sum align projection along its argument; any choice not consisting of d closest root directions allows replacement increasing projection. A set of d highest cosines is contiguous around that argument; ties at symmetric boundary merely choose an adjacent endpoint of the block, still contiguous. Summing consecutive progression gives magnitude ρ and center angle its argument. There is a unique contiguous block symmetric about angle0, with roots at angles (2j−1)π/N in positive pairs for even d, or 2jπ/N for odd d plus root1. It contributes Λ=ρ. All other surviving eigenvalues in (1) real, so possible equal modulus only −ρ, from contiguous block symmetric about π. For d odd it cannot contain root1 since d<N and the centered block angular width less than 2π, while every surviving set requires root1. For d even it is possible iff N even (equivalently L even), since rotating roots by π retains the twist root set exactly then; they are all distinct reciprocal pairs. Consequently there is r<ρ with
W_n(A)=ρ^n(C_+(A)+(-1)^n C_-(A))+O(r^n)
as n→∞ (if all other eigenvalues zero, any r∈(0,ρ) works). C_-=0 unless d,L even.

Let V(A)=∏_{1≤i<j≤d}2 sin(π(a_j−a_i)/N)>0.
For the positive consecutive block order roots by angle increasing, centered at0. Determinant of [z_j^{-a_i}] is (-i)^{d(d−1)/2}V(A): multiply each row by the appropriate centered phase and use the Vandermonde in e^{-2πia_i/N}; phases exactly cancel. Therefore the positive top eigenvector has a common phase and strictly positive real magnitudes V(A)N^-d/2. The absolute Pfaffian endpoint sum for this block is N^{p+(d mod2)} times product cot of the positive angles halved, from §3; no cancellation when summing V(A). Hence
C_+(A)=N^{-p}V(A)∏_{j=1}^p cot(θ_j^+/2)>0,              (3)
where θ_j^+=(2j−1)π/N for d even and 2jπ/N for d odd.

For d,L even, rotate this ordered block by π, all roots multiplied by −1 preserving their column order. Its start determinant picks up (-1)^{∑ a_i}. For each reciprocal pair, the old pair kernel in endpoint sum M(z^-1,z)=iN cot(θ/2) becomes M(−z^-1,−z)=−iN tan(θ/2). Thus the endpoint-sum ratio is (-1)^p∏ tan²(θ_j^+/2), with no sign from reorder because use original pair order. Consequently
C_-(A)/C_+(A)=(-1)^{p+∑ a_i} ∏_{j=1}^p tan²((2j−1)π/(2N)).   (4)
The product lies strictly between0 and1: pair angles θ_j/2 and θ_{p+1−j}/2 sum to pπ/N<π/2, so their tangent product<1 (middle angle also <π/4). Thus both parity amplitudes positive, and there is genuine nonvanishing parity modulation for every start exactly in even-even dimensions and width. For other parities W_n/ρ^n converges strictly positive.

For corner A={0,1,...,d−1}, V=∏_{k=1}^{d−1}(2sin(πk/N))^{d−k}; sign in (4) is + because ∑a_i=d(d−1)/2≡p mod2 for even d. This yields explicit corner asymptotics in all dimensions. Through Elizalde's Thm3.8 corner correspondence these are counts of all (d,L)-cylindric standard tableaux of size n; through Dobner §10 Cor10.2 proof (single tableau corresponds to P=Q in cylindric RS), also counts of involutions avoiding the two patterns d(d−1)...1(d+1) and 12...(L+1). Thus (1),(3),(4) give exact finite GF and sharp parity-dependent asymptotics of these constrained involutions. Dobner's separate permutation squared-count law already gives ρ^{2n} and a different coefficient; that prior is credited, not reasserted as first. 

Independent numerical diagnostic executed across all occupied sets for 2≤N≤10, 1≤d≤min(6,N−1), n=0,...,8, total 16182 start/time cases against direct integer path recurrence. Formula (1) using complex determinants and cosine/cotangent agreed with max absolute floating error1.28e−11 and imaginary residual3.91e−12. This is a diagnostic, not the exact proof.

No claim of first original unrestricted all-pairs higher-dimensional answer, first cyclic enumeration, first tableau/exclusion bijection, first free-fermion spectrum, or first squared-count asymptotic. The explicit reciprocal support, reduced GF, single-count constants and parity modulation are the substantive synthesis. No external acceptance claim.
