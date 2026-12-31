# The sharp unconditional linear exponent for LFMIS on factored graphs

## Abstract

Gupta, Huang, Impagliazzo, Woo and Ye (ITCS 2025) proved that lexicographically first maximal independent set (LFMIS) on factored graphs is XP-complete and that its exponent in the largest factor size cannot be sublinear in the square root of the formula leaf count. Their conclusion explicitly left open substantial improvement over the naive linear exponent. We close this exponent gap: an algorithm taking f(k)n^{o(k)} time is impossible unconditionally. The lower bound already holds for a union of a fixed absolute number of pure tensor products, every product using the same number of factors. The central technique is to retain the source's ordered computation-history graph at the logical level but replace each predecessor edge test by a small family of validated query bridges. Digits carry a proposed predecessor encoded so that valid bridge vertices are lexicographically between the predecessor and the current supernode. A synchronously scanned, factorized validation chain blocks all invalid proposals before they can influence greedy selection. The unfolded number of formula leaves is linear in the number of digits, and the largest factor has only polynomially many vertices. No sublinear exponent is possible under the ordinary deterministic time hierarchy.

## 1. Source, input model and theorem

Primary source: S. Gupta, B. Huang, R. Impagliazzo, S. Woo and C. Ye, *The Computational Complexity of Factored Graphs*, ITCS 2025, LIPIcs 325, article 58, DOI 10.4230/LIPIcs.ITCS.2025.58, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITCS.2025.58. We use the directly checked latest full version https://arxiv.org/pdf/2407.19102v3, specifically Section 2.2, Section 3.1, Theorem 1.1, Lemma 3.4, Definition 3.8, Theorem 3.11, Lemmas 3.24–3.32, and Section 6.

The source's formula is an ordered tree of explicit graph leaves, combined by union, Cartesian product and tensor product. Write (n,k) for the complexity, with n the largest leaf-vertex count and k the number of leaf occurrences, without shared subexpressions. A tensor product edge exists precisely when every corresponding coordinate pair is an edge in its local factor. The source allows directed graphs; LFMIS treats an arc either way between two vertices as forbidding independence. Vertices in products are flattened tuples of numbered local vertices, and greedy LFMIS processes those tuples in the standard increasing lexicographic order, as in source Proposition 3.3. The designated query asks whether one specified vertex is included. We use loops in some local factors for equality of a coordinate, but no loop in the final graph; equality loops are already used by the source's product constructions. Every union below is over products with exactly the same complete vertex set and coordinate order, so equality of tuples under union is literal.

The source's Theorem 1.1 rules out an exponent o(sqrt(k)) and establishes XP-completeness. Its Section 6 explicitly discusses the gap against n^{O(k)} and asks for finer analysis. The following is a sharp answer at the exponent-order level.

**Theorem 1 (sharp exponent).** In the same usual deterministic computational model as the source's time-hierarchy result, there is no algorithm for LFMIS on factored graphs taking time f(k)n^{h(k)}, for any finite parameter-only function f and any nonnegative h satisfying h(k)=o(k). This remains true when inputs are restricted to a union of an absolute constant number of pure tensor products of explicit directed graph factors, all terms sharing the same full tuple vertex set. Explicit expansion followed by greedy selection takes n^{O(k)} times a parameter-only factor; thus the exponent-order dependence on k is sharp.

A previous companion gives the simpler almost-sharp k/log(k+2) obstruction using balanced carry factoring of the source's literal path (rather than d^2 leaves). Here we change the ordered graph by auxiliary vertices but preserve the exact greedy decisions at its logical supernodes. This closes the logarithmic gap in that approach.

## 2. Logical source graph

Fix a deterministic single-tape Turing machine M that decides a language in O(N^ell) time on input length N. For N>=2, the source pads its history grid to side length T=N^d, d=O(ell), after its constant-factor endmarker and halting-cleanup conventions. For fixed M and ell, the multiplicative time constant is absorbed with at most a constant extra digit for all sufficiently large N; finitely many smaller inputs may be handled directly. We use radix b=N and write m=2d for the total number of row and column digits.

The original graph G from the source, whose correctness is Theorem 3.11, has logical positions t=(i,j) with 0<=i,j<T and a common numbered supernode state-symbol vertex set S of size O_M(N). Candidates are (t,z), z in S. In each position all distinct candidates are adjacent. Define a predecessor of the current position t=(i,j) for each direction D as follows, if the indicated position lies in the grid:

V: p_D(t)=(i-1,j);
H: p_D(t)=(i,j-1);
R: p_D(t)=(i-1,j-1);
L: p_D(t)=(i-1,j+1).

These are exactly source Definition 3.8, oriented from parent to child in the four directions. Every existing predecessor is strictly smaller than t in row-first, column-second lexicographic order. For each direction let J_D be the source's ordered incompatibility relation on predecessor and current state-symbol labels, that is, (z,y) belongs to J_D precisely when the source inserts an arc from candidate (p_D(t),z) to candidate (t,y). These are fixed explicit relation graphs R_D in source Lemmas 3.30–3.31, constructed from M and the input (including the individually distinguished first-row input symbols). They do not depend on the grid coordinates. We rely on the source's exact original correctness theorem and not on any new simulation of its local Turing rules.

The original greedy recurrence is: process logical positions t in increasing row-first/column-second order and candidates z within each position in the source's order. The candidate (t,y) is selected if and only if no earlier selected candidate within its supernode and no selected predecessor candidate (p_D(t),z) with (z,y) in J_D are present. Arcs to logical successors cannot affect this decision. The source's designated final candidate is selected exactly when M accepts.

We now construct a different, larger ordered graph H by a constant number of pure tensor products. It encodes this same recurrence on distinguished candidate vertices.

## 3. Digit alphabet and ordering

For each of the m digit coordinates use the following common local vertex set. A vertex label is a triple (x,a,c), where:

* x in {0,...,b-1} is the actual digit of the current logical position.
* a is encoded proposed predecessor digit. It has a special sentinel * (a single symbol ordered after all ordinary digits), or an ordinary digit a in {0,...,b-1} different from x. The decoded proposed digit is p=x when a=* and p=a otherwise. Thus unchanged digits have precisely one representation, the sentinel; a changed digit never has the sentinel. Order a by ordinary increasing digits followed by *.
* c is a local phase/control label. It has one special primary phase P, ordered after every validation control. All other controls consist of a stage s in {-1,0,1,...,m}, and a state q in an absolute finite set Q used by the validation automata below. Within these controls order by s first, then by any fixed order on Q. Stage -1 and some q combinations may be unused; they are harmless. The order on the entire digit factor is lexicographic (x,a,c), so x is most significant, then a, then c.

A digit factor has at most b^2 (1+(m+2)|Q|) vertices, since for each x exactly b possibilities for a occur. Number these vertices consecutively in the specified order. They can be generated in polynomial time in b and m.

The last factor is a role alphabet. It contains candidate roles C_y (one for each y in S), query roles B^1_{D,z}, B^2_{D,z} for each direction D and z in S, and one validator role V_D for each direction. Order the candidate roles in the source's order on S and order each B^1_{D,z} before its corresponding B^2_{D,z}; additionally put all B roles before all candidate roles. Validator roles may be anywhere in this last-factor ordering. Its size is 9|S|+4=O_M(N).

All product terms have the complete common vertex set of tuples of m digit labels followed by a role. All local graphs are explicitly numbered according to these orders. We use the following classes of meaningful vertices:

* The distinguished candidate C(t,y) has the m actual digits of t, all a=*, all c=P, and last role C_y.
* For every t and decoded proposed position p (arbitrary row and column digits in the full grid), all controls are P and each a is the unique encoding of p relative to t. Write B^1(t,p,D,z) and B^2(t,p,D,z) for the query vertices with respective roles B^1_{D,z} and B^2_{D,z}.
* Validation vertices for fixed (t,p,D) have the same actual and proposed digit pairs, validator role V_D, and local phase/control labels at stages at most m. A **coherent** validation vertex has exactly the same stage s and automaton state q in each digit coordinate. We will only use the evolution from one specific coherent validation start with s=m, q=q_start.

All malformed role/phase combinations, and candidate roles with nonsentinel auxiliary values, are present as vertices because the factors have full vertex sets. The edge definitions will give them no edges to relevant vertices, except that malformed validation control tuples may have validation edges. The latter will be harmless by strict orientation and invariant coherence, proved below.

### Three ordering properties

The following are the reason for choosing the sentinel encoding instead of merely storing the proposed digit:

1. Distinguished candidates C(t,y) have precisely the source's relative order. If t differs, the first differing rank digit decides, since all auxiliary/control labels in equal rank positions are */P. If t agrees, only the role order on S matters.

