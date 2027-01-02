# Exact graph pebbling on dense twin-template graphs: fixed-parameter arithmetic and clique-width algorithms

## Abstract

For connected graphs of neighborhood diversity \(q\), we establish a uniform arithmetic formulation of simultaneous-demand pebbling with nonzero total demand \(t\). Using bounded incident move certificates from the companion paper, we encode each vertex by its stock, demand, and total incoming and outgoing multiplicities to each twin type. Complete bipartite transportation and a diagonal-forbidden transportation criterion exactly characterize which such type histograms lift to legal move certificates. The resulting formula belongs to Presburger arithmetic with a formula depending only on \((q,t)\). Consequently demand-specific and rooted/global \(t\)-pebbling numbers and optimal \(t\)-reachability configurations can be computed in fixed-parameter time in \((q,t)\), extending the ordinary-demand pebbling-number cutoff already established by Appozai. A separate grouped Hall and concave integer-budget argument strengthens simultaneous-demand reachability itself to fixed-parameter tractability in \(q\) alone, with arbitrary binary stocks and demands; this also computes rooted capacity subject to arbitrary final reserves. For a fixed mixed clique/independent-set twin template, the fixed-total-demand pebbling-number and optimal-stock functions are effectively semilinear in the binary-encoded type sizes and demand histograms. This allows exact universal checking of Presburger-linear inequalities over all blowups of a template, including fixed-demand target comparisons. Separately, a histogram dynamic program gives polynomial-time reachability at fixed diameter, clique-width, and demand, given a clique-width expression. The latter is an XP, not an asserted FPT, bound. The ordinary pebbling number for unrestricted bounded clique-width remains outside this conclusion.

## 1. Definitions and imported bounded-flow theorem

A legal move \(u\to v\) on an undirected graph edge removes two pebbles from \(u\) and adds one to \(v\). A stock vector \(C\) supplies a demand \(D\), written \(C\leadsto D\), if a legal finite sequence ends at stock at least \(D\) pointwise. All vectors are integral and nonnegative. Assume throughout that the graph is nonempty, simple, finite, and connected. Set \(t=|D|\). Zero demand is always supplied and excluded from pebbling-number definitions below.

For a move-count matrix \(p\) supported on directed edge orientations put \(I(v)=\sum_u p(u,v)\), \(O(v)=\sum_u p(v,u)\). The classical directed balance theorem [BCCMW, AY] says that \(C\leadsto D\) is equivalent to
\[
 C(v)+I(v)-2O(v)\ge D(v)\quad(v\in V),\quad p(u,v)\in\mathbb Z_{\ge0}. \tag{1}
\]
One cancels directed cycles, which can only increase each cycle vertex's net balance, and then executes the remaining acyclic arcs in source order.

The companion fixed-diameter pebbling paper [P], Theorem 1, proves the following stronger equivalence when \(G\) has diameter at most \(d\) and \(t\ge1\). Define \(K=t2^d\), \(B=2K\). Replace \(C\) by \(C^\flat(v)=\min(C(v),K)\). Then \(C\leadsto D\) holds exactly when (1) holds for \(C^\flat,D\) and in addition
\[
 I(v)\le B,\quad O(v)\le B\qquad(v\in V). \tag{2}
\]
The proof is by executing an acyclic schedule and stopping at the first individual move producing stock \(K\) at any vertex. Before stopping, the incoming and outgoing totals are bounded because all incoming moves at a vertex precede its outgoing block. A stack of \(K\) then supplies all demand by shortest paths using disjoint batches, adding at most \(K\) to each incident total. In particular every losing stock vector has every coordinate below \(K\). The bound depends on diameter and total demand, not maximum degree or number of vertices. We use that exact theorem, rather than a heuristic approximation.

For later comparison, Appozai's paper [AT] gives exact stabilization of ordinary pebbling numbers of **mixed clique/independent-type** twin blowups of a fixed template times a fixed Cartesian partner. Its single-factor theorem, with the partner equal to the one-vertex graph, already implies fixed-parameter tractability in the number of twin classes for ordinary rooted and global pebbling numbers, and indeed gives a more explicit affine cutoff than the general semilinearity conclusion here. We credit that entire special case. Our additional arithmetic theorem handles arbitrary input stock and demand histograms, simultaneous demands of any fixed total, demand-specific universal-initial-stock and optimal-stock computations, and fixed-formula comparisons across these values. It does not improve the explicit stabilization formula of [AT] for ordinary pebbling numbers.

## 2. Twin templates and exact transportation

A neighborhood diversity partition into \(q\) nonempty classes \(V_1,\ldots,V_q\) has every class either a clique or an independent set, and between any two classes either all edges or none. Equivalently its classes are twin types (the relation \(u\sim v\) means \(N(u)\setminus\{v\}=N(v)\setminus\{u\}\), including \(u=v\)). The minimum such number of classes is neighborhood diversity [L]. The relation is easily computed in polynomial time by comparing adjacency rows with the two self coordinates omitted; the classes supply the partition. A supplied refinement with the same graph properties works as well. The labelled quotient graph on the \(q\) classes is connected when \(q>1\). Any vertices in distinct classes have a path of length at most \(q-1\) by using a simple quotient path and choosing arbitrary intermediate vertices. Any two independent-type vertices have a common neighbor when the graph is connected and that class contains more than one vertex; within clique classes the distance is at most one. The case \(q=1\) is a complete graph or the singleton graph. Thus a safe uniform diameter bound is
\[
 d_0=q+1,\qquad K=t2^{q+1},\qquad B=2K. \tag{3}
\]
No attempt is made to optimize this constant.

We first record both transportation criteria used in the proof. All margins below are nonnegative integers. On a complete bipartite directed source-recipient graph, prescribed outgoing margins \(s_u\) and incoming margins \(r_v\) can be realized by nonnegative integral arc multiplicities if and only if their sums agree. Necessity is summation; sufficiency is the usual greedy transportation (send min of the outstanding source and recipient margins, exhaust at least one, and iterate). The process has finitely many steps.

