# All locally finite trees: finite-layer Perron-capacity equivalence and sharp second-order multilayer thresholds

Candidate, independent mathematical and priority audits needed. This is a distinct model-specific strengthening of prior methods, not first discovery of the tree capacity principle, finite graph Poisson independence, source regular branching recursion, or leading tree critical constant.

Primary Guha–Towsley–Nain–Çapar–Swami–Basu, *Spanning connectivity in a multilayer network and its relationship to site-bond percolation*, PRE93 062310 (2016), https://arxiv.org/pdf/1402.7057v4. Appendix A Theorem1 p12 already states leading tree threshold sqrt(M)q_c→sqrt[-log(1−p_c)], deriving it from limiting independent edges. Their §II Eq3/5 and Appendix C Prop7 give finite M determinant threshold for a locally tree-like random graph via mark-set cardinality. Their Appendix A Remarks4–5 and §I concern arbitrary graphs (finite-M upper conjecture false on cyclic tree-diamonds in separate note). §III.A lower q_c(M)≥q_c(1)/sqrt M conjectured for vertex-transitive graphs. Direct author followup Jiang–Nain–Towsley–Guha arXiv1807.03650 Theorem5.2/Cor5.4, §5.1 pp15–16 already proves general fixed finite graph asymptotic independence and permits activation multiplicity K. Here the arbitrary locally finite tree theorem gives exact finite M root survival equivalence to iid at a computable Perron eigenvalue, including critical boundary, and sharp next-order actual thresholds. Trees may have unbounded degree. Prior tree capacity method: Russell Lyons, *Random walks, capacity and percolation on trees*, Ann Probab 20 (1992), and Lyons–Peres *Probability on Trees and Networks*, §§5.3–5.4 (Theorems 5.14 ff., quasi-independent percolation lower bound, critical bond p_c=1/br(T)); https://rdlyons.pages.iu.edu/prbtree/book_pb.pdf#page=163 and https://www.stat.berkeley.edu/~aldous/206-SNET/Papers/lyons_peres.pdf#page=169. The leftmost-open-leaf method for ordinary iid is classical, e.g. Benjamini–Pemantle–Peres, *Martin capacity for Markov chains*, Ann Probab 1995, https://arxiv.org/abs/math/0404054, Theorem4.1. We explicitly use these mechanisms, proving the needed finite-state modification directly. A general target percolation need not have an upper capacity bound merely from quasi-Bernoulli lower bounds; our special fresh-branch conditional positivity is essential.

## 1. Statements

Let T be a connected infinite locally finite tree. For integers M≥K≥1, fixed q∈(0,1), assign to every vertex independently a random subset S⊆[M] whose elements independently present with probability q, law μ_q. Retain edge uv iff |S_u∩S_v|≥K (Guha model K=1). Write p_c(T) for independent bond percolation threshold, and q_c(M,K;T) for threshold of existence of infinite component in this multilayer graph.

Define a self-adjoint finite operator L on L²(μ_q) by

 (Lf)(A)=Σ_B μ_q(B) 1_{|A∩B|≥K} f(B).

It is zero on types with |A|<K. Its positive Perron eigenvalue r=r_{M,K}(q) equals its operator norm; on types of size≥K the compatible-type graph is connected (full type connects to all), with positive diagonal. The theorem:

(i) For any root o, any n≥1 and any nonempty subset of level n, the probability that some member is connected to o in the multilayer graph is bounded above and below by fixed positive constants times that probability in iid bond percolation with parameter r. Constants depend only on M,K,q, not on T,n,root or chosen subset. In particular root survival in the infinite tree is positive iff iid r root survival is positive. This includes equality at criticality, not a universal claim of critical extinction.

