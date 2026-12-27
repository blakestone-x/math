# Thermodynamic limit of the growth speed for cyclic ballistic deposition, and a finite-range torus theorem

Internally independently audited theorem; external priority provisional.

## 1. Exact named source and prior

Mateo Matijasevick, *Gaps between roots in ballistic deposition on a strip: linear variance, Gaussian limits and a Poisson regime*, arXiv:2610.21094 (15 October 2026, current PDF checked), https://arxiv.org/abs/2610.21094 and https://arxiv.org/pdf/2610.21094, §7.2 PDF p.13. The source studies H_n(x) on a cycle of K sites, single uniform site updated by one plus the largest of its own and adjacent heights. Proposition 7.4 gives the common fixed-K asymptotic rate v_K and bounds 3/K≤v_K≤3e/K. It explicitly leaves convergence of K v_K open, and suggests equality of that possible limit with Penrose's infinite-line speed ρ₁. Numerical evidence in that source puts the possible limit around 4.057; convergence/equality is the present target, not proving that numerical value or the earlier numerical conjecture exactly 4. The source credits Braun arXiv:2001.09836 and Atar–Athreya–Kang (2001) for the fixed-size theory. Original Mansour–Rastegar–Roitershtein, arXiv:1903.12548, J. Stat. Phys. 177 (2019), 626–650, DOI 10.1007/s10955-019-02383-4, p.3 conjectures common sitewise rate asymptotic to 4/K. Matijasevick already resolves the site's common rate and the gap-count conjectures, so no claim on those. The precise recent remaining question is also listed at https://www.emergentmind.com/open-problems/convergence-of-rescaled-ballistic-deposition-growth-speed.

M. D. Penrose, *Growth and roughness of the interface for ballistic deposition*, arXiv:math/0608540v1 https://arxiv.org/pdf/math/0608540, J. Stat. Phys. 131 (2008), 247–268, DOI 10.1007/s10955-008-9507-1: §2 Eq.(2.2) defines the lattice rule with finite displacement D, D(0)=1; the NNN choice in dimension one is D=1 on {-1,0,1}, exactly the strip source. Theorem 2.1 and Eq.(2.11), PDF p.5, prove infinite-lattice single-site normalized height convergence in every finite L^p to a positive deterministic constant ρ₁. The present proof uses this theorem, not claims a new infinite-lattice law. Penrose's fixed-time thermodynamic limit is not the finite-torus steady-state speed as the torus size diverges; here the crucial order of limits is reversed. We do not claim an exact closed form for ρ₁, monotonicity in K, or KPZ behavior. Recent exact-source and term searches, including site-limited specialist AI registry index queries, found the explicit still-open source and no exact subsequent solution; live repo code search arXiv2610.21094, ballistic-deposition speed/author terms gave no matches. Prior search provisional, specialist direct archive coverage incomplete.

## 2. Theorems

Source theorem. Let H_n(x), x∈Z/KZ, initially zero, and at each step choose independent uniform x then set H_n(x)=1+max(H_{n−1}(x−1),H_{n−1}(x),H_{n−1}(x+1)), leaving others unchanged. Let v_K=lim_n H_n(x)/n, the source's deterministic common site speed. Then
  lim_{K→∞} K v_K = ρ₁,
where ρ₁ is Penrose's infinite-line growth rate for this exact NNN model with independent rate-one Poisson arrivals per site. This resolves Matijasevick's §7.2 convergence and identification question. The same result also settles the existence and identification part of the earlier asymptotic-rate conjecture, not the specific value 4.

More general theorem. Fix dimension d≥1, finite set N⊂Z^d containing 0 and ±e_i for every coordinate i, and deterministic finite displacement D:N→R with D(0)=1; outside N set D=−∞. On the cubic torus V_K=(Z/KZ)^d for all sufficiently large K, start flat heights 0 and use iid uniform chosen sites. On an update at x replace height by
  H(x) ← max_{z∈N} [H(x−z)+D(z)]                       (2.1)
