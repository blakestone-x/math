# Complete explosion classification for cooperative exponential birth–death processes: Janson–Shcherbakov–Volkov's 2019 open case

26 December 2026. Candidate full proof of Janson–Shcherbakov–Volkov's open explosion problem, with a quantitative extension to arbitrary finite cooperative matrices. Primary source: Svante Janson, Vadim Shcherbakov, Stanislav Volkov, *Long Term Behaviour of a Reversible System of Interacting Random Walks*, J. Stat. Phys. 175 (2019),71–96, DOI10.1007/s10955-019-02244-0, arXiv:1810.01229, direct author/journal PDF https://uu.diva-portal.org/smash/get/diva2%3A1304534/FULLTEXT01.pdf and https://arxiv.org/pdf/1810.01229. Source arXiv Section 6 Remark 6.2, printed p.16; journal Theorem6.1 and corresponding remark around pp.84–85. The paper leaves open the case α<0 and α+β min_i deg(i)≤0<α+βλ_1(G), conjecturing almost-sure explosion. The proof below uses a global left Perron weighted-average bound rather than requiring trajectories to stay near an eigenvector. It also gives a simple nonexplosion argument including the cooperative critical case, and a full finite nonsymmetric/reducible cooperative spectral criterion. Earlier source partial explosion/nonexplosion results and embedded jump chain arguments are credited. Independent mathematical and priority audits requested. No formal verification or external acceptance.

## 1. Statements and exact model

In the source model on a finite undirected graph G with adjacency matrix A, a state x lies in N_0^V. Upward jumps x→x+e_i have rates
\[
\exp(\alpha x_i+\beta\sum_{j\sim i}x_j)=\exp((Mx)_i),\quad M=\alpha I+\beta A ,
\]
and downward jumps x→x−e_i have rate 1 whenever x_i>0. The word “explosion” concerns infinitely many jumps in finite physical time for the minimal continuous-time chain, not mere transience of its jump chain.

**Theorem A (full source open case).** If α<0, β>0 and \(\alpha+\beta\lambda_1(G)>0\), the chain explodes almost surely from every finite initial state, even for irregular or disconnected G. Moreover there exists θ>0 depending only on G,α,β such that the explosion time τ has uniformly bounded exponential moment \(\sup_x E_x e^{\theta\tau}<∞\). Thus the unexplained region (6.2) of source Remark 6.2 is resolved. Combining with its already proved other cases gives the complete source explosion classification: explosion a.s. iff α>0, or β>0 and α+βλ_1(G)>0; otherwise nonexplosive, with their stated hard-core convention β=−∞ handled by their existing result. We do not claim novelty for those other cases.

Here and below \(\lambda_1(G)\) is the top eigenvalue of the symmetric nonnegative adjacency matrix, equal to its spectral radius.

**Theorem B (general finite cooperative spectral criterion).** Let N≥1 and M be any finite real N×N *Metzler matrix*, meaning off-diagonal entries nonnegative, diagonal entries arbitrary. At x∈N_0^N the upward rates are
\[
q_i^+(x)=b_i e^{(Mx)_i},\qquad b_i>0,
\]
and downward rates q_i^−(x) are arbitrary nonnegative state-dependent functions with \(q_i^−(x)=0\) if x_i=0 and \(q_i^−(x)\le d_i<∞\) uniformly. No reversibility, symmetry, irreducibility, or monotonicity of the downward functions is assumed. Let
\(\sigma(M)=\max\{\mathrm{Re}\,\lambda:\lambda\in\operatorname{spec}(M)\}\)
be its spectral abscissa. Then:

- If σ(M)≤0, the minimal chain is nonexplosive from every finite state.
- If σ(M)>0, the explosion time τ is finite almost surely from every finite state, with \(\sup_x E_x e^{\theta\tau}<∞\) for some θ>0.
- When M is irreducible and σ>0, the embedded jump chain has almost surely only finitely many downward jumps, with a uniform geometric tail for their total number.

This is an exact explosion classification for finite cooperative exponential-birth systems with bounded downward rates. It does not claim recurrence classification, invariant measures in nonexplosive cases, or applicability to unbounded downward rates/noncooperative off-diagonal matrices.

## 2. Positive spectral value: simple global Perron average