(ii) r(q) continuous, strictly increasing with r(0)=0,r(1)=1 (endpoint limits). If p_c(T)∈(0,1), then q_c(M,K;T) is the unique solution r(q)=p_c(T)=1/br(T), where branching number identity is classical Lyons. For p_c=0 or 1, multilayer q_c is 0 or 1 respectively, by strict comparison. The size-state Perron matrix is

 B_{ij}=q^j(1−q)^{M-j} Σ_{a=K}^{min(i,j)} binom(i,a)binom(M−i,j−a),   K≤i,j≤M,

with impossible binomial terms zero. K=1 exactly recovers source matrix before multiplication by mean excess C. No assertion about spurious non-Perron determinant roots.

(iii) For K=1 all locally finite trees with p_c∈(0,1) satisfy BOTH explicit finite-M bounds

 sqrt[1−(1−p_c²)^{1/M}] ≤ q_c(M,1;T) ≤ sqrt[1−(1−p_c)^{1/M}].

In particular p_c/sqrt M ≤q_c≤sqrt[−log(1−p_c)/M]. Source q_c(1)=p_c for a tree. Thus both upper and lower heuristics valid on this tree class; upper not valid on arbitrary graphs (separate counterexample).

(iv) Fix integer K≥1 and T with p_c∈(0,1). Write G_K(λ)=P(Poi(λ)≥K), g_K(λ)=G'_K(λ)=e^{-λ}λ^{K−1}/(K−1)!. Define c_*>0 uniquely by G_K(c_*²)=p_c. Then

 q_c(M,K;T)= c_*/sqrt M − [c_*² g_K(c_*²)/(2p_c)]/M + o(M^{-1}).

For K=1 this is

 q_c(M,1;T)=sqrt[−log(1−p_c)]/sqrt M
 − [−(1−p_c)log(1−p_c)/(2p_c)]/M + o(M^{-1}).

Leading term K=1 explicitly prior in source Theorem1. The negative finite-size correction is new candidate, not a numerical fit. Constants depend on p_c only, not degree bound; critical percolation at equality still depends on tree capacity.

## 2. Path estimates and finite-level capacities

Fix M,K,q. Restrict L to active types N={A:|A|≥K}. Since μ_q gives each type positive mass, Perron–Frobenius gives h(A)>0 there, Lh=rh. Extend h=0 on inactive types. For every active A and integer l≥0, the conditional probability of retaining all edges of a prescribed downward l-edge path from a vertex carrying A equals (L^l 1)(A) (using 1 on active types for l=0). With h_min>0,h_max<∞, positivity and h/h_max≤1≤h/h_min imply

 (h_min/h_max) r^l ≤ (L^l1)(A) ≤ (h_max/h_min) r^l

uniformly in A,l. For l≥1, unconditioned path from root has probabilities bounded between a r^l and b r^l with fixed a>0,b<∞ (multiply lower by μ_q(N)>0). For l=0 path open trivially; same after adjusting constants. Also r<1 for q<1 because every active row sum≤μ_q(N)<1, and r>0. For two vertices u,v at depth n, with deepest common ancestor at depth j, joint open-path probability≤b' r^{2n-j}: condition on open common path to ancestor and its active mark, then independent fresh marks on disjoint branches, use uniform upper. If j=0 no common-edge condition, bound remains by conditioning root; if j=n paths coincide and upper reduces to single path. Consequently ratio
 P(A_u∩A_v)/(P(A_u)P(A_v)) ≤ C r^{-j}.

For a nonempty finite subset W of depth n, denote its events A_u of connection to root. For any probability weights η on W, set
 Z_η=Σ_{u∈W} η(u) 1_{A_u}/P(A_u),  E Z_η=1.
 Its second moment ≤C I_r(η), where

 I_r(η)=Σ_{u,v∈W} η(u)η(v) r^{-|u∧v|}.

Define Cap_r(W)=(inf_{η∈P(W)} I_r(η))^{-1}. Paley–Zygmund/Cauchy–Schwarz gives
 P(∪A_u)≥ C^{-1} Cap_r(W).
The minimizer exists finite compact simplex but can also use inf. This is standard quasi-independent capacity argument with explicit finite-state path estimates; no lower capacity novelty.

