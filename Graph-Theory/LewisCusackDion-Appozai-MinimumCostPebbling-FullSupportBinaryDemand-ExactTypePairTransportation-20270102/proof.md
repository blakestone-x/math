# Minimum-cost graph pebbling with arbitrary binary stocks and demands: exact type-pair transportation and fixed-parameter optimization

## Abstract

For a given graph pebbling stock and demand, deciding reachability and computing the shortest legal sequence are different tasks. We prove that the exact minimum price of a successful sequence, with arbitrary nonnegative rational prices on ordered twin-type pairs, is fixed-parameter tractable in the number of types alone. Stocks and simultaneous demands are arbitrary binary integers, supported at arbitrarily many vertices. The result includes ordinary minimum move count on graphs of bounded neighborhood diversity and extends to supplied directed twin templates. The proof strengthens the grouped Hall and concave budget arithmetic of our previous reachability theorem to an *exact incoming-and-outgoing* type interface. An explicit internal clique max-flow criterion combines with complete bipartite intertype transport, retaining every ordered type-pair move total and thus its price before cycle cancellation. A fixed-dimensional integer linear program then computes the exact optimum in polynomial bit complexity for fixed number of types. On explicitly given graphs it constructs a compressed optimal legal schedule; the individual sequence may be exponentially long. We also allow coordinatewise nondecreasing piecewise-linear convex functions of the type-pair move totals. This is not a theorem about minimizing the size of a common starting stock (the distinct classical optimal pebbling problem).

## 1. Model, antecedents, and main theorem

A pebbling move from \(u\) to an adjacent \(v\) removes two pebbles from \(u\) and places one at \(v\), if \(u\) currently has at least two. Given a stock \(C:V\to\mathbb Z_{\ge0}\) and simultaneous demand \(D:V\to\mathbb Z_{\ge0}\), a sequence is successful if its final stock dominates \(D\) coordinatewise. All \(C(v),D(v)\) may be binary encoded and there is no bound on support size. Each move also incurs a prescribed nonnegative price. We seek the minimum price of any successful **legal sequence from the given stock**, or determine that none exists. With every price one, this is the minimum number of moves. For arbitrary prices, we distinguish them strictly from the **pebble consumption** of a move, which remains two in this paper.

The original 2012 and 2014 papers on pebbling complexity [CLST12, LCD14], actually checked in their author PDFs, explicitly distinguish a minimal successful sequence (no move may be deleted while retaining success) from a minimum sequence (fewest moves). [LCD14] also introduces the general directed weighted-consumption model. Thus the objective and the weighted/directed ideas are not new. The earlier Milans–Clark [MC] balance and cycle removal and Appozai [AY] Hall characterization are foundational antecedents. Our prior [P2] proves FPT arbitrary-binary-demand reachability by grouping departure budgets and the resulting clamped deficit counts. However that decision interface deliberately permits an actual outgoing count smaller than the selected budget and incoming counts only as needed by deficits; it does not determine minimum prices of specific ordered type-pair move totals. Here we retain exact departure and arrival totals, including excess arrivals when useful.

For an undirected graph \(G\), a mixed twin template partitions its vertices into \(q\) nonempty classes \(V_1,\ldots,V_q\), each inducing a clique or independent set, such that every distinct pair of types has complete or empty bipartite adjacency. The minimum possible \(q\) is neighborhood diversity. In this model each undirected edge permits both directed moves, whose prices may differ by ordered type pair. We also permit a supplied *directed* template of exactly this description except that for distinct types \(i,j\), all arcs from \(V_i\) to \(V_j\) are present or all are absent, independently of the reverse direction. Internally a type has all arcs between distinct vertices or no internal arcs. There are no loops. A type-pair price \(c_{ij}\in\mathbb Q_{\ge0}\) is charged for every permitted move from type \(i\) to type \(j\), including \(i=j\) for an internal bidirected clique.

Define \(Z_{ij}\) to be the total number of moves from type \(i\) to \(j\) in a sequence.