On a bidirected clique, for internal multiplicities \(p(u,v)\), self loops are forbidden. Write \(s_i,r_i\) for its outgoing/incoming margins at vertex \(i\) and \(T=\sum_i s_i=\sum_i r_i\). Then an integer matrix with these margins and zero diagonal exists if and only if
\[
 s_i+r_i\le T\quad\text{for every }i. \tag{4}
\]
Necessity holds because source \(i\) can send only to recipients other than \(i\), whose aggregate margin is \(T-r_i\). For sufficiency, use a bipartite sender-recipient graph with exactly the diagonal edges removed and apply the integral capacitated Hall criterion. For a singleton sender subset \(\{i\}\), that criterion is precisely (4). For any subset of at least two senders, its recipient neighborhood is all recipients, whose total capacity \(T\) dominates the subset margin. The empty subset is trivial. These are all possible subsets, including the one-vertex case where (4) and equal sums force zero margins. Integral max flow or the usual slot-expansion proof of Hall therefore gives the desired matrix. The two orientations of an undirected edge are allowed independently; directed cycles may be removed later via (1). No extra simple-edge capacity constraint is present in standard pebbling.

## 3. An exact fixed-size integer template

Let \(n_i=|V_i|\), and truncate the input stocks at \(K\) as in (2). Define
\[
 H_{i,c,j}=|\{v\in V_i:C^\flat(v)=c,\ D(v)=j\}|,
 \quad 0\le c\le K,\ 0\le j\le t .
\tag{5}
\]
Every integer in this histogram has bit length \(O(\log(n+1))\). The complete graph on each type, or independence of that type, makes each permutation of its vertices a graph automorphism. In particular a joint histogram in (5), not just separate marginals, encodes the stock-demand pair up to a graph automorphism. The types and quotient are fixed for the following construction.

For each \(i\), enumerate a finite set of patterns \(\lambda\), each consisting of
\[
 (c,j;\ (a_h,b_h)_{h=1}^q).
\]
Here \(a_h\) is the incoming multiplicity from type \(h\), \(b_h\) the outgoing multiplicity to type \(h\), and they are integers in \([0,B]\). Require
\[
 \sum_h a_h\le B,\quad \sum_h b_h\le B,\quad c+\sum_h a_h-2\sum_h b_h\ge j .
\tag{6}
\]
If types \(i,h\) have no connecting edge, set \(a_h=b_h=0\); for \(h=i\) this means the class is independent, while for a clique class potentially nonzero internal margins are allowed. Every pattern set depends only on the finite labelled quotient, the static clique/independent flags, and \(t\).

Introduce one nonnegative integral variable \(x_{i,\lambda}\) for the number of vertices of type \(i\) with pattern \(\lambda\). The constraints are:
\[
 \sum_{\lambda:\,c(\lambda)=c,\,j(\lambda)=j}x_{i,\lambda}=H_{i,c,j}
 \qquad(i,c,j);
 \tag{7}
\]
\[
 \sum_{\lambda\text{ on }i} b_h(\lambda)x_{i,\lambda}
 =
 \sum_{\lambda\text{ on }h} a_i(\lambda)x_{h,\lambda}
 \qquad(i\ne h);
 \tag{8}
\]
and for each clique type \(i\),
\[
 T_i=\sum_{\lambda\text{ on }i} b_i(\lambda)x_{i,\lambda}
     =\sum_{\lambda\text{ on }i} a_i(\lambda)x_{i,\lambda},\qquad
 x_{i,\lambda}=0\ \lor\ T_i\ge a_i(\lambda)+b_i(\lambda)
 \quad\text{for every }\lambda.
 \tag{9}
\]
A type of size one causes no pathology: (9) permits no nonzero internal flow. For an independent type, internal entries were set to zero and no condition analogous to (9) is needed.

**Theorem 1.** Under the hypotheses above, \(C\leadsto D\) if and only if the finite integer formula (7)–(9) has a solution.

*Proof.* In the forward direction, use (1)–(2) for the truncated stock, sum incoming and outgoing moves over each type, and assign the resulting pattern to every vertex. Condition (6) follows from boundedness and balance. Conditions (7) and (8) record exact counts and paired edge sums; (9) follows from the necessary zero-diagonal transportation criterion.

Conversely, given a solution, assign the listed patterns to actual vertices within each stock-demand cell of (5), using (7). This is possible because integer counts in that cell sum to its size; which vertex receives which pattern has no effect on adjacency relations. For each ordered pair of different adjacent types, use the complete-bipartite transportation criterion on its actual vertices to realize the outgoing margins \(b_h\) and the incoming margins \(a_i\), using (8). Do so independently for the two directions. For each clique type, apply the zero-diagonal transportation criterion (4) with margins \(b_i,a_i\); every occurring pattern satisfies (9), so the criterion holds. For nonadjacent types no flow is used. The obtained directed edge multiplicities give each vertex exactly its assigned incident totals, and satisfy (1) and (2) by (6). Cycle cancellation and source-order execution give legal simultaneous reachability from \(C^\flat\), hence from \(C\). \(\square\)

## 4. Fixed-parameter computation and semilinearity across all blowups

For fixed quotient and \(t\), (7)–(9) are a fixed formula in the first-order additive language of the integers, with free variables \(H_{i,c,j}\), and existentially quantified nonnegative integers \(x_{i,\lambda},T_i\). Write \(\mathrm{Reach}(H)\) for this formula. No two variable quantities are multiplied: the coefficients \(a_h(\lambda),b_h(\lambda),c(\lambda),j(\lambda)\) are fixed finite constants. The implications in (9) are ordinary Boolean disjunctions of linear constraints. This is essential to the following complexity statement.

