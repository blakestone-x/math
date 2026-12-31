# Hamiltonian cycles cannot exceed random expectation by a polynomial factor in sufficiently quasirandom dense graphs; sharp constant in vanishing-discrepancy limit

Two independent internal mathematical/source audits passed, 27 December 2026. Source Raphael Yuster, *Hamiltonian cycles above expectation in r-graphs and quasi-random r-graphs*, JCTB153(2022),195–222, DOI10.1016/j.jctb.2021.12.002, arXiv:2201.00165v1, https://arxiv.org/pdf/2201.00165. Physical p3 Problems1.1–1.2 ask to estimate H_2(n,p,ε)/E(n,p) and whether it diverges for fixed ε>0 and p∈(0,1). A negative answer holds for every fixed p and all sufficiently small fixed ε. We prove the stronger exact limit as ε→0 after n→∞. We do not resolve the large-ε extremal regime or all fixed-ε exact constants.

Essential new prior input, openly credited: Alexander Divoux and Shouda Wang, *The maximum number of Hamiltonian cycles in tournaments*, arXiv:2610.23755, https://arxiv.org/pdf/2610.23755, Props4.1,5.1 (general nonnegative matrices), and their exceptional-vertex pattern method Props8.1–8.2 (tournaments). Their general cycle determinant and scaling methods are the engine, not new results of this manuscript. The undirected degree-dependent cancellation below differs because tournament in/outdegree complementarity does not hold. The source Yuster question precedes that October2026 theorem.

## 1. Statement

Fix p∈(0,1). Let G be any undirected simple graph on n vertices with exactly p binom(n,2) edges (restrict n to admissible values as in Yuster; if p irrational no admissible values, and the rounded density version below applies). Assume every subset W of floor(n/2) vertices has edge density within p±ε, exactly the source's absolute-error convention (the stricter relative-error convention p±εp is also covered). Write H(G) for unoriented Hamiltonian cycles and E(n,p)=p^n(n−1)!/2.

There are c_p,C_p>0 such that, for 0<ε≤c_p,
\[
\limsup_{n\to\infty}\sup_G \frac{H(G)}{E(n,p)}
\le \exp(C_p\epsilon^{1/3}).\tag{1}
\]
For varying ε_n→0, any such graph sequence has limsup H/E≤1. There are exact-density graph sequences for all sufficiently large admissible n with discrepancy tending to zero and H/E→1. Consequently the extremal ratio tends to one in the iterated limit ε↓0 after n→∞, and Problem1.2's proposed divergence fails for every fixed p and all sufficiently small fixed positive ε. For each such ε the extremal ratio is Θ_p(1) as n→∞.

All claims hold for rounded edge count m nearest p binom(n,2), provided the denominator uses p_n=m/binom(n,2) or equivalently p (p_n^n/p^n→1). Proof below writes exact p; all estimates are uniform for p_n close to fixed p.

Let cyc(Q) denote the sum of ∏_i Q_{i,σ(i)} over n-cycles σ; cyc(A)=2H(G). Let J_N be the all-1/N matrix. We use the following directly verified Divoux–Wang prior.

* Prop4.1 (physical p21): nonnegative Q, max-entry ≤A_0/N, row/column sums 1+u_i,1+v_i, ||u||∞+||v||∞+(||u||₂+||v||₂)/√N=o(1); normalized P=diag(Q1)^−1/2 Q diag(Q^T1)^−1/2 has second singular value ≤ρ+o(1), fixed ρ<1. Then D=diag(e^x)Qdiag(e^y) doubly stochastic, ||x||∞+||y||∞=o(1), ||x||₂+||y||₂=O(||u||₂+||v||₂).
* Prop5.1 (physical p25): for D=J_N+B doubly stochastic, max-entry ≤A_0/N and ||B||op≤ρ<1,
\[
\operatorname{cyc}(D)= (1+o(1))\frac{(N-1)!}{N^N}
\frac{\det(I-B)}{\sqrt{\det(I-B^TB)}}.
\]
All errors are uniform under fixed constants (their Remark2.1 physical p7).

## 2. Near-extremal degree concentration by Bregman