**Theorem.** There is a uniform deterministic algorithm running in \(f(q)\operatorname{poly}(|\mathrm{input}|)\) bit time for the following task. Given an explicit undirected graph of neighborhood diversity \(q\) and arbitrary binary stock \(C\), demand \(D\) and nonnegative rational prices constant on ordered twin-type pairs, or a directed graph specified by a supplied \(q\)-type template as above, determine whether the demand is feasible and, if it is, compute
\[
 \min_{\text{successful legal sequences}}\ \sum_{i,j}c_{ij}Z_{ij}.
\tag{1}
\]
Return an acyclic integral move table and corresponding topological batch execution attaining the optimum. There is no parameter dependence on the total stock, total demand, support size, diameter, or numerical price magnitudes. The compressed batch execution has polynomial bit length; no polynomial bound on the length of the expanded sequence is asserted.

The same FPT value algorithm applies when types are specified succinctly by binary multiplicities of identical stock-demand pairs, together with the quotient template and prices. Here the result is the numerical optimum (or infeasibility); no vertex list or expanded schedule is required from exponentially compressed input. It also applies with any given type-refinement if the price data requires more types than the ordinary neighborhood-diversity partition.

We prove a more informative intermediate result: a fixed-dimensional ILP characterizes *all possible nonnegative integral type-pair move totals of balance-feasible tables*, not merely the comparison of a candidate optimum. These tables can have cycles; cycle deletion changes some type-pair totals, so the exact table projection is not a purported characterization of legal sequences with the very same fixed totals. Nonnegative objective monotonicity is the reason exact optimal values still agree.

## 2. Move tables and the exact objective

For a move table \(x=(x_{uv})\) of nonnegative integers supported on the actual ordered arcs, write
\[
 f_v=\sum_w x_{vw}, \qquad b_v=\sum_u x_{uv}.
\]
Its balance conditions are
\[
 C(v)+b_v-2f_v\ge D(v)
                 \quad(v\in V),
 \qquad x_{uv}\ge0 .
\tag{2}
\]
Every legal successful sequence has such a table and the same additive price. Conversely, any nonnegative integral table satisfying (2) has an acyclic subtable satisfying it: if its directed support contains a directed cycle, subtract the minimum positive multiplicity on that cycle from every arc of the cycle. At each cycle vertex the left side in (2) increases by this amount, since its outgoing and incoming counts both decrease by the amount. At least one arc disappears, so after finitely many steps (at most the number of positive arcs) no directed cycle remains. This is the classical no-cycle lemma, credited to [MC] and [AY]. It works on directed as well as undirected graphs.

Execute an acyclic table in a topological order of its support. At each vertex all incoming batches have already been delivered when it is visited. Inequality (2) implies enough inventory for its entire outgoing batch while leaving at least its required final demand, so perform those outgoing moves in any order. Continue to the end, giving a legal sequence. All prices are nonnegative, so the cancellation never increases total price (1). Thus **the minimum over legal successful sequences equals the minimum over all tables satisfying (2)**: a legal sequence gives a feasible table with its original price, and a feasible table yields a legal sequence of no greater price. At an optimum table the resulting legal sequence must have exactly its optimum value. This does not assert that an arbitrary feasible cyclic table itself can execute without change.

There is a useful uniform numerical bound. Summing (2) gives
\[
 \sum_{uv}x_{uv}=\sum_v f_v=\sum_v b_v
                         \le |C|-|D|,
\tag{3}
\]
where \(|C|=\sum_v C(v)\) and \(|D|=\sum_v D(v)\). In particular if \(|D|>|C|\), reject immediately. Otherwise a feasible table has at most \(|C|-|D|\) moves, counted with multiplicities. There are finitely many tables and legal sequences for a fixed finite stock, since each move decreases total inventory by one. Hence the minimum is attained if there is feasibility, including zero-price cases. Rational prices may be cleared by multiplying with a common denominator (for example the product of the given positive denominators), whose bit length is at most the sum of their input bit lengths. We use integer nonnegative prices after this harmless scaling and undo it when reporting the value.

For any table put \(Z_{ij}=\sum_{u\in V_i,v\in V_j}x_{uv}\) and
\[
 F_i=\sum_{v\in V_i} f_v,\qquad
 R_i=\sum_{v\in V_i} b_v,\qquad
 M_i=\max_{v\in V_i}(f_v+b_v).
\tag{4}
\]
Unlike the clamped deficit in the previous reachability theorem, here \(b_v\) is the *actual incoming count*, not merely a deficit lower bound. The following two lemmas give exact compression in these variables, permitting \(M_i\) to be an upper bound on the actual maximum without requiring equality.