First suppose M is irreducible Metzler and σ=σ(M)>0. By adding a sufficiently large scalar multiple of I, obtain an irreducible nonnegative matrix. Perron–Frobenius then gives a strictly positive left eigenvector v satisfying
\[
v^{\mathsf T}M=\sigma v^{\mathsf T}.
\]
Indeed if r is the Perron eigenvalue of M+hI≥0, then σ=r−h: each eigenvalue λ of M satisfies Re λ=Re(λ+h)−h≤|λ+h|−h≤r−h, and r−h itself is an eigenvalue. Let m=|x|_1, \(v_{\min}=\min_i v_i>0\), \(V=\sum_i v_i\). Since x≥0,
\[
\max_i(Mx)_i
\ \ge\ \frac{\sum_i v_i(Mx)_i}{V}
\ =\ \sigma\frac{\sum_i v_i x_i}{V}
\ \ge\ c m,\qquad c=\sigma v_{\min}/V>0.
\tag{1}
\]
Thus the aggregate birth rate B(x) satisfies the state-uniform bound
\[
B(x)=\sum_i b_i e^{(Mx)_i}\ge b e^{c m},
\qquad b=\min_i b_i>0.
\tag{2}
\]
Total downward rate is at most D=Σ d_i. Notice that no assertion about the direction of x is needed: (1) holds over the whole nonnegative orthant, even far from the Perron ray.

For the source unresolved regime, M=αI+βA with β>0. If G is connected, its adjacency PF vector is strictly positive and, by symmetry, also a left PF vector. The shift argument above applies with σ=α+βλ_1>0. This already gives the elementary missing bound.

## 3. Embedded chain, geometric death count, and explosion

For completeness consider first any finite-dimensional jump model satisfying (2) and downward bound D, with jumps changing m by ±1 and upward total positive at every state. The embedded discrete jump chain \(Z_0,Z_1,\ldots\) can always be defined for infinitely many jumps, even if their physical holding times later accumulate. At each state with m=k, the conditional probability of an upward jump is at least
\[
r_k=\frac{b e^{ck}}{b e^{ck}+D}.
\]
There is a uniform positive probability that every future jump is upward:
\[
p=\prod_{k=0}^{\infty}r_k>0.
\tag{3}
\]
Indeed \(1-r_k\le(D/b)e^{-ck}\), summable, and each r_k>0; when D=0 the product is one. From a starting level m_0, the product bound for the first j upward jumps is \(\prod_{k=m_0}^{m_0+j-1}r_k\), whose infinite limit is at least p. This is obtained by elementary conditional-probability induction, as each preceding upward jump increases the level by one.

Let J be the number of downward jumps of the embedded chain (possibly infinite). After any downward jump, the strong Markov property of the jump chain gives conditional probability at least p of no further downward jumps, from whatever state has been reached. Induction on the stopping indices of downward jumps therefore gives
\[
\mathbb P_x(J\ge k)\le(1-p)^k,\qquad k=0,1,2,\ldots ,
\tag{4}
\]
uniformly over initial states. Explicitly the probability of at least one death from the initial state is at most 1−p; on each finite kth death index the conditional next-death probability is likewise ≤1−p; multiply under expectation. Thus J<∞ almost surely and the level eventually increases by one at every jump. This is stronger than mere positive probability of explosion.

Given the entire embedded jump chain, physical holding times are independent exponentials with rates \(q(Z_j)=B(Z_j)+\sum_i q_i^-(Z_j)\), as follows from standard minimal CTMC construction: take independent Exp(1) variables E_j independent of transition choices and holding times E_j/q(Z_j). Conditioning on the jump chain is therefore legitimate even on events determining its entire future. For a level k≥0, the number of visits to that level is at most J+1: between any two consecutive visits to the same integer level there is at least one downward step, and these intervals are disjoint. Hence pathwise on J<∞,
\[
\sum_{j≥0}q(Z_j)^{-1}
\ \le\ \frac{J+1}{b}\sum_{k≥0}e^{-ck}
=K(J+1),\qquad K=\frac{1}{b(1-e^{-c})}<∞ .
\tag{5}
\]
By conditional Tonelli, the sum \(\tau=\sum_j E_j/q(Z_j)\) then has finite conditional expectation and is finite almost surely. A finite sum of holding times along infinitely many jumps is exactly explosion of the minimal process; no recurrence inference is substituted for this.

