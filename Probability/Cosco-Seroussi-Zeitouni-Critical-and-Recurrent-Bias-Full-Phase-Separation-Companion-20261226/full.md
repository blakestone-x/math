# Full critical-bias phase separation on every finite-mean supercritical Galton–Watson tree

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `90815122b341ca5379d47815deb8b2dc7b2882eb87566c59d86ab9fb207d76b8`. No external review or settled priority. The underlying strong-disorder β_c=0 theorem was already independently audited and published in the parent packet. At finite support-edge λ=M the construction specifically uses a constant-M finite favorable pattern, not the strict-canopy hypothesis. No VSD claim outside stated λ≥m.

Internally audited research companion, December 26, 2026; comprehensive priority provisional.

## 1. Statement and source

CSZ: C. Cosco, I. Seroussi, O. Zeitouni, *Directed polymers on infinite graphs*, Communications in Mathematical Physics 386 (2021), DOI 10.1007/s00220-021-04034-w, arXiv:2010.09503. Their §3.2 and §6 specify the λ-biased walk on a supercritical Galton–Watson tree of finite offspring mean m>1, conditioned on survival. The remaining critical null-recurrent case λ=m is explicitly asked in §7 item4. Their Assumption1.1 imposes i.i.d. noise with mean zero, variance one and log moment generating function Λ(β)=log E exp(βω) finite at all β>0. Weak versus strong disorder is defined by the normalized partition martingale W_N; β_c is its critical parameter. Very strong disorder is defined in §1.3 by limsup_N N^{-1} E log W_N<0, with threshold \barβ_c in Proposition1.8. CSZ's Theorem6.1 shows β_c=0 at λ>m, and in some positive recurrent cases also \barβ_c=0, whereas in other positive recurrent cases their Theorem6.1(iii) establishes \barβ_c>0. Their Theorem6.6 supplies an L² phase on certain canopy trees.

**Theorem.** At λ=m, for every supercritical Galton–Watson offspring law of finite mean m>1, for almost every surviving realization T,

    β_c(T)=0 < \barβ_c(T).

More precisely, there is β_0>0 depending only on the offspring law and environment law such that for every 0<β<β_0 and every fixed starting vertex x,

    W_N(x,β)→0 almost surely,  and
    lim_{N→∞} N^{-1} E log W_N(x,β)=0.                         (1)

No extra offspring moments, absence-of-leaves assumption, upper bound on offspring, or rate of population martingale convergence is required. There is no claim for the very-strong threshold at exactly β_0 or its numerical optimal value.

The first conclusion follows from the separate general root-return pinning obstruction (critical-bias source question manuscript): any recurrent irreducible chain with divergent Σ P_x(S_n=x)^2 has β_c=0. At critical bias Galton–Watson reversible volume of balls is at most linear almost surely since generation martingale Z_k/m^k is bounded above; the resolvent taper argument gives the divergent squares. We use that established candidate theorem here, and prove the new free-energy conclusion in (1). The deterministic regular case can also be proved by the simpler explicit Bessel-three reflection argument in our separate companion; the present proof covers the genuinely random cases with unbounded offspring and finite mean.

## 2. One-sided concentration under exactly the source noise assumptions

We only need an upper deviation inequality for log W_N, not lower deviations or exponentially integrable negative noise. CSZ Theorem1.7 quotes the relevant type of concentration; the following direct proof specifies precisely the needed upper tail under Assumption1.1.

Fix β>0 and a deterministic locally finite graph and starting vertex. Expose the independent time slabs of noise one at a time, and let G_i denote their filtration. Only finitely many vertices can be reached by time N. The random variable log W_N is integrable: its lower bound by a single fixed positive-probability path has finite absolute mean; its positive part has expectation at most E W_N=1. Condition on all slabs except slab i. Its dependence on slab i is

    log W_N = C + L_p,   L_p=log Σ_v p_v e^{βω(i,v)},

