# Superlogarithmic hardness of approximating reversible f-Critical Set (Min-Rep)

Theorem. For every fixed ε∈(0,1), minimum reversible f-Critical Set has no polynomial-time approximation within 2^{(log_2 n)^{1−ε}} on connected simple bipartite n-vertex graphs of diameter≤4, unless NP⊆DTIME(n^{polylog n}) (quasipolynomial deterministic time). This complements the stronger-assumption-free-in-that-sense logarithmic hardness under P≠NP in 1305; the superlog bound uses the stronger standard quasipolynomial complexity assumption. No matching approximation upper bound claimed.

Primary hardness source: G. Kortsarz, On the Hardness of Approximating Spanners, Algorithmica30 (2001),432–450, author PDF https://sites.rutgers.edu/guy-kortsarz/wp-content/uploads/sites/855/2022/07/On-the-hardness-of-approximating-spanners.pdf, §5 Theorem5.4 (PDF p22): for every ε>0, Min-Rep admits no ratio 2^{(log n)^{1−ε}} approximation unless NP⊆DTIME(n^{polylog n}). The formulation just above theorem: label graph bipartite, each side partitioned into groups, superedge for each group pair with at least one actual allowed edge; find smallest set of label vertices containing both endpoints of some allowed edge for every superedge. This is exact input model here. No restriction on original number of groups or label degree. Also Dinitz–Kortsarz–Raz arXiv1203.0224v2 Theorem3.4 gives related stronger girth-restricted randomized-assumption result, not needed. This addresses Marcilon–Silva §5 approximation direction for their one-step reversible process.

## Reduction

Let N≥2 be number original label vertices, E actual allowed edges (≤N²), P superedges (≤N²). Exclude trivial empty superedge set (zero optimum) by solving separately. Thus OPT_MinRep≥1 and ≤N. Each superedge has at least one certificate edge by definition. Denote d_max maximum incidence of actual allowed edges at any label, s=max(2,d_max+1). Let M=10(N+1)^3, H=s+2, B=H+(M+1)N+|P|, L=(N+1)B+1. All polynomial counts, M≫s,|P|,H.

Construct bipartite graph with left:
- port x_v for every label v;
- test t_p for every superedge p;
- two forced sponsor vertices a_1,a_2.
Right:
- s forced sponsor vertices b_1,…,b_s;
- certificate z_e per actual allowed edge e=uv, which belongs to one superedge p;
- M distinct private leaves l_{v,j} for each port;
- L distinct private dummies d_{p,j} for each test.

Edges:
1. all a_i adjacent all b_j and all certificates, leaves, dummies (both a_i adjacent every right-side vertex);
2. every b_j adjacent every label port (not test vertices);
3. certificate z_e adjacent both ports x_u,x_v and test t_p;
4. leaf l_{v,j} adjacent its port;
5. dummy d_{p,j} adjacent its test.
No other edges. All sponsors threshold degree+1, port threshold s, certificate threshold2, tests/leaves/dummies threshold1. All thresholds positive and ≤degree+1. Graph simple, bipartite. Every right vertex adjacent both a_i, while every left nonsponsor has a right neighbor, so left pairs distance≤4, right pairs≤2, cross≤3; graph connected diameter≤4. Number vertices n=H+N+|P|+|E|+MN+L|P|=O(N^7) (M=O(N³), B=O(N⁴), L=O(N⁵)). Edges also polynomial in N. All copies are distinct ordinary vertices.

All sponsors belong to every critical S, since f>degree. For any S of size<L no test can belong: selected test threshold1 requires ALL neighbors selected, including its L dummies. If test outside, no adjacent dummy can be selected (threshold1 and outside test), but all dummies activate from sponsors. Thus all tests, dummies outside in every critical set of size<L.

Unselected ports activate from s right sponsors. If port selected, its M leaves and incident certificates are its only possible outside neighbors, and at most s−1 total may be outside. Hence at least M−s+1 of its own private leaves are selected; selected port plus those leaves cost≥M−s+2≥M/2. Conversely selecting a port together with all M leaves is always safe irrespective of chosen certificates, because its number of incident certificates≤d_max<s. If port outside, no private leaf can be selected (threshold1 would see opposite port), and all outside leaves activate from left sponsors.

Any unselected certificate activates because both a_1,a_2 selected. A selected certificate z_e must remain active with threshold2, i.e. at most one outside neighbor. Its two left sponsors selected, test outside, so BOTH endpoint ports selected necessarily and sufficiently. Each outside test t_p has only adjacent certificates and own dummies; dummies cannot selected, so it activates iff at least one selected certificate of that superedge. Thus from any critical S with |S|<L, the labels of selected ports form a valid Min-Rep solution. If number selected labels is r, |S|≥(M/2)r by disjoint private leaves and ports.

Conversely let R be any Min-Rep solution. Select all sponsors, R's ports plus all their leaves, and for each superedge one certificate edge whose two labels belong to R. All other vertices outside. By the preceding exact one-step conditions this is critical, size H+(M+1)|R|+|P|. Therefore graph optimum ≤H+(M+1)OPT+|P|≤B<L, and ≤2M OPT since OPT≥1 and H+|P|≤M−1. Every optimum has test/dummy exclusion; any approximation output below L does too.

Assume an algorithm returns an α(n)-approximate critical S, with α(n)=2^{(log_2 n)^{1−ε}}. Since n≤C N^7, for all sufficiently large N we have α(n)≤N+1 (subpolynomial in N). Thus |S|≤α B<L and we can extract Min-Rep label set R with |R|≤2|S|/M≤4α OPT. Also for sufficiently large N,
4·2^{(log_2(C N^7))^{1−ε}} ≤ 2^{(log_2 N)^{1−ε/2}},
because power 1−ε/2 dominates constant times power 1−ε. Finite smaller N can be solved exactly. This contradicts Kortsarz Theorem5.4 with parameter ε/2 unless NP⊆DTIME(n^{polylog n}). This is a deterministic polynomial-time approximation reduction; no approximation claim at ε=0.

Prior gate Dec22 exact searches on reversible one-step critical-set approximation, Min-Rep critical set, Marcilon-Silva and Hexagon/Omega found no matching result. Min-Rep hardness classical and credited. Independent internal cold audit passed. No graph of maximum degree/threshold bounded in construction; no polynomial-in-n lower ratio from this argument. The separate 1305 reduction proves no c ln n approximation under the weaker assumption P≠NP; retain both.
