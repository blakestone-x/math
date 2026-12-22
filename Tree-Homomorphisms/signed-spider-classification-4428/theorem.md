# Complete classification of signed-kernel spider domination of paths

Dec22. Behague–Crudele–Noel–Simbaqueba (BCNS), *Sidorenko-type inequalities for pairs of trees*, arXiv:2305.16542v2 §8 lines 1028–1029, explicitly propose the more restrictive relation comparing cross-powers of homomorphism densities for **all bounded symmetric real kernels**, not just graphons. We give a complete classification when the source is any spider and target any path. This is a separate question from the unsigned tree threshold; no implications about general signed trees asserted. Targeted primary searches for signed kernel spider/path domination found the BCNS question, Lovász's signed graphon inequalities and positive graph literature, not this classification. Novelty provisional.

## Theorem

Let S have w≥1 arms of positive integer edge lengths, with total E edges, obtained by identifying one endpoint of each arm at a hub. Write P_m for the path with m≥1 edges. Define signed domination to mean
\[
t(S,U)^m\ge t(P_m,U)^E
\]
for every bounded symmetric real measurable kernel U on the unit probability interval.

(1) If w≤2, S is a path of E edges. Signed domination holds iff E is even and m≤E, or E is odd and m=E.

(2) If w≥3 and every arm has the same length ℓ, signed domination holds iff w is even and m≤2ℓ.

(3) If w≥3 and exactly two lengths a>b occur, with p arms of length a and q of length b, p,q≥1, set r=a+b. Signed domination holds iff p and q are even and either:
* r even, p≥q, and m≤r; or
* r odd, p=q, and m=r.

(4) If at least three distinct lengths occur, there is no signed domination for any m.

Every negative conclusion admits a bounded finite-step real kernel; many constructions below are positive semidefinite as integral operators. There is no restriction on kernel entries' signs. All inequalities are homogeneous of the same total degree Em, so one may require |U|≤1 without changing this classification.

## Spectral notation and a finite Gram realization lemma

Let T be the self-adjoint bounded Hilbert–Schmidt operator of U on L² of a probability space, e=1 the constant unit vector, f_j=T^j e, and M_j=⟨e,T^j e⟩. By successive leaf integration,
t(P_j,U)=M_j and t(S,U)=∫ ∏_j f_j^{n_j}, with n_j the multiplicity of length j. The spectral measure at e is a probability measure on R, so M_j=∫ λ^j dμ(λ). For any real exponent k≥1, let A_k=∫|λ|^k dμ. Then |M_k|≤A_k when k is integer; equality for even k; monotonicity of A_k^(1/k) by Hölder.