## 3. Upper capacity bound by fresh branch after leftmost successful endpoint

Choose an arbitrary deterministic order of children at each vertex, inducing lexicographic left-to-right order of W. Work on finite subtree union of their root paths; all finite by local finiteness and n fixed. Expose root mark and perform depth-first oriented search, revealing a child mark only when its parent has a retained path from root, exploring children from left to right. On a closed edge do not reveal descendants. Stop at first hit of W if any. This exploration determines the leftmost connected member U∈W on E={∪A_u}; all earlier leaves tested or cut off. Let F be complete revealed history at stopping, including success or failure. No right-of-U branch beyond its deepest common ancestor with U has been explored when U found, because lexicographic DFS must finish or abandon every left subtree before advancing, and stops upon U. This is valid even if W is a proper subset, using only union-of-paths subtree.

For any v≥U in order on E, common path to LCA of U and v is known retained (if depth0 root is active unless U=root, impossible n≥1). Its ancestor mark is active. If v>U, branch marks beyond LCA are still unexposed and retain independent μ_q laws conditional on F: finite iid marks and adaptive reveal based only on observed coordinates preserve this exact independence. If v=U, its path already open. By Section2 probability of A_v conditional on F is at least c r^{n-|U∧v|}; for equality adjust c≤1. Divide by P(A_v)≤b r^n to obtain lower ratio ≥(c/b)r^{-|U∧v|}.

Let η be the conditional law of U given E (E has positive probability because any path can have all-full marks). With the preceding Z_η, conditioning on F then E yields

 1=E Z_η ≥ P(E)(c/b) Σ_{u≤v} η(u)η(v) r^{-|u∧v|}
 ≥ P(E)(c/(2b)) I_r(η),

since energy kernel symmetric and diagonal nonnegative. Therefore
 P(E)≤ (2b/c)/I_r(η)≤(2b/c) Cap_r(W).

This is the finite-state version of the classical leftmost iid upper-capacity argument. Importantly, we do not condition on a complete list of closed and open edges to the right, or on hidden actual states: those variables are exactly fresh. For iid bond parameter r, same elementary proof has exact path probabilities r^l, joint ratio r^{-j}, and upper and lower constants 2 and 1. Thus both processes have hitting probabilities comparable uniformly in W,n,root,T. No stochastic domination claim on entire cyclic graphs from this comparison.

Take W=whole level n. The events decrease with n and, by König infinity lemma for locally finite rooted tree, connection to arbitrarily distant levels means existence of infinite retained root component. Passing to limits gives positivity iff iid r. If any infinite component exists with positive probability, some vertex's root event has positive probability by countable union; conversely obvious. Hence equivalence also for global percolation. At fixed p_c equality, this criterion exactly transfers whichever critical survival behavior independent tree has. No universal critical extinction asserted.

## 4. Exact finite M threshold, monotonicity and both bounds on trees

On active types permutation symmetry of mark labels commutes with L. PF eigenvector unique up to scale, can normalize positive h and average over permutations to see it depends only on |A|. Evaluating on cardinalities i,j gives B_{ij} in (ii). At K=1 this sum counts all j-subsets minus disjoint j-subsets and is Guha's N_ij q^j(1−q)^{M−j}; regular branching or excess C times B source prior. General tree capacity reduction is separate.

