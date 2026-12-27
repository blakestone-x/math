# Anisotropic Ising metastability on the hypercube: exact weighted isoperimetry, all-field barrier, and generic-field critical orbit, prefactor and exponential law

Internally audited structural extension, December 27 2026. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. No claim of resolving a named new conjecture or of external review.

## 1. Source and model

Oliver Jovanovski, Metastability for the Ising Model on the Hypercube, J. Stat. Phys. (2017), arXiv:1508.07769, https://arxiv.org/pdf/1508.07769, proves the isotropic version, including explicit low-temperature barrier and prefactor, critical configuration classification, and unique metastable state. The source's energy difference Eq.(1.7) is exactly unweighted edge boundary minus h times cardinality, and its Eq.(1.3) is continuous-time single-spin Metropolis rate exp(−β[energy increase]_+). Its published Lemma1 (preprint Lemma7, printed p.4) proves the complete unweighted edge-isoperimetric equality classification by cube automorphisms of a binary initial segment. We use this classical/isotropic work explicitly. Its §5 (preprint pp.12–13) already proves absence of other metastable states using translated optimal prefixes and submodularity. We adapt this mechanism with a strict cross-edge term to handle unequal directional weights, for which coordinate permutations no longer preserve energy. No priority for this general mechanism or for basic capacity-star reduction is claimed.

Take ordinary binary cube Q_m, m≥1, N=2^m vertices, edge weights w_i>0 for edges differing in coordinate i, ordered w_1≥…≥w_m without loss. Let W=Σw_i. Label vertices x=0,...,N−1 with coordinate i the bit 2^{i−1}; coordinate1 has greatest weight and changes fastest. For A⊂Q_m let b_i(A) count edges in direction i with exactly one endpoint in A, e_i(A) count those with both endpoints, so b_i=|A|−2e_i. The spin energy relative to all-minus is
\[
 E_h(A)=\sum_i w_i b_i(A)-h|A|.
\]
We consider h≥0 for the exact energy barrier and h>0 for stable all-plus dynamics. Write I_s={0,...,s−1}. The model is a finite combinatorial spin system, not a physical device claim.

## 2. Exact directional majorization and every weighted optimizer

For all s∈{0,...,N} and all sorted positive weights,
\[
 \boxed{\min_{|A|=s}\sum_iw_i b_i(A)=L_m(s):=
 \sum_{i=1}^m w_i\, \min(s\bmod2^i,2^i-(s\bmod2^i)).}
\]
The canonical minimizing set I_s works simultaneously for every such sorted weight vector. More precisely, for every 1≤k≤m,
\[
 \sum_{i=1}^k e_i(A)\le \sum_{i=1}^k e_i(I_s).
\]
The bound for k is the sharp directional partial sum, not just total edge count.

All minimizing sets are exactly the orbit of I_s under bitwise-XOR translations and coordinate permutations within equal-weight groups. In particular with distinct weights only translations occur. If e_i=e_i(I_s) and m_{w,e} is the number of coordinates with weight w and directional internal count e, and m_w=Σ_e m_{w,e}, then for s≥1 their number is
\[
 \boxed{{\cal N}(s)=2^{m-v_2(s)}\,\frac{\prod_w m_w!}{\prod_{w,e}m_{w,e}!}.}
\]
Here v2 is the integer two-adic valuation, and s=N yields one as it should. For s=0 there is one optimizer.

