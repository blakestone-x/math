# Periodic asymptotic inflation entropy vectors and explicit primitive convergence rate

Internally audited same-program companion, 27 December 2026. Parent exact17453B `Mitchell-RandomSubstitution-AllConstantLength-Nonprimitive-Exact-MaxInflationEntropy-Certified-Computability-Bellman-Polynomial-ZeroEntropy-Decision-Review-20261227.md`. Two independent mathematical/source audits passed ([A](phase-audit-a.md), [B](phase-audit-b.md)); no separate named resolution count.

Source Mitchell arXiv:2305.04817v2 §4.1 and §4.3 states individual inflation word entropy convergence for primitive constant-length systems (Theorem4.1) but explicitly notes lack of a rate and absence of a corresponding nonprimitive calculation. The individual primitive limit is prior. Here we prove universal asymptotic periodicity of the *actual normalized log counts*, effective computation of the entire phase vector, and explicit convergence rates in the primitive case. These use an old finite-dimensional nonlinear dynamics result: Akian–Gaubert, *Spectral theorem for convex monotone homogeneous maps, and ergodic control*, arXiv:math/0110108 (https://arxiv.org/pdf/math/0110108), Theorem5.5 and Corollaries5.6–5.8, based on Nussbaum/Sine convergence, give periodic asymptotics for an unperturbed convex monotone additively homogeneous map with fixed point and periods equal to orders of permutations of b letters. Lemmens–Scheutzow ETDS25(2005)861–871 also treats general topical maps. We do not claim a new nonlinear Perron theorem. Related primitive geometrically compatible prior Gohlke–Mitchell arXiv:2411.06201 TheoremA explicitly credited in parent. Direct current keyword searches for normalized nonprimitive inflation entropy periodic limits and rates identified prior primitive results but no general theorem here; novelty provisional.

Editorial priority note for parent §4: Dan Rust, *Periodic points in random substitution subshifts*, arXiv:1808.05934, Monatsh. Math.193 (2020)683–704 DOI10.1007/s00605-020-01458-9, Proposition8(ii) already gives the general desubstitution property that every x∈X has a shifted substitutive preimage in X. It is credited there to Rust–Spindeler arXiv:1707.09836 (2018). The parent's constant-length direct proof is a reproof, not a novelty claim concerning desubstitution. The new results are entropy computation and finite decision.

## Statement

Use notation of parent: finite extendable alphabet E of size b≥1, constant length L≥2, z_n(a)=L^(−n)log|σ^n(a)| (n≥1), T(v)_a=max over w∈σ(a) of L^(−1)Σ_i v(w_i). Set C=max z1, p=lcm(1,2,...,b) (p=1 at b=1).

**Theorem A.** There are nonnegative vectors w_0,...,w_{p−1} such that
z_{mp+r}→w_r as m→∞ for every r=0,...,p−1,
T(w_r)=w_{r+1 mod p}, and max_a w_r(a)=h_top(X) for each r. All phase vectors are uniformly computable reals from the explicit substitution; one can produce a certified rational coordinatewise error interval for any desired tolerance. Actual phase period divides p; not every r need be distinct. In particular existence of individual limits is equivalent to the equality of that letter's phase coordinates, and absence of individual limits can genuinely occur.

**Theorem B.** Suppose σ is primitive in the source sense: for some K≥1 and each ordered pair a,b'∈A, there exists w∈σ^K(a) containing b' (the source stronger condition of all letters appearing in one word for each a suffices). Then E=A, and put q=L^(−K), α=1−q. For every n=r+mK with r∈{1,...,K} and m≥0, let D_n=max z_n−min z_n. Then
D_n≤ α^m D_r + [C L^(1−r)/(L−1)] Σ_{j=0}^{m−1} α^(m−1−j) q^j.
Consequently every letter a obeys
|z_n(a)−h_top(X)|≤D_n+C L^(1−n)/(L−1).
In particular the rate is O(α^(n/K)) if α>q, and O(n 2^(−n)) in the exceptional case L=2,K=1 (α=q=1/2); constants depend only on explicit substitution, including K. No asymptotic sharp rate claim.

## Proof of Theorem A

From parent §5, each step has actual one-sided error
z_{n+1}=T z_n+e_n, 0≤e_n≤L^(−n) z1.
By sup nonexpansiveness, for any starting n and j≥0,
||z_{n+j}−T^j z_n||∞ ≤ δ_n := C L^(1−n)/(L−1),
the tail of a geometric series, uniformly in j. The errors are for counts of distinct words, allowing all overlaps.

T is a finite maximum of stochastic linear row forms, hence convex coordinatewise, monotone, additively homogeneous, and sup-norm nonexpansive. Constants are fixed. The exact prior theorem of Akian–Gaubert Corollary5.7 states that for such maps with fixed point every orbit converges along a suitable common period (their critical cyclicity), and Corollary5.6 states possible minimal periods of periodic orbits are permutation orders on b letters. Consequently every bounded orbit approaches a periodic orbit with period dividing p=lcm(1,...,b): each permutation order is the least common multiple of its cycle lengths, each ≤b, hence divides p. Explicitly if some subsequence T^{jd}u converges to y with T^d y=y, then T^{jp}u converges along multiples of d because d|p, and all residues mod p converge by continuity. Here every orbit is bounded within its starting coordinate extrema and a fixed point exists, so all hypotheses apply. We use the resulting convergence for every starting vector u, not any assumption of a convergence rate.

Fix r and compare the actual subsequence z_{mp+r} to the unperturbed orbit at any large starting index n=Mp+r (n≥1). For j≥0,
||z_{n+jp}−T^{jp} z_n||∞≤δ_n.
The unperturbed subsequence converges. Thus for any η>0 choose n with 2δ_n<η/2, and then sufficiently large j,j' to make the distance between the two unperturbed iterates <η/2. The actual sequence values then differ by <η; this proves Cauchy and convergence to w_r. Passing to limits in the recurrence and lim e_n=0 gives T w_r=w_{r+1}, including wrap. Parent §4 supplies lim max z_n=h, hence every phase has the same maximum h. No equality of different coordinates is assumed.

The certified computation refines the parent's M(v) procedure. Given r and precision ε>0, choose an index n≡r (mod p) with δ_n<ε/4. Approximate its exactly computable finite log-count vector z_n by a rational v within ε/4. Find by finite dovetail enumeration a positive integer j and rational vector y such that T^p y=y and ||T^{jp}v−y||∞<ε/4. Termination follows from unperturbed convergence and density of the rational points in Fix(T^p): it is a finite union of rational polyhedra, as established in parent. All tests on rational T and v are exact. For any integer ℓ≥0, nonexpansiveness and T^p y=y keep T^{(j+ℓ)p}v within ε/4 of y. Also compare the actual z_{n+(j+ℓ)p} to the corresponding orbit from z_n within δ_n and the latter to the orbit from v within ε/4. Let ℓ→∞ to bound ||w_r−y||∞<3ε/4, giving certified rational intervals. All phase vectors computable, not only h.

### A genuine two-phase example

Take L=2 and alphabet {a0,a1,b0,b1}; σ(a0)=σ(a1)={b0b0,b0b1,b1b0,b1b1}, σ(b0)={a0a0}, σ(b1)={a1a1}. E is the whole alphabet. For example every letter has ancestors along a two-level path with digits 01 (both context flags), and arbitrary further even-depth paths to that letter via the complete A→B edges and specific B→A edges; parent extendability criterion then gives membership. More explicitly choose a prefix from any a to b_i at digit0, then from b_i to a_i at digit1, both flags set, and the graph on all four letters is strongly connected with cycles. Rules have period-two bipartite dependence, not primitive.

Let A_n=|σ^n(a_i)| (independent of i), B_n=|σ^n(b_i)| (also independent of i). At n=1 A_1=4, B_1=1. At n=2 the four b-pairs map deterministically to four distinct a-block words, so A_2=4, B_2=16. For every n≥2 the sets σ^n(b0)=σ^n(b1) coincide, because both are concatenations of two level-(n−1) images of a0 or a1, whose sets coincide already at level1. Therefore for n≥2 A_{n+1}=B_n² (all possible first-level b-pair images give the same product set), and always B_{n+1}=A_n² (unique equal-length block concatenation). In normalized logs z_{n+1}(a_i)=z_n(b_i), z_{n+1}(b_i)=z_n(a_i) for n≥2. At n=2 these values are (1/2)log2 and log2 respectively, so alternate exactly forever. The actual topological entropy equals log2 by parent maximal inflation theorem. This demonstrates genuine per-letter phase nonconvergence despite the global entropy being well-defined; no spurious realization-path counting.

## Proof of Theorem B

Primitivity implies E=A by parent ordinary fact or via a bi-infinite x∈X containing some letter a and all letters reached by its K-fold images (E closed under rules and all letters reachable). Let v arbitrary real vector and denote v_min,v_max. By backward induction T^K(v)_a equals L^(−K) times the largest sum of v over words in σ^K(a). For each starting a choose a realization containing at least one maximizer of v; all other L^K−1 summands are at least v_min. Thus T^K(v)_a≥ q v_max+(1−q)v_min for every a, while T^K(v)_a≤v_max. Hence span(T^K v)≤(1−q) span(v). This argument needs only the ordered pair reachability with common depth K, not simultaneous maximizers. Source primitivity provides it explicitly.

Apply the actual count recurrence for K steps with comparison as in Theorem A, now finite sum:
T^K z_n≤z_{n+K}≤T^K z_n+C Σ_{i=n}^{n+K−1}L^(−i) 1.
This is a one-sided coordinatewise bound, so the span incurs the displayed error only once (not twice). Therefore
D_{n+K}≤α D_n + C L^(1−n)/(L−1).
Iterate with n=r+jK to get exactly the claimed convolution sum. Since q≤1/2 and α≥q, it is (α^m−q^m)/(α−q) if α>q, else m α^(m−1); both rates follow. The parent inequality M_n≤h≤M_n+δ_n, combined with min z_n≤M_n≤max z_n (minimum and maximum stochastic monotonicity), yields |z_n(a)−h|≤D_n+δ_n, completing rate proof. This is an explicit sufficient rate bound, not necessarily optimal; actual compatible/disjoint subclasses may converge much faster as known. No variable-length extension claimed.