For 0<q<1, conjugate L by sqrt μ_q weights to symmetric matrix, so continuity of top eigenvalue. Strict monotonicity can be verified with common mark generating space [0,1]^M, Lebesgue probability, S_q(x)={i:x_i≤q}. Then L_q is integral operator with kernel 1_{|S_q(x)∩S_q(y)|≥K}, equal nonzero spectrum as matrix on marks (range functions constant on cells). For q2>q1>0, kernels pointwise increase. If K<M, choose two distinct K-subsets A,B of overlap K−1 (possible), and x,y with these exact q1-marks; impose one missing label of A\B on y to lie in (q1,q2], positive-measure subset of cell pair. Then q1-kernel0 and q2-kernel1 there. The PF eigenfunction f1≥0 is strictly positive on both active cells, hence the Rayleigh quotient under L_q2 for f1 strictly increases. Thus r(q2)>r(q1) when q2<1 (also q2=1 obvious). If K=M operator rank1 and r=q^M strictly. As q→0 max row sum≤μ_q(N)→0, as q→1 constant test gives r→1. Uniqueness of solution and exact threshold now follow from capacity equivalence plus known iid p_c=1/br(T). At boundary r=p_c iid survival may be zero or positive, but monotone threshold inf remains the same. If p_c=0 or1 then all interior r∈(0,1) respectively strictly above/below, giving endpoints.

Let p_M=P(Bin(M,q²)≥K). By Rayleigh constant test, r≥p_M=E L(A,B). Since kernel is binary, Hilbert–Schmidt norm sqrt(p_M) is upper bound for operator norm, so

 p_M ≤ r ≤ sqrt(p_M).

For K=1 insert r(q_c)=p_c to get p_c²≤1−(1−q_c²)^M≤p_c, yielding stated bounds exactly. Lower ≥p_c/sqrt M follows 1−(1−x)^{1/M}≥x/M (concavity at x=0). Upper ≤sqrt[−log(1−p_c)/M] follows 1−e^{-t/M}≤t/M. This proves both source heuristics on trees only, not on all vertex-transitive graphs.

## 5. Sharp many-layer expansion of r

Let fixed K, c in a compact positive interval, q=c/sqrt M, λ=c², and p=G_K(λ)∈(0,1) uniformly away from both endpoints. All o and O estimates below uniform over this c interval. Work for each M in full space L²(μ_q), including inactive marks. Denote constant unit function 1, its projection J, P=I−J, compression C=PLP on 1-perpendicular, and g=PL1. Then p_M=⟨1,L1⟩=P(Bin(M,q²)≥K)=p+O(M^{-1}) by Poisson approximation (sum Bernoulli squares=Mq^4=c^4/M).

### 5a. Orthogonal spectral gap from L² kernel rather than one-step kernel

For two independently μ_q-distributed marks A,B, the kernel of L²(A,B) is the probability over independent X~μ_q of simultaneously |X∩A|≥K and |X∩B|≥K. The disjoint exclusive sets A\B, B\A have independent hit counts Bin(|A\B|,q), Bin(|B\A|,q). The joint event changes on replacing full sets by exclusives only if X hits A∩B, probability≤q|A∩B|. Its expectation is q·Mq²=Mq³=O(M^{-1/2}). Moreover q|A| has mean λ and variance M q³(1−q)=O(M^{-1/2}), so E|q|A|−λ|=O(M^{-1/4}); removing intersection adds expected O(M^{-1/2}). For each exclusive count, coupling binomial to Poisson of its mean incurs conditional TV≤|A\B|q², with expectation≤Mq³=O(M^{-1/2}), and changing Poisson parameter to λ costs expected absolute difference just bounded. Therefore E_{A,B}|L²(A,B)−p²|=O(M^{-1/4}), uniformly. Kernel difference bounded by1, hence its Hilbert–Schmidt norm is O(M^{-1/8})→0. In particular
 ||L²−p²J||→0, r²=||L²||→p²,
and for every f⊥1, ||Lf||²=⟨f,L²f⟩≤||L²−p²J||·||f||². Thus ||C||=o(1). This explains why one-step oscillating kernel does not invalidate spectral perturbation; only its square is compared to rank-one.

### 5b. Exact variance of conditional star mean