2. For a valid predecessor p=p_D(t), the candidate C(p,z) is earlier than B^1(t,p,D,z). Indeed, in every digit before the first differing actual digit of p and t, the proposed digit is unchanged and hence both vertices have exactly the same local label (x,*,P). At the first differing digit the predecessor rank is smaller, since p<t. This determines the product lexicographic comparison irrespective of all later fields. We do not need this property for invalid proposals.

3. If p is different from t, then both B queries at (t,p) are earlier than every C(t,y): all actual rank digits are the same, and at the first changed proposed digit the query's ordinary a is strictly smaller than the candidate's sentinel. If p=t, the digit labels tie and the B roles precede the C roles anyway. Also B^1(t,p,D,z) is earlier than B^2(t,p,D,z), since they differ only in their last role. In particular every valid bridge lies after its desired predecessor candidate and before the current supernode.

These comparisons use flattened tuple order, not an externally specified global topological order.

## 4. Constant-state predecessor validation

Given digit pair (x,p) we can compute its five-predicate bitmask of the following local predicates (use the bitmask rather than assuming mutually exclusive categories):

e: x=p;
u: x=p+1;
d: x=p-1;
r_u: x=0 and p=b-1;
r_d: x=b-1 and p=0.

There are at most 32 distinct bitmasks for these five predicates, independent of b,d,N. Let A be all 32 abstract bitmasks (some may never occur). The local category beta(x,a) is the bitmask obtained from the decoded p. Over one d-digit block in most-significant-first order, the condition that the actual base-b integer is one more than the proposed integer is exactly the word predicate e^* u r_u^*, i.e. a string of equal digit pairs, then a single increment digit, then a string of wrap pairs. The condition that the actual integer is one less is e^* d r_d^*. Equality is e^* across the entire block. For b>=2 these predicates correctly implement standard radix addition/subtraction with overflow rejected: a pure full-wrap block is not allowed, since it lacks the one step digit. The bitmask treatment covers b=2 where predicates used in the two different modes may overlap.

For each D the desired relation p=p_D(t) is checked by scanning the row block, then column block, using its respective pair of modes:

V: increment, equality;
H: equality, increment;
R: increment, increment;
L: increment, decrement.

For example L says the actual row is one more than proposed row and actual column is one less than proposed column. These tests exactly characterize all valid predecessors, including absence on the boundary because no overflow is accepted.

There is a deterministic constant-size local DFA state set Q for these scans, permitting transitions to depend on the digit index j=1,...,m and on D. One explicit implementation maintains (pass/fail of finished row, current block mode automaton state in {prefix, suffix, failure}); equality mode accepts only prefix states with every category satisfying e, increment/decrement mode moves from prefix to suffix at its indicated step digit and accepts only suffix if the remaining digits satisfy the indicated wrap predicate. Any other digit fails permanently. At the end of row (j=d), store row validity and reset the block automaton for column. At j=m store the final valid/invalid classification, combining row and column tests. Initial state q_start is fixed. These require absolutely bounded |Q|, since the index and direction determine the mode and block boundary, and the phase stage itself stores the index. Write delta_{D,j}(q,beta) for these explicitly known deterministic updates and let Q_valid denote final states classified valid. One may give arbitrary transitions on otherwise unused states, preserving the same finite Q. No DFA state strings of length depending on b are needed.

We realize this scan as a factored validation subgraph. For each direction D and each bitmask beta in A, take one pure tensor product of m local digit relation graphs and one role graph. In local factor i, an arc of this term preserves (x,a) exactly and takes control (s,q) to (s-1,delta_{D,j}(q,beta)) with 1<=s<=m and j=m-s+1. If i=j, this arc is allowed only when beta(x,a)=beta. If i is not j, there is no local category restriction. For the role factor put just the equality loop at V_D (other vertices isolated). Thus all local factors synchronize on the same category beta by the choice of tensor term.

Start from the coherent validation vertex with fixed (t,p,D), control (m,q_start) in every coordinate. At any coherent nonterminal stage s, exactly one category term is enabled, namely the actual category of digit j=m-s+1; every enabled local transition is deterministic and every factor updates to the same state and same stage s-1. This proves by induction a unique directed successor, still coherent, through exactly m transitions to the coherent stage-0 vertex with the correct validity classification. Parallel arcs from coincident terms would be harmless, but the active category constraint ensures the unique enabled category at coherent stages.

