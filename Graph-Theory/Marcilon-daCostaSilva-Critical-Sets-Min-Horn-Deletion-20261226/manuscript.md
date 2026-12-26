# Minimum reversible f-critical sets are Min Horn Deletion-complete

Research manuscript, 26 December 2026. The mathematical arguments have passed two independent internal audits. External peer review and publication priority remain provisional.

## Abstract

We determine the approximation class of the minimum reversible f-critical-set problem of Marcilon and da Costa Silva. It is equivalent under polynomial-time constant-distortion approximation reductions (A-reductions) to Min Horn Deletion, already on connected bipartite graphs of diameter at most four with all thresholds between one and the corresponding degree. The hardness reduction implements arbitrary 1-valid dual-Horn formulas by undirected threshold gadgets of exactly one update step: two-sided variable paths enforce all-or-none choices, and separate input/output ports enforce directed disjunctive implications despite undirected graph edges. The converse represents the two threshold inequalities at each vertex by polynomial-size one-way dual-Horn cardinality circuits. Consequentially, for every fixed epsilon>0, approximating minimum f-critical sets within 2^((log n)^(1−epsilon)) is NP-hard (for the interesting range 0<epsilon<1). This substantially strengthens a prior logarithmic lower bound, and identifies the problem's full approximation-equivalence class without claiming a matching numerical approximation factor.

## 1. Exact source and scope

T. Marcilon and M. I. da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, DOI 10.1016/j.dam.2026.03.040, arXiv:2511.11546v4, https://arxiv.org/abs/2511.11546v4. Source Rule R1 and definition pp1–2: a vertex with current bit b flips iff at least f(v) neighbors have bit 1−b; all update synchronously. A critical set S is the set of initial ones that makes the all-one state reached within at most one step and permanent. For positive integer thresholds the all-one state is absorbing. Thus exact necessary and sufficient conditions are

v∉S ⇒ |N(v)∩S|≥f(v),                                   (1a)
v∈S ⇒ |N(v)∩S|≥d(v)−f(v)+1.                             (1b)

The source allows 1≤f(v)≤d(v)+1; f=0 rules out a permanent all-one state. It proves several parameterized complexity results and explicitly raises the approximation of minimum f-critical sets in the final paragraph of Section 5 (arXiv manuscript printed p17). We study the exact minimum one-step reversible problem, not multistep reversible conversion sets or irreversible target selection.

A previous result in this research repository gives a logarithmic approximation lower bound for this problem, even connected bipartite diameter-four graphs: Critical-Sets/apex-minor-free-kernel-1311/complexity-review.tex, Theorem 3, immutable commit 9ed2ea367e23b67237466c2294c6c528f494bf1d, https://github.com/blakestone-x/math/blob/9ed2ea367e23b67237466c2294c6c528f494bf1d/Critical-Sets/apex-minor-free-kernel-1311/complexity-review.tex. This result explicitly does not supply a matching approximation algorithm. We do not claim it, or the separate running-time and kernel results, as new. The contribution is a stronger super-polylogarithmic lower bound and two-way approximation-equivalence classification. For a distinct related diffusion model, M. Di Ianni and G. Varricchio (2020), *Latency-bounded target set selection in signed networks*, Algorithms 13(2), 32, DOI 10.3390/a13020032, establish Min Horn Deletion-completeness for directed signed diffusion with latency two or unbounded, and investigate latency one separately. Their model is not the undirected reversible one-step condition (1). We acknowledge this conceptual precedent, not a priority claim on using dual-Horn reductions in diffusion theory.

Approximation prior: S. Khanna, M. Sudan, L. Trevisan, D. P. Williamson, *The approximability of constraint satisfaction problems*, SIAM J. Comput. 30(6), 1863–1920 (2001), DOI 10.1137/S0097539799349948, full author manuscript https://people.seas.harvard.edu/~madhusudan/papers/2001/kstw.pdf, Lemma 7.21: for every epsilon>0 it is NP-hard to approximate Min Horn Deletion within factor 2^(log^(1−epsilon) n). Lemma 8.14 gives its connection with weakly positive Min Ones. Here we give explicit reductions adequate to our precise 1-valid subclass, including the width issue, instead of importing a broad classification without checking its hypotheses.

