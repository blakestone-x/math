# Cubic regular closed-walk counterexamples with range O(max(t^{1/3},√(t/log n)))

Candidate companion, 27 December 2026 UTC. Independent review required. This is separate from the fixed-spectral-trap uniform-expander counterexample; here the trap grows and the graphs need not be expanders. No first-priority assertion.

## 1. Primary source and precise scope

Theo McKenzie, Peter M. R. Rasmussen and Nikhil Srivastava, Support of Closed Walks and Second Eigenvalue Multiplicity of the Normalized Adjacency Matrix, STOC2021, direct revised arXiv:2007.12819v3 (16 June 2023) https://arxiv.org/pdf/2007.12819v3, §6 printed p.19, Open Problem 3: asks whether the expected support of a rooted random closed walk of length 2k<n on every connected fixed-degree regular graph has a lower bound Ω(k^α) for some α>1/5, and particularly whether α=1/2 works. Their Theorem 1.3 gives a general bounded-degree lower exponent 1/5. This is the original source, not a question about arbitrary open walks.

Thomas Sauerwald, He Sun and Danny Vagnozzi, The Support of Open Versus Closed Random Walks, ICALP2023, DOI10.4230/LIPIcs.ICALP.2023.103, direct https://drops.dagstuhl.de/storage/00lipics/lipics-vol261-icalp2023/LIPIcs.ICALP.2023.103/LIPIcs.ICALP.2023.103.pdf, §4 Theorem4.1, already refutes the 1/2 proposal in the bounded-degree class via a path attached to finite binary tree, proving an upper bound O(t^{5/14}) up to the crossover t≈(log n)^{7/2}, and O(√(t/log n)) thereafter in the studied range t≤n^{1/5}. Its actual construction has degrees one, two and three, and is not regular. They also give the lower bound Ω(√(t/log n)) for bounded-degree graphs in the appropriate t-range (Theorem3.1). We credit the path/tree escape mechanism and these bounds explicitly: the proof below regularizes the trap and takes a sharper balanced parameter choice. We do not claim to be the first to disprove a broadly formulated half-power conjecture.

**Theorem.** There are absolute C,D0>0 such that for every integer D≥D0 and integer t with 2≤t≤2^{D/10}, a finite connected simple cubic graph G with n comparable to 2^D and designated root o satisfies

E_o[R_t | X_t=o] ≤ C max(t^{1/3},√(t/D)),

where R_t counts distinct vertices from time 0 through t. This holds for the lazy walk at every such t and the nonlazy walk at every even such t. The graph and root can be the same for those two versions at fixed pair D,t. Constants are independent of both parameters. In particular there exist simple cubic counterexamples to the α=1/2 regular question itself, and every α>1/3 is excluded by taking t→∞ with D≥t^{1/3}. The exponent interval left undecided is [1/5,1/3] rather than the earlier [1/5,5/14] bounded-degree range. When t≥D³, this upper order matches the source general lower bound Ω(√(t/log n)) in this parameter range, giving the exact order for the constructed examples. The result does not establish the universal exponent 1/3 lower bound, and the earlier polylogarithmic transition to the lower bound remains a separate question.

## 2. A finite simple cubic construction with explicit size

Let W consist of L diamond blocks, each K4 minus one edge, with the endpoints of that missing edge used as input and output ports. Each such port has degree 2; all other vertices have degree 3. Attach consecutive blocks by a single edge between output and next input, so only the two end ports have remaining degree 2. Attach two disjoint full binary trees of depth D, one at each end port by an edge to each tree's root. Each tree has levels 0,...,D and 2^{D+1}−1 vertices. Its root has two children plus attachment, its nonroot internal vertices have parent and two children. On each tree add a simple cycle through its 2^D leaves in any order. Since D≥2, these leaf-cycle edges are distinct and different from all tree edges, and each leaf becomes degree 3. Thus the full graph is connected, simple and exactly cubic, with

n=4L+2(2^{D+1}−1).

No global expansion is asserted. Define

L=ceil(A max(t^{1/3},√(t/D)))