We use the following exact finite-dimensional construction repeatedly. Suppose an abstract finite-dimensional real self-adjoint T₀ with unit vector e₀ is given, along with v_i=T₀^{ℓ_i}e₀/||T₀^{ℓ_i}e₀|| (nonzero). If vectors e',v'_i in Euclidean R^D have exactly the same pairwise Gram matrix as e₀,v_i, and every coordinate of e' is positive, then there is an isometric embedding Q of their abstract span onto their image, taking e₀ to e' and v_i to v'_i. In all applications the abstract span equals the whole abstract space. Define real symmetric matrix A=Q T₀ Qᵀ on the image, zero on perpendicular complement. Give atom c probability π_c=(e'_c)², and define step kernel U(c,d)=A_cd/(e'_c e'_d). The isometry between functions and Euclidean coordinates sends g to (e'_c g(c))_c, so constant1 maps to e' and the kernel operator to A. Thus f_ℓ functions are exactly the corresponding prescribed vector coordinates divided by e'_c (and multiplied by their original norms). If T₀ is PSD, A and kernel operator are PSD. Every atom has positive probability, so all entries are finite. Realize atoms as consecutive interval blocks of those probability lengths. This is a genuine bounded symmetric kernel, and realizes all M_j of the abstract operator exactly. Identity of Gram matrices ensures Q is well-defined even with linear dependencies (zero combinations have zero norm). 

## Paths and single-length spiders

For E even, M_E=A_E≥0, and for m≤E,
M_E^{1/E}≥A_m^{1/m}≥|M_m|^{1/m}.
This yields M_E^m≥M_m^E, regardless of m parity. If m>E take any positive rank-one operator with eigenvalue1 and spectral weight at e in (0,1), hence M_k=c∈(0,1) for all k≥1. Then c^m<c^E.

For E odd and m even, choose T₀ diagonal(1,−1) with e₀=(1,1)/√2, so M_E=0 and M_m=1; this is directly a two-atom kernel with π_i=1/2 and U diagonal(2,−2). If E,m both odd, replacing U by −U negates both sides, so universal inequality demands equality for every kernel. The same rank-one example c∈(0,1) excludes m≠E. For m=E identity.

For w even and all arms length ℓ, ∫ f_ℓ^w≥(∫f_ℓ²)^{w/2}=A_{2ℓ}^{w/2}; hence signed domination whenever m≤2ℓ. If m>2ℓ let g_R=R^(-ℓ)e+√(1−R^(-2ℓ)) h where h is the unit mean-zero ±1 function on two equal atoms, R>1. The rank-one PSD T=R g_R⊗g_R has f_ℓ=g_R, uniformly bounded, but M_m=R^(m−2ℓ)→∞. The desired inequality fails for large R.

In fact any spider with odd w≥3 fails all targets. Take a two-valued function g with Eg>0 and E g^w=0, e.g. values +u,−v for 0<u<v, with probability weights v^w/(u^w+v^w),u^w/(u^w+v^w). Then T=g⊗g is PSD rank one, each f_j a nonzero scalar times g, M_m>0 for all m≥1, while product density t(S)=0. This covers all multiplicities of odd total arm count at once.

## A near-orthogonal spectral family

For distinct positive integer exponents ℓ_1,…,ℓ_d, add ℓ_0=0, and for R→∞ define diagonal T₀ with positive eigenvalues λ_j=R^{ℓ_j}, j=0,…,d. Let e₀ have coordinates √(R^{-ℓ_j²}/Z), Z=Σ_j R^{-ℓ_j²}. Thus M_k=Z^{-1}Σ_j R^{kℓ_j−ℓ_j²}>0. For all i=0,…,d,
M_{2ℓ_i}≥Z^{-1}R^{ℓ_i²}; for i≠j,
M_{ℓ_i+ℓ_j}≤(d+1)Z^{-1}R^{(ℓ_i+ℓ_j)²/4}.
Hence the normalized vectors v_i=T₀^{ℓ_i}e₀/√M_{2ℓ_i} (v_0=e₀) have Gram entries G_ij>0, G_ii=1, and G_ij≤(d+1)R^{−(ℓ_i−ℓ_j)²/4}→0 for all distinct i,j. Their Gram matrix approaches identity, so they are linearly independent for large R and span abstract dimension d+1. Write g_i=G_0i.

## Three or more distinct lengths are impossible

Use near-orthogonal family for d≥3. In a Euclidean realization give one private coordinate i for each i=1,…,d, one pair coordinate {i,j} for each 1≤i<j≤d, and one extra coordinate *. Define v'_i on private i with coefficient a_i=√(1−Σ_{j≠i, j≥1}G_ij)>0 for large R, on each pair {i,j} with coefficient √G_ij, and zero elsewhere. Then ⟨v'_i,v'_j⟩=G_ij and each has norm1.

Choose e' with coordinate η>0 on every pair. On private coordinate i put (g_i−ηΣ_{j≠i}√G_ij)/a_i. These are positive for η sufficiently small because each g_i>0. Their squared sum tends to zero as R→∞ when η chosen small, since g_i→0 and a_i→1. More explicitly first choose large R so Σ_i (g_i/a_i)^2<1/2, then choose η>0 small enough that all private coordinates remain positive and total squared norm outside *<1. On * choose positive coefficient completing norm1. Thus exact Gram, positive coordinate e', and spectral realization lemma applies. On every coordinate at most two distinct v'_i nonzero. For d≥3 their entire joint product vanishes pointwise regardless of positive integer multiplicities. Hence t(S,U)=0 while all M_m>0. This is a PSD counterexample for every m at once (for the chosen S), proves assertion (4).

## Two lengths with odd multiplicities

If w=p+q odd≥3, previous two-valued rank-one construction applies. The remaining case with an odd multiplicity is p,q both odd. If p=q=1 the graph is a path already classified. Otherwise w>2.

Use near-orthogonal family d=2 with normalized vectors v_a,v_b. Their cross c=G_ab>0 tends to zero and means g_a,g_b>0 tend to zero. Construct private coordinates a,b, two shared coordinates +,−, and extra *. Set both v'_a,v'_b equal √(2c) on +. Set v'_a=√c, v'_b=−√c on −. Give each private coordinate its own vector coefficient √(1−3c), zero for the other. Then norms1 and cross 2c−c=c.

Choose e'_+=u>0 and e'_−=u 2^{-w/(2(w−2))}. On private a,b set coordinates exactly to recover g_a,g_b by subtraction of shared contributions followed by division by √(1−3c). For sufficiently tiny u these are positive; for sufficiently large R the private squared sum at u=0 is <1/2, so choose u to keep total squared norm <1 and assign leftover * positive to complete norm1. Exact Gram again. The normalized-product integral under atomic probabilities equals
(2c)^{w/2} (e'_+)^{2−w} − c^{w/2}(e'_−)^{2−w}=0
because p,q odd and the two prescribed weights. Restoring original vector norms scales both terms equally. Thus t(S,U)=0, M_m>0 for all m. No two-length nonpath spider with an odd multiplicity dominates any path.

## Two lengths with positive even multiplicities: sufficient directions

Let a>b≥1, p,q positive even, r=a+b, E=pa+qb. Write F=f_a, G=f_b, D=E_prob |F|^p |G|^q (here E_prob means expectation, not edge count). Then D≥0 and E even. The signed comparison is exactly
D≥ |M_m|^{E/m}.
If p=q, Jensen gives D≥|E_prob FG|^p=|M_r|^p, and E=pr. This proves m=r for either parity.

If p≥q and r even, generalized Hölder gives
|M_r|≤E_prob |FG|≤D^{1/p} ||G||₂^{(p−q)/p}.
Indeed factor |FG|=(|F|^p |G|^q)^{1/p} |G|^{1−q/p}, use conjugate p/(p−1) and (p−q)/(p−1)≤2, including q=p where extra factor is 1. If G vanishes a.s., M_{2b}=0 forces spectral measure concentrated at zero, so all positive-index M_m=0 and comparison trivial. Otherwise
D≥M_r^p/M_{2b}^{(p−q)/2}≥M_r^{p−b(p−q)/r}=M_r^{E/r},
since r even, 2b<r and spectral moment monotonicity. If M_r=0 comparison trivial. Thus D≥|M_m|^{E/m} for all m≤r. This proves all claimed sufficient directions.

## Two lengths even multiplicities: necessary directions

### One-coordinate support formula

Given a two-dimensional spectral T₀ and e₀ with both spectral masses nonzero, let B=M_b≠0, V=M_{2b}>0, C=M_r. If B²<V (nonconstant λ^b), realize G=T₀^b e₀ supported at one atom of probability π=B²/V. In Euclidean coordinates take first basis vector parallel to G with sign chosen to make ⟨e₀,first⟩>0; choose sign of second to give positive remaining e₀ coordinate. Then transport as in Gram lemma. The first atom G value V/B, F value C/B from their inner product. Product zero at second atom. Thus exact
D=|C|^p V^{q−1}/|B|^{p+q−2}.

### m>r: always impossible

Take T₀ diagonal(1,R) with e₀ squared masses 1−R^{-r},R^{-r}, R>1. Then M_k=1−R^{-r}+R^{k−r}; B,V→1 because b,2b<r, C→2, and B²<V. The support formula gives bounded D while M_m→∞ when m>r. Hence comparison fails regardless of p,q.

### Odd r, m≠r: impossible

Take T₀ diagonal(s,−t), s,t>0 distinct, with e₀ weights t^r/(s^r+t^r),s^r/(s^r+t^r). Odd r implies M_r=0. Every even positive-index moment positive, and an odd moment vanishes only at index r since s/t≠1. In particular B=M_b≠0 and M_m≠0 for m≠r. B²<V because λ^b takes distinct values, including if b even since s≠t. The support formula gives D=0. Thus every m≠r fails.

For odd r, p>q and m=r, perturb the positive eigenvalue spectral mass slightly away from the cancelling mass so C=M_r=ε→0 nonzero. B,V tend to fixed nonzero values. Then D=O(|ε|^p) whereas target |ε|^{E/r}; p>E/r because a>b and p>q, since p−E/r=b(p−q)/r>0. Ratio tends zero, hence failure. This leaves only p=q in the odd r case, subject to the next exclusion.

### p<q: impossible for every m (either parity)

Take abstract dimension 3, diagonal T₀=(0,1,R) and e₀ spectral weights .5−R^{-r},.5,R^{-r}, for large R. Every positive-index M_j=.5+R^{j−r}, so all target M_m≥.5. Put
A=M_a→.5, B=M_b→.5, U=M_{2a}→∞, V=M_{2b}→.5, C=M_r=1.5.
We realize F=f_a, G=f_b in a four-atom probability space, matching means, norms and inner product exactly. Overlap region mass h=1/4 split equally; set F=A/h±L, G=±K with matching signs, where
L²=(U−A²/h)/h, K=C/(hL).
Then F has total mean A and norm squared U, and overlap inner product hLK=C. On the rest (mass 1−h) put F=0 and choose G on two equal sub-atoms with mean B/(1−h) and second moment (V−hK²)/(1−h). This is feasible for large R since V−hK²→.5>B²/(1−h)→1/3. Thus E_prob G=B, norm squared V, and exact Gram of (1,F,G) equals (e₀,T₀^ae₀,T₀^be₀). The abstract span is full dimension 3 because coefficients at eigenvalues 0,1,R are linearly independent (a≠b, R>1); same is true of realized vectors. Euclidean Gram lemma via weighted coordinates produces PSD bounded symmetric kernel. Outside overlap mixed product vanishes. On overlap, |F|=O(L), |G|=O(L^{-1}), so D=O(L^{p−q})→0. But |M_m|^{E/m}≥(.5)^{E/m}>0. This excludes p<q for every m, completes all necessary directions, and proves theorem.

## Scope and prior art

BCNS §8 proposes exactly the universal cross-power signed kernel relation. The constant -1 parity observation in that paragraph should not be used: both sides at constant U=-1 equal (-1)^{Em}, so it does not by itself exclude mixed edge parities. Our path and spider cases explicitly compare both m parities. Standard spectral moment monotonicity, Jensen, Hölder and signed graphon notation are classical; the finite Gram realization and complete classification above are the proposed contribution. Prior signed density/positive graph literature (Lovász, "Subgraph densities in signed graphons and the local Simonovits–Sidorenko conjecture", Electron. J. Combin. 18 (2011), Paper 127; Antolín Camarena–Csóka–Hubai–Lippner–Lovász, "Positive graphs", arXiv:1205.6510, Corollary 19 characterizes positive trees using symmetry) concerns positivity or other graph inequalities; targeted searches did not reveal this classification. External review and stronger prior-art check still appropriate. Only source spiders (including paths) vs target paths under symmetric real kernels are classified; no claim for other trees or arbitrary graphs. Independent internal cold audits passed, including exact Gram and all parity/necessary cases.
