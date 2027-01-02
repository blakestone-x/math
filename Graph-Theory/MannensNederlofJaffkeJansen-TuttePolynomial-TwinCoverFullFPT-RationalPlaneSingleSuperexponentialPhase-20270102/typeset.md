# Exact Tutte polynomial algorithms at bounded twin-cover and the rational evaluation phase

## Abstract
We give a deterministic algorithm computing the full two-variable graphic Tutte polynomial in time \(2^{O(k\log(k+2))}\operatorname{poly}(n)\) on a simple graph with twin-cover number (k). For each fixed rational evaluation point ((x,y)), there is a precise single-exponential versus superexponential distinction. When (y=1) or (q=(x-1)(y-1)) is a positive integer, evaluation takes \(2^{O(k)}\operatorname{poly}(n)\) deterministic time. At every other rational point there is no \(2^{o(k\log(k+2))}\operatorname{poly}(n)\) algorithm even when the parameter is vertex cover, assuming ordinary ETH. The lower bound uses exact rational interpolation to force arbitrarily many distinct named anchor colors, and a valuation-separated product interpolation to extract all satisfied soft constraints and recover the exact number of satisfying assignments without any modular cancellation. No classification of polynomial versus single-exponential complexity within the first region is claimed.

## 1. Setting and antecedents
[MN] Isja Mannens and Jesper Nederlof, *A Fine-Grained Classification of the Complexity of Evaluating the Tutte Polynomial on Integer Points Parameterized by Treewidth and Cutwidth*, ESA 2023, DOI 10.4230/LIPIcs.ESA.2023.82, actual paper https://drops.dagstuhl.de/storage/00lipics/lipics-vol274-esa2023/LIPIcs.ESA.2023.82/LIPIcs.ESA.2023.82.pdf , §6 printed p.82:16 asks for the vertex-cover parameter, and for rational/real/complex extensions. Their forest compatibility rank/noncrossing basis (Lemma 4.12, Thm. 4.13, printed pp.82:12–13) underlies our single-exponential forest algorithm; their existing lower bounds in treewidth/cutwidth are not asserted to imply the vertex-cover bound. [JJ] Jaffke and Jansen, *Fine-grained parameterized complexity analysis of graph coloring problems*, Discrete Applied Mathematics 327 (2023), 33–46, DOI 10.1016/j.dam.2022.11.011, arXiv:1701.06985, Thm.12 and Claim13, give the grouped truth assignment and three separate palettes of colors construction underlying our lower bound. We use this elementary grouping explicitly; the new step is to implement its constraints at each fixed rational Tutte point outside the single-exponential region. Standard graph polynomial identities and the Potts expansion are credited, not new.

A twin cover X intersects every edge whose endpoints are not true twins (equal closed neighborhoods in the original graph). Thus G-X consists of disjoint complete components C; every component has a common neighborhood J(C) in X. Indeed any remaining edge joins true twins, and equality propagates along paths. Conversely this component property suffices for the parameter. A minimum twin cover is obtained via standard branching vertex cover on the edges with unequal closed neighborhoods. Throughout write k=|X|, n=|V|, m=|E|. Every number output is represented exactly in binary or as a rational. Define Z_G(q,v)=sum_{F⊆E} q^{c(F)} v^{|F|}, where c(F) counts spanning connected components. The ordinary Tutte polynomial is

\[
T_G(x,y)=\sum_{F\subseteq E}(x-1)^{c(F)-c(E)}(y-1)^{|F|-n+c(F)}\qquad (1)
\]

In particular for v=y-1, q=(x-1)v, the polynomial identity

\[
Z_G(q,v)=q^{c(E)}v^{n-c(E)}T_G(1+q/v,1+v)\qquad (2)
\]

holds formally. At zeros of q or v use (1) or polynomial specialization, not division by zero.