where C is independent of this slab and p=(p_v) is some probability vector determined by the other slabs. Conditional on those slabs, Jensen gives

    0 ≤ E L_p ≤ Λ(β),
    L_p^- ≤ β Σ_v p_v |ω(i,v)^-|.

Consequently E[(L_p^-)²]≤β² Eω² uniformly in p. Also E exp(2L_p) ≤ E exp(2βω), by convexity of the square of the positive weighted sum, hence E exp(2L_p^+)≤1+E exp(2βω). For X_p=L_p−E L_p these bounds give

    sup_p E[X_p² exp((X_p)_+)] ≤ C_β<∞.

For the positive part use x²e^x≤C e^{2x} for x≥0 and E L_p≥0; for the negative part use bounded E L_p and the preceding L² bound. Taylor's inequality e^{t x}≤1+t x+(t²/2)x²e^{t x_+}, 0≤t≤1, now yields E exp(t X_p)≤exp(C_β t²), changing C_β if necessary.

The i-th Doob martingale difference of log W_N given the successive noise slabs is the conditional expectation over future slabs of X_p, with the current slab held fixed, because the slab-independent term C cancels exactly. Conditional on preceding slabs, apply Jensen across future slabs and then integrate the current slab; the preceding uniform bound gives its conditional mgf ≤exp(C_β t²). Iterating over the N slabs and using Markov's inequality, for every fixed ε>0,

    P(log W_N−E log W_N≥εN) ≤ exp(−c_{β,ε} N),                 (2)

where c_{β,ε}>0 independent of graph, start and N. Choose t=min(ε/(2C_β),1) (if C_β=0 the situation is trivial). In particular this one-sided estimate remains valid if the negative tail has no exponential moments. No two-sided concentration claim is needed.

We will construct, for almost every fixed tree and sufficiently small fixed β, a nonnegative random contribution Z_N≤W_N with

    E Z_N ≥ exp(−o(N)),   E Z_N² ≤ exp(o(N)).                 (3)

Constants and sublinear errors may depend on the fixed tree, offspring law and β. Paley–Zygmund implies P(W_N≥exp(−o(N)))≥exp(−o(N)). If E log W_N≤−εN for infinitely many N, (2) contradicts this lower probability along that subsequence for all large N. Jensen gives E log W_N≤log E W_N=0. Thus (3) proves the full limit in the second part of (1), not merely a subsequential limsup. All subsequent estimates are quenched on a fixed suitable tree.

## 3. Finding favorable finite patterns at logarithmic distance, without higher offspring moments

Let D be the offspring variable. We use two almost sure facts about any supercritical finite-mean GW law conditioned on survival.

(i) There is a deterministic a>1 such that eventually Z_l≥a^l almost surely on survival. To prove this, choose a fixed integer K with E[min(D,K)]>1. Couple the truncated offspring tree by keeping the first min(D,K) children independently at each vertex (any fixed genealogical ordering suffices). Its survival probability p_K>0. The original generation population Z_l tends to infinity almost surely on survival: when p_0>0, repeated visits to {1,...,M} would give uniformly positive conditional probability of extinction on the next generation, which is incompatible with survival by repeated stopping-time conditioning; when p_0=0, Z_l is nondecreasing and finite bounded population cannot persist forever since there is a positive probability of branching at least twice. Thus for any M, the probability that the original survives but no vertex at any level has a surviving truncated descendant tree is at most

    P(survival, Z_l≤M)+(1−p_K)^M

for every l, by conditioning on generation l before revealing descendants. Let l→∞ and M→∞ to get zero. Once a vertex with a surviving truncated subtree exists, the usual Kesten–Stigum theorem applies to its bounded offspring law (finite D log D), giving positive normalized limit on survival; by choosing a strictly between 1 and truncated mean, the original Z_l≥a^l eventually. This argument uses only standard finite-mean GW survival facts, not Kesten–Stigum for the full unbounded law.