For each D add a terminal tensor term with role loop at V_D, preserving every digit pair and taking local controls (0,q) with q in Q_valid to one fixed dummy control (-1,q_dummy). No terminal arc exists from q not in Q_valid. Stage -1 vertices have no outgoing validator arc. All tensor validation arcs, including terminal arcs, decrease the stage in each local factor while preserving (x,a). Therefore for **any** such edge, even between incoherent states, the target is strictly earlier in tuple lexicographic order. In particular incoming validation arcs to a vertex have later endpoints, and cannot influence its greedy selection.

The only edges we will add between validation vertices and nonvalidation meaningful vertices are query-blocking edges specified below; their validation endpoint is the coherent start and their query endpoint is at phase P with the same (t,p), hence later than that start. Therefore the greedy decisions on a coherent validation path are determined exclusively by its outgoing earlier validator neighbors. The coherent terminal is selected when the proposal is invalid (no successor). If valid, it is not selected (its one dummy successor is selected because that dummy has no earlier neighbor). Along its deterministic chain selection alternates at each of the m edges, by the greedy NOR rule. Since m=2d is even, the coherent start has exactly the terminal's truth value.

**Validation conclusion.** For each fixed proposal (t,p,D), the designated coherent validation start is selected by LFMIS if and only if p is NOT the required predecessor p_D(t). This also holds when there is no predecessor at that boundary. No acceptance test on malformed tuples is needed; all their possible incoming arcs to coherent validation points come from later tuples, and coherent outgoing successors are unique.

## 5. The four bridge/candidate tensor terms

Add the following pure tensor terms. Each term uses the same m digit factor vertex sets and the same last role set. Only its adjacency relation differs. Describing an arc from one local state to another in every digit factor and one role arc specifies the full tensor edge set; no global equality or conjunction other than the allowed product is applied.

**(i) The original within-supernode candidate edges.** For every digit factor use loops only at labels (x,*,P). On the last factor put arcs C_y -> C_z for distinct y,z in S. The tensor graph is exactly the disjoint candidate clique for every t. Other role labels and nonsentinel or nonprimary digit labels cannot participate. This reproduces the original within-supernode greedy condition.

**(ii) The predecessor input to B^1.** For every digit factor use the local relation
(x,a,P) -> (decode(x,a),*,P).
On the role factor put every arc B^1_{D,z} -> C_z (for all D,z). The tensor term creates exactly one arc from each primary B^1(t,p,D,z) to C(p,z). No candidate with malformed metadata is an endpoint. No B^2 or validator is an endpoint. For valid p, C(p,z) is earlier than the B^1 vertex by ordering property 2. For invalid p, the relative order is irrelevant because the invalid B^1 vertex will be blocked below. This term need not be globally acyclic.

**(iii) The double inversion.** For every digit factor use loops only at primary labels (x,a,P), any permissible a. On the role factor put B^2_{D,z} -> B^1_{D,z}. Thus B^2(t,p,D,z) has exactly the earlier B^1(t,p,D,z) neighbor, and the B^1 endpoint has this later B^2 neighbor. No other pair is joined by this term.

**(iv) The current-supernode connection.** For every digit factor put arcs
(x,a,P) -> (x,*,P),
for all permissible a. On the role factor put B^2_{D,z} -> C_y precisely for (z,y) in J_D. This makes the arcs from B^2(t,p,D,z) to the candidates C(t,y) that would be incompatible with the predecessor z in direction D, regardless of whether p is valid. By ordering property 3 every such B^2 is earlier than every current candidate. No other pair is joined by this term.

Finally for each direction D add **one blocking term**. Its local digit factor arcs are
(x,a,P) -> (x,a,(m,q_start)),
and its role arcs are both B^1_{D,z} -> V_D and B^2_{D,z} -> V_D, for all z in S. Thus the only validator connection of each primary query is to exactly the coherent validation start for its own (t,p,D). It is strictly earlier, as the validation control stage is lower than P in all equal rank/aux digit labels. In particular every invalid-query vertex has an earlier selected validator neighbor, and hence is never selected, irrespective of all of its other edges or relative orders.

Define H to be the union of all validation, blocking, query and candidate terms just listed. Since the local sets match throughout and role factors restrict kinds, this union creates exactly the intended edges. Mixed local phases on a B or C role create no incident edges: each nonvalidator term requires P in all B or C endpoint digit factors. A C role with any ordinary rather than sentinel auxiliary coordinate cannot be an endpoint of any term. Such isolated vertices, if selected, affect nothing. Malformed validator tuples can have validation edges but cannot be endpoints of blocking terms, whose target requires all stages m and q_start. Thus the already proved validator decisions remain correct in the whole graph H.