Let N=|A|~Bin(M,q), and S_N=P(Bin(N,q)≥K)=(L1)(A). Put Y=qN, E Y=λ, Var Y=Mq³(1−q)=c³ M^{-1/2}(1−q). Its fourth centered moment is O(M^{-1}): elementary binomial central fourth formula ≤C[(Mq)²+Mq], multiplied by q^4. For Poisson approximation of S_N to G_K(Y), error ≤Nq² and squared expectation ≤q^4 E N²=O(M^{-1}); valid even N=0. Taylor formula at λ with uniformly bounded second derivative of G_K on [0,∞) gives

 ||S_N−G_K(λ)−g_K(λ)(Y−λ)||_{L²}=O(M^{-1/2}).

Subtracting means changes norm by at most same order. Since standard deviation of linear term is O(M^{-1/4}), cross error in variance O(M^{-3/4}) and squared error O(M^{-1}). Consequently

 ||g||²=Var(S_N)= c³ g_K(c²)^2 M^{-1/2}+o(M^{-1/2}),

uniformly, with strict positive leading coefficient. For K=1 also directly Var(S_N)=(1−2q²+q³)^M−(1−q²)^{2M}, confirming coefficient c³ e^{-2c²}.

### 5c. Spectral Schur complement

In orthogonal decomposition R1⊕1^⊥, write L=[[p_M,g^*],[g,C]]. The top eigenvector has nonzero constant coefficient because PF eigenvector nonnegative and positive on active types. Since r→p>0 uniformly and ||C||→0, r−C invertible for large M, positive resolvent. Solving lower block and substituting in upper yields exact

 r=p_M+⟨g,(r−C)^{-1}g⟩.

Moreover (r−C)^{-1}=p^{-1}I+o(1) uniformly in operator norm, e.g. Neumann series since r bounded away from zero and ||C||→0. Inserting 5b and p_M=p+O(M^{-1}) proves

 r_{M,K}(c/sqrt M)=G_K(c²)+ [c³g_K(c²)^2/G_K(c²)] M^{-1/2}+o(M^{-1/2})

uniformly on positive compact c intervals. No reliance on uniform graph-degree bounds; this is finite mark-space spectral law. Signs positive. In particular asymptotic correction is from persistent mark-size variance, despite finite-dimensional iid limit.

## 6. Invert r exactly at the tree threshold

For p_c∈(0,1) let c_* the unique root G_K(c_*²)=p_c with derivative in c equal 2c_*g_K(c_*²)>0. Since r(q) strictly increasing, uniform (or pointwise at two margins) expansion implies c_M=sqrt M q_c(M,K;T)→c_*. This places c_M in a positive compact interval, so the uniform expansion can be substituted at c_M:

 0=G_K(c_M²)−G_K(c_*²)
   + [c_M³g_K(c_M²)^2/G_K(c_M²)] M^{-1/2}+o(M^{-1/2}).

Mean value theorem with derivative bounded below near c_* gives c_M−c_*=O(M^{-1/2}). Taylor once more at c_*, divide by M^{-1/2}, obtain
 sqrt M(c_M−c_*)→−c_*² g_K(c_*²)/(2p_c).
This is precisely sharp q_c correction (iv). Source leading asymptotic only for K=1; no novelty for leading constant or fixed-degree branching formula.

## 7. Prior gate and scope

Live main f692a228... searches exact 1402.7057/multilayer percolation/Guha Towsley Nain returned only prior determinant-root program. Direct author followup 1807.03650 finite iid graph limits explicitly prior. Targeted searches tree percolation marking types branching number spectral radius capacity returned standard Lyons/Pemantle–Peres target/quasi-independent methods, finite-state branching results, Mathieu–Temmel k-independent percolation bounds, and original source. The elementary capacity proof here is a model-specific application/extension of these known techniques, not a purported new general capacity theorem. The sharp next-order Perron correction appears distinct in screened sources (source Appendix A only leading, followup only finite Poisson convergence); priority provisional, specialty archives incomplete, direct LTS exact IDs both zero. No claim all cyclic graphs threshold from branching number, no deterministic nonuniform mark law across vertices, no growing K or M-dependent p_c asymptotic, no claim all vertex-transitive lower conjecture. No external peer review or full Lean formalization.