It suffices to consider H(G)≥E(n,p): all others already satisfy (1). The same estimates hold if H≥cE for any fixed c>0. Set D_0=p(n−1), d_i=degree i. No vertex degree zero in a Hamiltonian graph. Bregman gives cyc(A)≤per(A)≤∏(d_i!)^{1/d_i}. We claim uniformly for integer 1≤d≤n−1
\[
\frac{\log(d!)}d\le \log D_0-1+(d/D_0-1)-c_p(d/D_0-1)^2+O_p(\log n/n).
\tag{2}
\]
Indeed on d≥θD_0, fixed θ∈(0,1), Stirling gives log d−1+O_p,θ(log n/n); concavity of log t on [θ,1/p] gives log t≤t−1−c_p(t−1)^2, taking c_p≤p²/2. On d<θD_0, trivial log(d!)/d≤log d≤log D_0+log θ. Choose θ≤exp(−3−c_p), so log θ≤−2−c_p, which bounds RHS minus log D_0 from below for 0<t<θ. Thus (2).

Using ∑d_i=nD_0, lower log cyc(A)≥log[(n−1)!p^n]=n log D_0−n−O_p(log n) by Stirling, and summing (2) gives
\[
\sum_i(d_i-D_0)^2=O_p(n^2\log n).\tag{3}
\]
Here O_p throughout denotes deterministic constants depending on fixed p, not probabilistic notation. Remove S={i:|d_i-D_0|>n(log n)^−3/2}. Then s=|S|=O_p(log^4 n), N=n−s, and core U=V\S has all degrees into U equal to pN(1+O_p(log^−3/2 n)). For normalized core Q_0=A[U]/(pN),
\[
\delta_i=\sum_j(Q_0)_{ij}-1
=O_p(\log^{-3/2}n),\qquad
\sum_{i\in U}\delta_i^2=O_p(\log n),\quad
L=\sum|\delta_i|=O_p(\sqrt{n\log n}).
\tag{4}
\]
The squared sum follows from original degree squared sum and each deletion altering degree by ≤s, so extra O_p(s²/n)=o(1); column deficits same by symmetry.

## 3. Half-set quasirandomness implies small spectral norm here