## 2. Full polynomial by internal connected components
Let A_s(v)=(1+v)^{s(s-1)/2} and C_s(v) be the generating polynomial of connected spanning edge subsets of a labeled complete graph on s vertices. A_0=1, C_1=1 and choice of the component containing its first vertex gives

\[
C_s=A_s-\sum_{t=1}^{s-1}\binom{s-1}{t-1}C_tA_{s-t}\qquad (3)
\]

For a component of G-X of size m_0 with common neighborhood J⊆X, first fix the internal edge subset. Each of its connected components of size s attaches to exactly a subset S⊆J of X. If S is nonempty, each of its vertices chooses an independent nonempty subset of the s possible edges, giving attachment weight

\[
C_s(v)\big((1+v)^s-1\big)^{|S|}\qquad (4)
\]

If S={} instead use weight q C_s(v); the connected component is completely finished outside X. A nonempty S merges its vertices in the partition of X. Write π_S for the partition whose only potentially nonsingleton block is S; π_{} and π_{single} are discrete.

A table L_t indexed by set partitions of X counts all choices on t outside vertices in this clique; it records the induced connectivity on X and finished outside components. Initialize L_0(discrete)=1. For each s≤t, S⊆J, and partition ρ in L_{t-s}, add binom(t-1,s-1) times L_{t-s}(ρ) times (4) (or qC_s for S empty), to L_t(ρ∨π_S). This is a bijective recurrence, since the first outside vertex uniquely identifies its internal component, and connected selected edge subsets and external attachment choices are independent. The other internal components have no selected edges to it. Starting with discrete X, process all edges internal to X by include/exclude, merging their endpoints and multiplying by v if included. Process each module L_m0 by multiplying and joining partitions. Finally multiply each entry for π by q^{|π|}, and sum: every surviving connected component meets X and corresponds to precisely one block of π. This is exactly Z_G.
There are B_k≤k^k partitions; products take at most B_k² operations, and the remaining indices are polynomial in n and 2^k. Polynomial degrees are bounded by n and |E|, nonnegative actual counts by 2^{|E|}; the integer subtraction in (3) likewise has polynomial bit length. Thus time 2^{O(k log(k+2))} poly(n) bit. Recover T by reindexing each monomial q^a v^b as (x-1)^{a-c(E)}(y-1)^{b-n+a}, and optional binomial expansion. This proves the full-polynomial theorem, including disconnected and empty graphs.
More generally each outside module may consist of d twin classes, each complete or independent, with between-class adjacency complete/empty and a specified common X-neighborhood per class. For fixed d repeat (3) with vector sizes and anchored component choices. The all-edge polynomial is (1+v) raised to the potential internal edge count; the binomial coefficient is the product over classes, with first class anchor removed. A cover vertex u has s_u available neighbors in that component, so (4) is C_vector ∏_{u∈S}((1+v)^{s_u}-1). The result costs 2^{O(k log(k+2))} n^{O(d)}. We assert XP in d, not FPT jointly in d.

## 3. Single-exponential evaluations
For fixed positive integer r=q, use the classical Potts identity