where A≥1 is an absolute constant chosen below. Then with t≤2^{D/10}, for D large, L≤2A√t≤2A 2^{D/20}, and n comparable to 2^D, uniformly. In particular t<n. Denote the ordinary discrete-time simple random walk matrix by P=A_G/3 (A_G is adjacency), and its lazy version by P_l=(I+P)/2.

## 3. Lower bound on return probability inside the trap

The killed matrix P_W on W is the compression (no renormalization of probabilities when a walk exits). It is nonnegative irreducible real symmetric. Choose a test vector f constant with value f_j=sin(πj/(L+1)) on block j, j=1,...,L, and zero outside W. Let f0=f_{L+1}=0. The Dirichlet energy ratio is

⟨f,(I−P_W)f⟩/||f||²
 = [Σ_{j=0}^L(f_{j+1}−f_j)²]/[12 Σ_{j=1}^L f_j²]
 = (1−cos(π/(L+1)))/6
 ≤ π²/[12(L+1)²].

The first equality holds because only the connecting edges between blocks and the two boundary edges see nonzero differences, each once, and each block has four vertices; the usual cubic energy coefficient is 1/3. The second follows from the one-dimensional sine eigenvector identity. Therefore λ=λ_max(P_W) ≥1−π²/(12(L+1)²). Its positive ℓ²-normalized eigenvector ψ has some maximizing vertex o∈W with ψ(o)²≥1/(4L). The same eigenvector is top for the killed lazy matrix (I_W+P_W)/2 and its top eigenvalue is at least λ. At even t, the diagonal spectral expansion of P_W^t is a nonnegative sum; the lazy killed matrix has nonnegative spectrum at all t. Therefore in the allowed versions,

P_o(X_t=o) ≥ P_o(X_t=o, all times in W) = (P_W^t)(o,o) ≥ (4L)^−1 λ^t ≥ (4L)^−1 exp(−C0 t/L²)

for absolute C0 (for example C0=2 suffices). Apply the identical reasoning to the lazy matrix at all t. The full return probability denominator is thus common lower bounded, no conditional path independence used.

## 4. Bad returned paths: before visiting any leaf

Let a counted transition be a traversal of a tree edge (parent-child) in either binary tree, excluding the attachment from root to W and excluding self-loops and leaf-cycle edges. The radial increment of a counted transition is +1 when moving toward the leaves, −1 toward the root. Until first hitting a leaf, the sequence of radial increments has conditional probability of +1 at least 2/3 at every step. At nonroot internal vertices, the embedded nonholding next transition is exactly one of three neighbors so outward probability 2/3. At a root, any next counted transition must be departure toward a child; possible intervening deletions of time spent in W and at roots, or a change of which root is used, do not change its +1 increment. At the initial root departure from W, the first counted transition is also outward. For a formal infinite sequence, use successive counted transitions up to the first hitting of a leaf and then append fresh independent ±1 variables with probabilities 2/3,1/3. The next counted transition exists a.s. if no leaf reached by then because the finite irreducible chain eventually visits both tree edges. One can also obtain this directly by conditioning on the first counted transition's location.

Let S_k be the sum of the first k increments in this extended auxiliary sequence. For θ=(log2)/2,

E[e^{-θ S_k}] ≤ [ (2/3)e^{-θ}+(1/3)e^{θ} ]^k = q^k, q=2√2/3<1,

by iterated conditional expectation (outward increments only decrease the exponential). Hence P(S_k≤0)≤q^k.

A path starting and ending in W and never visiting a leaf necessarily has total counted increment zero: define radial height to be 0 in W and at each tree root, and the ordinary tree level elsewhere; uncounted moves do not change height. If it visits R_t>4L+2+s vertices, it visited more than s vertices outside W and the two roots, hence had at least s counted transitions, since each such visited vertex can first be reached only along a tree edge on a leaf-avoiding path. For any actual number k≥s of counted transitions, S_k=0. The union bound, extending over all k≥s, gives

P_o(X_t=o, R_t>4L+2+s, no leaf visit) ≤ q^s/(1−q).

This bound is the exact stopped radial argument rather than an independence assumption about the random number of counted transitions.

## 5. Returned paths that visit some leaf