(ii) There is a fixed C such that, eventually, every vertex up to generation l has at most exp(C(l+1)) children. Indeed E[Σ_{j=0}^l Z_j]≤C_m m^l, and the expected count of vertices at levels ≤l with D>exp(C(l+1)) is at most C_m m^l E D exp(−C(l+1)), using independence of a vertex's offspring from earlier generations and Markov's inequality. For C>log m+1 this is summable over l, so Borel–Cantelli applies even before conditioning. In particular following a prescribed path from the root to any vertex at depth l has walk probability at least exp(−C_T(l+1)²): each outward route step away from the root has probability 1/(m+D_v), at the root 1/D_o, and the preceding upper degree bound controls all such factors.

Suppose a family of finite rooted patterns of depth order L has probability at least exp(−C B^L) to occur as the undisclosed descendant tree of a given vertex, where 1<B<∞. Here specifying a pattern means prescribing positive-probability offspring values at its designated vertices, and leaving other descendants unspecified. Choose

    L_N=floor(log log N),  l_N=floor((log N)^c)

for N sufficiently large, with c>max(log B,1). On the event Z_{l_N}≥a^{l_N}, conditional on all ancestors, the patterns at vertices of level l_N are independent and hence

    P(Z_{l_N}≥a^{l_N}, no pattern at level l_N)
       ≤ exp(− a^{l_N} exp(−C B^{L_N})).

