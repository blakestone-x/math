# Three-copy continuant factors improve the spanning-tree spectrum exponent to one third

Private candidate, 29 December 2026. Primary Vishesh Jain, *The size of the spanning-tree spectrum of simple graphs*, arXiv:2605.25088v1, https://arxiv.org/html/2605.25088v1; International Mathematics Research Notices (2026), rnag281, DOI 10.1093/imrn/rnag281. Theorem 1.1 proves lower bound exp(c n log n) for every fixed c<1/4 and settles the order-of-growth conjecture of Chan–Kontorovich–Pak (Conj5.2), tracing back to Sedláček. In §1.1 lines96–105 Jain explicitly distinguishes two unresolved improvements: leading constant (1/4 not expected sharp; Cayley upper 1) and a long initial interval. Here we improve only the lower leading constant to 1/3, retaining elementary constructive method and allowing a quantitative lower-order estimate. The growth-order conjecture already solved by Jain is not ours, and the interval problem is not resolved.

Priority: Dec29 direct live WRS papers catalog 13,749 works, 13,943 versions, exact 2605.25088 zero; topical "spanning-tree spectrum" eight unrelated works (mostly Haar weights, domination, coalitions). Own math/science exact ID and topic returned only prior acknowledgment of Jain in Miyazaki–Pohoata–Zheng chromatic evaluation packet (immutable bd22c7a51173183357934a10c2940b8328f2e4aa), no proof of this improvement. Conventional exact author/source, "spanning-tree spectrum" "1/3", "three paths", "triple twin", and indexed WRS/Hexagon/aiXiv/Cinna/Luminary/TrueTuring searches returned original Jain only. Priority provisional, separate direct gate before release. Jain's anchor sharing, twin factor technique, continuant code and divisor bound method are essential prior and are explicitly credited; new contribution is use of three copies sharing two different invariant determinant factors rather than four copies of two different lengths.

## Theorem

Let T_n={tau(G): G simple graph on n vertices}. As n→∞,
 log |T_n| ≥ (n/3) log n − (n/3) log log n − O(n).
In particular liminf log |T_n|/(n log n) ≥ 1/3. The same lower bound holds restricting G to connected simple graphs. In fact the witness family can have O(n²/log n) edges. This is only a lower bound, not the exact leading constant, nor an interval result.

## 1. Continuants (Jain Lemma2.4)

Let m≥2 and q≥1 integer. For w=(w_1,...,w_m)∈{2,...,q+1}^m define K_0=1, K_{−1}=0, K_i=w_i K_{i−1}−K_{i−2}. K_i is determinant of T_i(w_1,...,w_i) with diagonal w_j and adjacent offdiagonal −1, other entries zero. Since w_i≥2, induction gives K_i>K_{i−1}>0 (i≥1). Hence
 w_i = ceil(K_i/K_{i−1}), K_{i−2}=w_i K_{i−1}−K_i.
Given ordered pair (K_m,K_{m−1}) recover all w exactly, including w_1=K_1. These are classical minus continued fractions, as used by Jain. Also K_i≤(q+1)^i by recurrence.

## 2. Three-copy graph

Take q anchor vertices a_1,...,a_q with star edges a_1 a_j for j=2,...,q. Add three distinct disjoint m-vertex paths, one for each c∈{1,2,3}, vertices u_{c,i}, i=1,...,m. Let d_i be degree of vertex i in P_m (endpoints 1, interior 2), and h_i=w_i−d_i. Thus 0≤h_i≤q, and both endpoints have h_i≥1. Join u_{c,i} to a_1,...,a_{h_i} for each c (empty when h_i=0). Finally add just one extra edge u_{1,m}u_{2,m}. This is simple, all paths connect to root a_1, anchors form a star, hence connected. N=3m+q. The number of edges is at most (q−1)+3(m−1)+3mq+1=O(mq+q+m).

Let L be its Laplacian and Q=L^{(a_1)} its reduced cofactor matrix obtained deleting row and column for a_1. Kirchhoff gives tau(G_w)=det Q. Use coordinates v_{c,i} for the three path copies, and remaining anchors. Without extra edge, the path block is diag(T_m(w),T_m(w),T_m(w)); each path has identical offdiagonal incidences to each anchor. The added edge updates only copy1/m and copy2/m by the rank-one matrix (e_{1,m}−e_{2,m})(e_{1,m}−e_{2,m})^T.

