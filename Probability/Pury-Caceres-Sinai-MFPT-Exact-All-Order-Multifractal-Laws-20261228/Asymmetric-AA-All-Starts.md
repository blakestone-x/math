# Two-absorbing quenched MFPT: arbitrary disorder and starting point, an exact equal-Cramér-tilt phase

Two independent mathematical/source audits passed. Distinct generalization of the symmetric two-absorbing model; historical priority and external review remain provisional. No first generic random-walk-in-random-environment or dynamical first-passage claim.

## 1. Source and scope

Pury–Cáceres, *Multifractal spectra of mean first-passage-time distributions in disordered chains*, PRE 67, 061106 (2003), arXiv:cond-mat/0305178, https://arxiv.org/pdf/cond-mat/0305178, Eq.(2) first gives an exact quenched MFPT in a finite interval with two absorbing boundaries and arbitrary start. The subsequent computational examples fix the center and symmetric two-point Sinai law, with a separately globally biased weak-disorder example. Earlier MFPT multifractal studies Murthy–Rajasekar–Kehr J.Phys.A27 L107 (1994), Murthy–Kehr–Giacometti PRE53 444 (1996), Murthy–Giacometti–Kehr Physica A224 232 (1996) are mandatory priors. The 1996 author institution records https://iris.unive.it/handle/10278/35888 and https://iris.unive.it/handle/10278/19590 give abstracts (analytical fractal dimension and finite-size multiscaling respectively), not open full articles. Periodic Sinai/fractional Brownian diffusion-coefficient moment saddle scale is prior in Dean–Gupta–Oshanin–Rosso–Schehr arXiv1406.2612, with related Dean–Iorio–Marinari–Oshanin arXiv1607.00058; those observables involve full potential span, not the two-boundary quenched MFPT. Classical iid random-walk Cramér tilting, exponential Chernoff, cyclic permutation persistence and Berry–Esseen are prior tools.

This extends the separately frozen RA 14480B and AA 14418B companions: these give general RA positive and centered inverse moments, and symmetric-law centered-start AA positive half tilt and centered negative saddle. Their source and priority review is inherited, not another claimed first of those cases. The new feature is an exact equal-height crossing of the log-mgf for arbitrary iid law and arbitrary drift, governing all positive moments uniformly over every starting vertex even at the last transient site next to an absorber. Negative moments in the centered case are handled for every asymmetric as well as symmetric law and broad aspect-ratio sequences specified below.

Specialty current live WRS13,749 exact source 0305178, 'Sinai first passage', 'Sinai multifractal', 'Pury Caceres', 'drawup negative moment' all zero; Diderot330 'Sinai' zero. Further conventional searches for finite interval two absorbing boundaries, asymmetric random environment, disorder moments, Cramér tilt and annealed MFPT give earlier MFPT sources and actual random-particle passage-time/RWRE results, not the exact crossed-mgf phase below. Redner et al. *First-passage on disordered intervals* addresses trajectory first-passage distributions including bimodality, a distinct observable; not claimed novel here. Full older literature not exhaustive; priority provisional.

## 2. Statement

Transient integer sites are −a,...,b, with absorbing positions −a−1 and b+1, start 0, where a,b≥0 integer may individually vary arbitrarily as n=a+b→∞ (the total transient number is n+1). At each transient site, iid rate pairs (p_i,q_i) obey deterministic 0<c≤p_i,q_i≤C<∞. Put X=log(q/p), Φ(t)=log E exp(tX), and T_{a,b} the quenched **expected** exit time, not a random sample particle exit time.

For a nondegenerate increment law define, for each positive real r,
  J(r)=0                         if min(Φ(r),Φ(−r))≤0;
       Φ(β_r)=Φ(β_r−r)>0         otherwise,
where in the second case β_r is the unique point in (0,r) satisfying that equality. Strict convexity and monotone difference ensure existence and uniqueness. For deterministic X define J(r)=0 (which agrees with the first case in its domain).

**Theorem A (all positive orders and all starts).** For every fixed r>0,
  log E T_{a,b}^r = (a+b) J(r) + O_r(log(a+b+2)).                (1)
The implied constants can depend on the fixed rate-pair law and r, but are uniform in all a,b, including zeros. For symmetric centered increments the crossing is β_r=r/2, giving the known half-tilt companion prefactor now for every starting location. More generally, for every nondegenerate centered law J(r)>0 for all r>0. For nonzero drift, J(r)=0 up to and including the positive zero of Φ on the opposite-sign axis (if one exists), and positive beyond it. If the zero does not exist then J(r)=0 for every r>0. This is an exact critical positive-moment boundary; no claim on the power-law prefactor inside J=0.