Starting from a leaf of either tree, to hit W within t further steps it must hit the level-0 root of this same tree. For each departure from level D to D−1, before hitting level D again the embedded radial chain is biased outward with probabilities 2/3,1/3, regardless of laziness. The gambler's ruin probability from D−1 to level 0 before D is

[(1/2)^{D−1}−(1/2)^D]/[1−(1/2)^D] ≤ 2^{−(D−1)}.

This follows from the usual affine harmonic function of (1/2)^r, and remains true if the leaf cycle has taken arbitrary steps before departure. There are at most t such departure attempts in t discrete steps. Strong Markov at every departure gives union probability at most t·2^{−(D−1)} of reaching root within t. Applying strong Markov first at the first leaf visit, irrespective of which tree is hit, gives

P_o(X_t=o, some leaf visit) ≤ 2t 2^{-D}.

This controls returning paths that hit the artificial finite boundary; no coupling with an infinite tree or assumption on leaf-cycle mixing required.

## 6. Balance and resulting exponent

Combine the numerator bounds with the denominator:

P_o(R_t>4L+2+s | X_t=o) ≤ 4L exp(C0 t/L²)[ q^s/(1−q)+2t2^{-D} ].

Since R_t≤t+1, put s=ceil(K L) with a fixed large K and multiply by t+1 to bound contribution of this event to the expectation.

For the first term, t/L²≤L/A³ because L≥A t^{1/3}. Choose K with |log q|K>C0/A³+1. Then its contribution is at most C(t+1)L e^{-L}, uniformly bounded because t≤L³.

For the second term, t/L²≤D/A². Choose A so C0/A²≤(log2)/10. Since t≤2^{D/10}, L≤2A√t≤2A 2^{D/20} (for t≥2 and D≥1), this contribution is at most

C_A L (t+1)t exp(C0 D/A²) 2^{-D}
 ≤ C'_A 2^{D/20+D/5+D/10−D}
 = C'_A 2^{-13D/20},

uniformly bounded and tending zero. Thus

E_o[R_t | X_t=o] ≤4L+2+s+O(1)≤C max(t^{1/3},√(t/D)).

The argument gives the same root (the nonlazy killed top eigenvector maximizer) and construction for both allowed versions. With D growing and t≥D³ but t≤2^{D/10}, SSV Theorem3.1 applies since t≪n² log n, and log n comparable to D; their lower bound is at least c√(t/D) once t/D→∞. Hence the matched exact order in that range. With D=ceil(t^{1/3}) or larger, it instead gives the improved cubic O(t^{1/3}) counterexample; no claim of sharp universal matching lower there.

## 7. Priority and relationship with the fixed-trap result

The SSV path/binary-tree escape proof is explicit prior and is the inspiration; its numerical exponent 5/14 reflects the unbalanced slack used in their actual Theorem4.1. The improvement to 1/3 here is obtained by keeping constants in the t/L² versus s balance, while the diamond-chain and leaf-cycle construction additionally enforces genuine simple cubic regularity. Thus we do not claim an entirely new escape mechanism. Primary MRS latest v3 direct p19 confirms the fixed-degree regular quantifier. Direct ICALP PDF Theorem4.1 explicitly uses maximum degree 3 but actual tree/path graph is irregular. Its earlier stated negative answer to Open Problem3 must be understood as at least a negative result for the bounded-degree version, while our simple cubic example directly addresses the original regular hypothesis. No claim is made that the first part (some α>1/5) is answered.

Current direct focused queries for MRS/SSV and 1/3/5/14 support uncovered their own bounds and no exact cubic 1/3 construction. The live repository earlier exact MRS ID was absent, and SSV title/DOI hits were unrelated BIK reference paragraphs (current main may advance; recheck before release). Related 2026 Ramanujan bridge paper and Cambridge expander bridge long-time lower bound are discussed in the separate fixed-trap manuscript, neither concerns this growing nonglobal-expander family.

The companion is not part of the uniform positive-expansion theorem: the growing diamond chain has edge expansion at most 2/(4L), tending to zero. It extends the same source program with a distinct stronger global-cubic short-time upper bound. No proof of exact worst-case exponent, source unrestricted general graph lower bound, or priority settled beyond direct conventional checks.