Proof of sharp directional partial sums. Fix k. Partition vertices into 2^{m-k} fibers of the first k coordinates. Internal edges in these directions are the sum of the internal edges inside the fibers. Let f_k(a) be the unweighted maximum internal edge count on Q_k for a vertices, given by the classical binary initial segment formula f_k(a)=Σ_{x=0}^{a-1}popcount(x). For 0≤a,b≤M=2^k with a+b≤M,
\[
 f_k(a)+f_k(b)\le f_k(a+b).
\]
Indeed put independent maximizing sets in opposite halves of Q_{k+1}; their internal edge sum is a lower bound on f_{k+1}(a+b)=f_k(a+b), the latter equality being classical binary ordering. If a+b≥M, complement identity f_k(M-u)=f_k(M)−ku+f_k(u) and the preceding inequality on deficits u=M−a,v=M−b give
\[
 f_k(a)+f_k(b)\le f_k(M)+f_k(a+b-M).
\]
Repeatedly replace any two partially filled fibers by a full or empty fiber plus the remainder. This decreases the number of partial fibers until at most one remains, never decreases the sum of maxima, and preserves total size. Thus the optimal packing is as many full fibers as possible plus one remainder. I_s realizes this partition simultaneously for every k, with the remainder its own binary initial segment. This proves the directional partial inequalities. Abel summation of Σ_i w_i e_i via nonnegative increments w_k−w_{k+1}, w_{m+1}=0, proves weighted optimality.

For I_s, with i-bit period 2^i, each complete period contributes zero boundary in direction i; an incomplete prefix of length r gives min(r,2^i−r) crossing pairs. This proves the exact formula.

Proof of complete optimizer orbit. Because w_m>0, equality in the weighted sum forces equality in the unweighted total internal-edge bound (term k=m with strictly positive coefficient). Invoke the published Jovanovski Lemma1 (preprint Lemma7): every such set is an isometric image of I_s under arbitrary coordinate permutation and bit flips. So its e-vector is a permutation of the canonical directional vector. That vector is nonincreasing in i, as is seen directly from the incomplete-period formula. Rearrangement equality implies that, after sorting the e counts within each equal-weight group, it agrees with the canonical vector: otherwise there is an inverted pair with strictly different weights and strictly opposite counts; exchanging gives a strictly larger weighted internal sum. Sorting within weight groups is an allowed energy-preserving permutation.

It remains to show that any permutation preserving all canonical e counts preserves I_s itself, rather than possibly giving new optimizers. Adjacent counts e_i=e_{i+1} precisely when r=s mod 2^{i+1} belongs to [0,2^{i−1}] or [3·2^{i−1},2^{i+1}]. This follows by counting bit ones in successive quarter-blocks: the difference e_i−e_{i+1} is positive only in the middle two quarters. In either equality range, swapping bits i,i+1 preserves the initial segment: in the first range the two mixed quadrants are both absent and in the last both present, while the equal-bit quadrants are unaffected. The equal-count blocks are intervals, and all permutations within them are generated by these adjacent swaps. This proves the preservation assertion and hence the full orbit.

For the orbit cardinality, the weight-preserving permutation group has size ∏m_w!, and a permutation preserves I_s if and only if it also preserves e counts (necessity by direction counts; sufficiency just proved). Its size is ∏m_{w,e}!. Translations preserving I_s form exactly the group on the first r=v2(s) bits: those fibers are full; on the quotient by them I_s has odd cardinality, and any nonzero XOR translation is fixed-point free and hence cannot preserve an odd-sized set. A combined permutation and translation stabilizing I_s must preserve its e-vector; the permutation alone then preserves it, so the translation must do so as well. Orbit-stabilizer on this semidirect product gives the displayed count.

## 3. Exact communication height, all fields including degeneracy

Define
\[
 M_j(a)=\max_{0\le s\le2^j}[L_j(s)-a s],\qquad a\ge0,
\]
where L_j uses weights w_1,...,w_j; M_0(a)=0. For any h≥0 the communication barrier from empty to full in the entire configuration graph is exactly M_m(h): every single-flip path must visit every intermediate cardinality, while the canonical nested path I_0,I_1,...,I_N attains the minimum energy at every size. Put h_m=h and descend h_{j-1}=|h_j-w_j|. Then the exact closed recursion is
\[
 \boxed{M_m(h)=\sum_{j=1}^m 2^{j-1}(w_j-h_j)_+.}
\]
It needs only O(m) arithmetic and comparisons, even though the state space has 2^{2^m} configurations.