**Theorem B (negative orders).** If E X=0 and σ²=Var X>0, set m=min(a,b). For every fixed p>0 and every arm sequence with m→∞ and log(a+b+2)=o(m^{1/3}),
  log E T_{a,b}^{−p}
    = −3(π²σ²p²/32)^{1/3} m^{1/3}+o(m^{1/3}).                   (2)
In particular any fixed positive limiting fraction of starting site between endpoints works (and no exact symmetry assumption on the law). This includes all polynomially varying aspect ratios with diverging shorter length. For E X≠0, all arbitrary starts have log E T^{−p}=O_p(log(n+2)); no stretched-exponential order in that case. If X≡0, then uniformly over all environments T_{a,b} is between fixed positive multiples of (a+1)(b+1), and thus negative moments have that exact polynomial order. No centered claim at extremely unequal arms with bounded m or log n comparable to or larger than m^{1/3}.

## 3. Sample path reduction

We reconstruct the prior electrical formula for unequal arms. Let edge potentials V_j, −a−1≤j≤b, satisfy V_0=0 and V_i−V_{i−1}=X_i at each transient i. Edge resistance e^{V_j}; reversible weight e^{−V_i}/p_i. For absorbing endpoints l=−a−1,r_*=b+1, put R(x,y)=∑_{j=x}^{y−1}e^{V_j}. The conductance Green inverse is
  G(0,i)=R(l,min(0,i)) R(max(0,i),r_*)/R(l,r_*).
It solves the unit point-source conductance Poisson equation since the kernel is linear in resistance coordinate on either side and unit flux jump. Therefore
  T_{a,b}=∑_{i=−a}^{b} (e^{−V_i}/p_i) G(0,i).

Define outward paths U_k=V_{−k}, k=0,...,a, and W_k=V_k, k=0,...,b. They are independent, with independent increments −X and X respectively, because U uses X_0,...,X_{−a+1} and W uses X_1,...,X_b. The left edge range has one further bounded increment V_{−a−1}−V_{−a}; when a=0 it just consists of V_{−1}, within bounded distance of V_0=0. Define A=max U_k, B=max W_k and D_U,D_W their ordered drawups including zero. As in the base AA proof,
  H=max{D_W−(B−A)_+, D_U−(A−B)_+} ≥ min(A,B) ≥0,
  |log T_{a,b}−H|≤C_1 log(n+2).                                 (3)
Indeed logarithms of all positive resistance sums differ from maxima by at most log(n+2); left maxima omit one endpoint and include another at bounded distance, even when one arm empty. For site k≥0 the branch maximizes W_j−W_k over k≤j≤b with the common shift A−max(A,B). For site −k≤0 the analogous U segment starts at its next edge, differing by at most one bounded increment. Sum over all sites adds O(log(n+2)); rates p_i bounded. At zero both branch expressions approximate the same contribution. This explains uniformity even for extreme starting positions. Also T≥1/(2C) since a trajectory from a transient starting position must make at least one jump, and the first holding rate is≤2C. This lower bound is enough for zero extensive moment rates.

## 4. Positive upper bound and phase

For a generic right branch, for indices i≤j in the W path,
  W_j−W_i−(B−A)_+ ≤ min(W_j−W_i,A−W_i).
For each β∈[0,r],
  r min(Y,Z)≤βY+(r−β)Z.
Taking A=max_k U_k, summing possible i,j,k, factor iid disjoint path increments. Thus each expected exponential upper term is
  exp[(j−i)Φ(β)+(i+k)Φ(β−r)].
For the left branch interchange U,W and use coefficients r−β for its downstream increment and β for the other-arm term. Each expected exponential is then exp[(j−i)Φ(β−r)+(i+k)Φ(β)], with left/right index ranges swapped. The total number of terms is at most 2(n+1)^3. In every term the exponent lengths sum to j+k≤a+b=n.

If both Φ(r),Φ(−r)>0, the unique crossing β has positive common value v=J(r): strict convexity forces f(β)=Φ(β)−Φ(β−r) strictly increasing, with opposite-sign endpoint values, and if common value nonpositive both sides of 0 would be nonpositive, contradicting strict convexity at zero. Therefore every term≤exp(nv). If Φ(−r)≤0 choose β=0: both Φ(β)=0, Φ(β−r)≤0 and all terms≤1. If Φ(r)≤0 use β=r similarly. Deterministic laws obey one of these. By (3),
  log E T^r ≤ n J(r)+O(log(n+2)).
In the J=0 case T≥1/(2C) gives exact matching logarithmic error. For centered nondegenerate laws Φ(±r)>0 by Jensen strict. If mean μ>0, Φ(r)>0 and opposite Φ(−r) initially negative; strict convexity yields at most one positive-r root other than zero, then positive beyond. The μ<0 case mirrors this. If X has both signs and μ≠0 the root exists by exponential growth on the opposite-sign axis; if X has no opposite-sign atom/support then not. No claim of ballistic trajectory regime from this moment threshold.

