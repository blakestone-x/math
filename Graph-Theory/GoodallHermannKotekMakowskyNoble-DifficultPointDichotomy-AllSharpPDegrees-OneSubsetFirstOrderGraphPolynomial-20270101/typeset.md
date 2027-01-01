# Every #P degree is realized by an order-free first-order subset graph polynomial: conditional refutation of the bare Difficult Point Dichotomy

Blake Stone — January 1, 2027

## 1. Exact question and theorem

Goodall, Hermann, Kotek, Makowsky and Noble [1], §1.4, define their Difficult Point Dichotomy (DPD) for a univariate graph polynomial by (i) every fixed point being either polynomial-time evaluable or #P-hard, and (ii) the easy set either being the entire field or being contained in the nonnegative integers. Problem 1.6(i), printed page 8 of their preprint, asks whether every MSOL-definable graph polynomial has this property. Our companion [2] provides direct negative examples to the exception-set restriction (ii) through classical corona operations and much broader exact exception spectra. This second result shows that the logical class in the question is sufficiently broad to fail even (i), conditional only on the standard separation \(\mathsf{FP}\ne\#\mathsf P\).

The classical descriptive characterization of #P by Saluja–Subrahmanyam–Thakur [7] counts assignments to free relational variables of first-order formulas over ordered structures; Durand–Haak–Kontinen–Vollmer [8] also investigate the analogous function-variable formulation. Those results are strong antecedents and are not claimed here. Our extra requirement is the exact all-input reverse degree reduction for a single unary subset of an uncolored unordered simple graph, with the same forward/reverse degree at every nonzero algebraic evaluation. The source explicitly invokes Ladner's theorem and its variants at its introduction to explain the existence of intermediate problems in unrestricted counting complexity. We do not claim a new general existence theorem for intermediate counting functions. Our new point is that no such degree is excluded by a mere restriction to first-order-defined vertex subsets of uncolored simple graphs. We prove an exact universal realization for every #P function and provide the elementary counting version of delayed diagonalization for completeness and to make the Turing-reduction convention precise.