Conventional primary-source prior searches on 26 December 2026 by exact source ID, reversible f-critical set approximation, Horn deletion, and threshold process located the source and related signed-model paper, not the present direct reductions or stronger one-step classification. Existing repository source-ID search found the earlier log lower bound, credited above. No comprehensive priority determination.

## 2. Intermediate 1-valid dual-Horn Min Ones problem

An instance F is a conjunction of dual-Horn clauses (at most one negative literal) with the promise that all-ones satisfies every clause. Remove tautological clauses and duplicate literals. Every remaining clause thus has one of two kinds:

- positive clause OR(y in Y), Y nonempty;
- implication x→OR(y in Y), equivalently ¬x∨OR(y in Y), Y nonempty and excludes x.

The objective is minimize the number of variables set to one in a satisfying assignment. Call this 1DH-MinOnes. All-ones is feasible; all-zero feasibility test is trivial and such zero-optimum instances can be returned directly. Ordinary Min Horn Deletion asks to delete a minimum number of Horn clauses to make a formula satisfiable, or equivalently minimize the number of unsatisfied Horn clauses. Complementing all variables gives the same problem for dual-Horn clauses. The elementary reductions below show equivalence of 1DH-MinOnes and Min Horn Deletion without ambiguity about 1-validity or zero weights.

### 2.1 From Min Horn Deletion to 1DH-MinOnes

Given a Horn formula, first check satisfiability in polynomial time by standard Horn forward chaining; if satisfiable, optimum zero is returned directly. Otherwise complement every variable, giving a dual-Horn formula Ψ on m original variables and t clauses. For each clause C introduce its own new variable z_C and use clause C∨z_C. This is dual Horn and 1-valid even if C was negative unit or empty. If tautological clauses are present they can be discarded. Every satisfied original assignment extends by z_C=1 exactly on its violated clauses. Conversely any satisfying augmented assignment has z_C=1 whenever C is violated.

To count these z variables but not original variables, replicate each z_C into B copies including itself and add biconditional clauses equating each copy to z_C (two implications, dual Horn, 1-valid). Let B=m+1. The resulting unweighted objective is B times the number of z variables set to one plus the number of original ones. If original optimum is D≥1, new optimum lies between B D and B D + m ≤ 2 B D. Given any feasible augmented assignment with A-approximate cost, output its assignment of original variables (complement back) or delete violated clauses. At most selected z variables are violated, at most its objective divided by B, hence at most 2 A D. Size grows polynomially. This is an A-reduction with constant two for nonzero instances, and zero instances are handled by separate satisfiability test or trivial fixed-output transformation.

### 2.2 From 1DH-MinOnes to Min Horn Deletion

Let F have m variables and positive optimum O. Replace each clause of F by W=m²+m+1 identical copies, and add one soft unit clause ¬x per variable. All clauses dual Horn; complement to Horn at the end. Since F is satisfiable, choose a minimum assignment of F: at most m soft clauses violated, no hard clause violated. Every assignment violating an original F clause violates W copies, more than m. Thus optimum of deletion instance is exactly O. If a deletion solution yields a satisfiable subformula, compute any satisfying assignment by dual-Horn satisfiability (complement to Horn). Its total number of violated clauses is at most the deletion count. If that assignment satisfies F, use it; #ones equals violated soft clauses and is at most deletion count. If it violates any original F clause, deletion count≥W. An A-approximate deletion solution then satisfies A O≥W≥m, so returning all-ones on F has cost m≤A O. This gives approximation factor at most A in both cases. Zero-optimum F handled directly.

If one defines Min Horn Deletion using only clauses of width at most three, the latter reduction still works after width reduction, with no change in optimum or recovered violation count. A long Horn clause (x_1∧...∧x_s)→y (where y may be false for an all-negative clause) can be replaced using fresh auxiliary variables unique to that occurrence of the clause: (x_1∧x_2)→t_2, then (t_{j−1}∧x_j)→t_j for j=3,...,s−1, and (t_{s−1}∧x_s)→y. If original clause is true, set t_j to the prefix conjunction and all new clauses are true. If original clause is false, every extension violates at least one new clause and the prefix assignment violates exactly one (the final). Width is at most three (at most two for final negative consequent). Clauses already short are unchanged, and empty clauses can be removed after recording an additive mandatory deletion count, or kept as false constraints if allowed. This shows equivalence to the standard bounded-arity formulation. In particular KSTW's width-bounded hardness transfers directly.