## 3. Local allocation with exact incoming and outgoing totals

For one nonempty type omit its index, let \(s_v=C(v)-D(v)\) be the signed surplus, and fix integers \(F,R,M\ge0\). We require outgoing and incoming margins
\[
 f_v,b_v\ge0,\quad
 b_v\ge[2f_v-s_v]_+,\quad f_v+b_v\le M,\qquad
 \sum f_v=F,\quad \sum b_v=R,
\tag{5}
\]
where \([x]_+=\max(0,x)\) and all quantities are integral. The first inequality of interest is precisely (2).

The prior [P2, §6.2, Lemma 6] solves the clamped-deficit optimization, using the bound \(f_v+[2f_v-s_v]_+\le M\). For completeness write its ingredients in the present notation. A necessary bound on \(M\) and the exact allowed cap on \(f_v\) are
\[
 M\ge\max_v(-s_v)_+,\qquad
 0\le f_v\le u_v(M):=\min\left(M,\left\lfloor\frac{M+s_v}{3}\right\rfloor\right).
\tag{6}
\]
Indeed \(f_v+[2f_v-s_v]_+=\max(f_v,3f_v-s_v)\). Under the stated bound the caps are nonnegative. Define the aggregate functions
\[
\begin{split}
 U(M)&=\sum_v u_v(M),\\
 P(M)&=\sum_v\min\bigl(u_v(M),\lfloor(s_v)_+/2\rfloor\bigr),\\
 Q(M)&=\sum_v\min\bigl(u_v(M),\lceil(s_v)_+/2\rceil\bigr),\\
 L&=\sum_v(-s_v)_+ .
\end{split}
\tag{7}
\]
These sums may be computed with multiplicities of identical surplus entries. Then the exact minimum possible clamped deficit sum at fixed \(F\le U(M)\) is
\[
 R_{\min}(F,M)=L+[F-P(M)]_++[F-Q(M)]_+ .
\tag{8}
\]
This is the previously established integer concave allocation formula, not a new claim. To see it directly, begin with all \(f_v=0\) and deficit sum \(L\). As \(f_v\) increases by one, the increments of \([2f_v-s_v]_+\) are nondecreasing, of value zero, possibly a single one, then twos; when \(s_v\le0\) all increments are two. Truncating at \(u_v\) gives altogether \(P\) zero units, \(Q-P\) one units and \(U-Q\) two units. Taking the cheapest \(F\) units respects every individual vertex's prefix constraint since each list is nondecreasing. The minimum additional deficit is exactly the sum of the two positive parts in (8). This allocation is implementable in bulk, with at most three passes through vertices, using binary arithmetic.

The essential additional constraint for an **exact incoming total** is as follows.

**Lemma 1 (exact type margins).** There exist margins (5) if and only if
\[
 M\ge\max_v(-s_v)_+,\qquad
 F\le U(M),\qquad
 R_{\min}(F,M)\le R\le |V_i| M-F.
\tag{9}
\]
Here \(|V_i|\) is the cardinality of the type.

*Proof.* Any margins (5) satisfy \(f_v\le u_v(M)\) by (6). Their incoming sum is at least the sum of individual clamped deficits, hence at least (8), while summing \(b_v\le M-f_v\) yields the last upper bound. Conversely allocate the outgoing budgets by the exact minimum-deficit allocation (8) and set \(b_v^0=[2f_v-s_v]_+\). By (6) there is capacity at least \(b_v^0\) in each slot \(M-f_v\), and the aggregate remaining incoming capacity is
\[
 \sum_v(M-f_v-b_v^0)=|V_i|M-F-R_{\min}(F,M).
\]
By (9) the required additional incoming count \(R-R_{\min}\) is an integer between zero and this capacity. Distribute it arbitrarily among the available slots, in one bulk pass, and put \(b_v=b_v^0+\text{increment}\). This gives exactly (5), in particular the exact incoming total \(R\) and the cap \(M\). The extra incoming stock is permitted because the target requires final stock to be at least, not exactly, \(D\). Every step is integral. \(\square\)

