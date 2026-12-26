# Actual survival on a randomly scaled Markov tree: exact quenched power exponent for contracting masses and a counterexample to the unrestricted formula

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `8441b6a0a74cdbf54ab93b5d67277cca19023de510dbd45361883e367eb6ae0a`. No external review or settled priority.

Internally audited mathematical model only, 26 December 2026. Primary G. Cristadoro and R. Ketzmerick, *Universality of algebraic decays in Hamiltonian systems*, Phys. Rev. Lett.100 (2008) 184101, DOI10.1103/PhysRevLett.100.184101, arXiv0801.2756 (https://arxiv.org/pdf/0801.2756). Their Eq1 p2 specifies discrete-time up/down rates on a randomly scaled binary tree, with constraints EA<1/2 and B<1. Eq2 is the actual invariant-start survival. Eq3 substitutes an approximate mixture of holding exponentials, explicitly based on numerical evidence of a constant ratio. Eqs7–9 infer an exponent from the sum-of-products Mellin transform of that approximation. They credit M. J. Kearney, V. M. Dwyer and P. C. Bressloff, J.Phys.A30 L409–L414 (1997), for the underlying sum-of-products threshold (our proof below is self-contained in bounded scale range). Source Eq10 simplification is not needed. We give a rigorous proof that the actual survival has the predicted LOGARITHMIC exponent for contracting area ratios A≤1 with B bounded away from zero, covering all numerical examples in original pp2–3. More importantly the literal unrestricted Eq9 prediction fails under its stated two constraints (even bounded positive A,B and valid discrete transition probabilities), due to bottleneck residence times not captured by Eq3. This is a correction candidate, not an accepted erratum. Source's broader universality hypothesis for actual Hamiltonian systems is separate and not established or refuted here.
Current conventional title/author/ID and random-tree exponent queries found original and numerical/approximation follow-ons: Ceder–Agam arXiv1210.3773 PhysRevE87 012918 studies very slowly decaying finite-time fluctuations; Alus–Fishman–Meiss arXiv1706.02519 numerical universal transition-law ensemble and average exponent; Meiss Chaos (2015) review DOI10.1063/1.4915831. No exact proof of true discrete survival exponent and counterexample located; specialist/priority provisional. Repo exact source ID and authors returned zero. Classical branching-process martingale and reversible chain Dirichlet methods are credited.

## 1. Model and exact claims
Let every nonroot vertex v of infinite full rooted binary tree carry iid pair (A_v,B_v) with 0<A_v≤a_max<∞, b_min≤B_v<1 a.s., b_min>0, 2EA<1. Dependence within the pair permitted; independence across vertices. Let empty product at root o be1, define m_v=∏_{u on path o→v, u≠o}A_u, q_v=q0∏ B_u with q0>0 chosen sufficiently small that q0(1+2a_max)≤1. Give chain transitions v→parent q_v, parent→v A_v q_v, other move only holding. At root, parent is absorbing ghost. For every v total nonholding probability ≤q_v(1+2a_max)≤1. These are exactly ratios p_{parent→v}/p_{v→parent}=A_v and p_{v→parent}/p_{parent→grandparent}=B_v of Eq1. Absorption at ghost, source footnote12 permits adjusting q0. Close chain by replacing root absorption with self-loop. Then reversible stationary weights π_v=m_v/Z, Z=Σ_v m_v finite a.s since EZ=Σ_{n≥0}(2EA)^n<∞. Start chain from π and denote true survival at integer time t by P_I(t).

Define z*>0 by unique equation
\[
 \inf_{0\le\theta\le1}2\mathbb E[(AB^{-z_*})^\theta]=1.\tag{1}
\]
This is precisely source Eqs7–8. With 0<A≤a_max bounded and B bounded below, the infimum continuous in z,θ by dominated convergence; at z=0 value ≤2EA<1. For large z, some event {A≥a,B≤b<1} of probability>1/2 gives AB^-z≥1 there, so inf>1. If inf at z2 is<2, minimum θ>0 since θ=0 value2, then value strictly larger than inf at z1<z2 by positivity B<1. This proves unique root and strict distinction below/above. The distribution at θ=0 in formula is the constant1.

**Theorem 1 (slow stationary mass, all above bounded scales).** Almost surely,
\[
 \lim_{r\downarrow0}\frac{\log\pi\{q_v\le r\}}{\log r}=z_* .\tag{2}
\]
This is related to source's prior partition sum threshold, but shows the full limit (not just an abscissa) by an elementary proof with explicit lower blocks. No prefactor asserted.

**Theorem 2 (positive theorem for actual survival).** If additionally A≤1 a.s, then almost surely
\[
 \lim_{t\to\infty}\frac{\log P_I(t)}{\log t}=-z_* .\tag{3}
\]
This needs neither A bounded away from zero nor B uniformly below1. It rigorously validates the main logarithmic exponent in the actual discrete survival model, all finite bounded rate ratios as specified. No fixed or log-prefactor claim, no need Mellin poles.

**Theorem 3 (unrestricted formula is false).** With A=2 w.p.1/16, A=1/8 w.p.15/16, B=63/64 deterministic, q0=1/8, the source two constraints hold, z*>32 but almost surely
\[
 \liminf_{t\to\infty}\frac{\log P_I(t)}{\log t}\ge
 -\frac{23\log2}{\log2+8\log(64/63)}>-23.
\tag{4}
\]
Thus source Eq9 cannot hold for its literal model constraints without additional assumptions. The actual limit, if exists for this case, cannot equal z*. This does not claim failure in contracting ratios or a numerical Hamiltonian experiment.

## 2. Proof of slow mass exponent (2)
Write X=−log B>0 bounded above, U=log A bounded above and potentially unbounded below. Fix 0<z<z*. There is θ∈(0,1] with 2E[(AB^-z)^θ]<1 by (1). Then
\[
 \mathbb E\sum_v (m_v (q_v/q0)^{-z})^\theta
   =\sum_{n≥0}(2 E[(AB^{-z})^\theta])^n<\infty.
\]
Consequently sum of powers finite a.s, which implies sum of unpowered positive terms finite: eventually each term≤1 and x≤x^θ there, only finitely many exceptions. Hence π{q≤r}≤r^z Σ π_v q_v^-z≤C_z r^z for every r. This is the upper bound (and lower bound on log ratio); no theorem about pole or abscissa alone supplies the other direction.

Fix any z>z*. Put W=U+zX, H(θ)=log E e^{θW} for θ∈[0,1]. Then g(θ)=log2+H(θ)>0 everywhere by (1). H differentiable on θ>0 with finite derivatives (U bounded above, X bounded and negative U tails exponentially suppressed); H(θ)→0 and θ H'(θ)→0 as θ↓0 by dominated convergence, since θ|U|e^{θU} on U<0 bounded by1/e, and X bounded. Set I(θ)=θ H'(θ)−H(θ), continuous nondecreasing with derivative θH''(θ)≥0, I(0+)=0. We claim some θ∈(0,1] has
\[
 I(\theta)<\log2,\qquad
 \log2-I(\theta)+H'(\theta)>0.\tag{5}
\]
If I(1)<log2, choose θ=1 since left second expression=log2+H(1)>0. Otherwise choose θ0 where I(θ0)=log2 (first such point, positive); H'(θ0)=g(θ0)/θ0>0. For θ just below θ0 where I<log2, both inequalities follow by continuity. This includes equality at1. If W constant I=0 and first case applies. No assumptions on covariance of U,X.

Let tilted law E_θ have Radon–Nikodym e^{θW−H(θ)} relative original single-edge law. Write u=E_θ U finite, x=E_θ X>0 finite, so H'=u+zx. Fix small δ>0 with δ<x, and for an integer block length N let a descending run of N edges be good if empirical means of U and X differ from u,x by at most δ. Under tilted independent law the event probability tends1 by the strong law. On this event original density relative tilted at least exp[−N(I+θ(1+z)δ)]. Thus expected number M_N of good binary descendants at exactly N levels satisfies
\[
 M_N=2^N\mathbb P(\text{good})\ge\tfrac12
   \exp[N(\log2−I−\theta(1+z)\delta)].
\]
No independence among paths within one block is asserted (linearity of expectation suffices). By (5), choose δ small then N large so M_N>1 and
\[
 \frac{\log M_N}{N}+u−\delta+z(x−\delta)>0.\tag{6}
\]
The population of descendants formed by concatenating good blocks is supercritical Galton–Watson: for every retained vertex its next N-level tree uses fresh disjoint edge marks; offspring count bounded by 2^N, common expectation M_N>1. The martingale Z_k/M_N^k is L² bounded (variance recurrence Var increment =Var(offsp)M_N^{−k−2}), converges a.s and in L², expectation1 so with positive probability limiting value>0. Thus with positive probability eventual Z_k≥c M_N^k, c>0 random. We need only positive probability, not a claim about every surviving GW. Choose infinitely many pairwise incomparable vertices e.g. binary words 1^j0; their descendant marked trees independent, so at least one has this event a.s. Fix such random v*. Prefix product m_{v*}>0, q_{v*}>0. Every retained descendant after k blocks has m≥m_{v*}e^{kN(u−δ)} and q≤q_{v*}e^{−kN(x−δ)}. For arbitrary small r choose k=ceil[log(q_{v*}/r)/(N(x−δ))] (positive), all such vertices have q≤r. Consequently
\[
 \pi\{q\le r\}\ge C\exp[k(\log M_N+N(u−\delta))]\ge C' r^z
\]
for all sufficiently small r, with positive random C,C'. Last inequality uses (6), bounding exponent below by −zkN(x−δ), and ceiling changes by constant. This is a lower power bound at EVERY small r, not sparse subsequences. Countably many rational z below and above z* on a common a.s event prove (2). All branching-transform tools standard; novel use here is to compare the actual Markov survival below.

## 3. Contracting ratios: control relative masses and fast depth
Assume A≤1. For each vertex v define relative total mass W_v=Σ_{descendants w including v}m_w/m_v, distributed like Z. For each integer p≥1, EW_v^p<∞. Proof truncate subtree at generation n, W^{(0)}=1, recursive W^{(n)}=1+A_1 W_1^{(n−1)}+A_2 W_2^{(n−1)}, independent marks/subtrees. Integer p expansion has only highest p moments from pure powers of each child term, coefficient 2EA^p≤2EA<1. Every other term uses child exponents strictly less p, bounded by induction (independence of each A/child and between children). Thus E(W^{(n)})^p≤(2EA^p)E(W^{(n−1)})^p+C_p and uniformly bounded n. Monotone convergence proves all moments. This need not be true if A can exceed1, which is exactly the mechanism of Section5.

Depth of fast set {q_v>r} is O(log1/r) a.s for small r despite B arbitrarily close1. Let X=−logB>0. Choose s large with 2E e^{-sX}<1 by dominated convergence, then δ0>0 small so η=2e^{sδ0}E e^{-sX}<1. Expected number of paths length n with ΣX≤δ0 n is ≤η^n by Markov. Borel–Cantelli implies eventually every depth-n path has ΣX>δ0 n; hence max fast depth≤C log1/r eventually, for deterministic large C and random threshold. Fast set is ancestor closed since q decreases strictly along paths.

Also, for every fixed C,δ'>0, almost surely as t→∞,
\[
 \max_{|v|\le C\log t}W_v\le t^{\delta'} .\tag{7}
\]
Take dyadic times t=2^m; # vertices up to C log(2t) polynomial t^K, tail Markov with any integer p gives probability of max>t^{δ'} at most O(t^{K−pδ'}), summable over m for large p. Use the bound at depth C log(2t) and threshold t^{δ'} on each dyadic interval, so (7) extends exactly to all times. No independence among W_v required. Take a countable intersection for the constants used below.

## 4. True survival exponent
Write S(r)={q≤r}, D=tree\S. For lower bound at t large use no transition from any vertex in S(1/t) for t steps. Leaving probability (including absorption) ≤q_v(1+2a_max)≤C/t, hence staying prob≥(1−C/t)^t≥e^{-2C} eventually. It follows
\[
 P_I(t)\ge c\pi(S(1/t)).\tag{8}
\]
For upper fix ε∈(0,1), r=t^{-1+ε}. Couple killed chain to the closed stationary chain by replacing absorption step with stay, same steps until absorption. Probability from π of beginning in S or entering S in first t steps of the CLOSED chain is at most
\[
 \pi(S)+t\sum_{v∈S,u∉S}\pi_u P^0(u,v)
  =\pi(S)+t\sum_{v∈S,u∉S}\pi_v P^0(v,u)
  \le (1+t r)\pi(S).
\tag{9}
\]
Here stationarity gives count expectation, reversibility gives equality; each v∈S has at most one neighbor outside, its parent, with q_v≤r; all children deeper slower. Thus (9) bounds killed survival trajectories visiting slow set. No independence over time required.

Survival never visiting S has exact probability ⟨1_D,P_D^t 1_D⟩_π where P_D finite substochastic restriction of original killed chain. For arbitrary f on D extended zero outside and ghost, its Dirichlet form is
\[
 \mathcal E(f)=\langle f,(I-P_D)f\rangle_\pi
     =\sum_v\pi_v q_v(f(v)-f(parent(v)))².
\]
Each internal undirected edge counted once, and root killing edge to ghost contributes π_o q0 f(o)²; crossing slow edges included. Let L=max depth of D plus1=O(logt). Telescoping along path from ghost and Cauchy–Schwarz gives |f(v)|²≤L Σ_{u ancestor incl v} (f(u)−f(parent(u)))². Sum over D against π_v, interchange finite sums, bound all descendant mass below u by π_u W_u. This yields
\[
 ||f||_\pi²\le L\sum_{u∈D}\pi_u W_u(f(u)-f(parent(u)))²
 \le (L\max_{u∈D} W_u/r)\mathcal E(f).
\]
Thus largest Rayleigh eigenvalue λ_max(P_D)≤1−g_t with g_t=r/(L max W_u). Nonnegative entries ensure all eigenvalues in [−λ_max,λ_max]: for real f, |⟨f,P_D f⟩|≤⟨|f|,P_D|f|⟩≤λ_max||f||², and reversible real-symmetric similarity. No laziness, positivity semidefiniteness, or continuous-time replacement needed. Using (7) with δ'=ε/4 and fast depth, t g_t≥ct^(3ε/4)/logt≥t^(ε/2) eventually. Therefore no-slow survival ≤||1_D||² ||P_D||^t≤exp(−t^(ε/2)). Combining
\[
 P_I(t)\le (1+t^{ε})\pi(S(t^{−1+ε}))+e^{−t^{ε/2}}.
\tag{10}
\]
By (2), log upper exponent limsup≤ε−(1−ε)z_* (for ε sufficiently small to make negative); send ε↓0 along countable sequence. Lower (8) gives liminf≥−z*. Thus true survival (3). This bypasses the heuristic ratio approximation and Mellin residue inference. No assertion of constant or log-periodic prefactor, no assertion t^z P_I(t) bounded.

## 5. Concrete counterexample when masses can grow
Set a_max=2, A as in theorem3, B=63/64 deterministic, q0=1/8. All transitions valid since q_v(1+4B)≤q0·5<1, holding positive, no impossible normalization. 2EA=31/64<1, exactly literal source assumptions. Predicted z*>32 because inf at z=32 ≤2EA·B^{-32}=(31/64)(64/63)^32<(31/64)e^{32/63}<31/32<1 (32/63<log2). Thus source predicted survival decays faster than t^-32 modulo logarithmic prefactors.

For every integer m large, at each of the 2^(8m) vertices v at depth8m select its next m descending edges along fixed first child repeatedly. Events that all m such A marks equal2 have probability 16^-m, independent across vertices at that depth (disjoint subtrees). Probability none is (1−16^-m)^{2^(8m)}≤exp(−16^m), summable. Hence almost surely eventually each m has a successful vertex v_m. All ancestor masses A≥1/8 imply m_{v_m}≥(1/8)^(8m)=2^-24m. Its subtree S_m has stationary mass≥2^m π_{v_m} since the terminal vertex on selected run has that relative weight. (No need other descendant mass.) Single boundary edge from v_m to its parent has stationary outward flux π_{v_m} q_{v_m}, q_{v_m}=q0 B^(8m). By the expected number of exits in t steps of closed stationary chain, probability starts inside and never exits is at least π(S_m)−t π_{v_m}q_{v_m}. Since depth>0, any such path never visits killing root, and coupling shows its contribution to actual survival. Take
\[
 t_m=\lfloor 2^{m−1}/(q0 B^{8m})\rfloor,
\]
giving P_I(t_m)≥2^(m−1)π_{v_m}≥2^(−23m−1)/Z. Log t_m=m[log2+8log(64/63)]+O(1). By monotonicity P_I(t)≥P_I(t_{m+1}) for t∈[t_m,t_{m+1}], whose log t ratio tends1. This proves exact inequality (4), incompatible with Eq9 even allowing its proposed logarithmic factor. In contrast (2) still holds for this law and the approximate exponential mixture of q necessarily has the predicted logarithmic exponent (can bound by splitting at q=t^{-1+ε}, plus no-exit lower); it is the replacement of actual excursions by local holding rates that fails. Large descendant mass relative to parent rate gives a macroscopic bottleneck not visible in q alone.

## 6. Scope and implications
Theorem2 covers deterministic or random contracting mass factors, any positive (possibly arbitrarily small) A≤1, bounded-away-from-zero B<1 and 2EA<1. Theorem3 demonstrates why source's two stated hypotheses alone are insufficient. We do not classify the exact true exponent for expanding A>1, unbounded A, or B tending zero, and do not claim prefactor Eq9 even in validated scope. The physical system universality hypothesis and numerical 1.57 exponent are NOT resolved: source explicitly conditions that hypothesis on empirical universal scaling distributions; this paper analyzes only its mathematical discrete tree. No claims about actual experimental systems, no acceptance or established priority.