**Theorem 1 (universal counting-degree realization).** Let \(f:\{0,1\}^*\to\mathbb N_0\) be any function in \(\#\mathsf P\). There is a fixed first-order sentence \(\varphi_f(S)\) in the language of a finite uncolored simple undirected graph with **one free unary predicate** \(S\), such that the graph polynomial
\[
 P_f(G;x)=\sum_{S\subseteq V(G):\ G\models\varphi_f(S)} x^{|S|}
\tag{1}
\]
has the following properties.

* \(P_f\) is order-free MSOL-definable. Its coefficients are nonnegative integers, its degree is at most \(|V(G)|\), and its coefficients have at most \(|V(G)|+1\) binary digits.
* For every graph \(G\), either \(P_f(G;x)=0\), or it is a single monomial \(f(w)x^{M(w)}\) for a canonically interpreted binary word \(w\) and a positive integer \(M(w)\). A deterministic polynomial-time parser either certifies an invalid encoding (hence value zero), or returns \(w\) and \(M(w)\).
* There is a polynomial-time map from every binary word \(w\) to a connected bipartite simple graph \(G_w\) with \(P_f(G_w;x)=f(w)x^{M(w)}\).
* For every fixed nonzero algebraic \(a\), computing \(P_f(G;a)\) and computing \(f(w)\) are polynomial-time Turing equivalent; each direction needs at most one oracle query, with a known exact power factor. At \(a=0\) the graph polynomial is identically zero. At \(a=1\) it is a #P function on graphs, with the same Turing degree as \(f\).

All input graph computations use a single ordinary graph and no supplied vertex order, graph label, multiedge, loop, or varying logical formula. The graph class promised in the forward map may depend on the fixed function \(f\), but the description of \(\varphi_f\) and its first-order quantifier ranks do not vary with the input.

**Corollary 2 (the bare clause fails).** If \(\mathsf{FP}\ne\#\mathsf P\), there exists one fixed formula \(\varphi(S)\) of the preceding especially restricted first-order form for which evaluating (1) at \(a=1\), and indeed at every fixed nonzero algebraic \(a\), is neither in FP nor #P-hard under polynomial-time Turing reductions. Thus DPD(i) itself fails for order-free MSOL-definable univariate graph polynomials, even when the terms count only first-order-defined subsets rather than using arbitrary nesting, subtraction or algebraic substitutions. The collection of fixed-point Turing degrees of this class is exactly the collection of #P Turing degrees at the single point 1.

This last conditional assertion is the usual complexity-class separation, not an unconditional separation of FP and #P. The universal realization theorem itself is unconditional. It does not disprove a dichotomy for the more restricted natural CP-coloring families discussed in [1]. It shows why a universal criterion for the full logical syntax cannot establish the proposed bare alternative.

## 2. A fixed counting machine with unique indexed histories

By definition of #P, choose a fixed polynomial-time nondeterministic Turing machine \(M\) with \(f(w)\) accepting computation histories on every input \(w\). We may assume a finite tape alphabet \(\Gamma\), finite state space \(Q\), a one-sided single tape, a fixed initial state, and a fixed finite list \(\mathcal D\) of allowed transition **indices**. Every transition index specifies old state, scanned symbol, new state, written symbol, and a move in \(\{-1,0,1\}\). A finite number of indices may have identical effects; their indices distinguish genuinely distinct machine choices. This convention counts accepting paths rather than merely distinct final configurations.

These machine normalizations lose no accepting-path counts. Equivalently, start from a fixed deterministic polynomial-time verifier with a prescribed polynomial number of witness bits. A nondeterministic machine guesses these bits once each, then deterministically verifies. The usual simulation of a fixed multi-tape machine on a one-sided single tape is deterministic between simulated choices and incurs only polynomial overhead. The input format on our tape uses a left sentinel, the input bits, and a right input delimiter; it can be converted deterministically to any other usual input convention. The head starts on the left sentinel. The machine cannot move left off the tape. It may use space beyond the initial input delimiter; the rest of the tape is initially blank. Add a single absorbing transition at each halting accepting/rejecting state for every scanned symbol, retaining that state and symbol and making no move. After halting there are no additional nondeterministic choices. Thus a padded accepting history at any horizon beyond the original polynomial time bound has exactly one continuation per original accepting computation.

Let \(p(n)\) bound the number of pre-padding time steps for input length \(n\). Choose a fixed integer \(c\ge2\) large enough that
\[
 L=(n+2)^c,\qquad L-1\ge p(n),\qquad
 L\ge n+2+p(n)+1
\tag{2}
\]
for all \(n\ge0\); such a \(c\) exists since \(p\) is polynomially bounded. Use \(L\) time rows and \(L\) tape columns. The first includes the initial row and the last is the accepting final test. The tape bound leaves room for every possible computation of \(M\), not just accepting ones.

We will use precisely one symbol choice for each of the \(L^2\) tape cells at each time, one head-state choice for each time row, and one transition-index choice for each time row (the last has a unique dummy choice). Consequently every accepted subset encoding a history has the same size
\[
 M(w)=L^2+2L>0 .
\tag{3}
\]
The fixed cardinality is not needed for the #P equivalence at 1, but will give the equivalence at every nonzero fixed point.

## 3. First-order canonical encodings of the whole tableau geometry

We initially describe a finite typed relational structure, with a fixed vocabulary using only unary types and binary relations. Section 5 below replaces this structure by an uncolored simple graph without using a nonmonadic predicate in our sum.

### 3.1. Input word and its own explicit order

There is a sort \(U\), consisting of input positions, each marked by one of four **fixed unary types**, namely Start, End, 0, or 1. Exactly one position has type Start and one has type End, they are distinct, and every other position has type 0 or 1. A binary relation \(<\) on \(U\) is a strict linear order, with Start least and End greatest. These conditions are first-order: irreflexivity, transitivity and pairwise comparability, the sort and endpoint restrictions, and uniqueness of the two endpoints. No auxiliary externally provided order is assumed. The relation is part of the finite structure, can be encoded by ordinary graph incidences, and is validated as such. It extracts exactly one binary word by traversing the interior positions in increasing order and reading their types. The empty word is allowed, with just the two sentinel positions. If the extracted word has length \(n\), then \(|U|=n+2\).

### 3.2. Time and tape tuple indices

Use two further sorts \(T\) (time rows) and \(B\) (tape columns). For every \(j=1,\dots,c\), there is a binary coordinate relation \(R_j\subseteq T\times U\) and \(C_j\subseteq B\times U\). Require every time row to have exactly one \(R_j\)-coordinate for each \(j\), and every tape column similarly for \(C_j\). Require moreover that for every ordered \(c\)-tuple of input positions, there is exactly one time row with that entire tuple of coordinates, and exactly one tape column with those coordinates. Written for time rows, this is the single first-order condition
\[
 \forall u_1,\ldots,u_c\in U\
    \exists! t\in T\ \bigwedge_{j=1}^c R_j(t,u_j),
\tag{4}
\]
in addition to the per-coordinate functionality and sort constraints. The tape condition is identical. Since \(c\) is fixed, (4) is literally a fixed finite formula. Hence each of \(T,B\) has exactly \(L=|U|^c\) elements, not just at least that many and not a freely varying claimed size.

The lexicographic orders on the coordinate tuples are first-order definable in these relations and the validated order on \(U\). Explicitly the first differing coordinate comparison is a disjunction over \(j=1,\dots,c\), requiring equality at all preceding coordinates and the strict comparison at the \(j\)-th. The first and last row/column and the immediate successor/predecessor relations are also first-order definable (there is no intermediate ordered index). This imposes no additional second-order ordering witness.

The first \(|U|\) tape positions are exactly the tuples whose first \(c-1\) coordinates are Start, while their last coordinate runs over \(U\) in order. Thus a first-order relation determines the exact initial tape symbol at every column: Start and End give the two input delimiters, 0 and 1 give those symbols, and every other column is blank. In particular this mapping uses no arithmetic predicate for tuple rank and needs no comparison of two arbitrary cardinalities.

### 3.3. Full rectangular cells

Use sort \(X\), with relations \(\operatorname{row}:X\times T\) and \(\operatorname{col}:X\times B\). Require each cell to have exactly one row and one column, and for every pair \(t\in T,b\in B\) exactly one cell with that pair:
\[
 \forall t\in T\ \forall b\in B\
       \exists! z\in X\ (\operatorname{row}(z,t)\land\operatorname{col}(z,b)).
\tag{5}
\]
This enforces the actual full tableau geometry, ruling out toroidal folds, duplicate cells, or omitted time/tape indices. Its size is \(L^2\). Same-row/same-column and temporally or spatially adjacent cells can be related by first-order formulas using the unique indices above. Time succession is determined by the first-order order relations and not by nondeterministically guessed edges.

### 3.4. Typed choice slots and exactly one free unary predicate

For each symbol \(\gamma\in\Gamma\), add a slot sort \(X^{\rm sym}_\gamma\) (one symbol slot per cell) with a relation to \(X\). Require by first-order functionality and surjectivity-with-uniqueness that this sort contains precisely one vertex attached to each cell, with no additional elements. For each state \(q\in Q\) add one analogous state slot per cell, all distinctly typed. For each transition index \(\delta\in\mathcal D\) and a special final dummy index \(*\), add one transition slot per time row in distinctly typed sorts, with the corresponding unique attachment relations. These are finitely many sorts and binary relations, independent of \(n\). No extra objects outside the prescribed sorts are allowed.

Now use exactly one unary predicate \(S\) on the whole structure. First-order conditions require:
1. Every member of \(S\) is some symbol, state, or transition slot.
2. At each cell, exactly one of its symbol slots is selected. This determines the tape symbol.
3. At each time row, exactly one of the state slots attached to cells in that row is selected; this simultaneously determines the head column and state. All state slots in other cells of that row are unselected.
4. At each time row, exactly one of its transition slots is selected. The last row uses the dummy slot, and no other row uses it.

Because the sets \(\Gamma,Q,\mathcal D\) are fixed finite lists, these are first-order formulas with \(S\) as a unary free predicate, using ordinary \(\exists!\), universal quantification and finite disjunctions. Importantly \(S\) does not select any vertices of the geometric scaffold, input positions, indices, cells, or auxiliary relation nodes. Every choice made by \(S\) corresponds to a specific indexed history label and cannot be multiplied by unused selections.

These conditions give precisely the size (3) for every possible accepted subset, even before enforcing computation correctness.

## 4. First-order local transition verification and exact counting

Complete the first-order formula by the following constraints on the slots selected by \(S\). They are over the already validated cell geometry and derived row/column orders of Section 3.

* In the first row, the symbol in every column equals its prescribed initial symbol from §3.2. The selected state slot is the initial state at the least tape column. In the last row the head state belongs to the accepting state set.
* For every non-last time row, let \(z\) be its unique head cell. The chosen transition index must be allowed for the currently selected state at \(z\) and its scanned symbol. If a transition index \(\delta\) specifies old state \(q\), symbol \(\gamma\), new state \(q'\), symbol \(\gamma'\), and move \(h\), then require exactly those old labels and the symbol \(\gamma'\) at the successor-time cell of the same tape column. Require the successor-time head-state to be \(q'\) in the column obtained by move \(h\) (identical, immediate predecessor, or immediate successor). If that column does not exist, that transition is forbidden. At every other old-time cell, its symbol equals the symbol at the successor-time cell of the same tape column. The state-slot uniqueness already makes the head-state of the entire new row the one just prescribed.

Each clause is literally a first-order formula after replacing an allowed transition by one implication for each finite transition index and using the definable index relations in (4)–(5). No reachability, transitive closure, counting quantifier, arithmetic comparison of arbitrary set cardinalities, or existential quantification over a higher-arity relation is used here. All predicates employed are previously validated finite-vocabulary binary/unary relations with first-order definitions.

Let \(\psi_f(S)\) be the conjunction of every prescribed type, geometry, and slot condition, and these initial, transition and final conditions. For a structure satisfying the geometric validity conditions, the one selected symbol at each cell, head-state at each row, and transition index at each row reconstruct a unique padded machine history on its word \(w\). The local transition requirements are exactly the state-by-state computation rules of \(M\). Conversely every padded accepting history within this geometry gives a unique subset of the prescribed slots satisfying the formula. The machine time and tape bounds (2) guarantee that every original computation is represented, and the absorbing padding has no spurious choices beyond halting. The transition slots guarantee distinct choice-index histories remain distinct subsets even if some transitions have identical state/symbol/move effects. Thus the number of valid subsets is exactly \(f(w)\), not a nondeterministically inflated multiplicity.

Every accepted subset has size (3), so the polynomial with terms weighted by \(x^{|S|}\) is exactly \(f(w)x^{M(w)}\). If the geometry is invalid, all subsets fail \(\psi_f(S)\), including the empty one. This validation rather than an existential satisfiability condition is crucial to the reverse complexity reduction: every structure with nonzero output is an exact encoding of some real binary input of the same fixed machine.

## 5. Eliminate all colors, directions and relational syntax in an ordinary simple graph

Here is an explicit fixed uncolored simple graph encoding of the typed binary relational structures in Sections 3–4, with deterministic first-order decoding. It is a form of the classical incidence encoding, but we specify it fully to avoid needing any logical closure theorem that might introduce extra existential witnesses.

### 5.1. Object types shown by a fixed number of marker leaves

Use an object vertex for every element of every structural sort. Also introduce finitely many auxiliary **object types** for the binary relation gadgets below. Give each object type a distinct fixed integer marker count \(\ell\ge2\), attaching exactly \(\ell\) private degree-one leaves to every object vertex of that type. The actual graph is uncolored; the object type is determined by its exact number of neighbors of degree one.

On an arbitrary graph, define a leaf to be a vertex of degree exactly one. Require that every leaf's unique neighbor is not a leaf, that no vertex is isolated, and that every non-leaf has exactly one of the fixed-marker counts. All these requirements are first-order, as are the resulting object type predicates; a fixed exact neighbor count uses finitely many quantified distinct neighbors and an exhaustive condition. Marker leaves cannot be mistaken for objects because every object has at least two leaf neighbors. Every leaf is excluded from \(S\). The types of objects are determined uniquely by the actual graph and not counted as assignments.

### 5.2. Binary relation incidences

For each fixed binary relation name \(R\), introduce three auxiliary object types \(R^{\rm tuple},R^{(1)},R^{(2)}\). For every ordered related pair \(R(a,b)\), create one tuple vertex \(e\) of type \(R^{\rm tuple}\) and two port vertices \(p_1,p_2\) of types \(R^{(1)},R^{(2)}\). The ordinary non-marker edges are
\[
            e p_1,\quad e p_2,\quad p_1 a,\quad p_2 b.
\tag{6}
\]
The two roles are distinguished by the port types even when \(a,b\) lie in the same sort, and also when \(a=b\). Every auxiliary object has its own marker leaves as in §5.1. No other edges between object vertices are used.

On an arbitrary graph, the first-order validity conditions require each tuple vertex of a relation type to have exactly one object neighbor of each of its two appropriate port types and no other object neighbors. Each port vertex has precisely one tuple neighbor of its appropriate type and precisely one structural-sort neighbor in its required argument position, and no other object neighbors. Require every structural object edge to be such an allowed incidence; no direct edges between structural objects and no stray edges are allowed. These checks can be written as fixed finite conjunctions because the vocabulary is fixed. Require there be at most one tuple vertex of each relation name for each ordered pair of structural endpoints (a first-order uniqueness statement). The interpreted binary relation \(R(a,b)\) then says that a tuple vertex and its two typed ports with the incidences (6) exist. It is a first-order formula in undirected adjacency and type predicates. No choices of a decoding, port direction, or implicit labeling are counted.

With these requirements every valid graph encoding is exactly the incidence graph of its interpreted binary relations with the marker attachments; conversely every typed structure has a valid simple encoded graph under this construction. Requiring the geometric axioms of §3 on the interpreted structure therefore ensures exactly the canonical explicit grid indexed by the extracted input word. Any auxiliary object edge, extra tuple, duplicate coordinate, or undefined marker pattern is rejected, rather than creating additional representing histories.

The graph constructed from any valid word is connected: at least the two sentinel input vertices are joined through the encoded strict total order, which connects all input vertices. All time and tape vertices connect through their tuple-coordinate incidences to input vertices, all cells through their row/column relations, and all slots through their attachment relation. All auxiliary tuple/port vertices and markers lie in these same connected components. The graph is bipartite: structural objects and relation tuple objects go in one class, port objects in the other; attach each marker leaf to the opposite class from its owner. There are no loops or parallel edges because all tuple and port vertices are distinct fresh objects, even if a relation pair has equal endpoints. The graph size is polynomial in word length: the order relation uses \(O((n+2)^2)\) tuples, there are \(O(L)\) coordinate tuples for fixed \(c\), \(O(L^2)\) cell-coordinate and slot tuples, and a constant multiplicative overhead for ports, types and marker leaves.

### 5.3. The actual order-free formula

Let \(\varphi_f(S)\) be the conjunction of all the graph validity requirements of §§5.1–5.2, the first-order translation of \(\psi_f(S)\) (substitute each typed predicate/binary relation by its decoder), and the requirement that selected vertices are structural choice slots only. The substitution of first-order formulas into first-order formulas is first order. The typed order relation inside \(\psi_f\) is now an adjacency-interpreted relation and not an externally supplied order on graph vertices. Thus \(\varphi_f(S)\) uses graph adjacency, equality, ordinary first-order quantifiers and the single free unary predicate \(S\). The formula is fixed once the machine \(M\) is fixed. The polynomial (1) is exactly a monadic subset sum with an order-free first-order guard and a product of \(x\) over its selected vertices. It lies in the source's MSOL syntax and even in this strict single-subset subclass.

The earlier history bijection is unaffected by the graph encoding: each structural slot is a specific vertex, marker and incidence vertices are never selected, and all structure is determined by the given graph. In particular the many permutations of private marker leaves contribute no extra factors.

## 6. Complexity equivalence for every graph, not only valid instances

For any binary word \(w\), construct its typed structure in deterministic polynomial time by explicitly listing the input positions and linear order, all fixed-length coordinate tuples, all row-column pairs and all prescribed slots. Encode the structure as the simple graph \(G_w\) above. The proof of Sections 3–5 gives
\[
                   P_f(G_w;x)=f(w)x^{M(w)}.
\tag{7}
\]
For every fixed nonzero algebraic \(a\), evaluate the graph polynomial once and divide by the known nonzero power \(a^{M(w)}\), giving \(f(w)\). The exponent is polynomial in the input length, and the fixed number field representation of this power has polynomial bit length. This is a polynomial-time one-query reduction, also in the field-operation convention of [1].

Conversely given any simple graph \(G\), run the deterministic parser: recognize marker counts and types, inspect each tuple and port incidence (including endpoint uniqueness), extract the structural relations, check all geometry axioms (4)–(5) and all prescribed slot existence/uniqueness, and check the strict input linear order and endpoint labels. These are all fixed first-order conditions, so their evaluation is polynomial time by bounded-arity nested loops over vertices, even without exploiting any more efficient parser. If a check fails, return 0. If all pass, read the word \(w\) from the extracted ordered input positions. The geometry axioms enforce exactly \(L=(|w|+2)^c\) rows and columns, so the exponent in (3) is known. Query \(f(w)\) once and multiply by \(a^{M(w)}\) to compute (1). There is no requirement for the input graph to be promised canonical or valid. Any graph that happens to pass our deterministic parse has the exact interpreted structure on the extracted word, so the reverse reduction always applies. The forward reduction uses only connected bipartite simple graphs, as proved above.

For \(a=0\), every accepted subset would have size \(M(w)>0\), so \(P_f(G;0)=0\) for every graph, including invalid encodings. For \(a=1\), the graph evaluation counts precisely the vertex subsets satisfying a fixed first-order guard, so it is in #P by guessing the single subset and checking the guard deterministically in polynomial time. Its membership therefore requires no general complexity theorem about evaluating arbitrary MSOL formulas. Its Turing degree is the degree of \(f\). Every graph polynomial of the strict form (1) with a fixed FO guard also has its value at 1 in #P, by the same guessing argument. This proves the claimed exact universality of degrees, and all assertions of Theorem 1.

## 7. Counting intermediate functions: a direct delayed-diagonalization reminder

The existence of #P-intermediate functions under the standard separation is a variant of Ladner's theorem, already recognized in the counting literature and stated in the introduction of [1]. We give a direct proof in our Turing convention to avoid assuming the analogous result for decision languages suffices.

Let \(F_0=\#\mathrm{SAT}\) be the usual #P-complete function on binary strings (invalid encodings return zero). Assume it is not in FP. Enumerate clocked polynomial-time deterministic transducers \(D_1,D_2,\dots\) and clocked polynomial-time deterministic **function-oracle** transducers \(R_1,R_2,\dots\). Each index includes a fixed machine description and clock of the form \(c(n+1)^k\), and every polynomial-time machine appears with a sufficiently large clock. Timeouts produce a fixed output, so every clocked transducer is total. A function-oracle answer is encoded in binary; processing it is part of the computation. All queries must respect the polynomial clock length convention; any usual polynomial-time Turing reduction appears among these transducers. The enumerations can be generated effectively by enumerating binary descriptions and clock parameters. There is no need to recognize arbitrary machines that happen to run in polynomial time.

Define a bit \(\chi(n)\) by a delayed stage construction, and let
\[
                         F(w)=\chi(|w|)F_0(w).
\tag{8}
\]
Lengths are assigned in increasing order \(t=0,1,2,\ldots\); once assigned, the bit never changes. Stage \(2i-2\) is an active stage (for \(D_i\)), stage \(2i-1\) an inactive stage (for \(R_i\)), starting from stage zero. At length \(t\) assign its bit to 1 if the current stage is active, and 0 otherwise. After that assignment, perform a bounded search in the following list of possible witnesses:
* In active stage \(2i-2\), search for a word \(w\) of length at most \(t\) on which \(D_i(w)\ne \chi(|w|)F_0(w)\).
* In inactive stage \(2i-1\), search for a word \(w\) of length at most \(t\) on which \(R_i^F(w)\ne F_0(w)\), using as oracle only the currently assigned length bits and exact brute-force values of \(F_0\). Any proposed witness involving an oracle query of length greater than \(t\) is not usable at this step.

In both cases restrict the entire search to at most \(t+1\) steps of a fixed ordinary universal simulation algorithm, restarting the lexicographic-by-length enumeration of the potential witnesses at each length \(t\). For a candidate \(w\), compute the required values of \(F_0\) by ordinary exhaustive search; simulate clocked \(D_i\) or \(R_i\) as specified. If a query has an unassigned length, skip that proposed simulation (or stop the bounded search), never substituting an invented bit. Each oracle reply for an assigned length is computed exactly, with no approximation or unverified oracle. A discovered discrepancy is used only if the whole computation and all needed evaluations have completed within the simulation budget. When such a witness is found, advance exactly one stage for the next length; otherwise keep the same stage. This description is fully effective. We can implement the searches with explicit metastep counters so that the bound includes enumerator and simulation overhead; allowing polynomial rather than unit overhead would give the same conclusion. The stage index is at most \(t+1\), so its machine description can be retrieved inside the bounded search. For any fixed stage the bounded searches eventually perform any fixed finite prefix of successful completely assigned computations, because the available budget \(t+1\) tends to infinity and the previous length bits remain determined.

The bit \(\chi(n)\) is decidable in time polynomial in \(n\): simulate all preceding length steps through \(n\), maintaining their assigned bits, and run each bounded search for only its length budget. The \(O(n)\) table size and \(O(n^2)\) total metastep budgets, including polynomial-overhead table accesses if a standard Turing machine is used, give polynomial complexity. Bit decidability is polynomial in input word length, which is what membership of (8) in #P requires. Thus \(F\) is in #P: test the bit deterministically, reject on a zero bit, and otherwise run the standard #SAT counting machine.

Every stage eventually advances. In fact if a fixed active stage failed to advance forever, all sufficiently large lengths would have bit 1. Then \(F\) would agree with the #P-complete function \(F_0\) except on a finite set of inputs. A clocked polynomial-time \(D_i\) cannot compute this \(F\) everywhere, since correcting the fixed finite set would compute \(F_0\) in FP. A finite actual discrepancy must exist. All relevant lengths are eventually assigned, and the bounded searches with increasing budget eventually reach its finite completed computation (and exact exhaustive count), yielding a contradiction to the stage never advancing.

If instead an inactive stage failed to advance forever, all sufficiently large lengths would have bit 0, so \(F\) would be a finite-support FP function. A clocked polynomial-time oracle machine \(R_i^F\) then cannot compute \(F_0\) everywhere, since its oracle may be simulated in FP by a fixed finite table. There is therefore a finite input with an actual discrepancy. The finitely many queries made by that computation, all its exact replies, and the direct evaluation \(F_0(w)\) are eventually within the assigned lengths and finite search budget, so that stage also advances.

For each \(D_i\), the discovered discrepancy is permanent, because the bit of its input length was already assigned when the stage advanced. Likewise for each \(R_i\), every query length on the witnessed computation was already assigned, so its replies, adaptive computation path, and discrepancy remain unchanged forever. Consequently no deterministic polynomial-time transducer computes \(F\), and no polynomial-time oracle transducer computes \(F_0\) using \(F\). Since \(F_0\) is #P-complete under polynomial-time Turing reductions, this proves
\[
                         F\in\#\mathsf P\setminus\mathsf{FP},
                 \qquad F\text{ is not }\#\mathsf P\text{-hard}.
\tag{9}
\]
The construction is the classical delayed-diagonalization method specialized to binary counting functions and polynomial-time Turing reductions. Its explicit assigned-query restriction is necessary for a permanent adaptive-oracle witness. We include it for exactness, not as a new proof of Ladner's original theorem or a claimed novelty of intermediate counting degrees.

Apply Theorem 1 to this fixed function \(F\). At every fixed nonzero algebraic \(a\), a polynomial-time algorithm for \(P_F(-;a)\) would compute \(F\) by (7); and #P-hardness of \(P_F(-;a)\) would imply #P-hardness of \(F\) by the reverse one-query reduction and transitivity. Both contradict (9). In particular at the nonnegative integer 1, no issue about arithmetic with algebraic numbers enters at all. This proves Corollary 2. Together with [2], both the exception-set restriction and the bare evaluability/hardness alternative have explicit negative witnesses within the actual broad logical syntax.

## 8. Scope and references

[1] A. Goodall, M. Hermann, T. Kotek, J. A. Makowsky and S. D. Noble, *On the complexity of generalized chromatic polynomials*, Advances in Applied Mathematics 94 (2018), 71–102, DOI 10.1016/j.aam.2017.04.005, https://arxiv.org/pdf/1701.06639 . Actual introduction (printed p.3) discusses Ladner and Ambos-Spies and intermediate degrees for decision and counting; actual §1.4 (printed pp.7–8) defines the two DPD clauses and asks Problem 1.6(i) for every MSOL graph polynomial. Their negative example for the older finite-exception proposal uses a different SOL polynomial. The present result addresses even the bare clause in the broad MSOL question, under the standard complexity separation.

[2] B. Stone, *Counterexamples to the Difficult Point Dichotomy for monadic-second-order graph polynomials: natural coronas, infinite and dense easy spectra, and exact degree cutoffs*, January 1, 2027, companion manuscript, https://github.com/blakestone-x/math/blob/3edec53e05da73a0543597ad33963b12d67a8e7c/Graph-Theory/GoodallHermannKotekMakowskyNoble-DifficultPointDichotomy-MSOLCounterexamples-ExactDenseAndAlgebraicDegreeSpectra-20270101/paper.md . The companion's order-free corona and finite exceptional-set examples disprove clause (ii) under the same separation, and its density/degree-cutoff products disprove the older finite-or-all exception assertion. Neither logical-degree realization nor intermediate evaluations is needed for that separate paper.

[3] J. A. Makowsky, E. V. Ravve, T. Kotek, *A logician's view of graph polynomials*, arXiv:1703.02297v2, §6.2, https://arxiv.org/pdf/1703.02297v2 . Actual small products over vertices, large sums over relation variables, and the monadic restriction in footnote 7. Our polynomial is an especially simple monadic subset sum with a first-order guard. We use the standard logical syntax and make no new definability framework claim.

[4] R. E. Ladner, *On the structure of polynomial time reducibility*, Journal of the ACM 22 (1975), 155–171, DOI 10.1145/321864.321877. Classical delayed diagonalization. See also the source [1] for its connection to the intermediate-degree objection in counting, and its reference to K. Ambos-Spies, *Polynomial time degrees of NP-sets* (1987). The elementary counting-specific argument is given explicitly to state the precise polynomial-time Turing convention; it is not claimed as a first existence theorem for intermediate #P functions.

[5] L. G. Valiant, *The complexity of enumeration and reliability problems*, SIAM Journal on Computing 8 (1979), 410–421. Classical #P counting and hardness background, and the usual parsimonious #SAT encoding of accepting computations through machine verification. The standard idea of encoding fixed-machine tableaux and expressing their local consistency is also the classical Cook–Levin mechanism. We do not claim it as new. The extra point here is the complete canonical geometry validity and no-counting-over-decodings property, which give the reverse reduction to the original arbitrary #P function rather than merely one-directional #P-hardness.

[6] T. Kotek, *Definability of Combinatorial Functions*, Technion PhD thesis PHD-2012-11 (June 2012), actual Chapter 6, https://janos.cs.technion.ac.il/RESEARCH/kotek-PhD.pdf . The older difficult-point versions include mutual hardness outside a controlled exception set and should be distinguished from the exact two-clause formulation of [1]. A polynomial with all nonzero points of intermediate degree does not contradict a hypothesis explicitly restricted to graph polynomials having a #P-hard evaluation somewhere; our target is [1]'s broad clause (i), without that restriction.

[7] S. Saluja, K. V. Subrahmanyam and M. N. Thakur, *Descriptive Complexity of #P Functions*, Journal of Computer and System Sciences 50 (1995), 493–505, https://www.sciencedirect.com/science/article/pii/S0022000085710392 . Classical descriptive capture of #P by counting free relational assignments on ordered structures; explicitly credited.

[8] A. Durand, A. Haak, J. Kontinen and H. Vollmer, *Descriptive complexity of #P functions: A new perspective*, Journal of Computer and System Sciences 116 (2021), 40–54, DOI 10.1016/j.jcss.2020.04.002, https://www.sciencedirect.com/science/article/pii/S0022000020300374 . Their free-function assignment framework and comparison with the earlier relational one are distinct antecedents.

The result is a representational theorem for computational degrees, not an assertion that a familiar natural counting problem such as ordinary graph colorings is #P-intermediate. The canonical graph encodings can be disconnected only if malformed and rejected; no bounded-treewidth, bounded-degree, or planar restriction is asserted. Existing logical counting characterizations, ordinary counting-completeness reductions and machine-tableau constructions are substantial antecedents, but a general completeness proof alone does not imply the input-by-input exact reverse degree preservation, which is the important extra requirement here. The actual source and the relevant descriptive-complexity antecedents have been checked; current and own-repository gates found no matching all-degree result in the stated graph-polynomial class. Two independent internal mathematical reconstructions have been completed.

