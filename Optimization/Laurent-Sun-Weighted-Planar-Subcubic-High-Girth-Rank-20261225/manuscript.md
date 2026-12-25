# Sharp square-root rank for weighted independent set on planar subcubic graphs, even with prescribed girth

Blake Stone · AI-assisted mathematical candidate · 25 December 2026. Companion to the planar square-grid universal quadratic-rank result [1], using its explicit swap-network witness. This concerns the actual weighted stable-set hierarchy of Laurent–Sun, not merely arbitrary binary pairwise potentials. No external referee, settled priority or Lean proof is claimed.

## 1. Statement and scope

Laurent and Sun [2], *Handelman's hierarchy for the maximum stable set problem*, arXiv:1305.7319v2, asked whether their rank is bounded by treewidth (CTW2013 short version explicitly treewidth+1). Their weighted stable-set polynomial for a graph H uses positive vertex weights w_v and edge penalties w_{uv}≥min(w_u,w_v):
    p_{H,w}(y)=Σ_v w_v y_v−Σ_{uv∈E(H)}w_{uv} y_u y_v.
Their Proposition 2 proves its maximum over the Boolean or continuous cube is α(H,w), the weighted independence number, by deleting the smaller selected endpoint of any conflict without lowering the objective. Their Handelman rank is the least t such that α(H,w)−p_{H,w} is a nonnegative linear combination of Boolean assignment indicators on at most t coordinates (equivalently fixed-degree square-free Handelman cone). The upper bound tw(H)+1 has a direct dynamic-programming proof in [1], with underlying Wainwright–Jordan local-marginal exactness prior explicitly credited.

**Theorem.** For each fixed integer g≥3 there are absolute positive integer weight bounds (independent even of g) and a constant C_g such that, for every integer t≥2, there exists an explicitly constructed planar graph J_{t,g} of maximum degree at most three and girth at least g, having at most C_g t² vertices, with positive integer vertex weights bounded by those absolute bounds, for which the weighted stable-set Handelman rank exceeds t. This holds for every edge-penalty choice allowed by Laurent–Sun on those vertex weights.

Moreover the standard edge-constrained Sherali–Adams relaxation of order t of the fractional stable-set polytope {y∈[0,1]^V: y_u+y_v≤1 for every edge uv} has a strict weighted independent-set objective gap for the same construction. Here order t means constraints obtained by multiplying each base linear inequality by any Boolean cylinder indicator on at most t variables, then multilinearizing; other indexing conventions differ only by an additive constant.

Consequently the worst-case exact weighted stable-set Handelman rank and Sherali–Adams rank among planar subcubic graphs of order at most N, positive integer bounded vertex weights, and any fixed minimum girth, are Θ_g(√N). Matching upper follows from usual planar-separator treewidth bound and exactness of treewidth-sized local consistency, credited [1,2,3]. Lower bound unconditional. It is distinct from known planar Sherali–Adams approximation schemes: gap may be small relative to optimum, but is strict and exact.

No unweighted stable-set rank claim. No SOS/Lasserre lower bounds or efficient approximate solutions claimed. Edge penalties are immaterial to lower certificate because every canonical lifted state used by it is independent.

## 2. Input from explicit planar QUBO witness

Use the following precise theorem from [1], summarized to delimit dependence. For each n≥2 a planar graph G_n of 4n²−3n vertices is obtained from n horizontal binary wires and n alternating adjacent-swap layers. Schedule reverses token order and each pair of original tokens meets once. Each swap uses three XOR gates with a private auxiliary per XOR, quadratic Boolean penalty (a+b−c−2d)², multilinearized using x²=x. Wire edge uses equality penalty (u−v)². Adding initial unary reward, subtracting product of two input bits at every swap, and subtracting twice sum of elementary penalties defines square-free quadratic p_n supported on G_n. Every coefficient is integer bounded absolutely by a constant, G_n bounded degree.

Unique canonical satisfying lift φ:{0,1}^n→{0,1}^{V(G_n)} has each coordinate a function of at most two original bits (swap outputs just permute tokens). It gives
    p_n(φ(x))=Σ_i x_i−Σ_{i<j}x_i x_j.
