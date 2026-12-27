# Global iid sandwich and prelimit critical threshold for multilayer site percolation on every bounded-degree graph

Candidate, awaiting two independent mathematical and priority audits. The distinct result concerns **uniform finite-size and countably infinite graph stochastic comparison at finite layer number**, not the already solved finite-graph asymptotic independence conjecture.

Primary sources. S. Guha, D. Towsley, P. Nain, Ç. Çapar, A. Swami, P. Basu, *Spanning connectivity in a multilayer network and its relationship to site-bond percolation*, Phys Rev E 93, 062310 (2016), DOI 10.1103/PhysRevE.93.062310, https://arxiv.org/pdf/1402.7057v4, §I p3 and Appendix A Remark4 p14. They aggregate site-percolated copies of a graph G, with each site independently active with probability q at each of M layers; edge exists if its endpoints coexist in at least one layer. Their conjecture is asymptotic independence beyond trees; the anticipated critical constant is sqrt[-log(1-p_c)]. Appendix A Remark5 is a distinct finite-M upper-bound conjecture. **B. Jiang, P. Nain, D. Towsley, S. Guha, *On a Class of Stochastic Multilayer Networks*, ACM TOMPECS 2:18 (2018), https://arxiv.org/pdf/1807.03650, §5.1 Theorem5.2 and Corollary5.4, printed pp15–16, already explicitly establish the earlier finite-graph conjecture.** They allow edge thinning, heterogeneous parameters, and multiplicity K, proving independent Poisson limits and giving the corresponding limiting bond-percolation interpretation. Their finite graph multinomial argument depends on the number of edges and does not give a uniform stochastic comparison at finite M on arbitrary infinite bounded-degree graphs. We credit their theorem and do not call the finite independence claim or the predicted constant new. Here we prove the actual convergence of prelimit infinite-graph critical thresholds and uniform domination, which do not follow from finite-dimensional convergence alone.

## 1. Global statement

Let G=(V,E) be any finite or countable simple undirected graph, maximum degree at most a fixed integer D≥1. For each v independently take S_v⊆{1,...,M} with each label independently included with probability q=c/sqrt(M), where c>0 is fixed and M sufficiently large. Let H_M be the random spanning subgraph whose edge uv is present iff |S_u∩S_v|≥K, for a fixed integer K≥1. Source Guha corresponds to K=1; Jiang et al allow K≥1. Define

 p=p_K(c)=P(Poi(c²)≥K) ∈ (0,1),
 r_M=(M^{-1/4} sqrt(log M))^{1/D}.

Uniformly over G, for large enough M (depending only on c,K,D), there is a coupling of H_M with two iid bond-percolation subgraphs H^- and H^+ such that H^-⊆H_M⊆H^+ almost surely, and respective bond probabilities satisfy

 p^- = p(1−b_M)^2,  p^+=1−(1−p)(1−b_M)^2,
 b_M≤ C(c,K,D) r_M.

Moreover the constants and onset M can be taken uniform for c in any compact subinterval of (0,∞). This is a global simultaneous statement for all edges, even infinitely many. In particular all increasing measurable edge-events have probabilities between the corresponding iid probabilities. If p_c^{bond}(G)∈(0,1), define q_c(M;K,G)=inf{q∈[0,1]: P_{M,q}(H has an infinite connected component)>0}. On any countable locally finite G, the actual multilayer critical thresholds satisfy

 sqrt(M) q_c(M;K,G) = c_* + O(r_M),  p_K(c_*)=p_c^{bond}(G),

where the constant may depend on p_c,K,D. For K=1, c_*=sqrt[-log(1−p_c)]. No transitivity, amenability, lattice geometry, or regularity beyond bounded degree is used. The theorem concerns threshold for existence of an infinite component, not arbitrary finite graph giant limits without hypotheses on the iid giant transition, nor critical behavior exactly at c_*.

## 2. Uniform good-reference construction