This is summable in N: its exponent magnitude grows at least exp(c' (log N)^c) eventually. By (i) and Borel–Cantelli, such a pattern is present at that level for all sufficiently large N on survival. A prescribed root-to-pattern route of length l_N+O(L_N) has probability exp(−o(N)) by (ii), uniformly over the selected occurrence, since (log N)^{2c}=o(N). The route and pattern choice can be made deterministically for the fixed tree and do not depend on polymer noise.

## 4. Offspring laws with leaves: prior canopy construction and critical extension

Suppose p_0>0. Since m>1 and one support point is zero, there exists an integer d>m with p_d>0. Prescribe a complete d-ary descendant tree of depth L, with all interior offspring equal d and all depth-L offspring equal zero. Its probability is p_d^{1+d+...+d^{L−1}} p_0^{d^L}≥exp(−C d^L). Section 3 applies, so for each sufficiently large N there is such a pattern rooted at depth l_N. Follow a prescribed route to one leaf of the pattern; let r_N=l_N+L_N denote route length and p_N its deterministic path probability, with p_N≥exp(−o(N)).

Start the remaining walk at that leaf and exclude paths that hit the pattern root. Until then its law matches exactly the λ=m biased walk in a finite rooted d-ary tree with reflecting leaf level (at leaves, only possible move is toward parent). By gambler's ruin for the birth-death radial chain, each excursion from the leaf level has probability q_L≤C(m/d)^L of hitting the pattern root before returning to the leaf level: step from relative level L to L−1 is deterministic, and interior inward/outward probabilities are m/(m+d), d/(m+d), so the formula is q_L=( (d/m)−1 )/( (d/m)^L−1 ) up to the harmless equivalent indexing, exactly obtained by the usual geometric scale function. For L≥2 the stated upper bound follows directly (for clarity, using distance from the leaf as coordinate i, start i=1, scale ratio d/m, hit L before 0 is ((d/m)−1)/((d/m)^L−1)). A sequence of N successful excursions (each at least one step) guarantees no hit of the pattern root in the first N steps. Markov conditioning on the leaf-level returns gives probability at least (1−q_L)^N≥exp(−C N(m/d)^L)=exp(−o(N)) for L=L_N→∞.

The walk restricted below the pattern root embeds as killed walk in the infinite d-ary canopy tree having the same bias m. Here 1<m<d, so the CSZ source Theorem6.6 applies and supplies β_2^{canopy}>0. For β sufficiently small, the unrestricted normalized canopy partition function from a leaf has uniformly bounded second moment, hence so does its sub-contribution from paths avoiding the height-L ancestor. The depth-L finite pattern leaf walk above has exactly that sub-contribution's law because all internal degrees and leaf exits match; noises are i.i.d. Both are killed on root hit. Canopy symmetry makes the bound independent of leaf or L (indeed the fixed leaf distribution is the same for any L). This uses the prior canopy theorem exactly as CSZ's Theorem6.1(iii) proof did in the strictly positive recurrent setting, with the present critical choice m itself as bias and 0<p_0. We do not claim that canopy argument is novel; the finite-mean-only favorable pattern search in Section 3 removes that proof's use of full offspring D log D.

Multiply the restricted tail contribution by deterministic route probability p_N and the normalized noise factor F_N on the route. Its expectation is p_N times subexponential survival probability above. E F_N=1, E F_N²=exp((Λ(2β)−2Λ(β))r_N)=exp(o(N)); it is independent of the remaining time-slab noise. Hence the construction satisfies (3).

## 5. No leaves: a uniformly balanced branching reference tree

Suppose p_0=0 and the offspring law is nonconstant. Choose support points integers 1≤d_-<m<d_+ with p_{d_-},p_{d_+}>0. Build an infinite deterministic spherically symmetric rooted tree whose vertices at generation j have exactly d_j children, with d_j∈{d_-,d_+} and

    0<c≤ B_j/m^j ≤ C<∞,  B_j=∏_{i=0}^{j−1} d_i, B_0=1.     (4)

This is elementary: for running logarithmic error S_j=Σ_{i<j}log(d_i/m), choose d_- if S_j≥0 and d_+ if S_j<0. Then S_j stays in [−log(m/d_-),log(d_+/m)]. For constant offspring law use d_j=m constant; the same proof below works (or use our simpler direct Bessel proof).

Consider the λ=m walk on this reference tree, so at generation j≥1 it has probabilities m/(m+d_j) inward and 1/(m+d_j) to each child. Its *radial* reflecting birth-death walk X on nonnegative integers is reversible with edge conductances

    c_j=B_{j+1}m^{-j}   between j and j+1, j≥0.

All c_j and masses π_j=c_{j−1}+c_j (π_0=c_0) are bounded above and below by positive constants, by (4). Transitions thus have uniform positive lower bound away from the reflecting boundary. Let h(0)=0 and h(j)=Σ_{i=0}^{j−1}c_i^{-1}. It is harmonic at every j≥1, strictly increasing and comparable to j. Use the same radial h(depth) to Doob-transform the reference tree walk killed at its root. It is harmonic there, and the transformed process Y stays at positive depths. Conditional on its radial path at each outward step, choose a uniform child label independently of other choices; inward steps delete the last label. The product of the numbers of children along any suffix of length r ending at generation y, starting at level y−r, is B_y/B_{y−r}≥c' m^r, by (4).

We establish a uniform L² phase for the transformed reference tree, by the following estimates on uniformly comparable one-dimensional conductances. This part is independent of motif search.

### 5.1 Uniform radial heat kernel upper bound

For the reflecting nearest-neighbor birth-death chain P on nonnegative integers, reversible π_j comparable to 1 and conductances comparable to 1 imply

    sup_{x,y≥0} P^n(x,y) ≤ C/√n, n≥1.                         (5)

A direct Nash proof handles periodicity. The chain P is self-adjoint on ℓ²(π) and is a contraction. P² is positive semidefinite and restricts to each parity class, with each adjacent distance-two edge conductance π_i P²(i,i+2) bounded below. Its Dirichlet form hence dominates the ordinary nearest-neighbor sum of squared differences on that parity half-line. For finitely supported f, telescope f(j)^2 along parity from j to infinity to get

    ||f||_∞² ≤ 2 (Σ f(j)²)^1/2 (Σ |f(j+2)−f(j)|²)^1/2.

This holds also for real/complex f by absolute values and triangle inequality; π comparability absorbs constants. As ||f||₂²≤||f||∞||f||₁, we get

    ||f||₂^6 ≤ C ⟨f,(I−P²)f⟩_π ||f||₁^4

on each parity class. Apply at f_t=(P²)^t 1_x/π_x, finite support, nonnegative and unit ℓ¹(π) norm. For u_t=||f_t||₂²,

    u_t−u_{t+1}=⟨f_t,(I−P^4)f_t⟩≥⟨f_t,(I−P²)f_t⟩≥c u_t³,

by spectral positivity of P². Therefore u_{t+1}^{−2}−u_t^{−2}≥2c if u_{t+1}>0, by the elementary inequality for the convex function z↦z^{-2}. Thus u_t≤C(t+1)^{-1/2} uniformly in x (initial u_0=1/π_x bounded). Cauchy–Schwarz and reversibility give P^{4t}(x,y)/π_y=⟨f_t^x,f_t^y⟩_π≤C(t+1)^{-1/2}; for opposite parity it is zero. General n by floor(n/4) and stochastic row convolution follows, giving (5).

### 5.2 Killed survival and kernel bounds

For a≥0 and y>a set τ_a=inf{n≥0:X_n=a}. For every n≥1,

    P_y(τ_a>n) ≤ C min(1,(y−a)/√n).                           (6)

Indeed the scale h(X_{n∧τ_a}) is a martingale until hitting a, with increments bounded above and with conditional variance bounded below at every nonabsorbed vertex (uniform positive conductances and transition lower bounds). If y−a≥R=ceil(√n), the estimate is trivial by choosing C≥1. Else put b=a+R. The chance to hit b before a is [h(y)−h(a)]/[h(b)−h(a)]≤C(y−a)/R by optional stopping on the finite interval. The expected exit duration is at most C(y−a)R: the nonnegative function

    g(j)=(h(j)−h(a))(h(b)−h(j))

vanishes at both endpoints and has conditional decrement E[g(X_{t+1})−g(X_t)|X_t=j] = − E[(h(X_{t+1})−h(j))²|X_t=j]≤−c for a<j<b. Stop and telescope to bound expected exit time by g(y)/c. Therefore probability of not hitting a by time n is at most probability of hitting b before a plus probability of interval exit time >n, yielding (6), with bounded small n handled directly.

Write p_n^a(x,y)=P_x(X_n=y,τ_a>n) for x,y>a. Killing preserves reversibility and the substochastic semigroup. Split time around n/2 (n≥2). From (5) and π comparability,

    p_n^a(x,y)
       = Σ_z p_floor(n/2)^a(x,z) p_ceil(n/2)^a(z,y)
       ≤ C/√n Σ_z p_ceil(n/2)^a(y,z)
       ≤ C (y−a)/n.                                          (7)

For n=1 the bound holds by increasing C. The sums are over positive states above a and the constants are uniform in a,x,y.

### 5.3 Uniform endpoint and drawup bounds after the transform

For the transformed chain Y at start x≥1 let D_n=Y_n−min_{0≤t≤n}Y_t. Fix integer k≥0. For a given y≥1 choose a=max(0,y−k−1). If x≤a the event {Y_n=y,D_n≤k} is impossible. Otherwise its probability is exactly h(y)/h(x) times p_n^a(x,y), by the pathwise Doob likelihood and the definition of drawup. Necessarily y≤x+k, giving h(y)/h(x)≤C(k+1). Moreover y−a≤k+1. Thus (7) implies

    sup_{x,y} P_x^h(Y_n=y,D_n≤k) ≤ C(k+1)^2/n.                (8)

To sum over y, use (8) for |y−x|≤R_n=A sqrt(n log(n+1)), so the contribution is ≤C(k+1)^2 sqrt(log(n+1))/√n. For remaining y, we may forget the drawup constraint under the original chain killed at zero except for retaining its likelihood upper bound h(y)/h(x)≤C(k+1). The stopped scale martingale h(X_{t∧τ_0}) has bounded increments, and |h(y)−h(x)|≥c|y−x|. Azuma–Hoeffding yields P_x(|X_n−x|>R_n, τ_0>n)≤2(n+1)^{-3} for sufficiently large fixed A; stopped scale martingale is valid because original walk is harmonic at states ≥1 and remains at zero after hitting. Therefore

    sup_x P_x^h(D_n≤k)
       ≤ C(k+1)^2 sqrt(log(n+1))/√n.                          (9)

### 5.4 L² bound for transformed tree labels

Given independent radial paths from the same vertex, equality of actual tree endpoints requires equal radial endpoints. For each path its suffix after the minimum depth consists of independent uniform child labels at the corresponding levels (take the surviving last outward crossing at each level), with fixed ancestor prefix. By (4), for endpoint depth y and drawups D,D', conditional collision probability is at most C m^{-max(D,D')} when endpoints have equal depth: expose the shorter suffix path, and the longer independently uniform suffix matches one specified label vector with probability at most the reciprocal of its number of possibilities. Independence and (8)–(9) give

    P^h(Y_n=Y'_n,D_n≤k,D'_n≤k)
       = Σ_y P_x^h(Y_n=y,D_n≤k)^2
       ≤ C(k+1)^4 n^{-3/2} sqrt(log(n+1)).