with arguments read modulo K. Other heights unchanged. Denote by v_K the deterministic common asymptotic height per update (proved below if not invoking source). Write ρ(D) for Penrose's infinite-lattice speed of the same rule with unit rate per site. Then
  K^d v_K → ρ(D).                                       (2.2)
Moreover there exists a fixed a>0 depending only on N such that if all finite torus sites instead run independent Poisson clocks of rate one, the resulting profile h_K(t,x) obeys
  max_{x∈V_K} |h_K(aK,x)/(aK)−ρ(D)| →0 in L^p, all finite p≥1. (2.3)
The proof actually works for any fixed sufficiently small positive a. Thus at a time proportional to the torus side length the whole flat-start height profile is already uniformly normalized to its infinite-lattice speed. No stationary shape is assumed. This theorem includes signed finite displacement weights as long as the stated steps ±e_i are allowed. We make no claim for arbitrary growing aspect ratios or disconnected step sets; general finite range beyond the displayed connectivity hypothesis is not needed.

## 3. Graphical finite propagation and moment control

Write t=aK. Let R=max(1,max_{z∈N}||z||∞), B=max(1,max_{z∈N}|D(z)|), b=|N|. Each update makes its own height increase at least one, since z=0 is allowed. All heights remain nonnegative. Unrolling the max recursion represents the last-arrival height at x as the maximum over ordered sequences of Poisson events ending at x, whose consecutive spatial increments lie in N, of the accumulated displacement weights. The first event can obtain a displacement weight from a flat initial neighboring site. Equivalently use a dummy flat start and one weight per actual event. Every real event path of length ℓ has weight at most Bℓ. If x has no updates, its height is 0. In finite volume this follows inductively over arrivals. In infinite volume the same representation follows by finite backwards ancestry, justified by the following counting bound.

For a fixed ordered skeleton of ℓ sites, allowing repeated sites, the expected number of sequences of distinct corresponding Poisson events with ordered times 0<t₁<…<t_ℓ≤s is s^ℓ/ℓ!: this is the product Poisson factorial-moment formula, valid with repeated site indices by the factorial measure at that site. One can also condition on arrival counts and use independent continuous ordered times. There are at most b^{ℓ−1} skeletons ending at a specified x. Hence for the event A_{s,x}(ℓ) of existence of an ordered event path of length ℓ ending at x,
  P(A_{s,x}(ℓ)) ≤ b^{ℓ−1}s^ℓ/ℓ! ≤ (ebs/ℓ)^ℓ.        (3.1)
This holds on both lattice and torus, for the torus large enough to represent finite steps unambiguously. Path prefixes ending at x are obtained by deleting earlier events, so paths of greater length also imply A_{s,x}(ℓ). At fixed s, these probabilities tend to zero as ℓ→∞; consequently backwards ancestry contains no unbounded-length paths and can be computed using a finite spatial region (and finitely many events). This gives the infinite-lattice representation directly, compatible with Penrose's construction.

Choose a>0 so small that 16 e b R a<1. Let q_K=floor(K/(4R)). For s≤2aK the ratio ebs/q_K is eventually bounded by a fixed constant strictly below 1. Couple the torus clocks in the box x+[-Rq_K,Rq_K]^d with the corresponding independent lattice clocks about a fixed lattice site. The box injects into the torus for large K (its side at most K/2+1); independent clocks outside may be chosen separately. On absence of A_{s,x}(q_K) in both systems, every contributing event path ending at x has fewer than q_K events and stays in this box; first dummy neighbor also lies in it (distance≤Rq_K). All such paths and weights therefore agree. It follows for each specified site, uniformly over s≤2t, that
  P(h_K(s,x)≠ξ(s,0))≤2 exp(−cK)                         (3.2)
in an appropriate coupling, where ξ is Penrose's last-arrival height. This is a local coupling at a single chosen site, not an invalid coupling of all K^d sites to one infinite lattice simultaneously. For each deterministic site its marginal law is the same by translation invariance.

For s=t or s≤2t and ℓ≥C t with C≥4eb, Eq.(3.1) and union bound over sites give
  P(M_K(s)>B ℓ) ≤ K^d (2eb t/ℓ)^ℓ ≤ K^d 2^{-ℓ},       (3.3)