All maximizing cardinalities are given by the following upward recursion. Start at dimension zero with S_0(a)={0} for a>0 and {0,1} for a=0 (one vertex, zero boundary). At level j write a=h_j, M=2^{j-1}, and child set S=S_{j-1}(|a−w_j|). If a≥w_j form T=S; if a<w_j form T={M−s:s∈S}. Return T if a>0 and T∪{2M−s:s∈T} if a=0. Thus the recursion includes all ties and endpoints. In particular when h>W the only maximizing size is0 and barrier0; at h=W sizes0 and1 give barrier0 and all others are smaller. Negative fields exchange roles of spins and are not needed.

To verify recurrence, L_j is symmetric under s↔2^j−s. For a≥0 the lower half contains a maximizer, and if a>0 every upper-half point except midpoint is strictly worse than its reflected lower-half point. On 0≤s≤M,
\[
 L_j(s)-a s=L_{j-1}(s)-(a-w_j)s.
\]
If a≥w_j this is the child's problem. For a<w_j reflect s↔M−s within the child, using its symmetry, to add M(w_j−a) and obtain field w_j−a. This proves both recurrence and its maximizing-set version. No smoothness/genericity assumed here.

## 4. Generic-field exact metastable dynamics

For the exact dynamical prefactor assume 0<h<W and impose the following finite-exception genericity condition: for configurations A,B with different cardinalities, E_h(A)≠E_h(B). Equivalently exclude the finite ratios of weighted boundary differences to cardinality differences. For every fixed positive weight vector (including repeated weights) all but finitely many h obey this. This also ensures no nonempty set has energy zero. Let Γ=M_m(h)>0 and s* its unique maximizing cardinality. It is odd: at any positive even s<N the increments of the profile L_m(s)−hs from s−1 to s and from s to s+1 obey first≤second. Indeed the canonical marginal at adding x equals W−h−2 Σ_{i:bit_i(x)=1}w_i, since precisely the lower-bit neighbors are already inside. Passing x=s−1 to x=s carries through at least one one-bit to a higher bit whose weight is no larger than the sum of removed lower weights. A strict local maximum at an even s is therefore impossible. Neither endpoint maximizes since E(I_1)=W−h>0 and E(I_N)=−hN<0. Every configuration of energy Γ is therefore an optimizer of cardinality s*, and forms exactly the critical orbit
\[
 {\cal C}=\{g I_{s^*}:g\text{ weight-preserving cube automorphism}\},
 \quad C_* = |{\cal C}|={\cal N}(s^*).
\]

Write A_*=I_{s^*} and define
\[
 d_-=\#\{x\in A_*: E(A_*\setminus\{x\})<\Gamma\},\quad
 d_+=\#\{y\notin A_*: E(A_*\cup\{y\})<\Gamma\}.
\]
Both are positive by the adjacent canonical path and are constant across the whole orbit by symmetry. They are computable without enumerating N vertices, as below. Consider continuous-time rates rβ(A,B)=exp(−β[E(B)−E(A)]_+) for single-spin flips, zero otherwise. This is precisely the source's rate normalization, with each possible spin flip its own clock. Let τ be the first time from empty to full. Then
\[
 \boxed{\mathbb E_{\emptyset}\tau=
  \frac{d_-+d_+}{C_*d_-d_+}\,e^{\beta\Gamma}(1+o(1)),
 \qquad \frac{\tau}{\mathbb E_\emptyset\tau}\ \Rightarrow\ {\rm Exp}(1).}
\]
The empty configuration is uniquely metastable in the usual maximal-stability-level sense. The successful excursion from empty (one that hits full before returning empty) visits precisely one critical configuration with probability tending to one, and its critical configuration is asymptotically uniform on the orbit. All of these statements are at fixed m, weights and field, as β→∞. No assertion of this prefactor at the nongeneric exceptional fields, nor of simultaneous low-temperature and large-m limits.