## 5. Sharp positive lower with arbitrary arm sizes

Assume v>0 and write β=β_r, s_+=Φ′(β)>0 and s_−=−Φ′(β−r)>0. Their strict signs follow because Φ(0)=0<v, and convexity bounds slopes beyond the secants to zero. Choose the orientation with b s_+≥a s_−; if this fails, mirror the environment X↦−X, a↔b, β↦r−β, so the swapped inequality holds, retaining the same v. Thus it is enough to prove under b s_+≥a s_−. Let
  i=floor[(b s_+−a s_−)/(s_++s_−)], 0≤i≤b.
Under a new product tilted law Q, the first i right increments have tilt β−r relative to X, the remaining b−i right increments tilt β, and all a left outward increments −X have tilt r−β relative to −X. They remain independent. Their tilted means are −s_−, s_+, and s_−, respectively; all variances are fixed strictly positive, bounded and finite because the original law is nondegenerate and bounded and tilts are finite (if a block has zero length it simply contributes nothing). Consequently
  E_Q W_b = (b−i)s_+−i s_−,
  E_Q U_a = a s_−,
and their difference lies in [0,s_++s_−). The variable Y=W_b−U_a is a sum of n independent bounded variables with total variance between positive constants times n. The uniform Berry–Esseen inequality for independent not necessarily identical summands gives error O(n^{-1/2}) because their centered third absolute moments are bounded while total variance ≍n. Since the mean Y is bounded,
  Q(|Y|≤log(n+2))≥c_2 log(n+2)/√n                         (4)
for all sufficiently large n, uniformly in a,b. Compare the normal central interval probability before subtracting the CDF errors. No lattice assumption or local CLT is needed.