## 3. Hardness reduction to reversible critical sets

Theorem 1. 1DH-MinOnes A-reduces to minimum reversible f-critical set on connected bipartite graphs of diameter at most four with 1≤f(v)≤d(v). The reduction is polynomial in formula size, uses unweighted vertices, and has distortion at most two.

Proof. Let F be given, nonzero optimum. We first describe the graph construction using an integer B chosen sufficiently large as specified at the end. Use bipartition L,R; all vertices below distinct unless explicitly shared.

### Variable groups

For every variable x, make a path of 2B vertices alternating between L and R, with B vertices on each side, called its group C_x. Every group vertex has threshold one. All group vertices on either side are adjacent to a common anchor on the opposite side, defined below. Each group may additionally be adjacent to its own input/output ports.

By (1b) a selected threshold-one vertex has no unselected neighbor. Consequently selection propagates along the threshold-one path: in every critical set C_x is wholly selected or wholly unselected. This argument is symmetric along paths and independent of all extra neighbors. Say x is true precisely when all 2B group vertices are selected.

### Fresh input ports

For each occurrence of variable y among a target set Y in a clause (positive or implication), make a fresh input port I on the left side L. Join I to all B right-side group vertices of C_y. It will have exactly one incoming edge from the clause's own gate on the right side. Set f(I)=2 and join it to two distinct anchors on side R. Its degree is B+3. More generally a port receiving d_in edges could use f=d_in+1 and that many anchors, but one private port per occurrence makes d_in=1 sufficient.

If C_y is selected, every adjacent input port is selected because group threshold one requires all neighbors selected. If an input port is selected, by (1b) it needs at least (B+3)−2+1=B+2 selected neighbors. If C_y is unselected it could get at most three selected neighbors (one gate and two anchors); B≥2 gives B+2>3. Thus I is selected iff y is true, irrespective of any anchor's state. When y=true and all anchors are selected, the B group neighbors and two anchors alone guarantee the input port's safety, without requiring its gate to be selected. When y=false and all anchors selected, it activates by its two anchors. This asymmetry is essential.

### Implication gates

For each implication x→OR(y∈Y), d=|Y|≥1, add a new output port O on side R; join O to all B left-side group vertices of C_x, and to the d fresh target input ports for this clause, one per target variable on side L. Set f(O)=d and join it to d distinct anchors on side L. Degree is B+2d.

If C_x is selected, O must be selected by group threshold one. If O selected, it needs B+2d−d+1=B+d+1 selected neighbors. If C_x is unselected it could get at most 2d selected neighbors, which is insufficient when B≥d. Thus O is selected iff x is true. When x=true, even if all d anchors are selected, O's selected-neighbor count is at most B+d plus the number of true targets. Its safety therefore forces at least one true target. Conversely, when x=true and a target true, all anchors selected give B+d+1 selected neighbors, sufficient. When x=false and all anchors selected, O activates from its d anchors. The directed logical implication is therefore exactly enforced despite undirected graph edges.

### Positive-clause gates

For each positive clause OR(y∈Y), d=|Y|≥1, create a new vertex P on side R adjacent just to its d fresh target input ports on side L, with f(P)=d. If P selected, (1b) requires at least one selected neighbor. If P unselected, (1a) requires all d neighbors selected. Both cases force at least one true target. Conversely when at least one target true, select P and safety holds. Input port safety or activation does not require P to have been selected, so no unintended restriction.

### Anchors

On each side introduce A anchors, where A=max(2,max clause target size), with maximum over empty clause family taken as zero. Join every left anchor to every right anchor (complete bipartite). Every L-group vertex is adjacent to the first R anchor and every R-group vertex to first L anchor. Input ports use the first two R anchors. Each implication output port with f=d uses the first d L anchors. Each anchor threshold is its own total degree after all edges added. Thus thresholds positive and ≤degree everywhere. In the completeness construction we shall simply select all anchors; each has a selected neighbor among the opposite-side anchors, which suffices for safety at f=degree. We do not assume anchors must be selected in arbitrary solutions, and no soundness inequality requires this. In fact missing anchors can only lower the available selected-neighbor count at the gates.