We use the standard effective quantifier elimination for Presburger arithmetic [Pr], expressed in the expanded language of integer linear inequalities and congruences modulo fixed positive integers. For any fixed formula with free integer parameters, there is an algorithm producing an equivalent finite Boolean combination of such linear inequalities and congruences. The formula length and the bit length of its coefficients depend on the formula alone, and can be arbitrarily large but are computable. Therefore one can precompute the elimination depending only on \((q,t)\) and the labelled quotient and evaluate the result on binary integers in time that is a computable function of those parameters times a polynomial in the bit lengths. The multiplicative factor is uniform: there are only finitely many labelled quotients, clique flags and patterns for a fixed \((q,t)\), and each can be compiled effectively. This directly avoids relying on any unproved general claim about polynomial-time algorithms for short Presburger formulas with varying coefficients or quantifier counts; the complete formula including all its coefficients is fixed here, and **only the free parameters vary**.

**Theorem 2.** Simultaneous-demand reachability is FPT in \((q,t)\), where \(q\) is neighborhood diversity. For a supplied fixed twin quotient and binary histogram input (5), the decision takes a computable function of \((q,t)\) times a polynomial in the binary input length, even if the graph is not explicitly expanded.

*Proof.* Compute the quotient and histogram if using an explicitly presented graph, or read the compressed input. Apply Theorem 1 and evaluate the fixed Presburger formula after elimination. The histogram extraction and stock truncation (3) take polynomial time in the explicit encoding length. The compressed input can be validated by checking nonnegative histograms and their sums, and connectedness of the quotient, together with the singleton-type conditions described above. In either encoding this is an FPT algorithm. \(\square\)

We next give **exact** quantified optimization. Define
\(\pi(G,D)=1+\max\{|C|:C\not\leadsto D\}\) for \(D\ne0\).
The equality is valid because reachability is monotone in stock, zero stock is losing, and every losing stock has each coordinate at most \(K-1\) by [P]. Rooted \(t\)-pebbling number is \(\pi_t(G,r)=\pi(G,t e_r)\) and global \(\pi_t(G)=\max_r\pi_t(G,r)\).

Fix a quotient and \(t\), and let
\[
 d_{i,j}=|\{v\in V_i:D(v)=j\}|,\qquad \sum_{i,j} j d_{i,j}=t .
\tag{10}
\]
The demand histogram determines the demand vector up to graph automorphism. For a variable prospective threshold \(M\), the statement that a losing configuration exists with total stock at least \(M\) is
\[
 \mathcal L(d,M):\
 \exists H\ge0\ \left[
 \begin{array}{l}
  H\text{ integral, restricted to }0\le c<K;\\
  \sum_c H_{i,c,j}=d_{i,j}\quad\text{for every }i,j;\\
  \sum_{i,c,j} c H_{i,c,j}\ge M;\\
  \neg\mathrm{Reach}(H)
 \end{array}\right].
\tag{11}
\]
When a restricted histogram is passed to \(\mathrm{Reach}\), set all \(c=K\) cells to zero. The histogram in (11) can be realized by selecting actual vertices within each demand cell; every realization is losing by Theorem 1. Conversely every losing configuration defines a suitable histogram. Negation here applies to the **entire existential formula for move patterns**: it is not the failure of one particular candidate pattern.

**Theorem 3.** For arbitrary nonzero demand \(D\), the exact number \(\pi(G,D)\), and a maximum-mass losing histogram, are FPT in \((q,t)\). The same is true of rooted/global \(t\)-pebbling numbers. For fixed labelled twin quotient and \(t\), the graph of \(\pi(G,D)\) as an integer-valued function of valid demand histograms and type sizes is an effectively Presburger-definable, hence effectively semilinear, set.

*Proof.* Formula (11) is Presburger with only \(d_{i,j},M\) free. Its elimination can be compiled once per parameter family as above. Binary search on \(0\le M\le n(K-1)\) finds the maximum true threshold, one less than the pebbling number. This uses \(O(\log(n+1)+\log K)\) evaluations. Recovering an attaining histogram uses the same formula with interval bounds on each variable \(H_{i,c,j}\) as additional free parameters: fix the variables one by one by binary search while preserving feasibility at the attained threshold. The number of variables depends only on \((q,t)\). An explicit stock vector for an explicit graph follows by assigning those counts to actual vertices in each demand cell; the succinct model outputs the compressed witness. For a rooted \(t\)-demand the only nonzero demand entry is \(t\) at the specified root. Roots within the same class are interchangeable, so at most \(q\) evaluations suffice for \(\pi_t(G)\).

For the structural assertion, the predicate that \(m\) equals \(\pi(G,D)\) is
\[
 m\ge1,\quad \mathcal L(d,m-1),\quad \neg\mathcal L(d,m).
\tag{12}
\]
Include the constraints \(d_{i,j}\ge0,\sum_jd_{i,j}=n_i\ge1\) and (10), and if the fixed quotient has one independent class, require its size to be one for connectedness. Formula (12) is Presburger in the integer parameters \(d,n_i,m\). The classical Presburger/semilinear correspondence [GS] gives an effective representation as a finite union of linear sets (or one may use the quantifier-free inequalities and congruences directly). A finite maximum over the \(q\) root types is also definable. \(\square\)

As a consequence, for any **fixed** total demand \(t\) and fixed mixed twin template, one can universally decide Presburger-linear assertions about pebbling numbers across all positive type sizes, not merely compute finitely many examples. For instance suppose one wishes to check, for every size vector and every demand of total \(t\), the inequality
\[
 \pi(G,D)\ \le\ \sum_{v\in V}D(v)\,\pi(G,e_v). \tag{13}
\]
Let \(\pi_i=\pi(G,e_v)\) for \(v\in V_i\). The total weight \(w_i=\sum_j j d_{i,j}\) of demand in class \(i\) is an integer between \(0\) and \(t\). Disjoin over the finitely many possible vectors \((w_i)\) of sum \(t\); in each branch the right side is the linear expression \(\sum_iw_i\pi_i\) with constant coefficients. The definability in (12), including its \(t=1\) special case, then makes the universal sentence decidable. This is a decision mechanism for a fixed template and fixed total demand, not a claim that (13) is true (the general Target Conjecture has counterexamples [ATarget]). It also does not decide an unrestricted product inequality involving a product of two **unbounded variable** pebbling numbers, which is not a Presburger-linear formula.