We also need to control the possible global maximum of W before its terminal time. On Q the initial i increments of W have negative mean −s_−. Their random-walk maximum above zero has a uniformly exponential tail: for some t>0 their one-step E_Q e^{tX}<1, giving supermartingale exp(t partial sum). For the last b−i positive-mean increments, reverse their order and negate them: the quantities W_k−W_b for i≤k≤b form another negative-drift walk with the same uniform exponential maximum tail. For the U path, exp(−t' U_k) is a supermartingale for small t'>0 since outward increments have positive drift. In particular Q(U_a<−x)≤e^{−t'x} uniformly (a=0 trivial). Choose a constant C_3 large enough that with probability at least 1−O(n^{-2}) all three statements hold:
  max_{0≤k≤i}W_k≤C_3 log(n+2),
  max_{i≤k≤b}(W_k−W_b)≤C_3 log(n+2),
  U_a≥−C_3 log(n+2).
The constants depend only on the three fixed tilted laws. Intersect with (4); on that intersection W_b≥U_a−log(n+2)≥−(C_3+1)log(n+2). Hence B−W_b≤(2C_3+1)log(n+2). The intersection has Q-probability at least a constant times log(n+2)/√n for all large n. This does not require independence between endpoint and maximum events.

On every path D_W≥W_b−W_i and A≥U_a. Since (B−A)_+≤(W_b−U_a)_++(B−W_b), we have
  H≥min(W_b,U_a)−W_i−(B−W_b)
    = min(W_b−W_i,U_a−W_i)−(B−W_b).                         (5)
Now compute the original-law Radon–Nikodym derivative on all X increments included in U,W:
  log(dP/dQ)
    = n v − β(W_b−W_i) − (r−β)(U_a−W_i).
There may be unused other rate-pair variables (e.g. left external edge increment). Leave their conditional laws unchanged; (3) is uniform, and for H only the U,W increments matter. The log density formula thus needs no independence between p and X within a site. On the intersection above, multiply exp(rH) by this density. Since r min(x,y)−βx−(r−β)y≥−r|x−y|, (5) yields
  e^{rH}(dP/dQ)≥exp[n v−C_4 log(n+2)].
Integrate over Q on that intersection. Its probability is polynomially bounded below, proving log E e^{rH}≥ n v−O(log(n+2)). By (3) this gives (1). The proof also covers a=0 or b=0 exactly: at least one block exists because n grows, endpoints of missing arm equal zero, all our tilted variances and endpoint comparisons stay uniform. The case initial i=0 or last block empty is simply interpreted as a degenerate zero-length sum. No ad hoc start-in-bulk assumption.

This shows why the equal value rather than symmetric half tilt governs arbitrary disorder. Under the favorable tilted environment one long arm first runs toward a potential valley and subsequently climbs, meeting the other arm endpoint, which balances the two competing barrier heights.

## 6. Negative orders for centered changing aspect ratios

Assume E X=0, σ²>0. The RA reflected random-walk lemma (exact prior companion) applies independently to increments X and −X:
  for h→∞, h=o(√m),
  (h²/m) log P(D_m≤h)→−c0, c0=π²σ²/8.
This finite iid statement follows by Lipschitz Skorokhod reflection, h² fixed-duration Donsker blocks, monotone starting states, and mixed Neumann/Dirichlet Brownian survival eigenvalue; see that proof. It uses no symmetry and does not presume the two arm drawup distributions equal.

For any path H≥D_W if B≤A and H≥D_U if A≤B. Thus
  P(H≤h)≤P(D_W≤h)+P(D_U≤h).
Each arm has length≥m, so its survival probability is at most the corresponding length-m prefix survival probability. For h=z m^{1/3}, z>0, this gives limsup m^{-1/3} log P(H≤h)≤−c0/z².

For matching lower, choose shorter arm of length m, say W after a mirror if needed, and demand D_W≤(1−δ)h, δ∈(0,1). Demand simultaneously the longer U path stay nonnegative throughout. Then B≤D_W and D_U≤A. If A≥B, the branches respectively bound by D_W,B. If A≤B, they bound by D_W,A≤B. Hence H≤(1−δ)h in either case. This also holds if tied arm lengths. Independence gives product probability. For an iid centered nondegenerate sum S_k, the weak nonnegative persistence probability on a length k path is at least P(S_k≥0)/k (k≥1): for any deterministic sequence with total≥0, at least one cyclic shift beginning just after a location of minimal partial sum has all partial sums≥0. The iid law is invariant under the k cyclic rotations, so sum indicators over rotations and take expectations. CLT ensures P(S_k≥0)≥c for all large k (could also use any k with appropriate fixed positive lower). This simple argument avoids a symmetry assumption, works for atoms and lattice, and yields persistence log cost O(log(n+2)). Under log(n+2)=o(m^{1/3}) this is negligible. Apply the small-deviation formula to the short arm and then let δ↓0, obtaining
  m^{-1/3} log P(H≤z m^{1/3})→−c0/z².

For fixed p>0, integrate E e^{−pH}=∫_0^∞ p e^{−ph}P(H≤h)dh. As in base AA/RA, lower bound at a fixed z, upper split at δ0 m^{1/3}, M m^{1/3}, then fixed mesh between with monotone survival. Sending mesh fine and δ0→0, M→∞ yields scaled log −inf_{z>0}(p z+c0/z²) = −3(π²σ²p²/32)^{1/3}. Uniform log T comparison (3) pays O(log n)=o(m^{1/3}), proving (2).

## 7. Negative moments away from centering, and deterministic zero disorder

For nonzero mean, by reflecting assume μ=E X>0. The outward U walk (−X increments) has negative drift. For some t>0, Φ(−t)<0, so a Chernoff bound at any fixed interval gives P(U_j−U_i ≥h)≤e^{-th}; union over ≤(n+1)^2 intervals gives D_U≤C_5 log(n+2) with probability≥1−O(n^{-2}). Similarly −min W≤C_5 log(n+2) whp via its negative-drift reflected sign walk, even a simple prefix union. A≤D_U. The right branch H_W=D_W−(B−A)_+≤A−min W (when B≤A use D_W≤B−min W≤A−min W). The left branch≤D_U. Hence H≤C_6 log(n+2) whp, uniformly all a,b including zeros. Then by (3) T≤(n+2)^{C_7} whp. Its negative moment lower is polynomial; T≥1/(2C) gives constant upper, proving the claimed log rate. This is an annealed MFPT bound, not an assertion of trajectory ballisticity in random environment.

For X≡0, p_i=q_i and V≡0; conductances equal1 and 1/p_i bounded. Thus the electrical exit time lies between constants times the sum of the ordinary simple-walk Green kernel, which is (a+1)(b+1)/2 for generator with both rates1 (solve second-difference equation). For n=a+b finite including an endpoint start this remains strictly positive. This directly proves all polynomial-order statements in this homogeneous ratio case, even if absolute waiting rates random.

## 8. Scope

The equal-tilt phase and uniform all-start positive logarithmic error are the proposed new structural theorem, not a repeat of prior symmetric AA or RA cases. Arbitrary finite means of X are allowed but uniform ellipticity and iid rate pairs remain essential; no infinite-tail randomness, correlations across sites, moving moment orders, multiplicative prefactors, or actual particle-time large deviations claimed. Centered negative all-aspect theorem has the explicit log n restriction; extreme starts outside that restriction remain open at the stretched-exponential scale. No external acceptance, priority certification, or Lean obligations represented as completed.


[Energy audit](Audit-Asymmetric-Energy.md) · [Hypercube audit](Audit-Asymmetric-Hypercube.md).