Every arbitrary assignment has p_n≤1: if V elementary constraints faulty, at most 2V original token labels meet faulty swap or wire; if s original bits1, at least c≥s−2V never marked and every pair of clean labels contributes one interaction. Thus p_n≤s−C(c,2)−2V≤c−C(c,2)≤1. Canonical one-hot states attain1, all-zero canonical state0. This is exact input property needed. Standard XOR/Ising crossover prior Gu–Perales (2012) [4] credited there.

## 3. Local planar weighted independent-set encoding of any bounded-weight QUBO

Give general exact reduction for any square-free quadratic supported on planar bounded-degree graph G, with bounded integral coefficients and no constant term (constants easily removed). Write
    p(x)=Σ_v h_v x_v+Σ_{uv} c_{uv}x_u x_v.
Delete coefficient-zero interactions. For edge c<0 write term as −|c| 1{x_u=1,x_v=1}. For c>0 orient edge arbitrarily and use
    c x_u x_v=c x_u−c 1{x_u=1,x_v=0}.
Absorb extra unary contributions, giving
    p(x)=Σ_v d_v x_v−Σ_{e=uv} m_e 1{x_u=a_e,x_v=b_e},
where m_e=|c_e|>0, a_e,b_e∈{0,1}, d_v augmented unary integer. d_v bounded by original coefficient bound times (1+maximum degree).

Fix a plane embedding of G. For vertex v of degree d(v), introduce even cycle length 2m_v where m_v=max(2,d(v)). Label vertices in cyclic order
    v_1^0,v_1^1,v_2^0,v_2^1,…,v_{m_v}^0,v_{m_v}^1.
Allocate each incident edge a distinct pair (v_j^0,v_j^1) in cyclic order of edges around v. Give every cycle vertex positive integer base weight M; additionally give one designated state1 vertex extra weight d_v if d_v≥0, or one designated state0 vertex extra weight −d_v if d_v<0. Choose same integer
    M=1+max_v (|d_v|+Σ_{e incident v}m_e).
Weights remain positive bounded integers whenever original degree and coefficient size bounded.

For each original edge e=uv join its state port u_j^{a_e} to state port v_l^{b_e} by private path length three, with two internal vertices z_e,z'_e each weight m_e. No direct edge between ports or other edge between distinct variable cycles. Plane embedding: replace each vertex disk by port cycle in incident rotation order, each length-three private path along corresponding old edge strip. Distinct consecutive pairs in each disk can be reached from their edge strips without crossing. Each cycle vertex degree2 or3, internal vertices degree2. Result H(G) subcubic and triangle-free: each cycle length≥4, any edge leaving a cycle enters private length-three path between distinct cycles. Total vertices 2Σ_v m_v+2|E(G)|=O(|V(G)|) for bounded degree.

Every maximum-weight independent set contains exactly m_v vertices of each cycle. Even cycle C_{2m} has independent sets of size at most m, and only two alternating parities have that size: between successive selected vertices at least one unselected, equality forces exactly one each. If fewer than m_v on cycle v, replace by either full alternating parity. Gain at least M base weight, lose at most |d_v| unary reward. Remove any selected adjacent internal vertices conflicting with newly selected ports. At most one internal vertex adjacent on each incident path, lost weight at most Σ_{e incident v}m_e. No other vertex interacts with changed cycle. Strict improvement by choice M, preserves independence and other cycles. Thus all optima full alternating parity, interpreted as variable bit x_v.

At fixed parities private path interior optimum m_e unless both endpoint ports selected, then both internal vertices forbidden and optimum0. Indeed adjacent internal vertices allow at most one; if at most one endpoint selected at least one internal vertex available. Deterministic choice: select first interior if first port unselected, else select second if second port unselected, else neither. No interactions between distinct private interiors.

Cycle weight for chosen parity M m_v+d_v x_v−min(0,d_v). Thus optimal independent-set weight at fixed x exactly C+p(x), with
    C=MΣ_v m_v+Σ_e m_e−Σ_v min(0,d_v).
Every x yields canonical independent set attaining this value, every global optimum full cycles and optimized interiors. Hence α(H(G),w)=C+max p.                  (1)