## 5. Lower-energy neighbors, critical network and prefactor

Use the exact weighted cut submodularity identity
\[
 E(A)+E(B)-E(A\cap B)-E(A\cup B)
 =2 w(E_{\rm cube}(A\setminus B,B\setminus A))\ge0.
\]
Equivalently the one-point marginal E(A+x)−E(A) is nonincreasing in A not containing x.

Every critical configuration C is a member of a weight-preserving image of the canonical nested optimal path, and all other sizes along it have energy strictly below Γ. For a lower-energy removal neighbor B=C−x, the marginal at C−x of adding x is positive. Delete x from every canonical prefix up to C. Whenever x was present, the marginal of adding it to the earlier prefix with x deleted is at least this positive number, so the modified energy is smaller than the original; before x appears the energy is unchanged. These prefixes form a valid path (repetitions omitted) entirely below Γ up to B, from empty. For a lower-energy addition neighbor C+y, the marginal of y at C is negative. Add y to every canonical superset from C onward; until y appears in the original path its marginal is even smaller, so this path leads to full entirely below Γ. The special endpoint energies at the modified critical prefix are strictly below by hypothesis. Thus every downstairs removal neighbor lies in the empty component of the sublevel graph E<Γ and every downstairs addition neighbor in the full component. Those components are distinct by the definition of communication height.

Work with unnormalized reversible measure exp(−βE(A)) and conductances cβ(A,B)=exp(−β max(E(A),E(B))) on flip edges. Denote by Kβ the corresponding total electrical conductance from empty to full (Dirichlet capacity with no normalizing partition function). In the graph of conductances multiplied by exp(βΓ), the edges with both energies below Γ have conductances tending to infinity, those with at least one above Γ tend to zero, and those with maximum equal Γ have weight one. The finite-network limit contracts the E<Γ components, deletes above-barrier connections, and retains the critical edges of conductance1. This follows directly from the Dirichlet minimum with potentials in [0,1]: a test constant on contracted components bounds the rescaled energy, every limit minimizer has equal potential along infinite edges, and finite-edge lower/upper limits give the contracted minimum. Since all level-Γ states have equal size, no two are flip-adjacent. By the preceding step each critical vertex has d_- edges to the empty component and d_+ edges to the full component and no edges to any other surviving component; any other subcritical components are disconnected in this limit. Each is an independent star with minimizer potential d_-/(d_-+d_+) and conductance d_-d_+/(d_-+d_+). Therefore
\[
 e^{\beta\Gamma}K_\beta\longrightarrow C_*d_-d_+/(d_-+d_+).
\]

## 6. Strict absence of traps, stationary potential estimate, exponential crossover

Here we adapt Jovanovski §5's prior translated-optimal-prefix idea. The needed strict improvement does not assume the freedom to permute directions when choosing a boundary edge.

Let s0 be the first positive size whose canonical energy is negative; exists since full has negative energy; all nonempty smaller sizes have strictly positive energy by genericity and optimality. Write Γ0=max_{t≤s0} E(I_t)≤Γ and positive since E(I_1)>0. For any nonempty proper B choose a vertex x outside B adjacent to B; exists by connectedness. Translate the canonical prefixes by x so the first added vertex is x, and call them A_t. Follow the monotone path B∪A_t, t=0,...,s0, skipping repetitions. Every intersection C_t=B∩A_t misses x, so |C_t|<s0; if nonempty then E(C_t)>0. If empty and t≥1, the fixed edge from x to B belongs to the cross term of the submodularity identity, with weight at least w_m. Thus for every t≥1
\[
 E(B\cup A_t)-E(B)
 =E(A_t)-E(C_t)-2w(E_{\rm cube}(A_t\setminus B,B\setminus A_t))
 \le E(A_t)-\delta,
\]
with one fixed δ>0 independent of B,t: take the minimum of Γ0/2, 2w_m and the finite positive energies of nonempty sets of cardinality<s0 (omit an empty list if necessary). Full equality with Γ0 is impossible. At t=s0 the right side is negative. The path reaches a larger set of strictly lower energy with maximum elevation at most Γ0−δ≤Γ−δ, including t=0 since δ≤Γ0/2. Repeat from each larger nonfull set and terminate in full after finitely many additions. Thus every nonempty B≠full has a path to full with height at most E(B)+Γ0−δ. This proof is valid even when B has negative energy.