Fix an enumeration v_1,v_2,... of V (finite similarly). The actual marks S will be generated sequentially together with reference marks R, iid comparator edge bits T and iid bad flags F. The reference marks are NOT claimed iid. Let μ be the product Bernoulli(q) law on the layer subsets. Set

 m=Mq=c sqrt(M),  a=A M^{1/4} sqrt(log M),  L=ceil(B log M),

where A and B are fixed sufficiently large constants. The reference invariant at each stage is

 (i) ||R_v|−m|≤a for every revealed vertex;
 (ii) |R_u∩R_w|≤L whenever u,w are distinct revealed vertices at graph distance at most two.

All distances refer to fixed G, not the random graph. For the next v and a candidate X drawn from μ independently of all previously generated variables, let Good_v(X) require (i), and (ii) between X and all previously revealed reference marks within distance two of v. Uniformly in every history satisfying the reference invariant:

 P_μ(Good_v(X)^c)≤ε_0(M)=O(M^{-2}).

Indeed, |X|~Bin(M,q), mean m, so the standard Bernstein/Chernoff bound gives P(||X|−m|>a)≤2 exp[−a²/(2(m+a/3))], at most O(M^{-3}) for sufficiently large A. For every previous eligible R, |R|≤m+a≤2c sqrt M for large M, and |X∩R|~Bin(|R|,q), mean≤2c². With threshold L, the elementary factorial moment bound P(|X∩R|≥L)≤ (2e c²/L)^L is O(M^{-3}), for large M (any fixed B>0). There are at most D+D(D−1)=D² previous eligible vertices. Union bound proves the claim. On a compact c interval all estimates are uniform. Thus the conditional law μ(·|Good_v) is always well-defined, regardless of reference history.

Given history, first define a target joint conditional law (prior to coupling) of (S_v,R_v,H_v): draw S_v~μ, if good then set R_v=S_v,H_v=0, otherwise draw R_v independently from μ(·|Good_v),H_v=1. This makes R_v always good, actual S_v exactly μ conditional on the full past, and H_v independent of R_v conditional on the past with P(H_v=1)≤ε_0. This exact joint law will be retained under our next coupling, not merely approximated.

## 3. The fresh reference star has uniformly positive product minorization

Let u_1,...,u_d be v's already revealed neighbors, d≤D. Their good reference sets R_i=R_{u_i} have size m±a. As any two of these neighbors are graph distance at most two, their pairwise overlaps are at most L. Define disjoint exclusive sets E_i=R_i\(∪_{j≠i}R_j), and shared set J=(∪R_i)\(∪E_i). Then

 m−a−(D−1)L ≤ |E_i|≤m+a,   |J|≤binom(D,2)L.

For independent X~μ, the variables |X∩E_i| are independent Bin(|E_i|,q), and their respective activation bits 1_{|X∩E_i|≥K} have Bernoulli probabilities p_i satisfying uniformly

 |p_i−p|≤ |E_i|q² + ||E_i|q−c²|
 ≤ C M^{-1/4} sqrt(log M).

Explanation: independent Poisson(q) counts can be maximally coupled with independent Bernoulli(q) bits with mismatch probability ≤q² per count (elementary Poisson probabilities; or standard Le Cam bound with harmless factor two). The sum of independent Poisson(q) is Poisson(|E_i|q). Couple Poisson means separated by |λ−c²| through independent extra Poisson, whose nonzero probability≤|λ−c²|. This proves the bound for every activation threshold K. Replacing E_i by full R_i changes the star only if X hits J, probability ≤q|J|=O(M^{-1/2} log M). Product coupling of d independent bits gives TV error≤Σ|p_i−p|. Conditioning X on Good_v changes any pushforward law by TV at most P(Good_v^c) (exact TV between μ and μ conditioned on good). Therefore for reference R_v~μ(·|Good_v) the vector

 B=(1_{|R_v∩R_i|≥K}: i=1,...,d)