where M_K(s)=max_x h_K(s,x) (integer-round ℓ upward or downward with harmless constant adjustments). For large K and ℓ≥Ct, polynomial K^d can be absorbed into, e.g., 2^{ℓ/2}. This implies sup_K E[(M_K(2t)/t)^q]<∞ for every finite q≥1 (finitely many initial K handled directly), using the standard tail integral and ℓ≈y t/B. Likewise ξ(2t,0)/t has bounded moments by the single-site form or Penrose Proposition 2.1. Thus all comparisons below can be upgraded from probability to L^p by arbitrarily higher bounded moments. In particular for any sequence of deterministic K-dependent torus sites x_K and times s_K/t→u∈(0,2], the coupling (3.2), Penrose Theorem 2.1 and moment bound prove
  h_K(s_K,x_K)/t → u ρ(D) in probability and L^p.        (3.4)
There is no quantitative convergence-rate assumption for the infinite-site theorem.

## 4. Finite-net propagation: uniform height at a linear box time

Fix ε∈(0,1/2). Let n_K=floor(εt/(8d)); for large K n_K≥1. On each cyclic coordinate choose sites at spacings at most n_K, e.g. residues 0,n_K,2 n_K,…, floor((K−1)/n_K)n_K. Their Cartesian product is a deterministic net G_K ⊂V_K with |G_K|≤(K/n_K+1)^d=O_{a,d,ε}(1). Every vertex x has a selected nearest net center g(x) at graph distance at most d n_K≤ε t/8. Fix deterministic shortest nearest-coordinate paths between every x and g(x), in both directions, length at most εt/8. This net grows in diameter but has a bounded number of centers for fixed ε.

For an interval of time length εt, if events at vertices of such a directed path, after its starting vertex, occur successively in their path order, height at its end is at least height at its beginning at the initial time minus B times path length. Indeed each new path vertex at the required update inherits at least height of predecessor + D(step)≥height of predecessor−B; heights are nondecreasing between updates. The waiting time to successive required events is a sum of ℓ iid rate-one exponentials by memorylessness/strong Markov property of independent Poisson clocks; this statement remains true if a path revisits a site, though shortest paths do not need to. For ℓ=0 nothing is needed. For ℓ≤εt/8 the probability of failure during εt is at most
  P(Gamma(ℓ,1)>εt) ≤ exp(−εt/2) 2^ℓ ≤ exp(−c εt),
using exponential moment at 1/2 and log 2/8<1/2. Each legitimate path at deterministic start time has this bound regardless of all heights at its start. Union bound over the K^d vertices gives simultaneous propagation along all these prescribed paths with probability 1−O(K^d e^{−cεt})→1; paths need not be probabilistically independent.

Apply this first in [t,t+εt] to paths x→g(x). On the simultaneous propagation event,
  M_K(t) ≤ max_{g∈G_K} h_K((1+ε)t,g) + B εt/8.            (4.1)
For the other side, in [(1−ε)t,t], apply center→x paths. With the same type of probability guarantee,
  L_K(t):=min_x h_K(t,x)
       ≥ min_{g∈G_K} h_K((1−ε)t,g) − B εt/8.               (4.2)
For each fixed ε the number of centers is bounded independently of K. By (3.4), the max and min normalized center heights at these respective deterministic times converge in probability to (1+ε)ρ(D) and (1−ε)ρ(D). No independence between centers is required: union bound over a uniformly bounded set and the common marginal convergence suffice. It follows
  limsup in probability M_K(t)/t ≤ (1+ε)ρ(D)+B ε/8,
  liminf in probability L_K(t)/t ≥ (1−ε)ρ(D)−B ε/8.
Given any fixed positive tolerance, choose ε sufficiently small to absorb it; since L_K≤M_K, both converge in probability to ρ(D). Since heights nonnegative and (3.3) gives moments of all orders for normalized maximum, convergence of both and of the uniform absolute profile deviation holds in every finite L^p. This proves (2.3).

The mechanism is a finite deterministic net plus a small extra time for local propagation, not a union bound over K^d unknown-rate one-point errors. Only the explicit exponential path-count/propagation errors are multiplied by K^d.