Using m^{-r}=(1−m^{-1})Σ_{k≥r}m^{-k}, the collision probability of the two tree walks is at most

    C n^{-3/2} sqrt(log(n+1)) Σ_{k≥0}m^{-k}(k+1)^4,

uniformly over every nonroot start vertex. In particular the total expected number of strictly positive-time collisions is bounded by a finite constant K. The ordered-time expansion and Markov property, exactly as in the regular-tree companion, yield E exp(η total collisions) ≤[1−(e^η−1)K]^{-1} whenever (e^η−1)K<1. The replica identity then bounds E[(W_M^h)^2] uniformly in M and start vertex for Λ(2β)−2Λ(β)<log(1+1/K). This interval starts at β=0 by continuity of Λ. No symmetry or ellipticity of the *actual random GW tree* was assumed; these estimates are for the specially constructed deterministic reference tree.

### 5.5 Long confinement in a growing finite strip costs subexponential probability

Let the reference radial P be killed outside {1,...,L}. The largest eigenvalue λ_L of its finite substochastic transition matrix satisfies

    λ_L ≥ 1−C/L²

by the Rayleigh principle in ℓ²(π) and a triangular taper f(j)=min(j,L+1−j)/(L+1) on j=1,...,L and zero outside: its squared mass ≥c L and its full-chain Dirichlet energy ≤C/L. The killed matrix is irreducible for L≥2, symmetric after reversible similarity, and has positive Perron eigenvector. The killed transformed kernel is conjugate by multiplication by h to the killed original matrix, hence has same λ_L and a positive eigenvector f_L normalized by max f_L=1. Its outward transition from i to i+1 inside strip is at least κ>0 independent of i,L (since h increasing and original outward transition uniformly bounded below). From the eigenvector equation λ_L f_L(i)≥κ f_L(i+1), and λ_L≤1, it follows that f_L(1)≥κ^{L−1}. Nonnegativity gives

    P_1^h(Y_t∈{1,...,L} for all 0≤t≤M)
       ≥ λ_L^M f_L(1) ≥ exp(−C M/L²−C L)                   (10)