has uniformly TV distance≤ε_1=C M^{-1/4} sqrt(log M) to π_d=Bernoulli(p)^{⊗d}. In particular every atom t∈{0,1}^d has

 P(B=t,H_v=0 | past) ≥ (1−ε_0)(π_d(t)−ε_1)
 ≥ (1−δ_M) π_d(t),

where δ_M=C' M^{-1/4} sqrt(log M) chosen large enough, since π_d(t)≥[min(p,1−p)]^D>0. For d=0 the single atom has mass one and this inequality follows directly from ε_0. Uniform on compact c intervals because p_K(c) is separated from 0,1 there. For large M choose 0<δ_M<1 and the same deterministic δ_M at every stage.

## 4. Exact sequential common-mass coupling

For clarity we give the constructive finite-atom measure argument, avoiding any false assumption about independence conditional on rare global edge histories.

Given past, denote by ν the target conditional joint law of (S_v,R_v,H_v) from Section 2. On the event H_v=0 and B=t its mass is ≥(1−δ_M)π_d(t). Define a subprobability measure ν_t by taking exactly (1−δ_M)π_d(t) times the normalized restriction of ν to that event. Different t are disjoint, so ν_* = ν−Σ_t ν_t is a nonnegative measure of total mass δ_M. We now choose T_v~π_d and F_v~Bernoulli(δ_M) independently, both with distributions independent of the whole past. If F_v=0 and T_v=t, draw (S_v,R_v,H_v) from ν_t / [(1−δ_M)π_d(t)]. If F_v=1, draw it from ν_*/δ_M, independently of T_v. Each conditional measure is well-defined. Integrating over T_v,F_v yields exactly ν; hence (a) S_v retains law μ independent of the whole past, (b) reference invariant holds, (c) on F_v=0, S_v=R_v and B=T_v. The marginal flags and backward-edge comparator vectors have product distribution at every step conditional on all preceding variables. Thus over all steps the comparator bits T_e (one bit per undirected edge, assigned at the later endpoint) are genuinely independent Bernoulli(p) and all flags F_v genuinely iid Bernoulli(δ_M), independent of the entire comparator family. Likewise the actual marks S_v are iid μ, though not independent of T or F, which is neither needed nor asserted.

In finite G this is ordinary recursive sampling. In countable G, the finite conditional probability kernels on finite state spaces extend by the usual product construction (e.g. independent uniforms per step and inverse-CDF sampling) to all vertices. Every graph edge is eventually processed. All statements then hold simultaneously by countability.

On any edge e=uv, if F_u=F_v=0, both actual endpoint marks equal reference marks; the later endpoint's reference star agrees with T_e. If either flag is 1 there is no assertion about that edge. Writing actual edge indicator X_e, we have the deterministic sandwich

 T_e (1−F_u)(1−F_v) ≤ X_e ≤ 1−(1−T_e)(1−F_u)(1−F_v).

This is uniform, with original law exactly unchanged.

## 5. Absorb each bad vertex into independent edge sprinkling

The flags in the previous sandwich cause correlations between incident edges, but can be absorbed by iid per-incidence variables at a controlled small cost. Give each vertex D distinct slots, one for each incident edge and additional dummy slots as needed. Take b=δ_M^{1/D}. We can extend the coupling by choosing for each vertex its D independent Bernoulli(b) slot variables U_{v,j} under their product law conditional on AND_j U_{v,j}=F_v. This conditional law exists since under product law the AND has exactly probability b^D=δ_M of being 1. Conditional on the whole existing coupling choose these slot-vectors independently over vertices. Because the marginal flags are iid and independent of all T_e, after integrating them out the entire collection of U_{v,j} is iid Bernoulli(b) and independent of the entire comparator family. In particular F_v≤U_{v,e} for any incident edge slot e.

Define

 X^-_e = T_e (1−U_{u,e})(1−U_{v,e}),
 X^+_e = 1−(1−T_e)(1−U_{u,e})(1−U_{v,e}).