For the ordinary optimal pebbling number and its \(t\)-reachability analogue, a stock must supply every root individually. A stack of \(K\) suffices, so an optimum has each coordinate at most \(K\). Let \(S_{i,c}\) denote a variable stock-only histogram with \(\sum_c S_{i,c}=n_i\). For a root in class \(i\) with stock \(c\), its demand \(t\) forms a joint histogram obtained from \(S\) by moving one vertex from cell \((i,c,0)\) to \((i,c,t)\), leaving every other stock in demand-zero cells. Denote the resulting joint histogram by \(H^{i,c}(S)\). Whenever \(S_{i,c}\ge1\) this is a valid histogram. The statement that every root is \(t\)-reachable is the finite conjunction over all \(i,c\)
\[
 S_{i,c}=0\quad\lor\quad \mathrm{Reach}(H^{i,c}(S)).
\tag{14}
\]
Roots within a stock cell are interchangeable; each disjunct has its own layer of existential move witnesses and does not constrain any other root's schedule.

**Theorem 4.** The minimum mass of a stock that \(t\)-reaches every root individually, and an optimal stock histogram, are FPT in \((q,t)\); the numerical function of a fixed mixed twin template's sizes is effectively semilinear.

*Proof.* Minimize \(\sum_{i,c} cS_{i,c}\) subject to the nonnegative integer histogram constraints and (14), by using the exact Presburger threshold query \(\exists S\) satisfying them and mass at most \(M\). It has a feasible choice for \(M=K\). Binary search and witness self-reduction as in Theorem 3 give the result. Equality to the optimum is definable by threshold \(M\) being feasible and \(M-1\) infeasible, yielding the semilinearity assertion. The case \(t=1\) is the ordinary optimal pebbling number. \(\square\)

## 5. Reachability on graphs of fixed clique-width and diameter

The previous approach exploited whole-graph twin classes. A related dynamic program instead uses the labels of a clique-width expression, which may merge or change during the construction and need not be actual global twin classes. This gives a polynomial-time algorithm on every class of fixed clique-width and diameter for fixed total demand, provided an expression is supplied. The conclusion is only XP in its parameters.

A \(k\)-expression builds a labelled graph using creation of a labelled vertex, disjoint union, relabelling, and joining all vertices with one label to all vertices with another distinct label. We may assume that the expression is **irredundant**, so that each edge is inserted exactly once. Here is a simple proof for a supplied expression, recalling the elementary last-join normalization also used in [F]. At a join operation between labels \(a,b\), track these two labels forward through relabellings on the unique chain of ancestor nodes; disjoint unions preserve the labels of the original vertices. If a later join joins the current descendants of these two labels, every edge of the earlier join will be inserted again. Delete the earlier operation. If their labels ever merge, no later join can distinguish them. Conversely, if two join operations would insert the same edge, an earlier joining of its endpoint labels has such a later ancestor join (incomparable subtrees have disjoint vertex sets). Choosing to retain precisely those operations without a later reinsertion therefore leaves, for every edge of the final graph, its last original insertion, and removes all earlier insertions. Labels and vertex sets never depended on the join edges; deletions do not change the tracked labels. This can be implemented by polynomial-time inspection of the expression without increasing the width.

Let \(d\) be a diameter upper bound, and \(t\ge1\) the total demand. Use \(K=t2^d,B=2K\) and truncate stocks as in (2). For the graph at each expression node, a vertex's **state type** is
\[
 (\ell,c,j,i,o),\quad 1\le\ell\le k,\quad
 0\le c\le K,\quad 0\le j\le t,\quad
 0\le i,o\le B .
\tag{15}
\]
The integers \(i,o\) are partial incoming/outgoing totals contributed by edges already introduced in that subtree, whereas \(c,j\) are the fixed per-vertex stock and demand. The dynamic-programming state for the entire node is its histogram over these types. A table marks **exactly** those histograms attainable from directed edge-count assignments in that subtree with both incident totals at most \(B\). Do not require balance before all edges have been introduced: a future join may add necessary incoming multiplicity, and rejecting unfinished vertices would be incorrect. We maintain genuinely attainable histograms, not approximate sums.

At vertex creation there is one exact entry with \(i=o=0\) and the known stock and demand labels. At disjoint union, add the two child histograms componentwise. At relabelling, deterministically merge the appropriate histogram entries. None of these operations adds edges. At a join of labels \(a\ne b\), the expression is irredundant, so the newly inserted edges are precisely a complete bipartite graph on the two label classes, and none was previously present. For every old type \((\ell,c,j,i,o)\) with \(\ell=a\) or \(b\) enumerate nonnegative integral splitting counts assigning its vertices the additional partial margins \((u,v)\) (incoming and outgoing) satisfying \(i+u\le B,\ o+v\le B\). The splits must sum to each old type frequency. For labels outside \(a,b\) the only increments are zero. Require that total additional outgoing multiplicity on \(a\) equal total additional incoming multiplicity on \(b\), and that total additional outgoing on \(b\) equal additional incoming on \(a\). These aggregate constraints are sufficient by the complete bipartite transportation criterion in Section 2: given any attaining old histogram, split the actual vertices of each old cell into the prescribed subcells, and realize the extra margins in the two directions independently on the new edges. They are necessary by summing the newly introduced arcs of any feasible count assignment. Record the new histogram obtained by moving each split to the updated state \((\ell,c,j,i+u,o+v)\).

This proves the exact table invariant by induction. At the full graph node, accept precisely if some attainable histogram has no positive type frequency violating
\[
 c+i-2o\ge j .
\tag{16}
\]
By (1)–(2), this is equivalent to simultaneous-demand reachability. Backtracking and realizing each complete bipartite transportation provides an actual arc assignment, then cycle cancellation produces a legal schedule.