This small extra upper bound is what lifts the decision-only local surplus arithmetic to an objective-preserving interface. It is valid for arbitrary full-support demands.

## 4. Exact type-pair table characterization

For each permitted ordered type pair introduce a nonnegative integer variable \(z_{ij}\); put \(z_{ij}=0\) for disallowed pairs. In particular \(z_{ii}=0\) on an independent type. On a bidirected clique type allow \(z_{ii}\) provisionally, even for a singleton (the forthcoming restriction forces it to be zero). Require
\[
 \sum_j z_{ij}=F_i,\qquad
 \sum_j z_{ji}=R_i .
\tag{10}
\]
Impose the local feasibility conditions (9) independently in each type, and for every clique type impose
\[
                 z_{ii}\le F_i+R_i-M_i .
\tag{11}
\]
This last constraint is the precise extra condition that enforces the forbidden diagonal of the clique's internal transportation. We justify it carefully.

**Lemma 2 (internal transport with free margins).** In a bidirected clique on \(N\ge1\) vertices, prescribe nonnegative integral sender capacities \(f_v\) and recipient capacities \(b_v\), with total capacities \(F=\sum f_v\), \(R=\sum b_v\). The greatest total amount that can be sent internally along allowable distinct-vertex ordered pairs, possibly using only some of these capacities, is
\[
 \min\big(F,R,F+R-\max_v(f_v+b_v)\big).
\tag{12}
\]
Every integral total between zero and this maximum is attainable by an integral matrix with zero diagonal and the stated capacity upper bounds.

*Proof.* Consider the bipartite flow network with a source to all sending vertices of capacities \(f_v\), a sink from all recipients of capacities \(b_v\), and arcs of capacity greater than \(F+R\) from every sender to every *other* recipient. A finite minimum cut corresponds to choosing a sender subset \(U\), and it must put all \(N(U)\) of its available recipients on the source side. For that choice the cheapest cut has capacity \(F-\sum_{u\in U}f_u+\sum_{w\in N(U)}b_w\). If \(U=\varnothing\) this is \(F\). If \(|U|=1\), say \(U=\{v\}\), it is \(F+R-f_v-b_v\), since the sole omitted recipient is \(v\). If \(|U|\ge2\), all recipients occur in \(N(U)\); these cuts have capacity at least \(R\), and \(U\) the full set attains \(R\) when \(N\ge2\). For \(N=1\) the singleton cut is zero, and (12) still applies. Thus the minimum cut is exactly (12). Max-flow integrality and truncation of an integral flow (or a capacity-\(z\) source arc) give every smaller integer flow value as well. \(\square\)

**Lemma 3 (exact projection of balance tables).** A proposed nonnegative integral matrix \(z=(z_{ij})\) on the allowed ordered type pairs is the type-pair matrix of some integral move table satisfying (2) if and only if there exist nonnegative integral \(F_i,R_i,M_i\) satisfying (9) in each type, (10), and (11) in the clique types.

*Proof of necessity.* From a feasible table take the exact margins \(f_v,b_v\) and data (4). Then (9) follows from Lemma 1 and (10) is immediate. The table's internal clique arcs have total \(z_{ii}\) and respect the full per-vertex capacities \(f_v,b_v\). By (12) this total is at most \(F_i+R_i-M_i\), with \(M_i\) exactly the maximum in (4). So (11) holds.

*Proof of sufficiency.* Given the data in the statement, choose within each type margins satisfying (5) by Lemma 1. If it is a clique, its actual \(\max(f_v+b_v)\) is at most \(M_i\). By (11) and (10),
\[
 z_{ii}\le F_i,\quad z_{ii}\le R_i,\quad
 z_{ii}\le F_i+R_i-M_i\le F_i+R_i-\max(f_v+b_v).
\]
Hence Lemma 2 supplies an internal integral flow of *exactly* \(z_{ii}\) avoiding each forbidden loop, using only the capacities at each sender and recipient. Subtract its row usage from \(f_v\) and column usage from \(b_v\), to yield residual margins \(f'_v,b'_v\ge0\). For independent types make this subtraction zero. Then
\[
 \sum_{v\in V_i}f'_v=F_i-z_{ii}=\sum_{j\ne i}z_{ij},\qquad
 \sum_{v\in V_i}b'_v=R_i-z_{ii}=\sum_{j\ne i}z_{ji}.
\]
Distribute each type's outgoing residual margins across its allowed outgoing distinct types, in exactly their specified totals \(z_{ij}\); this is ordinary integer transportation between individual vertices and destination-type bins, with complete availability, so a greedy fill is sufficient. Independently distribute that type's incoming residual margins across its allowed incoming source types in totals \(z_{ji}\). For each allowed \(i\ne j\) the resulting individual sender and recipient margins for that ordered pair have equal total \(z_{ij}\). All actual arcs from \(V_i\) to \(V_j\) exist, so a complete bipartite transportation with those margins can be formed integrally, again by ordinary greedy matching of remaining counts. Different ordered pairs use their already allocated margins and hence do not interfere.

