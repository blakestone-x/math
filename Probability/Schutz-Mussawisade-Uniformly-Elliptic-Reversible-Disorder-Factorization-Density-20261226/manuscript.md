# Schütz–Mussawisade: exact factorization criterion and quenched annihilation density in stationary uniformly elliptic reversible environments

**Post-audit status (December 26, 2026):** Mathematical proof passed two independent cold checks, [formal-audit.md](formal-audit.md) and [geometry-audit.md](geometry-audit.md). Frozen pre-status source SHA-256 b4d8a0fcc948bc598bd038724b44db62fa1594bb18c394bc010dc18ffd092069. Historical candidate status below is superseded for internal mathematical audit only. No external peer review or first-priority claim. See [priority review](priority-screen.md).

Candidate, requiring independent cold mathematical review and specialist priority review; no claim of first discovery, accepted correction or formal verification.

## Source and result

G. M. Schütz and K. Mussawisade, *Annihilating random walks in one-dimensional disordered media*, arXiv:cond-mat/9801103, https://arxiv.org/pdf/cond-mat/9801103 (1998). Direct PDF p3 Eqs. (6),(8),(9),(10), p4 Eqs. (12)–(16), p5 conclusion (iv) were inspected. The last explicitly asks conditions on the disorder for asymptotic factorization of the two-particle transition probabilities used to derive Eq. (14), the annealed density–return relation. The source assumes translation and reflection invariant disorder there. We prove a necessary and sufficient factorization criterion for a broad diffusive reversible class, including the two primary models in the paper, and prove the actual density–return asymptotic even when that factorization is false. In addition, we identify the quenched local-density modulation and correct the numerical prefactor in Eq. (16) under its literal continuous-time jump-rate convention. The source's simulations are discrete-time and appear to refer to the original barrier kernel; our contradiction concerns the literal hatted kernel in Eq. (12), not a claim that those numerical data are invalid.

Let the conductance–speed pair (c_i,π_i) on Z be stationary ergodic, with deterministic bounds 0<a≤c_i,π_i≤b<∞. No independence, mixing or reflection invariance is required. Original one-particle generator is

L f(i)=[c_i(f(i+1)−f(i))+c_{i−1}(f(i−1)−f(i))]/π_i.

Let P_t(i,j) be its transition probability, in start,target order. Set m=Eπ_0, r=E(1/c_0), D=(mr)^{-1}. Its Brownian scaling variance per unit time is 2D. The dual (original source Eq. 6) is

hat L f(i)=(c_i/π_{i+1})(f(i+1)−f(i))+(c_i/π_i)(f(i−1)−f(i)).

Its conductance and speed are hat c_i=1/π_{i+1}, hat π_i=1/c_i, so it has the same D.

**Theorem 1 (literal pointwise factorization).** For all fixed starting lattice sites i,l and target sites j,h,

lim E[hat P_t(i,j)hat P_t(l,h)]/[Ehat P_t(i,j) Ehat P_t(l,h)] = E[(1/c_j)(1/c_h)]/r².

Consequently all such factorization limits equal one if and only if c_0 is deterministic almost surely. If j=h, the excess equals Var(1/c_0)/r². Thus the literal Eq. (12), for a nonconstant iid uniformly elliptic original random-barrier model c_i=b_i, π_i=1, has strictly positive limiting excess even at two identical start/target pairs. This contrasts with factorization for the original (unhatted) barrier kernel, which is indeed true. More generally factorization for the original P occurs for all fixed site pairs precisely when π is deterministic. The condition is within the stated uniformly elliptic stationary ergodic class, not every conceivable disorder.

**Theorem 2 (annihilation density).** For independent initial Bernoulli occupations with any fixed density p∈(0,1) and instantaneous pair annihilation under the above original jump rates, let ρ_k^ω(t) denote the quenched occupation expectation. Almost surely for all fixed k,

sqrt(t) ρ_k^ω(t) → (π_k/m)/sqrt(8πD).

The same convergence holds in every finite L^q of disorder, and

Eρ_k(t) ∼ E P_{2t}(k,k) ∼ [E P_{2t}(k,k)+E P_{2t}(k,k+1)]/2 ∼ 1/sqrt(8πDt).

For p=1/2 there is an exact positive overlap identity:

2ρ_k^ω(t)=Σ_{v∈Z} hat P_t(k−1,v)[P_t(v,k)+P_t(v+1,k)].

This gives the reported return asymptotic without any pointwise factorization. It strictly distinguishes quenched density modulation (π_k) from the dual endpoint modulation (1/c_j). Applied to original random barriers and traps it gives the same annealed diffusivity D=(E b^{-1})^{-1} or D=(E s^{-1})^{-1}, respectively, but with different quenched local factors. No heavy-tailed or degenerate-conductance claim here.

## 1. Elementary heat-kernel estimates and homogenization

We record the proof for either generic conductance/speed pair, with probability kernel K_t(x,y) and reversible heat kernel H_t(x,y)=K_t(x,y)/π_y. All constants below depend only on the deterministic bounds. Weighted L^p uses π. The Dirichlet form is E(f)=Σ_i c_i|f(i+1)−f(i)|². The standard one-dimensional Nash inequality follows directly from the telescoping inequality ||f||∞²≤2||f||_{2,count}||∇f||_{2,count}, followed by ||f||_2²≤||f||∞||f||_1 and comparability: ||f||_2^6≤C E(f)||f||_1^4. Initially check finitely supported functions, then density in the form domain. For f_y(t)=H_t(x,y), ||f(t)||_{1,π}=1, d||f(t)||_{2,π}²/dt=−2E(f(t)), so ||f(t)||₂²≤Ct^{-1/2}. Symmetry and semigroup Cauchy–Schwarz now give sup_{x,y} H_t(x,y)≤Ct^{-1/2}. Bounded generators justify differentiation, and spectral calculus for the nonnegative self-adjoint −L gives E(f(t))≤C/t ||f(t/2)||₂²≤Ct^{-3/2}. Thus by discrete telescoping,

|sqrt(t) H_t(x,y)−sqrt(t) H_t(x,z)| ≤ C sqrt(|y−z|/sqrt(t)).

In particular the probability column with fixed target y, viewed as a function of starting site x, has adjacent differences bounded by Ct^{-3/4}, since reversibility makes it π_y H_t(y,x).

Here is a short quenched diffusion proof to fix D and the LLT assumptions. The increasing harmonic coordinate χ(0)=0, χ(i+1)−χ(i)=1/(r c_i) satisfies Lχ=0 and χ(i)=i+o(|i|) almost surely by the spatial ergodic theorem in both directions. Hence M_t=χ(X_t)−χ(X_0) is a martingale with bounded jumps and bracket rate

v(τ_iω) = (1/c_i+1/c_{i−1})/(r²π_i).

The environment seen from the particle is a stationary reversible Markov process under the measure dQ=π_0 dP/m. Detailed balance follows by changing variables by a unit shift in the forward rate times Q, leaving c_0 dP or c_{−1} dP. This stationary process is ergodic: an invariant function is constant under both unit shifts by its Dirichlet energy (all rates positive), and the original shift law is ergodic. Equivalently the stationary path time average of every bounded function converges to its Q expectation. Applying this to v and using Fubini together with equivalence of Q and P gives, for almost every environment, quenched almost-sure bracket convergence <M>_t/t→E_Qv=2/(mr)=2D. Bounded jumps imply the martingale central limit theorem conditions (rescaled jumps vanish, brackets converge to deterministic linear functions). Thus (X_t−x)/sqrt(t) converges quenched to the centered normal with variance 2D, from every fixed x. For the harmonic-coordinate conversion, χ is globally bi-Lipschitz and asymptotically identity, so tightness and Slutsky apply.

Define g_D(z)=e^{−z²/(4D)}/sqrt(4πD). We claim, almost surely for every fixed x and finite A,

sup_{|y|≤A sqrt(t)} |sqrt(t) H_t(x,y)−g_D(y/sqrt(t))/m|→0.  (LLT)

The displayed energy estimate makes the rescaled kernels uniformly equicontinuous after piecewise linear interpolation, and the on-diagonal bound makes them uniformly bounded. Take any divergent time subsequence and a further subsequence converging uniformly on compact intervals by Arzelà–Ascoli. The rescaled measures μ_t=t^{-1/2}Σ_y π_y δ_{y/sqrt(t)} converge vaguely almost surely to m times Lebesgue measure: spatial ergodic theorem on intervals with rational endpoints gives this, extending to continuous compact tests by bounded weights. Therefore the quenched weak diffusion limit identifies any subsequential continuous heat kernel profile as g_D/m. This proves (LLT) by subsequential contradiction. All steps apply to both original and dual environments; intersect the countable fixed-start full-measure events. No independence between the two environments is used.