for all large L. This argument does not require aperiodicity.

## 6. Transplanting the reference strip into the actual leafless GW tree

Prescribe in a descendant pattern at levels j=0,...,L inclusive the offspring d_j of Section 5; leave the offspring of the resulting level L+1 unconstrained. This specifies all transitions in relative strip 1,...,L of that pattern. By (4), total designated vertices is Σ_{j=0}^L B_j≤C m^L. Each prescribed offspring has probability at least min(p_{d_-},p_{d_+})>0 (or 1 in deterministic case), and independent offspring give pattern probability ≥exp(−C m^L). Section 3 supplies one such pattern at depth l_N for every large N, with L=L_N and B=m. Follow any prescribed path from root to a fixed child of the pattern root, at relative depth1. Route length r_N=l_N+1 and actual path probability p_N≥exp(−o(N)) by Section 3.

Let M=N−r_N. After route, restrict to paths staying entirely at relative depths 1,...,L. The original tree segment on this event is exactly the corresponding killed reference tree segment: each step probability inside is the same, and attempted exits kill the contribution. In the reference tree the Doob likelihood gives

    E_v^P[normalized tail noise product ; stay in strip]
       = h(1) E_v^{P^h}[normalized tail noise product /
                        h(depth(S_M)) ; stay in strip]
       ≥ [h(1)/h(L)] W_{M,L}^h(v),