Work on full n vertices with symmetric M=A−p 11^T (not J normalization here). Equation(3) gives ||M1||_1=O_p(n^{3/2}√log n)=o(n²), total sum 1^TM1=−pn. For W of size h=floor(n/2), assumed density gives |1_W^TM1_W|≤ε n²+O(n) (using weaker absolute discrepancy ε). For arbitrary S' with size k≤h, extend by a uniformly random (h−k)-subset of complement; let q=(h−k)/(n−k)≤1/2. For distinct complement i,j their joint inclusion probability is q²+O(1/n), and their diagonals produce O(n) since |M_ij|≤1. Thus taking expectation,
\[
E 1_W^TM1_W=(1-q)^2\,1_{S'}^TM1_{S'}
+2q(1-q)\,1_{S'}^TM1+q^2\,1^TM1+O(n).
\]
Since (1−q)²≥1/4, all sets of size ≤h have quadratic sum bounded by 4ε n²+o_p(n²), uniformly. Larger sets use complement relation 1_{S'}^TM1_{S'}=1_{S'^c}^TM1_{S'^c}+2 1_{S'}^TM1−1^TM1. Polarization for disjoint sets S',T' (union quadratic minus two individual quadratics) and decomposition into intersection/differences gives
\[
\max_{S',T'}|1_{S'}^TM1_{T'}|\le C\epsilon n^2+o_p(n^2).
\]
This is the full cut norm. For any eigenvalue λ of M and normalized real eigenvector v, |λ| |v_i|≤||M_{i,*}||₂≤√n. Write λ magnitude = an with a>0. Then ||v||∞≤1/(a√n). Layer-cake positive/negative parts of v gives |v^TMv|≤4||v||∞² cutnorm. Hence a³≤Cε+o_p(1) for all eigenvalues. Taking maximum and core restriction,
\[
\|Q_0-J_N\|_{\rm op}\le C_p\epsilon^{1/3}+o_p(1),\qquad
\|Q_0-J_N\|_F=O_p(1).
\tag{5}
\]
Choose ε small enough to have a fixed gap, e.g. ||Q_0−J_N||op≤1/3 for large n. For varying ε_n→0 the norm tends to zero.

## 4. Uniform cycle bound after replacing polylog rows

Consider any Q formed from Q_0 by replacing at most s rows by probability vectors, zero diagonal, all entries ≤C_p/N; the replacement vectors may have support anywhere. Every unmodified row sum is 1+δ_i, each modified sum exactly 1; each column sum changes by O_p(s/N)=o(1). Thus row and column deficits have sup=o(1), L²=O_p(√log n+s/√N)=o(√N). Frobenius norm of Q−Q_0 is O_p(√(s/N))=o(1). By (5), ||Q−J_N||op≤ρ+o(1) for fixed ρ<1, and normalized P has σ_2(P)≤||Q−J_N||op+o(1) by uniform near-unit row/column factors. Apply DW Prop4.1; D=diag(e^x)Qdiag(e^y), with sup scaling tending to zero. Hence ||D−Q||F=o(1) and B=D−J_N satisfies ||B||F=O_p(1), ||B||op≤1/2 for all large n if ε sufficiently small. Also exact tr B=−1 since Q and D zero diagonal. Matrix B asymmetry is o(1) in Frobenius since Q_0 symmetric and ||D−Q_0||F=o(1). In particular tr B²−tr B^TB=o(1), by Frobenius Cauchy–Schwarz.

To bound determinant ratio use convergent trace log expansions (||B||op<1). The quadratic terms −tr B²/2 and +tr B^TB/2 cancel up to o(1); the remaining k≥3 numerator series is O_p(||B||op), since |tr B^k|≤||B||op^{k−2}||B||F² for real B. Denominator k≥2 series is O_p(||B||op²) by same bound, using symmetric B^TB. Thus
\[
\frac{\det(I-B)}{\sqrt{\det(I-B^TB)}}\le
\exp[1+C_p\epsilon^{1/3}+o_p(1)].\tag{6}
\]
The determinant is positive (real path tB never singular), so the logarithm valid. All errors uniform in modifications, using DW remark and uniform spectral/norm bounds.

Finally if z=∑x_i+∑y_i, then sum Q=∑D_{ij}e^{-x_i-y_j}≥N−z by convexity of exponential. Therefore cyc Q=e^{-z}cyc D and combining Prop5.1 with (6) proves
\[
\operatorname{cyc}(Q)\le \frac{(N-1)!}{N^N}
\exp\big[1+C_p\epsilon^{1/3}+\sum Q_{ij}-N+o_p(1)\big].
\tag{7}
\]
This estimate needs no approximate expansion of the scaling cost, so avoids cubic-deficit remainders when modifying rows.

## 5. Exceptional-vertex insertion: density cancellation

This adapts DW Prop8.2 tournament path patterns, but with all rows (no columns) and different degree weights.

Each oriented Hamiltonian cycle of full graph restricts to S as a spanning directed linear forest F (components are paths, including singleton). Let r be its number of edges, k=s−r the number of components; impossible directed forests can be ignored. For each component P with starting vertex u and ending vertex v, record the predecessor i_P∈U adjacent to u. Distinct components have distinct predecessors (since every vertex in a cycle has one outgoing edge), and there may be other adjacency constraints. Once F and distinct predecessors are fixed, deleting all vertices S yields an oriented N-cycle on U. Inserting P immediately after its recorded predecessor uniquely recovers original. For each such pattern, modify row i_P of Q_0 as follows. Set a_P=|N_G(u)∩U|, b_P=|N_G(v)∩U|. Choose τ=p²e^-2/2, positive. If b_P≥τ N, use uniform probability vector on neighbors of v in U except i_P, so h_P=b_P. If b_P<τ N use uniform probability on U except i_P and h_P=N. For large n first case denominator ≥τ N−1>0. Zero allowed pattern if no predecessor or successor. All replacement entries ≤C_p/N, zero diagonal. A transition through P, represented by i_P to successor j in reduced cycle, gets weight ≥1/h_P. Every other transition has weight 1/(pN) since real edge of core and no pattern predecessor. Thus (using notation count C(F,pattern) for oriented cycles)
\[
C(F,\text{pattern})\le (pN)^{N-k}\prod_{P}h_P\;\operatorname{cyc}(Q).
\tag{8}
\]
No overcount issue for this inequality: reduced cycles inject per pattern, and their weights are bounded below by specified product. Other weighted cycles only enlarge upper bound.

All modified rows have original sums 1+δ_i, hence sum Q= sum Q_0−∑_{P}δ_{i_P}. Let a_i=degree of exceptional vertex i into U. Counting total graph edges twice, full sum p n(n−1) = sum A[U]+2∑_{i∈S}a_i+sum A[S]. Since sum A[S]≤s², s²/N=o(1), we have
\[
\sum Q_0-N=-1+2s-2\sum_{i\in S}a_i/(pN)+o_p(1).
\tag{9}
\]
Combine (7)–(9):
\[
C(F,\text{pattern})\le
(N-1)!\,p^N
\exp[C_p\epsilon^{1/3}+2s-2\sum_{i\in S}a_i/(pN)+o_p(1)]
\prod_{P}\frac{h_P}{pN}e^{-\delta_{i_P}}.
\]
Sum over patterns by dropping distinctness requirements and all other restrictions, so product of independent nonnegative weights
\[
w_P=\frac{h_P}{pN}\sum_{i\in N_G(u)\cap U}e^{-\delta_i}.
\]
By (4) and |e^-δ−1|≤2|δ| for small δ, w_P≤(h_P/(pN))(a_P+2L).
For singleton P={v}, a_P=b_P=a_v. Write t=a_v/(pN)∈[0,1/p]. If a_v≥τ N, then w_P≤pN t²+2L/p. Since log t≤t−1, pN t²≤pN e^{2(t−1)}. If a_v<τ N, w_P≤a_v/p+2L/p≤pN e^-2/2+2L/p≤pN e^{2(t−1)}+2L/p. Thus uniformly
\[
w_{\{v\}}\le pN e^{2(a_v/(pN)-1)}(1+C_p L/N).
\tag{10}
\]
For nonsingleton P with ℓ≥2 vertices, w_P≤C_p N (all h≤N,a≤N,L=o(N)), hence
\[
w_P\le pN C_p^{\,\ell}\exp[2\sum_{v\in P}(a_v/(pN)-1)],
\tag{11}
\]
taking C_p sufficiently large since each summand is ≥−1. The sum of sizes of nonsingletons ≤2r: a path with ℓ≥2 has ℓ−1 edges≥ℓ/2. Also s L/N=o(1) by polylog s. Multiplication of (10),(11) yields
\[
\prod_P w_P\le (pN)^{s-r}\,C_p^{2r}
\exp[2\sum_{v\in S}a_v/(pN)-2s+o_p(1)].
\tag{12}
\]
This exponential exactly cancels the core density factor (9). Thus for each F with r edges,
\[
\sum_{\rm patterns} C(F,\text{pattern})
\le (N-1)! p^N (pN)^s
\exp[C_p\epsilon^{1/3}+o_p(1)] (C'_p/N)^r.
\]
Forests with r edges on fixed S number ≤binom(s(s−1),r) as each directed forest determines its directed edge set; reverse orientation allowed, and nonsimple structures only overcount. Hence summing r including r=0 multiplies by at most (1+C'_p/N)^{s(s−1)}=1+o(1). Finally (n−1)!/(N−1)!=∏_{j=0}^{s−1}(N+j)≥N^s. Therefore
\[
2H(G)\le p^n(n-1)!\exp[C_p\epsilon^{1/3}+o_p(1)].
\]
This proves (1), and all ε_n→0 sequences too. No uncontrolled polynomial factor for arbitrary nonregular degrees remains.

## 6. Sharp lower at all admissible densities

Construct graphs of exact admissible m=p binom(n,2) edges with degrees p(n−1)+O_p(1) and ||A−p11^T||op=o(n). Start on Z/nZ with symmetric generators: choose d/2 pairs {j,−j} uniformly without replacement from the floor((n−1)/2) nonzero nonself-inverse pairs, where d=largest even integer ≤p(n−1). Then graph simple d-regular. For large n the chosen count possible since p<1 fixed. Nonconstant Fourier eigenvalues are sums over sampled pairs of 2 cos(2πkj/n), for k=1,…,n−1. Population total bounded by 2 in absolute value (root of unity sum excluding zero and possible n/2), expectation O(1). Standard bounded-difference sampling without replacement Hoeffding inequality gives each deviation O(√(n log n)) with failure o(n^-1) on choosing large constant. Union bound proves existence of cyclic graph with nonprincipal spectrum that order, and constant eigenvalue d. Thus ||A−p11^T||op=O(√(n log n)). To meet exact edge count add at most n previously absent edges (difference nd/2 from m). Greedily choose absent edge with neither endpoint used in ≥D additions, fixed D>16/(1−p). At any point ≤2n/D saturated vertices, which block ≤2n²/D edges. Original complement has ≥(1−p)n(n−1)/2 missing edges, and ≤n already added, leaving eligible missing edges for all large n. Added graph max degree ≤D; symmetric adjacency op norm ≤D (row sum or Gershgorin), preserving o(n) spectral norm bound. Degrees now p(n−1)+O_p(1).

These graphs are quasirandom with discrepancy tending to zero, since |1_W^T(A−p11^T)1_W|≤||A−p11^T||op |W|. Let Q=A/(pn) as earlier n=N,s=0. Row/column deficits O(1/n), normalized spectral second value o(1). DW Prop4.1 gives x,y sup=o(1), sum squared norms O(1/n). Because ∑Q=n−1 exactly and D=diag(e^x)Qdiag(e^y) doubly stochastic,
\[
n-1=\sum D_{ij}\exp(-x_i-y_j)
=n-z+O(\sum D_{ij}(x_i+y_j)^2)=n-z+O(1/n),
\]
so z=1+o(1). B=D−J_n has trace −1, op=o(1), Frobenius bounded and asymmetry o(1); same trace-log calculation as (6) gives determinant ratio exp(1+o(1)). Prop5.1 then yields
\[
\frac{\operatorname{cyc}(A)}{p^n(n-1)!}
=e^{-z}\exp(1+o(1))\to1.
\]
This supplies sharp lower for every fixed ε>0 (all sufficiently large admissible n) and for some vanishing-discrepancy sequence (not every arbitrarily fast prescribed ε_n, which may be infeasible). Rounded m modifies p by O(n^-2), so result unchanged there.

## 7. Scope and priority gate

Direct Yuster 2201.00165 physical p2–3 exact admissible density, E(n,p), H_2(n,p,ε), Problems1.1/1.2 and weak half-size density. Source asks divergence for all fixed p,ε; for every p there is a range of ε where answer is no, and broad Θ(1) estimate. Large ε can be a different regime (Yuster's Theorem 1.3 claims polynomial enhancement at ε=1; the companion identifies the failure above half density); we do not assert boundedness there. Direct DW 2610.23755 physical pp21,25 Props4.1/5.1 general cycle determinant and pp38–43 Props8.1/8.2 tournament exceptional path scheme. All such method credit explicit; present theorem prior-derived using their matrix machinery with new undirected degree/density cancellation, not a new permanent formula or tournament result. The regular circulant construction and Bregman are standard. A subsequent priority check on December 31, 2026 located Henry Chan Jung, [*Above half density, the Hamilton cycle bonus stays bounded*](https://www.transoperability.com/research/455/), public edition December 12, 2026, [DOI 10.5281/zenodo.25083104](https://doi.org/10.5281/zenodo.25083104). Its public abstract reports unrestricted boundedness above half density and two regimes for the half-set condition at lower densities, without exact low-density hypotheses or constants. The full PDF could not be retrieved; we cannot yet determine whether Jung also established quantitative bound (1) or the sharp vanishing-discrepancy limit. The independently derived theorem and proof are retained without a novelty claim pending comparison.