## 2. Exact factorization limit

For every set of fixed sites the dual LLT gives sqrt(t) hat P_t(i,j) → hat π_j/[E hat π sqrt(4πD)]= (1/c_j)/(r sqrt(4πD)). Uniform deterministic bounds on sqrt(t)hat P guarantee dominated convergence for both the single factors and their products; the limiting mean is strictly positive. This proves Theorem 1. For necessity choose j=h, and for sufficiency deterministic c_i follows at all sites by stationarity and countable intersection. The original-kernel statement follows identically with π replacing hat π. If the original speed is constant, the estimate is not a claim of any universal rate; the open source Eq. (13) rate is not asserted here.

## 3. Exact mixed-kernel overlap

For any bounded NN generator A with right rates a_x, left rates b_x, let B have right rate b_{v+1} and left rate a_v. On H(x,v)=1{x≤v} the generator actions agree: only x=v or x=v+1 contribute, with values −a_v and +b_{v+1}. Boundedness gives exact semigroup duality by differentiating in the two times or using power series (different-coordinate actions commute). Thus

F_x(v)−F_{x+1}(v)=Q_t(v,x),

where F_x(v)=Σ_{u≤v}K_t(x,u) and Q is the dual B kernel. Apply this with A=hat L. Its dual B is original L shifted by one in both indices: Q_t(v,x)=P_t(v+1,x+1), which follows immediately from the rate formulas. In particular with x=k−1, Δ(v)=F_x(v)−F_{x+1}(v)=P_t(v+1,k).

For completeness the two-particle survival identity is the source Eqs. (8),(9): two independent nearest-neighbor walks with identical quenched generator, starting at x<x+1, are killed when they meet. Exchange their suffixes at the first meeting, using the strong Markov property, to subtract crossed paths. This gives killed endpoint kernel on u<v,

K_t(x,u)K_t(x+1,v)−K_t(x,v)K_t(x+1,u).

Summing, putting f(v)=K_t(x,v), f_+(v)=K_t(x+1,v) and noting f_+=f−Δ(v)+Δ(v−1),

S_t=Σ_v [f_+(v)F_x(v−1)−f(v)F_{x+1}(v−1)]
 =Σ_v f(v)Δ(v−1)−Σ_v[Δ(v)−Δ(v−1)]F_x(v−1)
 =Σ_v f(v)[Δ(v−1)+Δ(v)].

The integration by parts incurs no boundary term because Δ(v)→0 at both ends; the sums converge absolutely since f,f_+ are probability masses and Δ bounded; the last representation is positive. Substituting Δ yields precisely the overlap with the original P in Theorem 2 (at half-filled initial condition).

The density–survival identity itself can also be read from graphical parity duality: represent each occupied jump as removing the particle from source and toggling occupation at destination. For parity of occupation in a finite interval, arrows crossing its boundary move that endpoint by one in the reversed graphical history. A left endpoint between sites i,i+1 moves left at rate r_i and right at rate ℓ_{i+1}, exactly hat L. The two endpoints follow independent walks until meeting, after which the interval is empty. On disjoint dual sites their arrow sets are disjoint, and simultaneous jumps have probability zero. Bounded rates ensure the backwards endpoints do not explode. With initially independent Bernoulli p, expectation of parity sign of interval length d is (1−2p)^d. For singleton {k} the two dual endpoints start at k−1,k. Consequently

2ρ_k^ω(t)=E^hat_{k−1,k}[1−(1−2p)^{Y_t−X_t}; T>t].  (P)

At p=1/2 this is just S_t as in the original paper. This formulation on the infinite lattice has no even-sector conditioning issue.

## 4. Leading overlap and arbitrary nontrivial filling

From the original LLT and reversibility, for fixed k and |v|≤A sqrt(t),

sqrt(t) P_t(v,k)=sqrt(t) π_k H_t(k,v)= (π_k/m)g_D(v/sqrt(t))+o(1)