For explicit complexity, there are
\[
 m=k(K+1)(t+1)(B+1)^2
\]
potential histogram coordinates. Each has frequency between zero and \(n\), so the table has at most \((n+1)^m\) entries. At a join, enumerating all splitting counts takes at most \((n+1)^{m(B+1)^2}\) possibilities for each old state, using the crude bound of at most \((B+1)^2\) increments per state type. At union there are at most \((n+1)^{2m}\) pairs. Every check involves integers of \(O(\log(nB+1))\) bits and finitely many arithmetic operations depending solely on the parameters. Thus the total running time is at most
\[
 (n+1)^{\,m((B+1)^2+2)}\,
 \operatorname{poly}(|\mathrm{input}|)\,
 f(k,d,t)
\tag{17}
\]
for a computable \(f\). This is XP, polynomial for every fixed \((k,d,t)\). It does not require bounded treewidth or bounded degree. The root individually corresponds to \(t=1\), and running it for all roots tests Solvable.

We make no assertion of an analogous universal-initial-stock pebbling-number algorithm on all graphs of bounded clique-width from this particular table. Unlike the permanent twin templates of Section 3, temporary label histograms in an expression do not generally encode graph automorphism orbits. Different stocks with the same histogram after relabelling may have different attainable future flow histories. The existential reachability table does not by itself implement negation over all initial stocks with a common compressed state. Likewise, (17) is explicitly not an FPT bound.

## 6. Arbitrary binary-demand reachability FPT in neighborhood diversity alone

The following strengthens Theorem 2's parameter dependence for reachability itself, using the exact Hall criterion already established by Appozai [AY]. It does not change the fixed-total-demand parameter in the universal-stock optimization results.

**Theorem 5 (no demand parameter).** Given explicitly a finite nonempty connected simple graph \(G\) of neighborhood diversity \(q\), and arbitrary binary-encoded nonnegative integer vectors \(C,D\), one can decide \(C\leadsto D\) in time \(f(q)\operatorname{poly}(|\text{input}|)\), with no parameter dependence on diameter or total demand and no unary encoding restriction. One can also construct a nonnegative integral feasible move-multiplicity table in the same bit-complexity bound. The table can be executed after cycle cancellation; an explicit individual-move sequence may of course be exponentially long for binary inputs, so the algorithm returns the compressed table, not that exponentially large sequence.

The same theorem holds on a graph specified by its \(q\) twin template types and **binary counts of identical stock-demand pairs within each type**, with complexity polynomial in that compressed encoding for fixed \(q\), if only a decision is requested. For explicitly presented graphs the witness table is polynomial in encoding length.

### 6.1. Exact grouped Hall criterion

Use the companion notation: the nonempty types \(V_i\) (\(i\in[q]\)) are cliques or independent sets, with complete or empty adjacency between any two types. The quotient on distinct types records the complete adjacencies. Let \(f(v)\ge0\) denote a proposed integer departure budget. Write
\[
 s(v)=C(v)-D(v),\qquad
 b_v(f)=\max(0,2f(v)-s(v)).
\tag{18}
\]
We recall the precise Hall criterion [AY, theorem Hall-inequality characterization of graph pebbling], using the equivalent clamped-demand formulation:
\[
 C\leadsto D\quad\Longleftrightarrow\quad
 \exists f:V\to\mathbb Z_{\ge0}\ \forall U\subseteq V,\
 \sum_{v\in U} b_v(f)\le \sum_{v\in N(U)}f(v).
\tag{19}
\]
Here \(N(U)\) is the union of open neighborhoods of the members, not the external boundary: it can contain members of \(U\). For completeness, if a feasible move table exists, take \(f=O\); each clamped deficit is at most the actual incoming multiplicity, since this is nonnegative. Summing these incoming multiplicities over \(U\) gives at most the departure counts of \(N(U)\). Conversely, given (19), capacitated bipartite Hall from senders to recipients adjacent in \(G\) supplies an integral move table with outgoing \(O(v)\le f(v)\) and incoming \(I(v)=b_v(f)\). The balance inequalities follow since \(C(v)+b_v(f)\ge 2f(v)+D(v)\). The classical cycle-elimination lemma executes a feasible move table. This is exactly [AY]'s Hall method, and we do not claim it as new.

For each type define
\[
 F_i=\sum_{v\in V_i}f(v),\qquad
 R_i=\sum_{v\in V_i}b_v(f),\qquad
 M_i=\max_{v\in V_i}(f(v)+b_v(f)).
\tag{20}
\]
Let \(S\) be any subset of quotient types, and let \(N_Q(S)\) be the union of their neighboring types in the quotient graph (no loops). Write \(\mathcal C\) for the set of clique types. Put
\[
 W(S)=N_Q(S)\cup(S\cap\mathcal C),
 \quad
 E(S)=(S\cap\mathcal C)\setminus N_Q(S).
\]
Thus \(E(S)\) is precisely the selected clique types with no distinct selected neighboring type. Define \(J\) to be any subset of \(E(S)\) that contains every \(i\in E(S)\) with \(|V_i|=1\). The grouped inequalities are
\[
 \sum_{i\in S\setminus J}R_i+\sum_{i\in J}M_i
       \le \sum_{h\in W(S)}F_h\qquad (S,J\text{ as above}).
\tag{21}
\]
Their number is at most \(3^q\): each type can be unselected, selected outside \(J\), or selected in \(J\).

**Lemma 5.** For a fixed departure budget \(f\), (19)'s Hall inequalities are equivalent to (21) with the exact data (20).

