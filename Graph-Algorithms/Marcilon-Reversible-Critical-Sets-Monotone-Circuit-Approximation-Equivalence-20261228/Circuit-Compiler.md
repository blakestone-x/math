# Approximation equivalence of reversible critical sets and general monotone circuit minimum satisfying assignment

Strengthened distinct companion to the frozen 22,440-byte formula compiler and reverse circuit theorem. This closes the shared-gate limitation in that manuscript by an exact port–connector gadget. It gives a complete approximation-equivalence framework (up to arbitrarily small loss in one direction and polynomial size transformation), not a claim of a solved sharp approximation ratio.

Source: Marcilon and da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, DOI [10.1016/j.dam.2026.03.040](https://doi.org/10.1016/j.dam.2026.03.040), [arXiv:2511.11546v4](https://arxiv.org/html/2511.11546v4), Section 5 (last paragraph). Mandatory independent prior: Zixuan He [WRS-P005017-v1](https://worldresearchstate.com/research/papers/WRS-P005017/v/1/) Dec10, same-source kernel question exact prior; internal Dec22 parameter packet credited as in the formula manuscript. Nothing in the present proof purports to answer that kernel question for the first time. The classical minimum monotone satisfying assignment (MMSA) problem and its known approximability theory are due to earlier literature: Alekhnovich–Buss–Moran–Pitassi, Dinur–Safra, and further Chlamtáč–Makarychev–Vakilian, [arXiv:2302.00213v2](https://arxiv.org/html/2302.00213v2). The opposite circuit problem is not a new optimization problem.

## Theorem

Let C be an explicitly represented finite acyclic monotone Boolean AND/OR circuit, allowing arbitrary finite fan-in and fan-out and shared internal gates, with one designated output gate. Remove unreachable gates and simplify constants (constant or single-variable instances are trivial); suppose there is at least one internal gate, every gate has positive fan-in and the minimum satisfying input weight OPT_C≥1. For any fixed rational δ>0, there is a polynomial-time transformation to a finite connected simple bipartite graph G with diameter at most four and integer thresholds 1≤f(v)≤deg(v). Let OPT_R be the minimum size of an f-critical set, for the exact synchronous reversible rule of the source. There is a polynomial-time map from every critical set S to a satisfying input assignment A such that

    |A|/OPT_C ≤ (1+δ)|S|/OPT_R.                       (1)

The size is polynomial in the explicitly represented circuit length and 1/min(δ,1). Conversely, minimum f-critical sets for arbitrary finite graphs with positive thresholds bounded by degree+1 reduce exactly to minimum satisfying assignments of polynomial-size monotone circuits, with no multiplicative loss and polynomial-time decoder. Thus reversible critical-set minimization and circuit MMSA have approximation-preserving reductions in both directions, the compiler allowing an arbitrarily small chosen multiplicative loss. When the approximation factor is expressed as a function of instance size, the usual polynomial size rescaling must of course be taken into account.

The earlier formula compiler used each internal syntax-tree parent's unique incoming witness count and could not be applied directly to a DAG. The following port–connector construction fixes this completely; no circuit unfolding into an exponential-size formula is performed.

## 1. Local criterion and circuit proof options

For a seed set S the source's one-step criticality criterion is exactly

    v∉S: |N(v)∩S|≥f(v);
    v∈S: |N(v)\S|<f(v).                              (2)

All thresholds positive guarantee the all-active state is fixed. We use this exact reversal condition, not irreversible domination.

Represent the circuit with arrows from output gates toward their input children. For each gate g an AND gate has one proof option containing all its input wires, while an OR gate has one proof option for each input wire. Denote the number of options by m_g≥1. Distinct wires can be treated as separately indexed (even repeated child wires, if allowed). Every wire appears in exactly one option of its parent gate, and hence total number of option-child occurrences equals the number of circuit wires.

For each internal gate g and distinct variable x create one left-side vertex with that name. For each option-child occurrence (g,o,c) create a distinct left-side port p_{g,o,c} and a distinct right-side connector q_{g,o,c}. This connector will be joined to the port, the actual child vertex c (internal gate or variable), and a common left-side hub h. Let a_g be the number of incoming connectors attached to a gate g, meaning the occurrences of g as a child, and a_x the corresponding number for a variable. The output has a_root=0 because gates not reachable from it toward inputs have been removed and the DAG has no directed cycle. Define

    b_g = a_g+1,  D=max_x a_x.

For every proof option o of g create a bundle of b_g distinct right-side witness vertices. Each witness in this bundle is joined to g, to all ports p_{g,o,c} of that option, and to the common left hub h. Every port is also joined to its own connector and to a common right hub specified below (one is enough). Every connector has the adjacency already specified: its port, its actual child, and h. All witnesses, ports and connectors have threshold one. These rules ensure the edges between a given port and all witnesses of its option; no direct edges from a witness to actual child vertices are added.

For each internal gate set

    f(g)=b_g m_g.                                     (3)

For every variable x set f(x)=a_x+1. In addition to the outgoing witnesses, a gate sees exactly a_g incoming connectors. Crucially, a_g is the number of circuit wires where it is a child, independent of any bundle sizes. This is why the construction stays polynomial with shared gates.

## 2. Support hubs, root enforcement, and variable costs

Let L=max{1,max_g b_g m_g,max_x(a_x+1)}. Make L distinct right hubs h_1,...,h_L and the single left hub h. Join h to all h_i. Join every gate and variable to every right hub. Join every port to h_1 (only one baseline active neighbor is required at threshold one). Witnesses and connectors have the left hub h as specified. Give each hub its own private degree-one leaf of threshold one; each hub itself gets threshold equal to its final degree. Attach one further private right leaf z of threshold one to the output gate. No other edges incident to these private leaves.

Let W be the number of witnesses, P the total number of ports (also connectors), I the number of internal gates, H=L+1 the number of hubs, and C0=I+W+2P+H+1. Choose

    B=ceil[2(C0+D+1)/min(δ,1)].

For each distinct variable x create B private right-side clone vertices adjacent exactly to x and h; give every clone threshold one. This completes the graph. All gates and variables have L right-hub neighbors, so their thresholds do not exceed their degrees. Every other vertex has positive degree and threshold one or degree.

Acyclicity is used only in the logic verification, not in the undirected graph edges. Left part consists of gates, variables, ports, h and the private leaves of the right hubs. Right part consists of witnesses, connectors, clones, right hubs, the private leaf of h and root leaf. Thus the graph is simple and bipartite. Except z (the root leaf), every nonhub is adjacent to at least one opposite hub. The hub subgraph is complete bipartite. Any pair other than z is joined by a path of length at most four via hubs. Vertex z is joined to the root, which is connected to every right hub. Hence z to any left vertex adjacent to a right hub is at most three edges, and to any right nonhub adjacent to h is at most four edges using a right hub and h; the hub cases are shorter. The graph is connected of diameter at most four.

Let s be the total number of circuit vertices and wires. P≤s, all a_g≤s, and sum_g m_g≤s (each AND contributes one not exceeding fan-in, each OR contributes its fan-in). Therefore W=Σ_g b_g m_g≤(s+1)s, D≤s, L=O(s²), and C0=O(s²). The clone count per variable is B=O(s²/min(δ,1)); the number of output vertices is O(s³/min(δ,1)), and its explicit edge list, thresholds, and construction time are polynomial in these bounds. There is no dependence exponential in depth, topological level, in-degree or fan-out.

## 3. Soundness of every feasible seed set

A degree-one threshold-one leaf forces its parent to be seeded in every critical set S: if the parent is unseeded then an unseeded leaf has no active neighbor and a seeded leaf flips off. In particular all hubs and the root gate are seeded.

For any seeded gate g, at least one outgoing witness must be seeded, since otherwise all b_g m_g outgoing witnesses are inactive, reaching threshold (3), and g would flip off. For any seeded witness of option o, threshold one implies that every neighbor is seeded, including every port for that option. Each selected port in turn requires every one of its neighbors seeded, including its connector (and other witnesses of the same option). Each such selected connector requires its actual child gate or variable to be seeded. Thus a seeded internal gate forces a whole valid proof option's input vertices to be seeded. This reasoning is valid with arbitrary other auxiliary seeds, not just canonical patterns.

Take A to be the set of variables whose vertices are seeded. The necessarily seeded root is true on A: evaluate the circuit in any child-before-parent topological order. Selected variables are true by definition. Each selected AND gate has a proof option containing all children and they are selected, hence true by induction; each selected OR gate has a proof option with a selected child and hence true. Sharing of child gates does not affect this induction. Therefore A satisfies the circuit.

A seeded variable x with f=a_x+1 can tolerate at most a_x inactive neighbors. In particular it has at least B−a_x seeded private clones. Variable vertices and their clone collections are pairwise disjoint, hence

    |S| ≥ (B−D+1)|A|.                                 (4)

The proof did not use a bound on |S| or an expensive-auxiliary exclusion. It works for every feasible seed set and yields a polynomial-time decoder by simply looking at seeded variable vertices.

## 4. Completeness

For a satisfying assignment A choose a proof sub-DAG: include output, whenever an included gate is AND include all children, and when OR choose one true child and include it. For each included internal gate fix one permissible option. If a gate is shared, select its proof option only once; because its truth value is determined by A, this is consistent across every use. All reached variable leaves belong to A.

Seed all hubs and not their private leaves. Seed variables A and all their B clones, not the other variables or clones. Seed every included internal gate. For each chosen proof option seed **all b_g witnesses** in its bundle, all of its ports and all of its connectors. Seed no other witnesses, ports or connectors. Finally seed the private root leaf z.

Every hub remains active because its threshold equals its degree and it has an active neighbor of the opposite hub side. Each private hub leaf turns on from the hub; the root leaf stays on from the root. Every unseeded gate or variable is activated by its L right-hub neighbors. Every unseeded witness, connector or clone has an active left hub neighbor, and every unseeded port has an active h_1 neighbor, so all activate at threshold one.

Every seeded witness sees only seeded neighbors: its parent gate, all ports for its chosen option and h. Every seeded port sees its whole witness bundle, its own connector, and h_1, all seeded. Every seeded connector sees its port, its actual child gate or variable, and h, all seeded. Every seeded clone sees its own seeded variable and h. Thus all of these remain active at threshold one.

A selected variable has all clones and right hubs active, with at most a_x inactive incoming connectors; its threshold is a_x+1, so stable.

Finally a selected gate g has one complete outgoing witness bundle (b_g active witnesses). The number of possibly inactive other outgoing witnesses is (m_g−1)b_g; incoming connectors number a_g=b_g−1, and can all be charged as inactive. Every right hub is active, and the extra leaf of the root is also active. Total possibly inactive neighbors are at most

    (m_g−1)b_g+a_g=b_gm_g−1<f(g),

so every selected gate remains active. This proves feasibility by the exact synchronous criterion (2).

There are at most C0 seeded auxiliary vertices other than variable clones. Hence the resulting seed set has size at most (B+1)|A|+C0. With an optimum satisfying assignment (OPT_C≥1), obtain

    OPT_R ≤ (B+1)OPT_C+C0 ≤ (B+1+C0)OPT_C.

Combining with (4) yields (1), since (B+1+C0)/(B−D+1)=1+(C0+D)/(B−D+1)≤1+δ by our explicit choice of B. This proves the full polynomial circuit compiler.

## 5. Exact converse to MMSA circuits

For any finite G with positive 1≤f(v)≤d(v)+1, put k_v=d(v)−f(v)+1. Given an allowed set T of seed vertices, iteratively delete a vertex v from the current set if it has fewer than k_v neighbors in that set. Use simultaneous rounds

    R_0=T; R_{j+1}={v∈R_j: |N(v)∩R_j|≥k_v}.

At most N=|V| rounds reach a fixed point R*. Every critical S⊆T is contained in every R_j by induction, since its members meet the selected stability requirement. R* itself satisfies selected stability; it is critical exactly if every v outside R* has at least f(v) neighbors in R*. Indeed if this condition fails, then no subset of R* can activate that outside vertex. Thus T contains some critical set iff R* itself is critical, and R* is a polynomial-time decoder.

This predicate is computed by an explicit polynomial-size monotone AND/OR circuit: input x_v=1_{v∈T}, y_{0,v}=x_v, and

    y_{j+1,v}=y_{j,v} AND THR_{k_v}(y_{j,u}:u∈N(v)).

After N rounds, output AND_v [y_{N,v} OR THR_{f(v)}(y_{N,u}:u∈N(v))]. Positive threshold functions are computed by polynomial-size monotone circuits through the usual at-least-r prefix dynamic programming (at most O(d²) gates per d inputs, and boundary constants folded in). The whole circuit has polynomial size, a crude O(N^4) suffices. A set T of minimum accepted weight has size exactly OPT_R, and an arbitrary approximate accepted T decodes to a critical subset R* of no greater size. This is a true exact approximation-preserving reverse reduction.

Together, the compiler and decoder give a complete two-way polynomial approximation equivalence in the sense stated. The existence of stable critical-set subsets is an increasing predicate even though feasibility of a particular seed set need not be increasing. No polynomial-size monotone formula representation of the reverse circuit is asserted.

## 6. Consequences and priority

All hardness transfers in the earlier formula paper follow immediately, including for each fixed 0<ε<1 the absence of polynomial-time 2^[(log₂ N)^(1−ε)] approximation unless P=NP, even on connected bipartite diameter-≤4 graphs with thresholds≤degree. Specifically, depth-three formula MMSA hardness is due to Dinur–Safra 2004 Theorem 3 [DOI10.1016/j.ipl.2003.11.007](https://doi.org/10.1016/j.ipl.2003.11.007) and size convention restated by Chlamtáč–Makarychev–Vakilian [arXiv:2302.00213v2 §1.1](https://arxiv.org/html/2302.00213v2). Since fixed δ gives output size polynomial in explicit source size, use source exponent 1−ε/2 to absorb the polynomial size distortion and fixed multiplicative factors. We do not claim the exact sharp asymptotic ratio or a new PCP lower bound, and the formula manuscript contains the detailed source verification. More broadly any future approximation result for syntactic monotone circuit MMSA can be translated by the exact reverse reduction, with its size conversion, and any new lower bound for circuit MMSA transfers by the full compiler. This is an equivalence of optimization problems under polynomial-size approximation reductions, not equality of optimal ratios as functions of raw vertex counts without rescaling.

Priority: direct live WRS same-source query 2511.11546 gives He P005017 kernel exact prior, broad reversible critical 13 hits none on approximation, Diderot 330 papers same alias zero. Existing Dec22 internal parameter complexity commits are distinct (old kernel prior editorial frozen). Conventional source/approximation searches found original open approximation paragraph, existing minimum monotone satisfying assignment theory and irreversible Vector Domination, no matching reversible critical-set circuit equivalence. Earlier author's formula manuscript is retained separately but logically subsumed by this strengthened compiler. No claims of independent peer review, first kernel solution or source sharp ratio.

Pending fresh independent mathematical and priority audits; do not publish on the basis of author derivation alone.