All graph edges are between L and R; the path and port construction gives a simple graph. Every vertex other than a positive gate is adjacent to its side's common opposite anchor (for anchors themselves this follows from complete bipartite connection). Consequently two such core vertices on the same side are at distance at most two, and on opposite sides at distance at most three. A positive gate on R has a neighbor input port on L; its distance to any core vertex is at most four, and two positive gates are at distance at most four via their left input ports and a common right anchor. Thus the graph is connected and diameter at most four.

### Soundness and completeness, cost bound

Let C be the number of vertices outside variable groups: all anchors, input ports, implication output ports and positive gates. This number and max clause target size depend only on formula F, not B. Choose B=max(2,C+1,max clause target size+1). Construction polynomial in formula size: 2B vertices per variable, O(B) edges per port to own group, and polynomially many anchor and other edges.

Soundness. Any critical set restricts to whole variable groups, defining truth assignment. Input ports selected iff their associated targets true; implication port selected iff antecedent true, then needs at least one selected target input port; positive gate enforces at least one selected input. The assignment satisfies F by the prior inequalities. At least 2B vertices are used per true variable, so size ≥2B times its truth cost.

Completeness. Given a satisfying assignment, select all anchors; select all group vertices and all own input/output ports for each true variable, and none for false variables; select every positive gate. Every selected group vertex has all neighbors selected (own path, own ports, and anchor), every unselected group vertex has its selected anchor and flips at threshold one. Anchor safety holds via opposite anchors. Input and implication ports satisfy (1) by the calculations above; positive gate safety holds by satisfaction. Thus the set is critical and costs at most 2B times truth cost plus C.

Writing O for optimum of F and K for optimum critical set gives 2B O≤K≤2B O+C≤(2B+C)O≤3B O, since O≥1 and C<B. From any A-approximate critical set recover satisfying assignment costing at most |S|/(2B)≤(3/2) A O, in particular factor at most two. This proves an A-reduction (constant distortion independent of instance). Zero optimum instances can be handled directly by testing all-zero assignment; all-ones F is always feasible. Done.

## 4. Reverse polynomial reduction: threshold circuits

Theorem 2. On arbitrary graphs with positive thresholds 1≤f(v)≤d(v)+1, minimum reversible f-critical set A-reduces to 1DH-MinOnes. In particular the hardness construction's restricted bipartite diameter-four class and the unrestricted class have the same approximation-equivalence class.

Proof. Write x_v for the bit of initial selected membership. Conditions (1) are exactly

x_v ∨ [sum_(w∈N(v)) x_w ≥ f(v)],
¬x_v ∨ [sum_(w∈N(v)) x_w ≥ d(v)−f(v)+1].                 (2)

For any list of d Boolean inputs and r between 1,d, a monotone circuit of size O(d²) computes threshold at least r. Explicitly let T_{i,j} be the predicate that at least j of first i inputs are one, use T_{i,0}=true and T_{0,j}=false for j>0, and build
T_{i,j}=T_{i−1,j} OR (T_{i−1,j−1} AND x_i).
Compute all required gates for 0≤i,j≤d, simplifying constant true/false terms throughout. The output gate T_{d,r} is the required predicate. Handle r=0 or r>d directly as true/false (in (2), r=f>d forces x_v, the second threshold is then zero; no impossible hard implication remains). Each nonconstant gate z is assigned its own Boolean auxiliary variable with one-way dual-Horn constraints:
- for AND inputs a,b: ¬z∨a and ¬z∨b;
- for OR inputs a,b: ¬z∨a∨b.
Here inputs may themselves be original or preceding gate variables. When an auxiliary z=1 in a satisfying assignment, induction in circuit order shows its associated actual monotone Boolean expression evaluates to true on original variables. Conversely any original assignment extends by actual evaluation of every gate, satisfying all implications. No equivalence forcing gates true when expression true is needed.

For each v introduce these circuits for its two thresholds (or one common circuit, as desired), and use two clauses from (2) with gate outputs in place of predicates. If output is just an original bit, use that bit; if constant true, omit the clause; if constant false in first clause, use positive unit x_v. The second threshold is always ≥0 and ≤d by source range, hence cannot be false constant. All resulting clauses dual Horn of width at most three and 1-valid. A satisfying assignment projects to a critical set by the implication induction and (2); conversely a critical set extends by gate evaluation. The auxiliary count J=O(∑_v (d(v)+1)²) polynomially bounded.