In fact Γ0=Γ: otherwise the canonical path from empty to its first negative set followed by the just constructed lower-energy extensions would reach full with maximum strictly below Γ, contradiction. So the empty state's stability level (minimal height to any strictly lower energy) is Γ, because any lower-energy set has size≥s0 and every path must cross all earlier sizes. All others have stability ≤Γ−δ by above, proving unique metastability. The full set is the unique global minimum because E(A)≥−h|A|>−hN for proper A.

Let Hβ(B)=P_B(hit empty before full), with Hβ(empty)=1,Hβ(full)=0. Currents cβ(U,V)(Hβ(U)−Hβ(V)) have magnitude at most Kβ. Indeed take any voltage threshold strictly between the endpoint voltages; all edges leaving its superlevel set have nonnegative current, and their total equals Kβ by harmonicity. Along a path from B to full of elevation≤E(B)+Γ−δ, sum absolute voltage drops and use its at-most-N length to obtain
\[
 H_\beta(B)\le K_\beta N e^{\beta(E(B)+\Gamma-\delta)}.
\]
Consequently, for every nonempty B, e^{−βE(B)}Hβ(B)=O(e^{−βδ}) by the capacity limit. The exact potential-theoretic mean identity in finite CTMC with unnormalized reversible measure is
\[
 \mathbb E_\emptyset\tau=K_\beta^{-1}\sum_{B}e^{-\beta E(B)}H_\beta(B).
\]
For clarity this follows from the charge Green equation: expected occupation at any B before full starting empty divided by reversible weight equals Kβ^{-1}Hβ(B), by reversibility and uniqueness of the discrete Poisson solution with a unit source at empty. Sum over B. The empty term is 1 and all finitely many other terms vanish, proving the exact prefactor.

For the exponential law no abstract metastability theorem or additional moment control is required. Each attempted excursion starts with an independent exponential holding time at empty of rate qβ=Σ_{B~empty}rβ(empty,B); the outgoing neighbor and subsequent excursion until return or full are independent of that holding time. Attempts renew by strong Markov, with success probability pβ=Kβ/qβ by the standard hitting-probability capacity identity (also immediate from equilibrium current at empty). The number of attempts including successful one is geometric, independent of the holding times. The total time H_wait spent at empty until first hitting full is therefore exactly exponential of rate qβpβ=Kβ (Laplace transform of a geometric sum). Its expectation is 1/Kβ. The remaining occupation time τ−H_wait≥0 has expectation o(1/Kβ) by the mean result, hence Kβ(τ−H_wait)→0 in probability by Markov. This proves the exponential law, including regimes where success per excursion does not tend to zero.