There is moreover a uniform exponential moment. Since \(q(Z_j)≥b\), for θ∈(0,b/2),
\[
-\log(1-\theta/q(Z_j))\le2\theta/q(Z_j).
\]
The conditional mgf of the first L holding times is the product \(\prod_{j<L}(1-\theta/q(Z_j))^{-1}\), bounded by \(\exp(2\theta K(J+1))\) by (5). Monotone convergence in L yields the same bound for the entire conditional mgf. Choose θ>0 sufficiently small that \((1-p)e^{2\theta K}<1\) (if p=1, any θ<b/2 suffices). The geometric tail (4) then gives a uniform finite expectation of this bound. Thus \(\sup_x E_x e^{\theta\tau}<∞\). This proves Theorem B's exploding branch for irreducible M as well as its eventual-birth statement. In particular it proves Theorem A for connected G.

For disconnected G in the source, choose a component whose adjacency spectral radius attains λ_1(G). Its restricted matrix has positive σ; the corresponding coordinates evolve as an independent copy of the exploding chain just proved, as there are no edges to other components and downward rates are constant. Construct all component processes independently up to their respective explosions and superpose. The global minimal process has lifetime the minimum of component lifetimes, hence τ_global≤τ_selected, giving almost-sure explosion and the uniform exponential moment in Theorem A. This does not require all components to be supercritical.

## 4. Nonexplosion with nonpositive spectral value: weighted maximum

Suppose M is irreducible Metzler and σ(M)≤0. A strictly positive right PF vector v exists by the same scalar shift argument, and
\(Mv=\sigma v≤0\) coordinatewise. Define the weighted maximal coordinate
\[
L(x)=\max_i x_i/v_i.
\]
A downward jump never increases L. A birth at i can increase L only if
\((x_i+1)/v_i>L(x)\), i.e. \(x_i>v_i L(x)-1\).
Every coordinate satisfies \(x_j≤v_j L(x)\). For i with M_ii≥0, nonnegative off-diagonal coefficients yield
\((Mx)_i≤L(x)(Mv)_i≤0\).
For i with M_ii<0, the lower bound on x_i gives
\[
(Mx)_i=M_{ii}x_i+\sum_{j\ne i}M_{ij}x_j
\le L(x)(Mv)_i+|M_{ii}|\le |M_{ii}|.
\]
The strict crossing inequality only improves this bound; it holds also at L=0. Hence the sum of rates of all jumps increasing L is uniformly bounded by
\[
C=\sum_i b_i\exp(\max(0,-M_{ii}))<∞ .
\tag{6}
\]
Each such jump increases L by at most \(\max_i 1/v_i\).

To justify that (6) rules out explosion without assuming nonexplosion in advance, localize at the nth jump time (the minimal chain is defined up to every finite embedded jump) and fixed physical T. The expected number of L-increasing jumps before this stop is at most CT by the standard jump-count compensator, since its predictable intensity is bounded by (6). One may additionally stop when leaving finite sets before applying the compensator and then pass by monotone convergence; the bound is uniform. As n→∞, the count before T∧τ (strictly before lifetime if τ≤T) is nondecreasing and has expectation≤CT, hence finite almost surely. Consequently L stays bounded along all states visited before T∧τ. Since v positive and dimension finite, for any deterministic bound R the set \(\{x:L(x)≤R\}\) is finite, with uniformly bounded total rates. Localizing at exit from this finite set, the total number of jumps before T∧τ has finite expectation bounded by that maximum rate times T. On the event that L remained ≤R there is no exit, so explosion by T is impossible. Taking a countable union over integer R and then T proves nonexplosion. This argument is independent of the behavior of bounded downward rates and does not require them constant. It supplies a direct elementary critical nonexplosion proof for cooperative source models, but the source's nonexplosion result there is prior and explicitly credited.

## 5. Reducible Metzler matrices: complete argument

For arbitrary finite M, use its strongly connected blocks for the off-diagonal positive-entry graph, with arrow j→i when M_ij>0, i≠j. The block condensation graph is acyclic; after topological ordering M is block triangular. Therefore σ(M) is the maximum spectral abscissa of its irreducible diagonal blocks (singletons included). All off-block interactions are nonnegative. 

### 5.1. If all blocks are nonpositive: induction of boundedness over finite time

Fix physical T and let τ be the global minimal lifetime. For a source SCC C (no incoming off-diagonal interactions), the block weighted maximum L_C with its right PF vector, defined exactly as in §4 using internal M_C, has the uniform L_C-increasing intensity bound (6), regardless of exterior coordinates. Downward jumps do not increase L_C. Even if other components explode, count the L_C increases before T∧τ by the same localized compensator. This makes all C-coordinates bounded almost surely on the visited path up to T∧τ.