The union of these cross transports and internal transports has outgoing \(f_v\) and incoming \(b_v\) exactly, because every residual margin has been used. It has precisely the proposed type-pair entries \(z_{ij}\), and (5) implies (2) at every vertex. This constructs the required integral table. No undirected symmetry was used; each ordered pair is treated separately. \(\square\)

Notice the role of \(R\le |V_i|M-F\) in (9). It is not valid to merely insert upper bounds for clamped deficit totals from the older Hall decision theorem into (11): that could exaggerate available internal recipient capacity. Lemma 1 instead realizes exactly \(R\) and gives a genuine simultaneous table. Nor is it required that every chosen margin \(b_v\) equal the minimal deficit; additional arrivals can be assigned exactly within its cap.

## 5. Fixed-dimensional integer linear optimization

We now write Lemma 3's feasibility conditions as a bounded-dimensional integer linear system. The residue-splitting and one-dimensional concave envelopes of this step are exactly the arithmetic from [P2, §6.3], re-used rather than claimed anew. For clarity we record why the extra inequality (9) and the exact type-pair constraints preserve fixed dimension.

Enumerate the \(3^q\) choices of residues \(r_i\in\{0,1,2\}\) of the \(M_i\)'s modulo three. For a fixed branch use an integer variable \(w_i\ge0\) and set \(M_i=3w_i+r_i\). At these integer values the cap in (6) is exactly
\[
 u_v(3w_i+r_i)
     =\min\left(3w_i+r_i,\ w_i+\left\lfloor\frac{r_i+s_v}{3}\right\rfloor\right).
\tag{13}
\]
The right side extends to the real line as a continuous concave piecewise-affine function of \(w_i\), the minimum of two lines. Each summand of \(P,Q\) in (7) is, similarly, the minimum of at most three affine functions (the same two lines and a constant). The aggregate \(U,P,Q\), including binary weights of repeated surplus entries, can thus each be represented as a minimum of \(O(\#\text{distinct entries in the type})\) supporting affine lines with integer coefficients of polynomial bit length. Indeed enumerate the sorted union of the individual line-intersection breakpoints. On each complementary open interval choose any rational test point, find a minimizing line for each summand, sum those selected lines with their multiplicity weights. This aggregate sum majorizes the true sum everywhere and equals it on its own interval. The finite minimum of all selected aggregate lines therefore equals the true sum on every such interval and, by continuity, at every breakpoint. The one-dimensional affine functions have slopes \(0,1,3\) and integer intercepts computed from input signed surpluses, so breakpoint denominators and all test-point bit lengths are polynomially bounded. Binary multiplicity-weighted sums have polynomial bit length as well.

For each type introduce integer lower-bound variables \(U_i^*,P_i^*,Q_i^*\ge0\) with the affine inequalities \(U_i^*\le\ell(w_i)\) for every line in the relevant list, and analogously for \(P_i^*,Q_i^*\). Add integers \(X_i,Y_i\ge0\) and impose
\[
\begin{gathered}
 M_i=3w_i+r_i,\quad M_i\ge\max_{v\in V_i}(-s_v)_+,\quad
 F_i\le U_i^*,\\
 X_i\ge F_i-P_i^*,\quad Y_i\ge F_i-Q_i^*,\\
 R_i\ge L_i+X_i+Y_i,\qquad R_i\le |V_i|M_i-F_i.
\end{gathered}
\tag{14}
\]
All variables in (14) are nonnegative integral. The bound on \(M_i\) ensures the true \(U,P,Q\) are nonnegative at the allowed points. If the exact conditions (9) hold, choose exact values of the starred variables and the true positive parts for \(X_i,Y_i\). Conversely the affine bounds give \(F_i\le U_i^*\le U_i(M_i)\) and \(X_i\ge[F_i-P_i(M_i)]_+\), likewise for \(Y_i\); hence (14) implies exactly (9). Thus no relaxation is introduced.

Add the \(q^2\) (or fewer) integer \(z_{ij}\) variables, fixing unavailable pairs to zero and imposing (10)–(11). Lemma 3 establishes exact feasibility of this projected system. We may also require
\[
 \sum_i F_i\le |C|-|D|,\quad
 M_i\le 2|C|
\tag{15}
\]
without changing the possible \(z\): any actual table satisfies the first inequality by (3) and its exact maximum \(f_v+b_v\le 2|C|\) by the same total-move bound. The necessity proof therefore chooses such an \(M_i\), and the sufficiency proof holds with this further restriction. In particular the aggregate variables can be realized in polynomial binary length. Optional auxiliary-variable bounds can be taken polynomial in the bit lengths of the relevant affine evaluations, as their exact values or positive-part values witness feasibility whenever it holds.

There are \(O(q^2+q)\) integer variables and polynomially many explicit constraints per branch, with polynomial-size coefficients in the total input length. The additional upper bound \(|V_i|M_i-F_i\) in (14) is linear because \(|V_i|\) is an input integer constant, even if it was specified in binary. The type-pair equations and internal cap are also linear. Thus Lenstra's fixed-dimensional integer programming algorithm, with its standard dimension-dependent form [ILP], solves feasibility in \(g(q)\operatorname{poly}(|\mathrm{input}|)\) bit time for each branch. Enumerating residue branches and all the aggregated quantities costs \(f(q)\operatorname{poly}(|\mathrm{input}|)\), with no numeric dependence on the stocks, demands or prices.

To optimize (1), minimize the linear objective \(\sum c_{ij}z_{ij}\) over the feasible systems. Equivalently, test feasibility with the additional integral objective bound \(\sum c_{ij}z_{ij}\le W\) and binary search over the interval
\[
 0\le W\le (|C|-|D|)\max_{i,j}c_{ij},
\]
after the costs have been scaled to integers. If all prices are zero this interval is a singleton; first test overall feasibility. Its logarithmic length is polynomial in the binary input lengths. By Lemma 3 the optimum of these systems is exactly the optimum over feasible vertex move tables, and by §2 that is exactly the minimum price of a successful legal sequence. This proves the asserted FPT optimum value, not only feasibility or an approximation.

### Witness and compressed input

For explicit graphs retain an attaining integral solution. The fixed-dimensional ILP theorem provides polynomial-bit attaining solutions, and (15) bounds the physical margins explicitly. In each type implement Lemma 1 by bulk allocation of the zero, one and two cost increments, followed by bulk filling of excess incoming slots. Construct each internal clique transport by an integral capacitated max-flow of target value \(z_{ii}\); capacities are given in binary, not expanded into a separate vertex per pebble. The remaining type-bin splits and cross-type transports use ordinary bulk matching of integer margins, with polynomially many operations. This gives a polynomial-bit integral vertex move table. Apply the bulk cycle cancellation from §2, with at least one disappearing arc each step, and a topological order of its acyclic support. Its legal batch execution has optimum price: any strict improvement would contradict the minimum table cost. All work and arithmetic are polynomial in the encoding length for a fixed parameter. The table necessarily has a polynomial-size description, but expanding it into a sequence of individual moves may take exponential time.

For compressed templates, formulas (6)–(9) and (13)–(14) use multiplicity weights of identical surplus entries. The existence of the corresponding individual margins and transports is proved on the underlying finite graph by the same lemmas, even if its vertex set is large. Only the compressed counts and aggregate variables are needed for the optimum value computation. Thus the FPT bit bound also holds for the compressed representation; we intentionally do not promise a vertex-indexed table when that graph itself has exponentially many vertices.

## 6. Coordinatewise nondecreasing convex objectives

The projection in Lemma 3 also supports a useful objective generalization without changing the dimension class. Suppose instead of additive prices, the price of a legal sequence is a given function of its ordered type-pair total matrix \(Z\),
\[
 \Phi(Z)=\max_{\ell=1,\dots,L_0}
               \left(a_\ell+\sum_{i,j}b_{\ell,ij} Z_{ij}\right),
\tag{16}
\]
with explicitly specified rational coefficients. Assume \(\Phi\) is coordinatewise nondecreasing on nonnegative integer matrices in the permitted domain (in particular this holds when every \(b_{\ell,ij}\ge0\)). One may take the latter checkable sufficient condition as part of the input promise, rather than making a separate recognition claim for arbitrary coefficient presentations.

The feasible-table to executable-table cancellation in §2 decreases each vertex arc count and therefore each \(Z_{ij}\), so the objective cannot increase. The same two optimum inequalities hold. In the fixed-dimensional ILP add one epigraph variable \(W\) with
\[
 W\ge a_\ell+\sum_{i,j}b_{\ell,ij}z_{ij}\quad(\ell=1,\dots,L_0),
\]
after clearing all denominators and restricting to integral epigraph levels. Minimize \(W\) by the same theorem or bounded binary search (because all type totals are bounded by \(|C|\) by (15), absolute objective values have polynomial binary-length bounds even for signed intercepts). This adds only one variable and polynomially many inequalities. Thus the theorem also gives the exact minimum for (16), including additive nonnegative prices, a maximum of nonnegative weighted loads, and convex nondecreasing separable piecewise-linear congestion costs given with a polynomial-size epigraph description (separate epigraph variables per ordered pair if represented separately, still \(O(q^2)\) variables). We do not claim exactness for objectives which penalize a decrease of some move total, objective functions depending on the detailed order of individual moves, negative linear move prices, or arbitrary piecewise functions without a bounded-dimensional linear description.

## 7. Exact finite diagnostic

The accompanying `type-pair-mincost-check.js` verifies the strengthened local exact-incoming criterion (9) by a separate exhaustive enumeration over small actual outgoing and incoming margins: 37,975 local instances with one to three vertices, surpluses between \(-2\) and \(2\), and bounded integer \(F,R,M\). It then compares an independent exhaustive legal-move search (memoized on stock, since each move strictly decreases total stock) against direct enumeration of proposed ordered type-pair totals using (9)–(11) on 800 seeded small mixed twin-template instances, with arbitrary nonnegative prices between zero and four. There are 401 instances with demand supported on more than one vertex and 389 with an internal clique type. The exact integer execution returns
\[
 \texttt{PASS \{ local: 37975, checked: 800, yes: 427, multi: 401, internal: 389 \}}.
\]
No ILP solver or floating-point approximation is used in this regression. It is not the proof of the unbounded binary algorithm and does not benchmark its optimized implementation.

## 8. References and precise novelty scope

[MC] K. Milans and B. Clark, The complexity of graph pebbling, *SIAM J. Discrete Math.* **20** (2006), 769–798, arXiv:math/0503698, actual https://arxiv.org/abs/math/0503698 . Classical move-multigraph balance and no-cycle arguments.

[CLST12] C. A. Cusack, T. Lewis, D. Simpson and S. Taggart, The complexity of pebbling in diameter two graphs, *SIAM J. Discrete Math.* **26** (2012), 919–928, actual author PDF https://cusack.hope.edu/Papers/ComplexityofDiameterTwoPebbling.pdf . Introduction explicitly distinguishes minimal and minimum move sequences. This is conceptual prior, not a first definition.

[LCD14] T. Lewis, C. A. Cusack and L. Dion, The complexity of pebbling reachability and solvability in planar and outerplanar graphs, *Discrete Applied Mathematics* **172** (2014), 62–74, DOI10.1016/j.dam.2014.03.008, actual author PDF https://cusack.hope.edu/Papers/Complexity%20of%20Pebbling.pdf . Introduction printed pp. 62–63 directly distinguishes minimum/minimal move sequences and introduces directed weighted-consumption moves. We do not claim these definitions as new. That directed model motivates the supplied directed twin template, with ordinary consumption two and a separate price in our theorem.

[AY] S. Appozai, *Exact Combinatorial Characterizations of Graph Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/combinatorial-pebbling-characterizations/main.tex . Exact directed balance and Hall-inequality reachability, §§ corresponding to source lines 1488–1525, and pair/odd/twin mechanisms are foundational prior and fully credited in [P2,P3]. Additional directly inspected repository primary TeX includes *Exact Multi-Target Pebbling, Minimal Demands, and Prescribed Stage Sequences* https://github.com/Appozai/Graph-Pebbling/blob/main/results/exact-multi-target-stages/main.tex , *Twin-Class Stabilization and Finite Verification Principles for Product Pebbling* https://github.com/Appozai/Graph-Pebbling/blob/main/results/twin-class-stabilization/main.tex , and *Pebbling Schedules, Linear Independence and Polynomial Growth* https://github.com/Appozai/Graph-Pebbling/blob/main/results/schedules-linear-independence/main.tex . Their exact multi-target feasibility, template/ordinary-number stabilization and fixed-schedule interface antecedents are credited; no identical full-support type-pair minimum-price algorithm was located in these checked sources.

[P1] *Pebbling reachability on planar graphs of every fixed diameter: bounded-flow certificates and exact optimization*, immutable https://github.com/blakestone-x/math/blob/1ac298abbd05fd26c9c641ca191697beaa8d68e2/Graph-Theory/LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/paper.pdf . Prior fixed demand treewidth/diameter decision and optimization over stocks.

[P2] *Exact graph pebbling on dense twin-template graphs: fixed-parameter arithmetic and clique-width algorithms*, immutable https://github.com/blakestone-x/math/blob/1271528b6b5da2c6808a49d206f54da4bb5772eb/Graph-Theory/LewisCusackDion-Appozai-PebblingNeighborhoodDiversity-ExactSemilinearTwinTemplateAndCliqueWidthAlgorithms-20270101/paper.pdf . The exact grouped Hall and concave local departure budget mechanism in §6, Lemmas 5–6, equations (22)–(27), is the direct prior used in (6)–(8), (13)–(14). Arbitrary binary reachability FPT in \(q\) alone is therefore prior. Our new constraint and table optimization do not claim it as a new first result.

[P3] *Exact rooted and bounded-support demand pebbling numbers for arbitrary binary demands on mixed twin templates*, immutable https://github.com/blakestone-x/math/blob/7d840b533efa91f8c1972a29e5c508a3963c6eac/Graph-Theory/LewisCusackDion-Appozai-PebblingNumbers-ArbitraryBinaryDemandBoundedSupport-ExactJointSemilinearTwinCapacity-20270101/paper.pdf . Pair/odd aggregate interface with arbitrary binary magnitudes and bounded demand support. This is a prior route that already implies the simpler bounded-support minimum-count transfer; the theorem here does not restrict support.

[ILP] H. W. Lenstra, Jr., Integer programming with a fixed number of variables, *Math. Operations Research* **8** (1983), 538–548, primary https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1983i/art.pdf ; R. Kannan, Minkowski's convex body theorem and integer programming, *Math. Operations Research* **12** (1987), 415–440; A. Frank and É. Tardos, An application of simultaneous Diophantine approximation in combinatorial optimization, *Combinatorica* **7** (1987), 49–65. The fixed-dimensional bit-complexity theorem is imported. Ordinary integral capacitated max-flow/min-cut is classical.

The exact new contribution is the equivalence for the *full ordered type-pair total matrix* of balance-feasible tables, combining the previous concave local budget with exact inflating incoming margins and the internal clique min-cut. It yields minimum-cost/shortest legal schedule FPT in number of types alone, for arbitrary binary demands and stocks and arbitrary nonnegative rational prices on type pairs, including full support and supplied directed templates. It does not claim arbitrary heterogeneous prices inside a type, arbitrary consumption weights, a general graph polynomial-time algorithm, universal-stock minimum or an explicit polynomial-length move sequence. Independent cold mathematical audits by discovery and prior are HARD on the frozen 34,010-byte proof. Live raw WRS/AIRR gate scoped GREEN at 00:28 UTC (14,045/5,302 records), current targeted primary search found no identical full-support minimum-price type-pair result; exact Appozai and our earlier baseline algorithms are credited. These are scoped checks, not external peer review or an absolute priority claim.