For completeness, conditional on a successful excursion, visiting any energy>Γ is negligible: the expected number of visits to states at a specified strictly higher energy before return or full is bounded by their incident total unnormalized conductance divided by qβ, using the renewal-cycle Green/occupation identity (killing at the first return to empty; the expected occupation of B per such attempt is at most e^{−βE(B)}/qβ by the reversible Green equation or stationary regeneration). Multiplying by its exit rate gives the same edge bound. Thus the conditional probability of entering any higher state is O(e^{−βε}) after division by pβ~const e^{−βΓ}/qβ. The probability of hitting a critical vertex on an attempt before return is at most C e^{−βΓ}/qβ by the same incoming edge bound, hence O(pβ). Once first hitting a critical vertex, higher-energy moves have vanishing probability, and leaving toward any lower removal neighbor in the empty component has probability of subsequent success before returning empty tending uniformly to zero: there is a finite path within E<Γ to empty, so its voltage difference from 1 is at most Kβ times the summed path resistances, exponentially vanishing. Conditioning on the successful attempt is legitimate because probability of first critical hit is O(pβ), as above. Similarly after exiting toward lower addition neighbor the chance of hitting critical again before full is negligible: conductance from full component to the critical set is O(e^{−βΓ}) by cutting its incident critical/high-level edges, and path to full strictly below Γ bounds the voltage for the hitting probability of this set. Alternatively apply the same bound on hitting any level≥Γ before full with this level set as electrode. Hence exactly one critical-vertex visit on a successful excursion with high probability. Its location is uniform conditional on such an event by invariance under the transitive weight-preserving automorphism group of the orbit, which also fixes both empty and full. This is the stated critical-droplet passage law.

## 7. Explicit polynomial computation of d_- and d_+

Let s=s*, binary digits σ_i. For any integer vertex x let J(x)=Σ_i w_i 1_{(x XOR 2^{i−1})<s}, the weight of its neighbors inside I_s. A removal x<s lowers energy iff 2J(x)<W−h, an addition x≥s lowers energy iff 2J(x)>W−h; equality excluded by genericity. Let P_j=Σ_{i>j,σ_i=1} w_i, L_j^-=Σ_{i<j}w_i, r_j=s mod2^{j−1}, m_j=2^{j−1}. For x<s group vertices by the most significant bit j where they differ from s; this requires σ_j=1. The block has m_j elements. For r_j of them J=P_j+L_j^-+w_j and for m_j−r_j of them J=P_j+L_j^-: lower bits always stay inside, higher bits flip inside exactly when σ_i=1, and flipping bit j enters inside just when the lower suffix is <r_j. For x>s use the same decomposition requiring σ_j=0; J=P_j+w_j for r_j and P_j for m_j−r_j. The remaining x=s has J=Σ_{σ_i=1}w_i. Thus each d count is a sum of at most 2m+1 explicit multiplicities selected by the threshold above. All parameters in the prefactor are polynomial arithmetic in m, including factorial orbit formula, rather than exponential configuration enumeration. This also proves the validity of these counts even when weights tie.

## 8. Exact finite replay and prior boundary

Supplementary checker enumerates *every* set of Q_m, m=1,...,4, for equal weights, strictly descending integer weights, and two-group weights; compares actual directional-weight boundary minima and exact full orbit counts at every size. It then takes representative rational fields with denominator67 chosen to avoid all inter-cardinality ties (67>N), verifies barrier and critical size, all critical neighbors' subcritical component membership by breadth-first search, exact d_± block formula, and explicit strict lower-energy union path from every nonempty proper state. The exact bounded-integer run passes 197436 set/weight cases, 48 field cases, 776 critical sets and 789648 descent paths. Checker separately saved.

Prior source arXiv1508.07769 is isotropic; published 2017 Lemma1, preprint Lemma7, and §5 prior methods explicitly credited, basic Harper unweighted binary order, submodularity, electrical network reduction all known. Source also already gives isotropic prefactor and exponential-type metastability results, so no such first claim. Conventional searches for anisotropic/coordinate-direction weighted hypercube Ising metastability, weighted edge-isoperimetry plus lex, and modern anisotropic surveys surfaced isotropic Jovanovski, anisotropic square-lattice/torus models, and different biased-vertex-weight edge inequalities, not this full directional-weight formula and accompanying exact generic prefactor. Current repo exact source ID 1508.07769 returned zero. This is a structural extension and transparent derivation using prior ingredients, not a claim of settling a published anisotropic conjecture. No priority guarantee.