## 6. Exact greedy simulation

We prove that the distinguished C(t,y) candidates selected in H are exactly those candidates (t,y) selected in the original graph G. This is an equality of decisions, not an equality of graphs.

First, all invalid B^1 and B^2 queries are unselected in H by the blocking terms and the validation conclusion. This statement holds independently of candidate decisions and in particular eliminates all extra earlier incoming arcs from invalid proposals.

Fix a valid query p=p_D(t), and z in S. Its B^1 vertex has as earlier neighbors exactly its predecessor candidate C(p,z) and its coherent validation start, the latter unselected since valid. Its B^2 neighbor is later; no other term involves this valid B^1. Consequently its selection bit is 1 minus the selection bit of C(p,z). The valid B^2 vertex has the earlier B^1 and the same unselected blocker as possible earlier neighbors; its current-supernode C_y neighbors are later. Its selection bit is therefore exactly the bit of C(p,z). This is the purpose of the double inversion. For fixed t,D,z there is at most one valid p, because the direction prescribes a single predecessor or none.

Now examine the earlier neighbors of the distinguished candidate C(t,y). They consist of:

* the earlier distinguished candidates of the same supernode t, from (i);
* queries B^2(t,p,D,z) with (z,y) in J_D, from (iv);
* possibly primary B^1(t',p',D,z) targeting C(t,y) through term (ii) when p'=t and role y=z.

The last class has no earlier selected vertex: when the proposal is invalid its query is always unselected; when valid, its current position t' is later than its predecessor t and ordering property 2 makes the entire B^1 later than C(t,y). In the second class invalid proposals are all unselected, and each valid proposal has exactly the bit of the appropriate predecessor candidate. Thus the original greedy recurrence from Section 2 holds verbatim on the C vertices in H. Since their relative ordering is identical to the source's position-and-label order, induction over the ordered logical candidates gives equality of all selection decisions. In particular the source's designated final vertex (t,y) is selected in G if and only if C(t,y) is selected in H. By source Theorem 3.11, that holds exactly when M accepts.

Note why the validation bridge is necessary. Simply allowing each digit independently to be equal, changed by one, or wrapped would admit many false predecessors. Simply storing a proposed predecessor in each digit would also disrupt the ordering of unchanged higher coordinates. The sentinel and explicit validation path fix these two independent issues. Invalid queries need not have a consistent forward ordering to their alleged predecessors, because they are blocked unconditionally earlier. All validator edges do have a strict earlier orientation, ensuring that their values are not contaminated by incoherent incoming states.

## 7. Exact size and formula restrictions

There are at most 4*32=128 scan terms; four terminal terms; four blocking terms; and four candidate/query terms (i)–(iv). Thus at most 140 pure tensor products. This is an absolute constant, independent of b,N,d,M and |S|. Each product term uses exactly m+1=2d+1 explicit graph leaves (one per digit coordinate and one role factor). Their union is an honest ordered formula with at most

k <= 140(2d+1)=O(d)

leaf occurrences. We need no shared expression, no implicit circuit, no complement operation, no intersection operation and no Cartesian product. The relation graphs of the digit factors may be different for different directions, actions and positions; all are explicitly constructed on the common ordered local label set, with the appropriate restriction at each coordinate.

The max leaf size is

n_H <= max{b^2(1+(m+2)|Q|), 9|S|+4}
      = O_{M,d}(N^2),

where the exponent 2 is absolute. Here b=N as in the source grid, m=2d and |Q| is an absolute constant. The source's J_D relations are constructible explicitly in O_M(N^2) time using its input-specific state-symbol labels; all other leaf arc tests consist of constant-size conditions and a stage index. Enumerating adjacency matrices of all factors, sorting/numbering their local labels as specified, and writing the formula takes O_{M,d}(N^4 polylog N) deterministic time (or any fixed higher polynomial exponent to accommodate an ordinary machine encoding). The exponent is independent of d and M. The designated C query tuple has length O(d) and is readily constructed from the source candidate tuple. We never construct H explicitly.