## 5. Fixed-size common speed and deterministic sandwich

Here fix K sufficiently large. Write M_K(s), L_K(s) for the extrema of the flat-start continuous-clock profile. Monotonicity and additive-offset equivariance of update (2.1) imply the pathwise inequalities
  M_K(s+u) ≤ M_K(s)+M'_K(u),
  L_K(s+u) ≥ L_K(s)+L'_K(u),
where primed variables are the flat-start extrema computed using only the clocks after s over duration u. Their law is that of M_K(u),L_K(u), independent of prior history. Applying Kingman's subadditive ergodic theorem to the stationary ergodic independent clock increments on integer time slabs, for M_K and −L_K respectively, yields deterministic almost sure limits
  lim_{n→∞}M_K(n)/n = inf_{n≥1} E M_K(n)/n,
  lim_{n→∞}L_K(n)/n = sup_{n≥1} E L_K(n)/n.
The integrability assumptions are immediate: maxima bounded by B times the total number of arrivals and minima ≥0; −L_K has linear lower expected bound, as does M_K, and the underlying slab shift is ergodic. Monotonicity of each height extends the limits from integers to all real s→∞.

The two limits are equal: choose u_n=ceil(sqrt n), t_n=n−u_n and select a maximizing vertex at time t_n measurably by fixed tie-breaking. For every vertex x a prescribed shortest nearest-coordinate route from this vertex has at most dK steps, a constant for the fixed torus. The gamma bound at 1/2 gives probability ≤2^{dK} exp(−u_n/2) that any specified route does not finish by n. Union over all sites and Borel–Cantelli imply eventually
  L_K(n) ≥ M_K(n−u_n)−B dK.
Dividing by n and using u_n/n→0 proves the equality. Denote the common limit in height per physical time (rate one at each site) by c_K. Exactly the same argument as Proposition 7.4 in the strip source, extended to signed increments through the bounded route loss; common fixed-K rates were prior in the source model.

For every deterministic s>0, repeated independent blocks of length s and the inequalities above, or simply the iid SLLN for the extrema summed over successive s-slabs, imply
  E L_K(s)/s ≤ c_K ≤ E M_K(s)/s.                         (5.1)
Indeed iterate along times js, divide by js, let j→∞ and use the almost sure common-speed limit and iid extrema. This proves a sandwich for arbitrary noninteger s, not only integer t in the subadditive theorem.

The superposition of K^d independent rate-one Poisson clocks is a rate-K^d Poisson clock, with iid uniform site marks independent of times. Thus under the natural coupling h_K(s,x)=H_{N(s)}(x), and N(s)/s→K^d almost surely. Conversely the nth arrival time τ_n satisfies τ_n/n→1/K^d, and H_n(x)=h_K(τ_n,x). Therefore v_K=c_K/K^d exactly, and the common update-count speed exists. This is the source normalization, with K being the number of sites when d=1.

## 6. Final limit and boundaries of claim

Take s=aK in (5.1), where a is the small constant in section 3. By (2.3), both extrema expectations divided by aK tend to ρ(D). Squeeze yields lim_K c_K=ρ(D). Using the clock identity c_K=K^d v_K proves (2.2) and for d=1, N={−1,0,1}, D≡1, gives lim_K K v_K=ρ₁. Note the proof genuinely exchanges the long-time and large-torus limits by sandwiching each long-time speed between finite-time (aK) extrema; this is more than the fixed-time thermodynamic limit in Penrose.

No value such as 4, 4.057, or strict inequality from 4 is established here. No monotonicity by K, stationary roughness/fluctuation estimates, or KPZ theorem. The stated all-d finite-range extension relies explicitly on finite displacement support, coordinate-neighbor reachability, and the cubic torus. Existing infinite-lattice theorem, source fixed-size theorem, and earlier cyclic valley-gap theory are prior. Two independent audits passed, especially time ordering of path events including repeated sites, local coupling radius, finite-center net and loss for negative D, continuous/de-Poissonized speed sandwich, and exact primary source scope.