\[
Z_G(r,y-1)=\sum_{f:V\to[r]}y^{\#\text{monochromatic edges}}\qquad (5)
\]

Enumerate r^k color assignments on X. If outside clique has size m_0 and a_i cover neighbors colored i, its contribution is exactly
\[ m_0! [z^{m_0}] \prod_{i=1}^r\sum_{s=0}^{m_0}y^{\binom{s}{2}+a_i s}z^s/s!.\]
This is efficiently computable by rational polynomial multiplication and has polynomial bit complexity for fixed rational y and r. Multiply over modules, include y for each monochromatic cover edge and sum. Since r>0 and y≠1 equation (2) gives T by safe division; y=1 handled below.

For y=1 equation (1) includes only forests. Let R(π)=k-|π| and f(π,ρ)=1 iff R(π)+R(ρ)=R(π∨ρ), else 0. Joining two forests that intersect on X creates no cycle exactly when this compatibility condition holds. This follows by contracting each component on either side to a node in the bipartite incidence multigraph with the k shared vertices as edges; absence of cycles is precisely the rank equality. Components avoiding X are already finished and irrelevant. For each internal outside tree of size s, attaching to S requires exactly one edge per u∈S; the weight in size variable z is t_s s^{|S|} z^{s-1+|S|}, t_1=1 and t_s=s^{s-2} for s≥2 by Cayley's theorem. Internal connected subsets that are not trees cannot occur. Repeat the partition recurrence with this weight and merge only compatible states, retaining forest size polynomial.
Here we explicitly use MN's forest-compatibility compression: a row indexed by partitions is represented, for all tests f(π,τ), by a rational linear combination of the at most Cat_k≤4^k noncrossing rows. Their adjacent-transposition identity (Lemma 4.12) effectively replaces a row under a neighboring swap by a bounded linear combination of noncrossing rows when expressed in the noncrossing basis. Starting from a noncrossing row, O(k²) adjacent swaps that take its blocks to any specified partition yield this representation, reducing after each swap by their identity. This is 4^k poly(k) operations per input row with constant denominator per local rule. Coefficients have polynomial bit length over poly(n) such reductions: denominators divide a fixed constant to O(poly(n,k)) powers and absolute numerators grow at most exponentially in the number of local replacement stages along a derivation. The recurrence has polynomial depth (split t by s and append modules/cover edges).
Representation is a congruence for the compatible partition product. Indeed for fixed ρ,τ,
f(π,ρ) f(π∨ρ,τ)=0 when f(ρ,τ)=0, and equals f(π,ρ∨τ) otherwise,
because rank is subadditive under ∨ and equality of the full three-term rank sum forces equality in both intermediate joins. Thus replacing any factor by a represented factor retains all future tests. Restrict every table after each recurrence to noncrossing support, and compute pairwise products from at most 4^k states per factor and reduce each merged row. Time at most 64^k poly(n) bit (a larger absolute constant also suffices). Final total tests against discrete partition: f(π,discrete)=1 for every π. Formula (1) then reindexes the edge-size count b into (x-1)^{n-b-c(E)}. This proves deterministic single-exponential evaluation all along y=1, even x=1 or 0, and supplies its forest coefficient polynomial. We fully credit MN's noncrossing compression; the step here is extension to unbounded twin cliques through exact internal tree/attachment recurrence.

## 4. Formal Potts expansion and anchored colors at noninteger q
Fix rational y≠1 and q not a positive integer. A polynomial extension of (5) from positive integer q is

\[
Z_G(q,y-1)=\sum_{\pi\text{ partition of }V}(q)_{|\pi|}y^{e_{\rm mono}(\pi)},\qquad(q)_s=q(q-1)\cdots(q-s+1)\qquad (6)
\]

In every queried graph there is a core X and the other vertices are independent helpers, each with nonempty neighborhood in X. Every variable is connected to a reserved reference anchor by a direct core edge as described in Section 5. All queries will be connected (including zero repetitions of interpolated helpers). Hence the oracle gives the exact normalized quantity

\[
W_G=(y-1)^{n-1}T_G(1+q/(y-1),y)=Z_G(q,y-1)/q\qquad (7)
\]

At q=0 the last expression means the polynomial quotient evaluated at zero. No numerical divide by q occurs. For π a partition of X and a helper u with m_C neighbors in each block C, summing its colors contributes

\[
F_u(\pi)=q-|\pi|+\sum_{C\in\pi}y^{m_C}=q+\sum_{C\in\pi}(y^{m_C}-1)\qquad (8)
\]

Thus W_G=sum_π [(q)_{|π|}/q] y^{e_mono^X(π)} ∏_u F_u(π), again a polynomial identity. This follows immediately for positive integer q sufficiently large and therefore universally. For y=0 use 0^0=1.

Our objective is to extract exactly the contributions where r specified reference anchors have mutually distinct colors (one exception below uses r+1 anchor vertices with a forced duplicate). When we subsequently enforce that all core variables use the reference colors, each surviving partition will have exactly r blocks and the common nonzero rational factor

\[
D_r=(q)_r/q=\prod_{i=1}^{r-1}(q-i)\qquad (9)
\]

For q=0 this is (-1)^{r-1}(r-1)!. Division by this factor is always over Q. The excluded positive-integer q are precisely the points where arbitrarily many distinct named anchor colors could make this factor zero. Exact projections on anchor separations are the first step; Section 5 then extracts simultaneous constraints by valuation-separated interpolation, entirely over Q.

### 4.1 Anchor separation by interpolation, including every rational exception
Place the reference anchors as a complete graph in the core. For generic y, this serves connectivity and contributes factor1 once the desired anchor separations hold. A pair helper adjacent to two anchors has weight A=q-1+y² if their colors equal, and B=q-2+2y if distinct, with A-B=(y-1)²≠0. For a family of M testers repeat each exactly t times, where t ranges from 0 to M. These outside vertices are all independent and their identical neighborhoods cause no difficulty. If B≠0, A≠0 and A/B≠−1, divide W_t by B^{tM}. The result equals sum_{e=0}^M U_e ((A/B)^e)^t, where U_e is the weighted total for partitions having e failed separations. The rational numbers (A/B)^e are pairwise distinct because A/B≠0,±1. Solve the exact Vandermonde system for U_0. If A=0 and B≠0 simply use t=1 and divide B^M. If y=0, anchor clique edges already force distinct colors; no testers needed. These rules apply to all generic points.

If B=0 then q=2-2y. We may assume y≠0,±1: y=0 already handled, y=1 excluded, y=-1 gives positive integer q=4. Add to the core one copy anchor a' for each anchor a, an edge aa', and a pair helper for aa'. These helpers are never removed by interpolation. They force equal colors by B=0 and give factor A≠0; each copy edge contributes y≠0. To test distinctness of anchors a,b use a helper adjacent to a,a',b. Conditional on forced equalities, its equal and distinct factors respectively are
A21=(y-1)(y²+y-1), B21=y(y-1).
Their ratio (y²+y-1)/y is not 0,±1 at rational y outside the excluded values (the zero roots are irrational; +1 gives y=±1 and −1 gives y²+2y−1=0, with irrational roots). Apply preceding interpolation to all anchor pairs. Divide out (Ay)^r.

If B≠0 and A/B=-1 then q=(3-2y-y²)/2. Again y≠0,±1 (y=-1 gives positive integer q=2). Take r−1 usable color anchors and two sentinels s,s' in the same reference clique. Require s=s' by exactly (W_1-BW_0)/(A-B), where W_1 adds one pair helper adjacent to s,s' and W_0 does not. This linear combination commutes with every other tester projection. For each usable anchor a make a tester adjacent to a,s,s'. Conditional on s=s', the ratio of its equal/distinct factors is 2y-1, with distinct factor (y²-1)/2≠0 and ratio not ±1. It may be zero, handled by the t=1 rule. Extract the case every usable anchor differs from sentinel. For each pair of usable anchors, make a tester additionally adjacent to l of the two sentinels. Conditional on preceding separations, factors are A'=A+y^l-1 and B'=B+y^l-1. Choose l∈{1,2} with B'≠0, possible since y≠0,1; A'-B'≠0 and A'+B'=2(y^l-1)≠0 (y≠±1). Apply generic interpolation, nested with the previous projections. Exactly r distinct reference colors remain and the core clique contributes y for its unique monochromatic edge ss', which we divide out. The sentinel is not usable in the small assignment palettes, though it can be used in filler sets of anchors.

All equality-copy and reference tests are simple edges via independent helpers; arbitrary replication creates distinct vertices, not multiple edges. Number M=O(r²), query t≤M, number of nested Vandermonde queries polynomial in r. Ratios are fixed rational constants, so even largest exponents O(r^4) give polynomial bit complexity; fraction-free rational linear solve is polynomial. All divisions by nonzero rational constants are exact. Thus there is an exact polynomial number of oracle calls on polynomial-size graphs; additional core vertices O(r) only. This establishes the anchored projection over Q for every rational point in question. Subsequent family projections will be performed over Q as well.


## 5. Deterministic vertex-cover lower bound for every remaining rational point

We strengthen the lower bound to ordinary ETH by exact rational interpolation. No modular counting or random isolation is required. The key is to extract a whole family of soft constraints with at most four possible factors simultaneously using only polynomially many oracle calls.

### 5.1 A valuation-separated product projection
Fix a prime l>3 that does not divide the denominators of q,y, or the numerator of v=y−1 in lowest terms. Such a prime is a constant depending only on the fixed evaluation point. For s∈{1,2,3}, choose a positive integer M_s, as large as needed in the construction below, satisfying

\[
q+(M_s+s)v\equiv0\pmod\ell\qquad (10)
\]

The congruence has one residue class modulo l because v is a unit there. Write a_s=q+(M_s+s)v and

\[
w_{s,j}=a_s+jv^2,\qquad j=0,\ldots,s\qquad (11)
\]

Choose M_s also to avoid the at most s+1 exact rational roots of these expressions, so all w_{s,j} are nonzero. Then the l-adic valuation of w_{s,0} is positive, while the valuation of every w_{s,j} for 1≤j≤s is zero. This is because their residues are j v²≠0 in F_l and their denominators are coprime to l. The modulus is used only to choose sizes and distinguish rational products, never to evaluate the oracle or count assignments modulo l.

Here is the projection lemma. Suppose that, conditional on earlier core partition restrictions, a family of H independent helpers all have their individual factors in the fixed set (11), where index zero designates failure. Remove this family and hold every other factor fixed. For each integer b≥0, query the graph obtained by replacing each member of the family with b independent identical copies. A qualifying core partition has histogram e_0,...,e_s of factor indices, with nonnegative entries sum H, and contributes a term
U(π) (∏_{j=0}^s w_{s,j}^{e_j})^b.
There are at most binom(H+s,s)=O((H+1)^s) possible product values. Enumerate all histograms, compute and deduplicate their nonzero rational products, obtaining distinct P_1,...,P_D. The exact projected oracle values for b=0,...,D−1 form the Vandermonde system

\[
V_b=\sum_{d=1}^D C_dP_d^b\qquad (12)
\]

Invert this system over Q. Coefficient C_d is the sum of the original weights U(π) over partitions with that product. A product has valuation zero if and only if e_0=0; otherwise its valuation is strictly positive. Thus taking ∑_{d:ν_l(P_d)=0} C_d extracts exactly the sum of U(π) over partitions satisfying EVERY helper constraint. This operation removes the helpers' factors altogether: the extracted coefficients contain only U, with no remaining powers of the w_{s,j}. It works even if other factors are signed or zero. Histograms need not be uniquely encoded, because good and bad products are separated by valuation. It also works for H=0 with D=1 and P_1=1.

All oracle sizes and interpolation costs are polynomial in H and M_s, since s≤3 is fixed. Each P_d has numerator/denominator bit length O(H log(M_s+2)) at fixed q,y; powers b≤D−1 still have polynomial bits. The Vandermonde system can be solved exactly in polynomial bit complexity, for instance by clearing denominators followed by fraction-free elimination. A constant number of nested independent family projections also costs polynomially many queries: for an outer family use each needed repetition index, carrying out the entire earlier projection for that graph. Conditional identities for later families need hold only on partitions retained by those earlier projections. No simultaneous extraction of exponentially many independent individual constraints is needed.

### 5.2 Named assignment colors and exact domain projection
Let a 3SAT formula have N variables and polynomially many clauses (delete duplicate clauses; permit padding shorter clauses by repetition). Let Q be the largest power of two ≤N/log N for large N, and g=ceil(N/log2 Q). Partition variables into g blocks of log2 Q bits padding the last block with fixed zero bits. The Q assignment labels for each block correspond to bit strings; restrict the last block's domain to strings with the specified padding. Three disjoint palettes of Q named colors suffice, exactly the grouped encoding underlying JJ. There are three core vertices per block, one in each palette; each has an allowed list D_0 of at most Q colors in its palette. All colors will be supplied by the reference anchors constructed in Section 4.

Choose an integer r=12Q+C for a fixed sufficiently large constant C depending only on l, so r=O(N/log N) and at least r−1 usable anchor colors. In the opposite-ratio case one of the r distinct colors is a sentinel; it is not used in the assignment palettes, but can be used in filler sets. Reserve one anchor color f outside all three palettes. Each variable vertex has one direct core edge to that anchor, and no other core edges except the anchor/copy edges already specified in Section 4. This makes the query graphs connected even when all tester repetitions are zero. After domain restrictions these direct edges are nonmonochromatic and contribute exactly 1, also when y=0.

For s=1,2,3 choose M_s in the integer interval [ceil(r/3), floor(r/2)] satisfying (10) and avoiding the finitely many exact roots in (11). The interval grows linearly in r, so this is possible for all sufficiently large N; handle small input sizes by brute force. In all cases M_s≥3Q (for large N), and M_s≤r/2.

For a variable with allowed list D_0, choose two sets A_1,A_2 of reference anchor colors, each of size M_1, with intersection exactly D_0. This is feasible because |D_0|≤M_1 and 2M_1−|D_0|≤r. Choose one actual anchor vertex per relevant color, never both duplicates. For each set use one helper adjacent to this variable and the anchors in A. Conditional on exact anchor separation (and sentinel/copy equalities if present), the helper factor from (8) is a_1 if the variable color is outside A, and a_1+v² if inside. This formula also holds if the variable uses an additional color not among the r reference colors; in that case it is outside A. Thus the family projection (12) with s=1 applied to all domain helpers requires every variable in both of its sets and hence exactly in D_0. It also proves that no extra color class remains: every variable is in one of the already named r classes, and the only other core vertices are the anchors and explicitly forced duplicate copies. The core partition therefore has exactly r blocks. The reference clique's forced factors were already extracted/divided as in Section 4; the direct variable edges contribute 1 once domains hold. Every retained core partition now has identical falling-factorial coefficient D_r from (9). Divide by that nonzero rational exactly, including q=0. No modular inverse is used.

### 5.3 Forbidden tuples over disjoint palettes
For s=2 or3 variables from distinct palettes, and a particular forbidden tuple of values c_1,...,c_s, create one helper adjacent to these variables and to a set A of M_s reference colors. Require A to contain all permitted values from their respective domains other than c_i, and exclude c_1,...,c_s. Since palettes are disjoint the demands are consistent, involve at most 3Q colors in total, and M_s≥3Q leaves enough room. Since M_s≤r/2, there are also ample colors not among the excluded ones to fill it. Conditional on domain success, all neighboring variable colors are mutually distinct, and t of them belong to A precisely when t coordinates mismatch their forbidden values. The helper factor by (8) is a_s+t v² from (11). Its index is zero exactly at the forbidden tuple. Apply (12) simultaneously to the entire family of s=2 helpers, and then the entire family of s=3 helpers, after the earlier anchor and domain projections. Each removes its own factors and retains precisely all partitions avoiding all forbidden tuples in that family.

To synchronize the three copies of each block, impose on the first and second copies, and on the second and third copies, all forbidden assignment pairs with different underlying bit strings. This uses O(gQ²) helpers with s=2. For every clause use distinct palette layers for its three positions (pad by repeated literal if necessary); for each tuple of block assignments making its three literals false, create the corresponding forbidden tuple helper with s=3. Even if the same block occurs twice or thrice in a clause, its three layer vertices are different and previously synchronized, so the test is exact. Use O(m_clauses Q³) such helpers. Every accepted partition after all projections corresponds uniquely to one satisfying assignment and vice versa, since all palettes encode actual assignment strings and padding is fixed. The extracted rational value, after the exact division D_r, is exactly the number of satisfying assignments, not merely its residue modulo any prime.

All graphs in these nested interpolations are simple: each copy of a helper has the same core neighborhood but is a distinct independent vertex. Core edges consist of the reference clique, occasional equality-copy edges, and the one edge from each variable to f; hence the core and all helpers are in one connected component for every repetition count, including zero. The number of core vertices is r+O(r)+3g=O(N/log N), so the supplied vertex cover has that size. The number of graph vertices and edges, queries, and arithmetic bit complexity are polynomial in N. This follows from the fixed depth of nested projections (the anchor exceptional cases already require at most three nested projections; now add three family projections), the fixed possible number of factors per family, and the polynomial number of base constraints. At each point (7) uses exact T evaluation and multiplication by a nonzero fixed rational raised to a graph-size exponent. Its rational output bit length is polynomial in graph size by (1); all later arithmetic/interpolation keeps polynomial bit lengths. Exact division D_r has polynomial bit size and nonzero denominator because q is not a positive integer. For q=0 explicitly D_r=(-1)^{r-1}(r-1)!, computed as a nonzero integer.

### 5.4 Complexity conclusion
A deterministic exact algorithm at the fixed rational point in time 2^{o(k log(k+2))} poly(n) on graphs of vertex-cover number k would compute the number of satisfying assignments, and in particular decide SAT, in deterministic 2^{o(N)} time via our polynomial number of queries with supplied vertex covers O(N/log N). This contradicts ETH. For counting ETH it also contradicts that hypothesis directly. The same lower bound applies to minimum twin cover because this parameter is at most vertex-cover number. This matches the Bell-number-scale FPT upper bound in Section 2. We do not assert a uniform fixed-base lower bound on the single-exponential side or a full polynomial-vs-hard trichotomy on that side. The lower bound is ordinary deterministic ETH, not randomized ETH, and does not rely on a counting-to-decision random reduction.
## 6. Scope, source and novelty record
The historical vertex-cover evaluation question appears in MN §6. Our new full polynomial twin-cover algorithm and pointwise rational phase are exact under the above stated complexity assumption. Existing lower bounds for treewidth or cutwidth do not directly settle vertex cover. The forest rank/noncrossing identities, Potts expansion, and assignment grouping are prior, explicitly credited. No classification of individual polynomial-time points inside q∈positive integers or y=1, no fixed-base optimality in that side, and no continuum of irrational weights claimed. General bounded clique-width full graphic Tutte polynomial remains outside this theorem.

Primary source rechecked directly at §6 pp.82:16 (real/complex and vertex-cover questions), Lemma 4.12 pp.82:12 (constant matrices on four or five intervals and O(k) local reconstruction), and Theorem 4.13 pp.82:13. Stage zero: live records 2027-01-02 01:14 UTC WRS 14,045 and AIRR 5,303: full-record wide Tutte/vertex-cover/twin-cover/rational/Mannens aliases zero. Direct current sources MN and Jaffke–Jansen, general #ETH rational Tutte globally and bounded-width exponential/subexponential algorithms, no matching rational vertex-cover phase retrieved (independent priority worker). Director own immutable full tree 62a5c295 broad twin-cover/Tutte/chromatic/Mannens/Nederlof aliases zero. This is a scoped prior screen, not an absolute priority claim. Independent cold audits of the earlier randomized fallback were HARD; final deterministic improvement to Section 5 is pending fresh cold reconstruction.
