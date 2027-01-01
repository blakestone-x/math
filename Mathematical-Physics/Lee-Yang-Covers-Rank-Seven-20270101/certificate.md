# Finite exclusion of the rank-seven obstruction

Part of the [proof](proof.md). W denotes [Watanabe v2](https://arxiv.org/pdf/2612.02542v2). The computations below involve finite multigraphs and subsets. All reductions hold uniformly in the couplings and in the number of sheets.

## A conservative local test

Call a vertex marked if its angle is positive. Use $I(B,T)$ for (1) of the proof, required for **every** field supported in $T$, allowing a proper subset. In this section the word “certify” always means sufficient to prove $I$. When a rule does not certify the input it makes no claim about truth or failure.

The interior inputs after the initial simplification are connected loopless multigraphs of minimum degree at least three and cycle rank at most six. Immediately certify if the order is at most six or the rank is at most five (W, Proposition E.5). Also certify if $|T|\le2$. In this last case first lower the tested coordinate by (2) in the proof. W, Proposition 7.19 rules out an inversion since the support together with the root has at most three vertices.

### Necessary contact

Suppose $I(B,T)$ fails. Choose a connected violating component of the cover. As in W, Lemma E.4, minimize the size of the offending support $A\subseteq T$ with the graph fixed. In the coordinate box up to a violation on $A$, minimize the sum of angles on the closure of the set where some difference is negative. Use a sequence approaching this minimum with a fixed most negative lift $x$ above $u$. At the limiting point all differences are nonnegative and $\Delta_x=0$. The point is nonzero by strictness of the linear terms in W, Theorem 6.7. We have

$$
\partial_{y_w}\Delta_x\le0\quad(w\in A).
$$

A positive derivative at a positive coordinate would contradict minimality of the sum. At a coordinate tending to zero it would let one lower the coordinate to zero on the violating sequence, contradicting minimality of the support. Thus the set $A$ refers to the sequence and need not coincide with the limiting support.

The use of first contact **on a fixed graph with a restricted support** is valid for the following reason. In W, Lemma E.4 the smaller-graph hypothesis is needed to apply Lemma E.2 to every incident edge. Deletion of any nonbridge here lowers the rank to at most five. Deletion of a bridge leaves each component with rank at most five because each side contains a cycle. Thus both endpoint comparisons after deletion are available for every edge.

In consequence $u\notin A$ by (2), and no neighbour of $u$ belongs to $A$ by W, Lemma E.2. Also $|A|\ge3$ by Proposition 7.19. The root has at least three **distinct** neighbours, by the maximum argument after Lemma E.3 on the violating sequence. That argument compares the most negative difference to itself multiplied by a factor strictly less than one, using the at most two groups of parallel spokes.

### The triangle rule

Let $v$ be a degree-three neighbour of $u$. Its angle is zero throughout the sequence. Sum it out, treating its neighbours as three slots. On slots $1,2,3$ this gives a positive constant times

$$
\exp(K_{12}\sigma_1\sigma_2+K_{23}\sigma_2\sigma_3+K_{31}\sigma_3\sigma_1).
$$

Indeed the logarithm of $2\cosh(\sum J_i\sigma_i)$ is even and has only a constant and pair terms. For example

$$
e^{4K_{12}}=
\frac{\cosh(J_1+J_2+J_3)\cosh(J_1+J_2-J_3)}
{\cosh(J_1-J_2+J_3)\cosh(J_1-J_2-J_3)}>1
$$

by the product formula for cosh. Pairing the slots at each lift of $v$ produces a matching for every new edge. This elimination preserves the magnetizations at surviving sites and the responses in their angles. The scalar factors are positive and independent of the remaining angles, so interiority is preserved along the rays.

* If slots coincide, discard all new loops downstairs and discard the associated edges upstairs, including any joining distinct lifts. This leaves a cover and can only lower the upstairs magnetization. The negative difference at $x$ therefore persists along the sequence. The new rank is at most six, since making the triangle first adds just one to the rank and at least one loop is dropped. If the new graph is certified on a set containing $A$, this root is excluded. With two distinct slots the two parallel edges left by the triangle preserve the minimum degree bound. With a single distinct slot the rank drops below six.
* With three distinct slots take any $w\in A$ adjacent to $v$. Delete specifically the **new** edge $uw$ of the triangle and its lifts. This gives a graph of the original rank on one fewer vertex. Its minimum degree is still at least three and it is connected, since the other two triangle edges form a path. If this graph is certified on a set containing $A$, the two endpoint comparisons are available. Apply W, Lemma E.2 at the contact point in the triangle graph before deleting that edge. It gives $\partial_{y_w}\Delta_x>0$, a contradiction.

All recursive calls in the triangle rule decrease the number of vertices. The intermediate graph before deleting a triangle edge can have rank seven. The interior test is called only **after** the deletion.

## Passing from the boundary to this test

Consider an order $n$ graph $G$ of rank seven and minimum degree three with a support $S$ of size at least four. The [three-edge test](proof.md) requires that no edge with both ends marked touch a vertex of degree three.

For each oriented edge $ij$ with $i\in S$, remove one copy of that edge. A bridge is already excluded by Section 2 of the proof. Otherwise the connected remainder has rank six, hence strict first-zero comparison by W, Theorem F. We ask for the interior comparison at the lifts of $i$, lowering its angle to zero first. Use $T=S\setminus\{i\}$.

A degree-two vertex can only be a former cubic end of the removed edge. It has angle zero, by construction for $i$ and by the three-edge test for $j$. Suppress it. For distinct neighbours this preserves the rank, with new bond given by $\tanh K=\tanh J_1\tanh J_2$. If both ends coincide, drop the loop and its lifts, reducing the rank and using monotonicity upstairs. In this case W, Proposition E.5 applies immediately. In either case the comparison extends back to a suppressed site. For a degree-two site with zero angle, the conditional mean of its spin has coefficients

$$
\frac{\tanh(J_1+J_2)+\tanh(J_1-J_2)}2,\qquad
\frac{\tanh(J_1+J_2)-\tanh(J_1-J_2)}2
$$

on the two neighbour spins. Both are positive and the same coefficients apply to each lift. This remains valid with repeated ends as a two-slot identity.

If the resulting graph is certified on the inherited $T$, the original marked end passes the single-edge test. It takes only one such edge to exclude the support. Two parallel edges between the same types are interchangeable for this graph test, which is uniform over all matchings and all couplings.

## Two exhaustive checks

Both programs stop on a survivor. Each can be run on its own.

### Degree sequences and triangular arrays

[check.py](check.py) uses only Python 3.10 or later. Run `python check.py`. It enumerates all nonincreasing degree lists of order $7\le n\le12$ with degrees at least three and sum $2n+12$. For each, fill the upper triangle of the symmetric multiplicity matrix one row at a time, honoring degrees and omitting loops.

For completeness, take a lexicographically greatest upper triangle in row-major order among labelings with the same degree list. The two ordering cuts both keep this representative.

1. Consecutive later vertices of equal degree which agree on all previous rows must receive weakly decreasing counts on the current row. Swapping them otherwise increases the code.
2. For consecutive equal-degree vertices compare their ordered lists of neighbours, omitting all edges between the two. The first list is lexicographically no greater than the second. If it were greater, the first different multiplicity, either at an earlier row or at a later column, would be larger for the second vertex. Interchanging them increases the code. The omitted multiplicities agree and the lists have equal length.

The program keeps connected graphs and grows all admissible subsets in increasing order. For a prospective interior root $u$ it starts with $T$ minus $u$ and its neighbours. Every successful triangle test for a third vertex $w$ removes $w$ from this upper bound on $A$. A successful repeated-slot test rules out the entire current root. By the triangle rule the upper bound always contains any genuine offending support for this root. The test may exit as soon as that upper bound has size below three.

### Cubic expansion and contraction

[audit.cpp](audit.cpp) requires C++20. For example compile with `clang++ -O3 -std=c++20 audit.cpp -o audit` and run the executable. This program constructs its own graph list and uses a separate support test.

Any loopless connected graph in the range can be obtained from a connected loopless cubic multigraph on twelve vertices. Split a vertex of degree $d\ge4$ into two vertices, give them respectively two and $d-2$ of its incidences, and join them with one edge. Each split preserves rank and decreases total degree excess over three by one. Reversing the splits requires only contractions of edges of multiplicity one.

The program constructs cubic graphs in first-encounter order. Finish the earliest unsaturated vertex by connecting its free incidences in increasing order to later vertices, permitting repetitions. A previously unseen endpoint gets the next label. Every connected cubic graph has such a labeling by exploring from any start, taking known endpoints before new ones. The program closes this list under the indicated contractions down to seven vertices. It keeps a single representative for each full adjacency code. Refinement splits cells by counts of neighbours in the current cells. Individualization tries every choice in a nonsingleton cell, taking the least final code. These operations commute with relabeling, and equal completed codes specify isomorphic graphs.

This check tries all vertex masks. For each interior test it explicitly enumerates **every** subset $A$ of the allowed coordinates with at least three members and every root outside the closed neighbourhood of $A$. The triangle tests use $A$ itself as the upper bound, including all its subsets in the smaller recursive problem. No cached decisions or graph files from the other check are used.

### Agreement of the graph lists

The optional [cross-check](crosscheck.py) canonicalizes every graph from the first enumeration using the second program’s labeling procedure. It tests mutual inclusion of the graph lists at each order. Run `python crosscheck.py clang++` with a C++20 compiler on the search path. This extra comparison is separate from the two exclusion tests.

## Replay

[Recorded output](checks.txt) also includes [algebra.py](algebra.py), an independent symbolic expansion of the identities used at the boundary. It uses Python with SymPy. The graph checks use no symbolic or numerical mathematics package.

| Order | Python graph records | Python supports | C++ isomorphism classes | C++ supports | Survivors in either check |
|---:|---:|---:|---:|---:|---:|
| 7 | 4,098 | 11,436 | 3,494 | 7,233 | 0 |
| 8 | 7,948 | 25,957 | 6,047 | 18,101 | 0 |
| 9 | 9,610 | 53,976 | 6,719 | 37,730 | 0 |
| 10 | 9,582 | 119,671 | 4,987 | 62,886 | 0 |
| 11 | 4,415 | 127,533 | 2,065 | 60,547 | 0 |
| 12 | 9,703 | 642,079 | 509 | 34,248 | 0 |
| **All** | **45,356** | **980,652** | **23,821** | **220,745** | **0** |

The count in each support column is after the size and three-edge restrictions. This is an exhaustion of necessary finite obstructions to a minimal counterexample. Its use of continuous parameters is entirely through the analytic arguments.