Holds including isolated vertices (use C4), positive/negative unaries. Canonical lift F(x) local: cycle vertex depends only on x_v, private path vertex only the two endpoint bits, at most two QUBO coordinates. For G_n from §2, every coordinate of F∘φ depends on at most four original n input bits. Weighted score C on all-zero original input and C+1 on every one-hot. This locality, not just optimization-equivalence, transfers hierarchy rank.

## 4. Prescribed girth

H(G) already triangle-free. Given fixed g≥3 choose k≥0 with 4(2k+1)≥g. Replace each edge uv by path odd length 2k+1 with 2k private internal vertices, all weight W=max_v w_v. Retain old vertex weights; k=0 leaves unchanged. Result J planar subcubic. Each cycle follows whole subdivided paths (internal degree2), therefore old cycle length times 2k+1, girth≥g.

For k≥1 fix any selected original subset S, not necessarily independent. On path 2k internal vertices, maximum available independent interior k vertices if at most one endpoint selected, k−1 if both selected: removing first and/or last internal vertex leaves path 2k, 2k−1 or 2k−2 vertices, independence number k,k,k−1 (k=1 both yields empty). Thus optimized total
    k W |E(H(G))| + Σ_{v∈S}w_v − W e_{H(G)}(S).
Whenever selected edge exists in S, delete one endpoint (weight≤W), removing at least one penalty W and losing at most W reward. Iteration leaves independent S without lowering expression. Conversely maximum independent S attains expression with zero penalties. Therefore
    α(J,w')=k W |E(H(G))|+α(H(G),w).                (2)

Extend canonical old independent set deterministically by selecting alternating maximal independent choice in each available path beginning at its first available vertex. Endpoint choices determine this; optimum k vertices as old canonical sets independent. Each new coordinate function only of two old endpoint selection bits, hence at most eight original network bits. Existing coordinates retain prior ≤4 dependencies. All weights remain bounded by same absolute W independent of k,t; size increases O(k) factor depending only fixed girth g.

## 5. Exact rational dual obstruction including edge-constrained SA

Choose target t≥2, n=8(t+2)+1. Use G_n, then H(G_n), then J with prescribed g, denoted J_{t,g}. Let ψ(x) be composed canonical independent-set lift from n original inputs, including deterministic path choices. Every coordinate depends ≤8 original bits (also if k=0). Let C' denote constant C of (1) plus subdivision constant of (2). Then α(J_{t,g},w')=C'+1, canonical all-zero ψ(0) weight C', every one-hot ψ(e_i) weight C'+1.

Put r=8(t+2), n=r+1. Define signed finite evaluation functional:
    L(F)=(1−n/r)F(ψ(0))+(1/r)Σ_i F(ψ(e_i)).           (3)
L(1)=1. Any cylinder indicator on ≤t+2 graph variables depends on ≤8(t+2)=r original bits. If it vanishes at ψ(0), L≥0. If equals one there, at least n−r original basis inputs outside dependency set have same value one, thus L≥1−n/r+(n−r)/r=0. Hence L nonnegative on such cylinders and any nonnegative Boolean function of ≤t+2 coordinates (indicator expansion).