To make unweighted Min Ones objective prioritize original variables, replicate each original x_v in B copies including itself, equating copies via biconditional implications; set B=J+1. Auxiliary variables are not replicated. Formula size polynomial and still 1-valid dual Horn. If original optimum K≥1 (every nonempty graph with positive thresholds requires at least one initial seed), new optimum is between B K and B K+J≤2B K. Projecting any A-approximate formula assignment yields a critical set of size at most its cost/B≤2 A K. Empty graphs and f=0 infeasibility are handled directly; so are thresholds outside range (f>d+1 behaves exactly as f=d+1). This is an A-reduction with constant two. Done.

## 5. Approximation class and consequences

The two reductions prove A-equivalence of the unrestricted and connected bipartite diameter-four versions of minimum reversible f-critical sets to 1DH-MinOnes. Section 2 proves A-equivalence of that intermediate problem to Min Horn Deletion. This is complete classification at the A-reduction level, in the standard sense used by Khanna et al. (polynomial instance and solution transformations with constant multiplicative distortion). If using strict formal NPO reductions, zero-cost instances in the intermediate problems are decided directly and mapped to a fixed trivial positive-cost instance with fixed zero-cost optimal recovery; this preserves multiplicative guarantees. Duplicate clause occurrences are counted in deletion cost, as standard, or encoded by independent width-splitting auxiliaries.

By KSTW Lemma 7.21 Min Horn Deletion is NP-hard to approximate within 2^((log M)^(1−delta)) for every fixed 0<delta<1, where M is source size (or variable count under standard polynomial-sized instances). Our reduction chain has polynomial size increase and constant distortion. For a fixed epsilon in (0,1), choose delta=epsilon/2. If the restricted graph problem on N vertices admitted polynomial-time factor 2^((log N)^(1−epsilon)), composition would approximate Min Horn Deletion within constant times 2^((C log M)^(1−epsilon)) for some fixed polynomial size exponent C. For all sufficiently large M this is ≤2^((log M)^(1−delta)); finite smaller instances can be solved by exhaustive search. Contradiction unless P=NP. Thus the strong lower bound holds even for the connected bipartite diameter≤4 and threshold≤degree class. In particular no polynomial-time approximation with polylogarithmic factor exists unless P=NP. The source's Lemma 19 already proves N≤K·max_v f(v), so the trivial all-vertices choice gives an approximation ratio at most min(N,max_v f(v)); this is especially useful for constant maximum threshold and is credited as prior. Universal N-approximation follows directly from K≥1. These are not claimed optimal. The two-way reductions transfer approximation guarantees up to constant distortion and polynomial instance-size changes; they do not determine the optimal numerical approximation factor for either problem. No claims about planarity, fixed maximum threshold, multistep conversion sets or parameterized complexity beyond the source.

## References

- T. Marcilon, M. I. da Costa Silva, Parameterized complexity of the f-Critical Set problem, Discrete Applied Mathematics 388 (2026), 222–236, https://doi.org/10.1016/j.dam.2026.03.040; arXiv:2511.11546v4.
- S. Khanna, M. Sudan, L. Trevisan, D. P. Williamson, The approximability of constraint satisfaction problems, SIAM Journal on Computing 30(6) (2001), 1863–1920, https://doi.org/10.1137/S0097539799349948.
- M. Di Ianni, G. Varricchio, Latency-bounded target set selection in signed networks, Algorithms 13(2) (2020), 32, https://doi.org/10.3390/a13020032.
- Prior repository result on logarithmic f-critical-set approximation hardness, immutable link in Section 1; independently credited.

## Reproducibility and verification status

The companion JavaScript checker is an exact finite sanity check, not a substitute for the general proofs. It independently evaluates the threshold conditions on all 31 nonempty subsets of a five-clause normalized two-variable formula family and three three-variable examples. It checks 321 feasible group-compressed states, projection soundness and completeness, the cost bounds, threshold legality, connected bipartiteness and diameter at most four. Run `node checker.js` with an ordinary Node.js installation; no external dependencies are required.

The proofs have passed independent internal mathematical audits. No proof-assistant verification, human peer review or conclusive novelty determination is claimed.