*Proof.* For a possible recipient subset \(U\), put \(S=\{i:U\cap V_i\ne\varnothing\}\). Across distinct types its neighbor union includes exactly the full classes in \(N_Q(S)\). Within a selected clique type, the open neighborhoods of at least two distinct selected vertices cover that entire type; for a singleton selected vertex \(v\), its internal contribution is exactly \(V_i\setminus\{v\}\). If another selected type is adjacent to its type, it also supplies the entire type, so this omission disappears. In an independent type there is no internal contribution. Hence \(N(U)\) consists of full classes \(W(S)\), with precisely the omissions of one vertex \(v_i\) for every type \(i\) in
\[
 J=\{i\in E(S): U\cap V_i=\{v_i\}\}.
\]
This \(J\) is one of those in (21), including the mandatory singleton types. The Hall inequality for \(U\), after moving each omitted \(f(v_i)\) to the left, is
\[
 \sum_{i\in S\setminus J}\sum_{v\in U\cap V_i} b_v(f)
   +\sum_{i\in J}(b_{v_i}(f)+f(v_i))
      \le \sum_{h\in W(S)}F_h.
\]
Nonnegativity of \(b_v(f)\) and definition (20) prove it from (21).

Conversely for any allowed \(S,J\), choose \(U\cap V_i=V_i\) for \(i\in S\setminus J\), choose a single maximizing vertex for \(f+b\) in each \(i\in J\), and choose nothing from unselected types. Whenever a selected isolated clique type outside \(J\) is present, its size is at least two, ensuring its own neighborhood is full. This recipient subset has exactly the designated omissions, and its Hall inequality is (21). Thus all grouped conditions are necessary as well. \(\square\)

### 6.2. Optimal internal budget allocation for a type

Fix a type \(i\), omit its subscript and denote its list of signed surpluses by \(s_v\). We wish to realize aggregate departure count \(F\) while bounding the maximum \(f+b\) by a specified integer \(M\ge0\). Local restrictions \(f_v\ge0,\ f_v+\max(0,2f_v-s_v)\le M\) are exactly
\[
 0\le f_v\le u_v(M):=\min\left(M,\left\lfloor\frac{M+s_v}{3}\right\rfloor\right),
 \qquad M\ge\max_v (-s_v)_+.
\tag{22}
\]
Indeed \(f_v+\max(0,2f_v-s_v)=\max(f_v,3f_v-s_v)\). A negative cap is infeasible, and the final bound in (22) ensures every cap is nonnegative. In all formulas below use that bound on \(M\).

Define the finite sums
\[
\begin{split}
 U(M)&=\sum_v u_v(M),\\
 P(M)&=\sum_v\min\{u_v(M),\lfloor(s_v)_+/2\rfloor\},\\
 Q(M)&=\sum_v\min\{u_v(M),\lceil(s_v)_+/2\rceil\},\\
 L&=\sum_v(-s_v)_+ .
\end{split}
\tag{23}
\]
In particular \(0\le P(M)\le Q(M)\le U(M)\). All sums are over the actual vertices of this one type, or are weighted by multiplicities of repeated signed-surplus values in compressed input.

**Lemma 6.** For nonnegative integers \(F,M\) satisfying the bound in (22), there are outgoing budgets prescribed within this type with total \(F\), \(f_v+b_v(f)\le M\) everywhere and \(\sum_v b_v(f)\le R\), if and only if
\[
 F\le U(M),\qquad
 R\ge L+\max(0,F-P(M))+\max(0,F-Q(M)).
\tag{24}
\]
Here \(R\) is any proposed nonnegative upper bound.

*Proof.* Initially choose \(f_v=0\), giving aggregate deficit \(L\). Examine increments of \(b_v(f_v)=[2f_v-s_v]_+\) as \(f_v\) increases by one from zero to \(u_v(M)\). If \(s_v\le0\) all increments have cost two. If \(s_v=2a>0\), the first \(a\) have cost zero and all remaining increments have cost two. If \(s_v=2a+1>0\), the first \(a\) have cost zero, the next has cost one, and the rest cost two. Truncate this list at the allowed cap. Consequently there are altogether \(P\) zero-cost units, \(Q-P\) one-cost units, and \(U-Q\) two-cost units. Since the local increments are nondecreasing, globally taking as many cheapest units as necessary respects the order of each individual vertex's increments: first distribute zero-cost units (no vertex exceeds its available zero prefix), then if required exhaust zeros before allocating one-cost units, then if required exhaust all ones before allocating twos. Within equal-cost groups use any order. This realizes every count \(F\in[0,U]\) and the minimum additional deficit equals
\[
 \begin{cases}0,&F\le P,\\F-P,&P<F\le Q,\\
 (Q-P)+2(F-Q),&Q<F\le U,\end{cases}
\]
which is the positive-part expression in (24). No smaller cost is possible because of the total numbers of zero and one-cost increments. \(\square\)

This is a genuinely integer argument: the cost-one increment represents the odd surplus that would be lost by rounding a continuous transportation relaxation. It also handles signed surpluses of arbitrarily large binary magnitude and demands at arbitrarily many vertices.

### 6.3. Fixed-dimensional integer programming

We now use (21) with actual type totals \(F_i\) and upper bounds \(R_i,M_i\) rather than necessarily exact extrema. Because each inequality has nonnegative coefficients for \(R_i,M_i\), any lower actual deficits/bounds only help. Thus existence of successful budgets is equivalent to existence of nonnegative integral \(F_i,R_i,M_i\) satisfying (21) and (22),(24) for every type. For necessity take exact quantities (20) from a feasible \(f\). For sufficiency choose the actual budget allocation in each type from Lemma 6. Its deficit sum and \(f+b\) maximum are at most the chosen bounds. Its total outgoing is \(F_i\) exactly, so the actual grouped Hall inequalities hold. By Lemma 5 and (19), the demand is feasible.