Every allowed Laurent–Sun edge penalty vanishes on canonical independent sets, so
    L(p_{J,w'})=C'+n/r>C'+1=α(J,w').
Since L(H_t)≥0, alleged certificate α−p∈H_t impossible. Exact rational solver-free obstruction to original weighted stable-set rank, not merely arbitrary quadratic rank.

For edge-constrained SA, each base cube bound y_v≥0 or 1−y_v≥0 and edge bound 1−y_u−y_v≥0 is nonnegative on all canonical independent states. Multiplying by indicator on ≤t variables adds at most two coordinates. For an edge, on all canonical states 1−y_u−y_v=(1−y_u)(1−y_v) since y_u y_v=0. Thus the product agrees on all evaluation states with a nonnegative Boolean function of ≤t+2 coordinates globally. Cube bounds already have that property. By (3), L of every multiplied base inequality nonnegative, including after multilinearization (pointwise equality on Boolean states). Moment vector from (3) feasible for stated SA order, weighted linear objective C'+n/r>α. No assumption of nonnegative global law.

J has O_g(n²)=O_g(t²) vertices, planar maxdeg3, girth≥g, absolute bounded positive integer weights. For sufficiently large N choose t=floor(c_g√N)≥2 with C_g t²≤N. Exactness rank lower Ω_g(√N) in both hierarchies; matching O(√N) is treewidth/planar separators, either via [1]'s direct polynomial certificate or classical bag consistency for SA. If exact order N desired, add isolated unit-weight vertices and select all canonically, adding same constant to true and pseudo objectives while preserving gap and girth. This proves stated sharp order.

## 6. Regression and prior

Exact checker checker.js (2552 bytes) tests local reduction §3. Actual run PASS45 full weighted independent-set enumerations (every candidate independent subset for seeded integer QUBOs on n=1,2,3); 210 all canonical assignments; max degree3. Checks true alpha against exhaustive Boolean objective plus constant, feasibility/weight of every canonical assignment, and degree bound. Companion [1] checker independently verifies swap schedule, XOR table, score and cylinder properties. General proof analytic; no numerical LP or finite instance inference substitutes.

Classical even subdivision and port-cycle motifs prior in planar Independent Set hardness reductions (e.g. Mohar 2001 Theorem4.1(a) variable cycles for planar cubic hardness). Claimed advance: precise locality-preserving weighted objective reduction and explicit all-order rational gap family with sharp square-root rank, including prescribed fixed girth. Not new general NP-hardness proof. General graph SA lower bounds include Atserias–Maneva (2013), Ω(N) ranks for vertex-cover/cut; no claim of first general-graph lower bounds. Planar SA approximation schemes and planar stable-instance exact algorithms are prior, distinguish from unconditional worst-case exactness. Conventional indexed searches for planar weighted independent set Sherali Adams rank lower, planar stable set hierarchy exact rank square root, and related degree/girth yielded prior approximation/general-graph bounds, not present sharp unconditional weighted planar family. Independent WRS direct 25 Dec: queries Conditions Beyond Treewidth, Sherali Adams grid, planar subcubic weighted stable set Handelman rank all zero; Laurent exact ID zero. Prior universal-grid live Hexagon/EvidencePress/LTS/AIProofWatch checks recorded in [1]. Priority provisional pending external scrutiny.

References:
[1] B. Stone, *Sharp linear Handelman and local-marginal rank of square grids, with explicit bounded-coefficient planar gaps*, AI-assisted companion 25 Dec 2026, exact source SHA256 018e66154edf17e40b309852e89e77451c7f930695693d4972c2fa0f66a98314 (prior-corrected v2).
[2] M. Laurent and Z. Sun, arXiv:1305.7319v2, §3 Proposition2, Definition1, §4 final question, https://arxiv.org/pdf/1305.7319v2 .
[3] R. J. Lipton and R. E. Tarjan, A separator theorem for planar graphs, SIAM J. Appl. Math. 36 (1979),177–189, DOI10.1137/0136016; Wainwright–Jordan 2004 exact local-marginal treewidth condition cited by Rowland–Pacchiano–Weller AISTATS2017 Thm11.
[4] M. Gu and Á. Perales, Encoding Universal Computation in the Ground States of Ising Lattices, Phys. Rev. E 86 (2012),011116, DOI10.1103/PhysRevE.86.011116, arXiv:1204.1084 §IV.
[5] B. Mohar, Face Covers and the Genus Problem for Apex Graphs, J. Combin. Theory Ser. B 82 (2001), Theorem4.1(a), DOI10.1006/jctb.2000.2026 (classical variable-cycle gadget use).
[6] A. Atserias and E. Maneva, Sherali–Adams Relaxations and Indistinguishability in Counting Logics, SIAM J. Comput. 42 (2013), DOI10.1137/120867834.
[7] Bilu–Linial Stability, Certified Algorithms and the Independent Set Problem, ESA 2019, DOI10.4230/LIPIcs.ESA.2019.7 (Sherali–Adams planar stable-instance algorithm; not exact worst-case rank).