uniformly on that region, with the same statement for v+1 using continuity. Uniform on-diagonal estimate bounds all rescaled columns by a deterministic constant. Hence integrate that kernel approximation against hat P_t(k−1,v), whose rescaled endpoint converges to g_D(z) dz by the dual CLT. The tail |v|>A sqrt(t) is bounded by a deterministic constant times its dual-walk probability, tending to the Gaussian tail; then let A→∞. The exact overlap gives

sqrt(t) S_t → 2(π_k/m)∫ g_D(z)^2 dz= 2(π_k/m)/sqrt(8πD).

Furthermore sqrt(t) S_t is deterministically bounded by the uniform column bound.

To extend (P) from p=1/2, put η=|1−2p|<1. Write the killed endpoint kernel using f_+−f. The adjacent difference of F is Δ, a fixed-target original column; its spatial gradient bound proved in section 1 is |Δ(v)−Δ(v−1)|≤Ct^{-3/4}. Therefore for u<v the absolute killed density is at most Ct^{-3/4}[f(u)+f(v)], because f_+(z)−f(z)=−Δ(z)+Δ(z−1). For each fixed gap d≥1 its sum over all u, v=u+d is at most 2Ct^{-3/4}, uniformly in d. Thus

|2ρ_k−S_t| ≤ 2Ct^{-3/4} Σ_{d≥1} η^d = o(t^{-1/2}).

This even yields a uniform deterministic bound for sqrt(t)ρ for t≥1 and fixed p, alternatively simply 2ρ≤2S. Dominated convergence proves all finite L^q and annealed asymptotics. The original LLT at 2t gives the same return and nearest-target mean constants, proving Theorem 2.

## 5. Rate convention and scope

The source Eq. (15) D_eff^{-1}=E b^{-1} uses conductance b as the rate for each direction in homogeneous model. For constant b the difference of two independent walkers has rate 2b in each direction; direct reflection gives

ρ(t)= [P_{2t}(0,0)+P_{2t}(0,1)]/2.

The Fourier integral P_s(0,0)=(2π)^{-1}∫_{−π}^{π}exp(−2bs(1−cosθ)) dθ∼(4πbs)^{-1/2} by Gaussian scaling, and the neighboring probability has the same leading term by the integral with cosθ. This produces (8πbt)^{-1/2}, not the printed Eq. (16) (4πbt)^{-1/2}. It is an apparent prefactor inconsistency between Eqs. (14)–(16) under the literal continuous-time rate convention, not a declaration of a published accepted erratum.

For iid nonconstant barriers π=1 and c=b, the dual is a site trap and Theorem 1 gives strictly positive factorization excess at identical target columns. For iid site traps c=1 and π=1/s, the dual barrier has constant speed and factorizes asymptotically. For all these stationary reversible models actual density-return asymptotics hold regardless. No general random local drift without bounded stationary reversible measure, trapping with infinite means, broken bonds, subdiffusive disorder, arbitrary time-dependent disorder, or proof of power-law decay of covariance is claimed.

## Prior and checks

Source itself establishes the two-particle dual reduction and reflection determinant; these are not new. The parabolic estimates here are elementary one-dimensional Nash/Dirichlet energy, and harmonic-coordinate martingale homogenization is standard random-conductance methodology (e.g. Marek Biskup, *Recent progress on the random conductance model*, https://www.math.ucla.edu/~biskup/PDFs/papers/CSnotes-final.pdf). The order duality is classical Siegmund duality; see Jansen and Kurt, *On the notion(s) of duality for Markov processes*, https://projecteuclid.org/journals/probability-surveys/volume-11/issue-none/On-the-notions-of-duality-for-Markov-processes/10.1214/12-PS206.pdf. Garrod, Poplavskyi, Tribe and Zaboronski, arXiv:1507.01843, establish Pfaffian structure for inhomogeneous NN annihilating/coalescing systems, including parity dual kernel, and are relevant prior. We do not claim the duality, determinant, LLT, reaction exponent, or predicted annealed return mechanism is first here. The specific exact overlap, criterion for source's literal Eq. (12), quenched density normalization and proof of Eq. (14) in this broad class are the candidate findings.

Direct primary source and ordinary searches by exact authors/title, source ID, disorder factorization, random conductance density and parity/duality found the original and adjacent results but no exact theorem matching the combined scope. Specialist archive coverage not comprehensive; no settled priority. Repository checked by exact ID/title before substantial work, recheck before release required.