This proves a sharpened source Lemma 3.4: for each fixed deterministic O(N^ell)-time single-tape machine, membership reduces to an ordered factored LFMIS instance consisting of a constant number of pure tensor products, with max leaf size O_{M,ell}(N^2) and k=O(ell), with an absolute constant in the latter O notation. The time of construction is a fixed polynomial in N, with its coefficient permitted to depend on M and ell. This differs from source Lemma 3.4 only in the graph representation and leaf exponent; its original computation-history correctness is credited and retained.

## 8. The unconditional exponent lower bound

Suppose a deterministic algorithm taking f(k)n^{h(k)} time with h(k)=o(k) existed on this restricted factored class. Let R be an arbitrarily large fixed integer. The deterministic time hierarchy supplies a language L_R decidable in O(N^R) time but not in O(N^{R-1}) time on the standard deterministic multitape Turing model. Convert its fixed machine to the source's single-tape model by the usual at-most-quadratic simulation if needed; run time exponent ell<=2R+O(1). All constant factors depending on the machine are fixed when R is fixed. Therefore the construction above has at most C R leaves for an absolute C, for every sufficiently large N. The O_M(N) original supernode size and padded grid side bound remain as already explained. The maximum size of a new factor is at most C_R N^2 and the reduction takes fixed-polynomial time with exponent independent of R.

As R tends to infinity,

max_{1<=k<=C R} h(k)=o(R).

To see this, for any epsilon>0 each sufficiently large k has h(k)<=epsilon k, while the finite initial range has a bounded maximum, negligible compared to R. Thus the hypothetical factored algorithm on the reduction for fixed R takes at most

O_R(N^{2 max_{k<=CR}h(k)}),

with f(k) absorbed into a fixed coefficient over the finite parameter range, and similarly absorbing C_R^{h(k)}. For all sufficiently large fixed R the exponent is below R-1 with room for the fixed polynomial construction overhead. Consequently L_R has an O(N^{R-1}) deterministic algorithm, contradiction. Standard machine-model simulation overhead, if present, is a fixed polynomial factor and/or exponent multiplier, leaving o(R)=o(R); one can equivalently use the same multitape model throughout for the reduction and target algorithm. This proves Theorem 1.

The upper bound is elementary: an input formula with k leaves of size at most n has at most a parameter-only factor times n^k vertices, and the full graph and lex-ordered greedy decisions can be computed by explicit expansion and polynomial-time ordinary computation. The resulting time is f_0(k)n^{O(k)}. Hence the linear exponent order is exact, in the standard sense of ruling out every sublinear exponent function multiplied by parameter-only time.

## 9. Scope, diagnostics and priority

The theorem is unconditional and proves the sharp exponent order for the source's precise LFMIS query. It does not claim a numerical optimal leading coefficient in the exponent, or require the source's separate reachability result to change. We use directed factor graphs, with local loops permitted; the final graph has no loops. If desired, the final graph may be made undirected without changing greedy selection by adding the reversal of each entire tensor term, doubling the constant term count, not reversing each individual factor independently within its original term. The local factors then can still be directed; no claim is made that every leaf can be separately required undirected. XP-completeness itself is the source's result. The classical deterministic time hierarchy and the complete original computation-history construction are explicitly credited.

The new mechanism is a validated predecessor-query bridge with sentinel-ordered metadata and deterministic synchronous validation. It also shows why simply using the source's balanced carry graph factorization (which reduces d^2 to d log d leaves) is not necessary once auxiliary vertices are allowed.

Direct own query for 2407.19102 retrieved only the distinct earlier factored ordinary reachability product/union packet and its Lean subordinate; a query for LFMIS returned no result. Raw WRS (14,045 records) and AIRR (5,021 records) exact source ID/title, factored graphs and lexicographically first maximal independent set terms returned no relevant record. Current/historical web searches for factored LFMIS exponent lower bounds return original ITCS 2025 article, the author's thesis with square-root bound, and summaries; direct current v3 still states the unresolved finer issue in Section 6. MathDB public indexed source and exact title searches no matching result. The independent source and mathematical audits confirmed the scope above.

## References

1. S. Gupta, B. Huang, R. Impagliazzo, S. Woo and C. Ye. The Computational Complexity of Factored Graphs. ITCS 2025, LIPIcs 325, article 58, DOI 10.4230/LIPIcs.ITCS.2025.58. Latest full version https://arxiv.org/pdf/2407.19102v3.
2. Classical deterministic time hierarchy (Hartmanis–Stearns; Hennie–Stearns), in particular the strict deterministic multitape time hierarchy between polynomial exponents R-1 and R.