These satisfy X^-_e≤X_e≤X^+_e pathwise by the previous sandwich. Distinct edges use disjoint slot variables and distinct T_e. Consequently each of the two families is iid bond percolation, with respective parameters p(1−b)^2 and 1−(1−p)(1−b)^2. The two sandwich graphs are coupled, not independent of each other. This proves the claimed global theorem and rate. The case D=1 is included.

## 6. Actual threshold and finite graph consequences

For fixed countably infinite bounded-degree G with iid bond critical p_c∈(0,1), define p_c as usual by positive probability of existence of an infinite component. The event is increasing and measurable (countable union over vertices of existence of paths exiting arbitrary finite balls). Under locally finite G, changing finitely many edges cannot change existence of an infinite component, so zero-one also holds for iid bond and underlying iid vertex marks; not needed for the definition.

For any fixed c with p_K(c)<p_c, for all sufficiently large M the upper iid sandwich parameter p^+<p_c, hence multilayer does not percolate at q=c/sqrt M. If p_K(c)>p_c the lower iid sandwich parameter p^->p_c, hence it does percolate. The threshold for q is monotone by nested independent uniforms per vertex-layer. Since p_K(c)=1−e^{-c²}Σ_{j=0}^{K−1} c^{2j}/j! is strictly increasing from zero to one, unique c_* exists and this proves sqrt M q_c→c_*. Quantitatively, on a closed neighborhood of c_*>0, p_K'(c)=2c e^{-c²}(c²)^{K−1}/(K−1)! has strictly positive infimum, uniform sandwich parameter shifts ≤2 C r_M. Choose A_* sufficiently large and c_M^±=c_*±A_*r_M in that neighborhood. For large M their upper/lower parameters lie strictly below/above p_c respectively. Therefore c_M^-≤sqrt M q_c≤c_M^+ and desired error follows. Also for arbitrary finite bounded-degree G (or G depending on M and n), any increasing giant-size event satisfies the uniform iid sandwich. Thus any iid giant transition robust to fixed parameter margins transfers the corresponding strict sub/supercritical multilayer statements. There is no need to suppose that finite-dimensional convergence controls a graph-size-dependent event, and no claim for arbitrary graph sequence without iid transition assumptions.

## 7. Priority and scope

Live repository screen current main f692a228c3d7f0842d3925cad75dc6c860f69ae5 query exact 1402.7057, multilayer percolation, Guha Towsley Nain found prior Dec26 determinant-root classification (and TrueTuring independent finite uniqueness counterexample), not global stochastic sandwich. Distinct source conjectures. Direct primary followup arXiv1807.03650 §5.1 explicitly resolves finite graph independence with Thm5.2/Cor5.4 including K. Credit mandatory. Their Remark/related work at printed p22 also identifies finite original conjecture as established. Their proof on p17 uses an event that a given edge is unique among all E in its layer; union estimate over E, and finite-dimensional product Poisson limit. The prelimit threshold statement here is genuinely stronger than interpreting that limiting graph as iid: a sequence can converge locally to supercritical iid but have no infinite cluster at any finite index, absent a global comparison. Guha Appendix A Remark5 finite-M inequality q_c≤sqrt[-log(1−p_c)]/sqrt M remains outside our result; sandwich errors can have either sign. Direct searches current original IDs and authors, “multilayer percolation” “stochastic domination” “bounded degree” “critical threshold” found finite followup and generic 1-independent percolation work, no exact uniform sandwich. Indexed specialist archives queried separately before release; incomplete access cannot certify priority. No public edits, no independent audits yet, no new count for original conjecture, no Lean claim.

The mathematical contribution is the sequential good-reference construction plus exact relative atom minorization and independent per-slot absorption, establishing a topology-uniform product comparison on every bounded-degree finite/countable graph. No unbounded-degree graph claim, no fixed M exact threshold, no rates for K or degree growing with M, no critical window law or exact threshold side. 