where W_{M,L}^h is the transformed partition function restricted to strip survival. Both are interpreted in the same noise copies on the finite transplanted pattern; the future noise is independent of route slabs. The deterministic factor h(1)/h(L)≥c/L. Thus the nonnegative lower contribution

    Z_N = p_N F_N [h(1)/h(L)] W_{M,L}^h(v)

is bounded by the original W_N, with F_N the normalized noise weight of the prescribed route. Its mean, by (10), is at least

    p_N [h(1)/h(L)] exp(−C M/L²−CL) = exp(−o(N)).

Its second moment is bounded by E F_N² times the uniform transformed L² bound (Section 5.4), since p_N≤1 and h(1)/h(L)≤1; E F_N²=exp((Λ(2β)−2Λ(β))r_N)=exp(o(N)). Hence (3) holds. The proof for the root extends to any fixed x either by a deterministic finite route to the original root (and independent time shift) and repeating the sub-contribution argument, or by the starting-vertex invariance of pressure in CSZ Proposition1.8 for the limsup threshold. The direct route argument gives the full expected normalized limit at x with the same sublinear cost.

Combining Sections 4 and 6 gives positive very-strong threshold for all finite-mean critical GW trees, with or without leaves, and constant or nonconstant offspring. Combined with root-return strong disorder in the companion, this proves Theorem.

## 7. Attribution and scope

Primary CSZ arXiv:2010.09503 PDF retrieved directly: §1.1 Assumption1.1, §1.3 Proposition1.8, §6.1 Theorem6.1(iii) proof and §6.3 Theorem6.6; §7 item4 explicit open critical question. The leaf case extends their existing canopy motif/lower-tail method, so prior credit is essential, and the only extra aspects there are critical λ=m plus removal of full-law D log D and a uniform route-cost proof for unbounded offspring. The new positive-no-leaf mechanism is the balanced two-offspring spherically symmetric reference tree, its transformed radial joint drawup estimate and finite-strip transplant; the elementary Nash, gambler's ruin, Doob transform, Perron and replica methods themselves are standard. The explicit one-sided concentration proof avoids needing an unnecessary negative exponential moment.

Conventional direct exact-name/topic searches found no matching critical GW phase-separation theorem. The live repository search for CSZ title did not find an earlier packet before our new critical-bias program. The newer Junk–Lacoin coincidence theorems for directed polymers (arXiv:2402.02562, 2502.04113) and Cottini–Nitzschner separation work (arXiv:2510.24532) require exact careful prior-scope comparison; no novelty claim beyond provisional candidate. No claim of the first example of strong/nonvery-strong phase on general graphs; CSZ already had such examples. No claims about λ≠m beyond credited source results, critical \barβ_c boundary, or actual-tree weak disorder when β>0 (the h-transform weak-disorder phase is auxiliary and the actual critical walk is strongly disordered).