It remains to express (22),(24) as an integer linear system of dimension depending only on \(q\), **without a variable per vertex**, and with a polynomial number of bits even for large binary counts. Split into the \(3^q\) possible residue vectors of \(M_i\bmod 3\). In one branch write
\[
 M_i=3z_i+r_i,\qquad z_i\in\mathbb Z_{\ge0},\quad r_i\in\{0,1,2\}\text{ fixed}.
\tag{25}
\]
For each vertex \(v\in V_i\), on the integer points \(z_i\) its cap is exactly
\[
 u_v(3z_i+r_i)=\min\{3z_i+r_i, z_i+\lfloor(r_i+s_v)/3\rfloor\}.
\tag{26}
\]
Interpret the right side as a continuous real-variable function of \(z_i\). It is the minimum of two affine functions. The two summands defining \(P,Q\) in (23) are the minima of those two affine functions and a constant. Consequently each summand is a continuous concave piecewise-affine function of one variable, with at most three affine pieces. Each aggregate \(U,P,Q\) admits a list of only \(O(|V_i|)\) supporting affine functions whose minimum is the aggregate function everywhere on the real line. Here is a direct construction. Take the union of all individual breakpoints, obtainable by all pairwise intersections of the at most three affine functions and ignoring parallel pairs (discarding irrelevant intersections is unnecessary). Sort this finite set of rational numbers. On each open complementary interval, including the two unbounded intervals, choose a rational test point and compute, for every summand, which affine line attains its minimum there. Sum these selected lines to form an aggregate affine function. No chosen affine line can exceed another minimum on its own interval, but on any point of the entire real line the summand's minimum is at most that chosen line. Thus the resulting aggregate affine function is everywhere at least the true aggregate, and equals it on the chosen interval. The finite minimum of these aggregate functions equals the true aggregate on every interval and at its boundaries by continuity. This establishes the required representation with \(O(|V_i|)\) functions. In compressed input, use the distinct surplus entries and their integer weights, giving \(O(\#\text{entries in type }i)\) functions instead.

All slopes in (26) are 3 or 1, and the third possible affine line has slope 0. Intercepts are integers obtained by additions, floors and halves of input integers. Pairwise crossing parameters are rational with denominators at most 3; sorted comparisons and rational test points therefore use polynomially many bits. Aggregate slopes/intercepts are sums, or binary weighted sums for compressed multiplicities. Their bit lengths are at most a polynomial in the original binary encoding length. One can construct each list by a simple polynomial-time scan even if many individual breaking points coincide. In particular, this step does not enumerate the exponentially large range of possible M or vertex stocks.

Let \(U_i^*,P_i^*,Q_i^*\) be integer variable lower bounds for the aggregate functions \(U_i(z_i),P_i(z_i),Q_i(z_i)\). Enforce the bound \(U_i^*\le\ell(z_i)\) for **each** affine function in its list, and identically for \(P_i^*,Q_i^*\). As the functions evaluate integrally on the integer points in (25), one can choose the lower bounds equal to their exact values when desired. Impose the linear constraints
\[
\begin{gathered}
 z_i,F_i,M_i,R_i,U_i^*,P_i^*,Q_i^*\ge0,\quad
 M_i=3z_i+r_i,\quad M_i\ge\max_{v\in V_i}(-s_v)_+,\\
 F_i\le U_i^*,\\
 X_i\ge0,\ X_i\ge F_i-P_i^*,\qquad
 Y_i\ge0,\ Y_i\ge F_i-Q_i^*,\\
 R_i\ge L_i+X_i+Y_i .
\end{gathered}
\tag{27}
\]
All variables including \(X_i,Y_i\) are integral. In addition impose every (21), and the affine upper bounds on \(U_i^*,P_i^*,Q_i^*\) just described.

If the true inequalities (22),(24) hold, assign the exact values to the starred variables and the exact positive parts to \(X_i,Y_i\); this satisfies (27). Conversely, the affine inequalities give \(F_i\le U_i^*\le U_i(M_i)\), and \(X_i\ge\max(0,F_i-P_i(M_i))\) because \(P_i^*\le P_i(M_i)\); similarly for \(Y_i\). Thus (27) implies the true inequalities (22),(24). The nonnegative starred variables are attainable on the domain fixed in (22). This establishes exact equivalence, not a relaxation.

There are at most \(9q\) integer variables (one may eliminate \(M_i\) to reduce this) and \(O(n+3^q)\) constraints across the explicit input, with polynomial-size integer coefficients. In compressed input replace \(n\) here by the number of distinct stock-demand entries, as explained above; type sizes are read as binary sums. By the classical fixed-dimension integer programming algorithm of Lenstra and its standard parameter-dependent form [Lenstra; Kannan; Frank–Tardos], feasibility takes \(g(q)\operatorname{poly}(\text{binary system length})\). Enumerating the \(3^q\) residue branches gives a uniform FPT algorithm in \(q\). Computing the graph twin classes from explicit adjacency is ordinary polynomial time. Neither the maximum stock nor the total demand appears as a structural parameter. This proves the decision assertion.

### 6.4. Compressed witness and exact consequence for capacity queries

For an explicit graph, take the integral LP solution from a feasible branch and realize the departure budget at each vertex by the three grouped greedy increment allocations of Lemma 6 (process each vertex in one step per increment type, assigning as many units as remaining capacity and total require; no per-unit loop). This costs polynomial time in the input length and the LP solution bit lengths. Feasible integer points of a rational polyhedron may be recovered with polynomial bit length by the fixed-dimension integer programming algorithm. Alternatively add bounds using the fact that a true move table needs at most total initial stock moves, so we may require \(F_i\le |C|\) in all feasible branches, since an actual feasible table gives such totals. Then all budget, deficit and maximum quantities have polynomial bit lengths directly. Compute \(b_v(f)\) in binary. Construct the capacitated bipartite flow network from (19) on a copy of all source and recipient vertices, with source and sink arcs of capacities \(f_v\) and \(b_v(f)\), and arcs along adjacency of sufficiently large capacity \(|C|+\sum b_v(f)\). Use an ordinary polynomial-bit integral max-flow algorithm, not the illustrative exponential slot expansion. Lemma 5 guarantees feasibility of satisfying all recipient capacities. Its arc flows yield the compressed move counts. If desired cancel cycles by subtracting the minimum multiplicity on the cycle at each step, rather than repetitively subtracting one; at least one positive arc is eliminated at each step, total bit complexity polynomial. The remaining acyclic support yields a topological execution with each source's entire outgoing batch, represented in binary. This is a compact legal schedule specification, not an explicit exponentially long list of moves.