Now suppose all predecessor blocks of C have already been shown bounded there, and fix an integer R. Stop additionally on the first predecessor coordinate exceeding R. Before that stop, the incoming contribution to each exponent in C is bounded above by \(R\sum_{j\notin C}M_{ij}\) (entries from non-predecessors are zero). For the internal weighted-maximum-increasing birth argument, this adds at most a deterministic constant depending on R, so the total rate of jumps increasing L_C is uniformly bounded before the combined stop. The localized count argument again bounds L_C there almost surely. On the event all predecessors were bounded by R before T∧τ, no relevant upstream stop occurs earlier; hence L_C is bounded on the original path segment. The union over integer R covers almost surely by the induction hypothesis. Topological induction establishes boundedness of every block before T∧τ.

Thus the full state remains bounded on this visited segment almost surely, with a random finite bound. Countable localization in finite sets of full states excludes infinitely many jumps before T on this event as at the end of §4. Arbitrary integer T then excludes finite explosion. This induction does not treat the blocks as autonomous when downward rates depend on other coordinates; it needs only nonnegative birth interactions and the fact that downward/exterior jumps cannot increase the internal weighted maximum.

### 5.2. A positive block forces global explosion, quantitatively

Suppose some SCC C has σ(M_C)>0. Let \(m_C(x)=\sum_{i\in C}x_i\). The positive left PF calculation applied to internal coordinates gives \(\max_{i∈C}(M_C x_C)_i≥c m_C\) as in (1), with fixed c>0. All incoming exterior terms are nonnegative, so the actual total birth rate within C is at least
\[
B_C(x)\ge B_*(m_C):=b e^{c m_C},\qquad b=\min_{i∈C}b_i>0.
\]
Total downward rate within C is at most D=Σ_{i∈C}d_i. Exterior jumps can be arbitrarily fast, but cannot invalidate this lower bound. We prove a uniform explosion estimate for the full minimal process; in particular no independent-block assumption is made.

Here is a precise clock comparison used while waiting for the next jump inside C. At each state split every C birth rate \(q_i^+(x)\) into two nonnegative labeled rates
\[
q_{i,\mathrm{base}}^+(x)=B_*(m_C(x))\,q_i^+(x)/B_C(x),
\qquad q_{i,\mathrm{res}}^+(x)=q_i^+(x)-q_{i,\mathrm{base}}^+(x).
\]
The sum of base rates is exactly B_*(m_C), depending only on the internal level. The aggregate base clock can be run as a state-dependent-rate clock, routing each of its arrivals to i with the displayed current probability q_i^+/B_C using a fresh independent uniform mark. Run an independent potential C-death clock of fixed rate D (if D=0, no such clock), routing to the actual downward transitions with probabilities \(q_i^-(x)/D\) and rejecting the remaining marks. Exterior and residual transitions are generated by independent further exponential/marked Poisson clocks with their specified rates. These are standard split-rate graphical constructions of the same minimal CTMC: summing the labeled transition rates at each state recovers exactly the original generator. All rates are finite at each finite state, so the construction is valid locally up to lifetime by exponential races, restarting on finite-set exits if needed.

At an internal-transition stopping time with current m_C=m, the base clock rate stays fixed at B_*(m) while awaiting the next internal transition, despite intervening exterior jumps. A fresh baseline waiting time E∼Exp(B_*(m)) and potential-death waiting time E′∼Exp(D) are independent by the clock construction/memorylessness; exterior/residual events may occur earlier. Let this stage end at the next C transition or earlier global explosion, whichever occurs first. Its physical waiting time is at most E: if neither termination occurs before E, the baseline birth at E terminates it. If global explosion occurs before E, it is already a successful outcome. If E<E′, no actual C death can precede that baseline time, so the stage ends in a C birth (possibly an earlier residual birth) or global explosion. Therefore, uniformly over the state at the beginning of the stage,
\[
\mathbb P(\text{C birth or global explosion before next C death}\mid\text{current state})
\ge \frac{B_*(m)}{B_*(m)+D},
\tag{7}
\]
and the expected stage waiting time is at most B_*(m)^{-1}. These bounds remain valid if infinitely many exterior jumps accumulate before an internal transition, since this is global explosion and counted as success. They do not condition on a full future exterior path.