For a vector x∈Q^m define embeddings
 U_1(x)=(x,−x,0;0), U_2(x)=(x,x,−2x;0), U_0(x)=(x,x,x;0).
The zero denotes remaining anchor coordinates. The full rational coordinate space decomposes as direct sum U_1(Q^m)⊕U_2(Q^m)⊕[U_0(Q^m)⊕Q^{q−1}_{anchors}], because (1,−1,0),(1,1,−2),(1,1,1) form a basis of Q³. All three bracketed spaces are invariant under Q. On U_1 the anchor contributions cancel (sum across paths zero), and added rank-one edge sends U_1(x) to U_1(2x_m e_m), so Q|U_1=T_m(w)+2E_mm. On U_2, sum is zero and extra edge vanishes because first two coordinates equal, so Q|U_2=T_m(w). On the symmetric remaining space plus anchors, identical output on all three path copies and same first/second terminal means extra edge vanishes. In basis U_0(e_i) and ordinary anchor e_j the restriction matrix H has integer entries: paths to paths T_m; anchor to tied path entries original incidence 0 or −1; tied path to anchors sums three such entries; anchor block integer. This also covers q=1 (zero-dimensional anchor complement).

Rational basis need not be unimodular: determinant similarity is exact. Therefore
 tau(G_w) = det(T_m(w)+2E_mm) det(T_m(w)) det H
           = [K_m+2K_{m−1}] K_m det H.
Last diagonal determinant affine in its entry, slope cofactor K_{m−1}. Since graph connected, Q positive definite; all factors K_m+2K_{m−1},K_m positive and det H is positive integer by equality and its integer entries. Thus D_w=[K_m+2K_{m−1}]K_m is an actual positive integer divisor of tau(G_w).

This shared factorization is the improvement over Jain's simple graph family using two twin copies of full path and two of its prefix: our three equal paths yield two different determinant blocks within the same two-dimensional copy-index zero-sum space.

## 3. Word recovery and divisor counting

For a given positive value D, each ordered factorization D=ab with a>b determines the possible pair
 K_m=b, K_{m−1}=(a−b)/2.
The second value must be a positive integer and <b; otherwise no word. By Step1 each admissible factorization recovers at most one word. Hence #words giving D≤d(D), where d denotes positive divisor count. For any fixed spanning-tree count T, every word yielding tau(G_w)=T gives a positive divisor D|T; for each such D, number of words≤d(D)≤d(T). Therefore the number of words per T is at most d(T)^2. Since G_w simple connected with N vertices, 1≤T≤N^{N−2}, Cayley. Standard maximal-order divisor bound d(T)≤exp(O(log T/log log T)) uniformly for T≥3 (and small T absolute), implies d(T)^2≤exp(O(N)) uniformly 1≤T≤N^{N−2}. One may use elementary proof: if T≤N^N, prime factors p≤√N contribute at most (N log N)^{√N} = exp(o(N)); for larger primes p>√N, sum exponents≤2N and product(a_p+1)≤2^{sum a_p}≤exp(O(N)). This uniform O(N) proof avoids needing sharper Wigert theorem. Thus
 #different tau(G_w) ≥ q^m exp(−O(N)).
All inequalities exact; words not assumed to give nonisomorphic graphs, multiplicity bound controls that indirectly.

## 4. All orders and quantitative estimate

For large target n choose q=floor(n/log n) and m=floor((n−q)/3). Then q≥1,m≥2, N=3m+q≤n and n−N≤2. Pad with n−N new leaves incident to a_1. Each added edge is a bridge and belongs to every spanning tree, inducing bijection of spanning trees before and after padding. Graph remains connected/simple. Edge bound O(mq+m+q)=O(n²/log n). Word count lower:
 log|T_n| ≥ m log q − O(n).
 q=n/log n+O(1), m=n/3−n/(3 log n)+O(1); log q=log n−log log n+O(log n/n).
Hence m log q=(n/3) log n−(n/3) log log n−O(n), as required.

## 5. Scope

The leading lower constant 1/3 is a substantive factor 4/3 improvement over Jain's 1/4 lower constant, but upper constant 1 remains and both exact optimum and initial interval remain open. No claim of priority for asymptotic growth order, continuants or determinant/divisor method; Jain's original proof and conjecture resolution are indispensable. No public edits. 