A useful direct consequence is that one can compute the maximum attainable stock at a specified root subject to prescribed final reserves \(D\) elsewhere by binary searching the additional rooted demand \(D+z e_r\) for \(0\le z\le|C|\). The decision is monotone in \(z\), and the number of queries is polynomial in the binary length of \(|C|\). This capacity result is FPT in \(q\) alone. We do not infer from it unrestricted optimization over all possible initial stocks or arbitrary target weights with varying t; the earlier semilinearity results still use fixed total demand.


## 7. Finite diagnostics

The accompanying standalone `grouped-hall-check.js` independently computes the exact worst Hall discrepancy by enumerating every recipient subset and compares it to the grouped formula (21) on 4,000 deterministic pseudorandom small twin-template graphs with integer budgets and signed surpluses. This includes clique singletons, mixtures of clique and independent types, and disconnected samples (the structural grouped Hall identity needs no connectedness). In 4,000 additional deterministic pseudorandom surplus lists it computes optimal aggregate deficits by an ordinary direct finite integer dynamic program for every possible aggregate departure count and compares them to (24). It separately constructs the affine supporting lists via exact scaled integer breakpoints and compares their minima to sums of per-vertex minima for every tested integer argument. The actual V8 execution returned `PASS { hchecks: 599186, gchecks: 38653, localchecks: 54262, affchecks: 864000 }`. Run `node grouped-hall-check.js` to reproduce. These diagnostics are not used as a proof step.

## References and scope

[P] *Pebbling reachability on planar graphs of every fixed diameter: bounded-flow certificates and exact optimization*, companion manuscript, Theorem 1. The exact incident move bound is imported here and attributed in full. Immutable version: https://github.com/blakestone-x/math/blob/1ac298abbd05fd26c9c641ca191697beaa8d68e2/Graph-Theory/LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/paper.pdf .

[BCCMW] D. P. Bunde, E. W. Chambers, D. Cranston, K. Milans and D. B. West, Pebbling and optimal pebbling in graphs, *Journal of Graph Theory* **57** (2008), 215–238, https://faculty.knox.edu/dbunde/pubs/pebbling.pdf .

[AY] S. Appozai, *Exact Combinatorial Characterizations of Graph Pebbling*, Paper Y, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/combinatorial-pebbling-characterizations/main.tex , specifically theorem Directed integer-deficit reachability and cancellation. It credits [BCCMW] for its cycle elimination. No novelty claim for the balance theorem.

[AT] S. Appozai, *Twin-Class Stabilization and Finite Verification Principles for Product Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/twin-class-stabilization/main.tex . Its actual source Section Single-factor twin-class stabilization specifies arbitrary mixed clique/independent types and theorem Exact finite twin-class cutoff shows an explicit rooted/global affine shift with multiplicities above a fixed cap, for any fixed connected partner. With the partner equal to the singleton this already handles ordinary rooted/global pebbling numbers on bounded neighborhood diversity, and is stronger than our ordinary-demand semilinearity consequence. We fully credit this overlap. Its two-factor theorem is a distinct product stabilization statement under a clique-type restriction on at least one template, not the simultaneous-demand or fixed-formula optimization problem here.

[ATarget] S. Appozai, *Counterexamples to the Target and Strong Target Pebbling Conjectures*, actual portfolio listing https://github.com/Appozai/Graph-Pebbling . Its construction is not needed in the decision mechanism (13); it is cited to distinguish a test from a claim of universal truth.

[L] M. Lampis, Algorithmic meta-theorems for restrictions of treewidth, *Algorithmica* **64** (2012), 19–37. Neighborhood diversity and twin classes are standard; the introduction of those parameters is not new.

[Pr] M. Presburger, Über die Vollständigkeit eines gewissen Systems der Arithmetik ganzer Zahlen, in 1st Congress of Mathematicians of Slavic Countries, Warsaw (1929), 92–101. Effective quantifier elimination for the additive language with congruences is classical.

[GS] S. Ginsburg and E. H. Spanier, Semigroups, Presburger formulas, and languages, *Pacific Journal of Mathematics* **16** (1966), 285–296. The effective connection between Presburger definitions and semilinear sets is a classical antecedent.

[Lenstra] H. W. Lenstra, Jr., Integer programming with a fixed number of variables, *Mathematics of Operations Research* **8** (1983), 538–548, actual PDF https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1983i/art.pdf . The uniform fixed-dimension polynomial-bit theorem is classical (also R. Kannan, Minkowski's convex body theorem and integer programming, *Mathematics of Operations Research* **12** (1987), 415–440; A. Frank and É. Tardos, An application of simultaneous Diophantine approximation in combinatorial optimization, *Combinatorica* **7** (1987), 49–65). We use it on a system of at most 9q variables, whose finite affine compression is explicitly established above.

[F] *Counting forests on graphs of bounded clique-width*, earlier companion in the author's repository. The elementary last-join normalization is recalled from that argument rather than claimed as new.

The new exact proof ingredients here are the simultaneous incident-margin histogram for mixed permanent twin types, the treatment of zero self-loop margins on clique types, the grouped Hall/concave integer-budget reduction for arbitrary binary demands, and the application of fixed-formula additive arithmetic and temporary-label histogram DP. We do not claim polynomial-time general graph pebbling, first ordinary pebbling-number FPT on bounded neighborhood diversity (already a consequence of [AT]), an improvement to the explicit ordinary-demand stabilization formulas, or an unrestricted target/product theorem. Current targeted searches and exact relevant Appozai source inspection precede any priority claim.