Start from any finite state. Attempt successive stages, stopping after a first C death or global explosion. Define staged success for the first k stages to mean no C death before k internal births, or already-global-exploded before any C death by that stage; once global explosion occurs it remains a success for all k. On a surviving stage following j successful C births, m_C=m_0+j. By conditional (7), the probability of all first k stage successes is at least \(\prod_{j=0}^{k-1} B_*(m_0+j)/(B_*(m_0+j)+D)\). Therefore the decreasing intersection E of all successes has probability at least the uniform p>0 of (3), with b,c,D now for C.

Set W_j to the waiting time of stage j if reached without previous failure or explosion, and zero otherwise. Conditional expectation at stage entry gives
\[
E_x\sum_{j≥0}W_j\le\sum_{j≥0}B_*(m_0+j)^{-1}
\le K=\frac1{b(1-e^{-c})}.
\tag{8}
\]
Use nonnegative Tonelli; no independence of W_j and future successes is assumed. The sum is finite almost surely. On E, either global explosion terminates some stage or infinitely many internal births occur with no internal deaths. In the latter case (8) implies their physical times accumulate in finite time, which is necessarily global explosion of the minimal chain. Hence \(E\subseteq\{\tau<∞\}\), almost surely, and on E the global lifetime is at most \(\sum_j W_j\): equality up to the first terminating explosion stage, or at the accumulation time of the internal births. In particular
\[
\mathbb P_x(\tau\le t)\ge p-\frac{K}{t}
\quad(t>0)
\tag{9}
\]
by Markov using (8). This argument avoids any need to prove a geometric death count for the full reducible chain.

Choose \(t_0=2K/p>0\); then \(\inf_x\mathbb P_x(\tau\le t_0)\ge p/2\). Apply the Markov property of the minimal process at deterministic times jt_0 on its survival event: each surviving state is finite, so the same uniform lower bound applies to subsequent explosion within t_0. Inductively
\[
\mathbb P_x(\tau>j t_0)\le(1-p/2)^j,\qquad j=0,1,\ldots .
\tag{10}
\]
Thus τ<∞ almost surely and choosing θ>0 with \(e^{\theta t_0}(1-p/2)<1\) gives a uniform finite exponential moment by summing over intervals [jt_0,(j+1)t_0). This completes the positive branch of Theorem B for reducible matrices. Together with §5.1 it proves the whole criterion.

## 6. Source comparison, references, and claim limits

Source Janson–Shcherbakov–Volkov arXiv1810.01229 Section 6, Theorem6.1 and Remark6.2; direct published author copy https://uu.diva-portal.org/smash/get/diva2%3A1304534/FULLTEXT01.pdf. Theorem6.1 has known nonexplosion for α<0 with α+βλ1≤0, α=0 with β≤0, and α=0 β>0 with no edges; known explosion for α>0, α=0 β>0 with edges, and α<0 with α+β minimum degree>0. The only explicitly open source region is α<0 and α+β min degree≤0<α+βλ1, implying β>0. Our Theorem A proves exactly it (and gives quantitative stronger lifetime bound). The source's earlier α>0 explosion for possibly competitive β, including its hard-core discussion, is credited; the new general Metzler theorem addresses finite **cooperative** off-diagonal interactions, not general competitive matrices.

Related prior the source itself cites: V. Shcherbakov and S. Volkov, “Long term behaviour of locally interacting birth-and-death processes,” J. Stat. Phys.158 (2015),132–157, source reference [13]. The 2019 paper credits its previous explosion results and uses the standard criterion of summability of inverse embedded-chain rates in Section 6. Our embedded all-upward probability estimates and holding-time arguments are classical in character, and no priority claim is made for these techniques. New proposed contribution is the left-Perron uniform exponential lower bound in the missing spectral regime, complementary right-weighted-max bound, and general cooperative block classification with explicit lifetime estimates.

Conventional direct searches on 26 December 2026 using exact DOI/title, arXiv1810.01229, author names, source Remark6.2, spectral explosion and Perron phrases returned the source and related interaction papers, no directly matching complete proof; repository exact ID search returned no matches. Further specialist and author-work priority audit requested. No claim of first originality, formal verification, external acceptance, or stochastic recurrence classification beyond source. The broad theorem assumes bounded down-rates; no statement for arbitrary exponential death rates (including the source's separate model Eq.(1.3)), infinite graphs, or non-Metzler general matrices. For nonexplosive critical systems no claim of positive/null recurrence or stationary distribution.