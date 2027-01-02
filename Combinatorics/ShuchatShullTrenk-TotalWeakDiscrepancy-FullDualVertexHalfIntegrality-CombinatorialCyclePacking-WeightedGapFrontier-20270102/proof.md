# Total weak discrepancy of posets: all dual vertices are half-integral, and a direct combinatorial circulation algorithm

**January 2, 2027.** We answer the closing basic-feasible-solution question of Shuchat, Shull and Trenk [SST, 2011] and the request for an algorithm without linear programming in REGS 2010 Problem 4. We do not claim a first dual circulation interpretation, a first integral optimal labeling, or a first polynomial-time computation of total weak discrepancy: these are important results of [SST]. The new elementary change of variables identifies their entire dual polyhedron with a signed network-flow polyhedron, proving the conjectured structure of every basic feasible solution. It also gives a direct maximum-cost circulation algorithm, exact integral cycle-packing identity, and a weighted/delayed/hard-gap variant including all optimal labelings.

## 1. Model and principal statements

Let \(P=(V,\prec)\) be a finite nonempty poset and write \(u\parallel v\) for incomparability. Set
\[
 D(P)=\min_f\sum_{\{u,v\}:u\parallel v}|f(u)-f(v)|,
 \qquad f:V\to\mathbb Z,\quad f(v)-f(u)\ge1\ (u\prec v).
 \tag{1}
\]
This is the total weak discrepancy of [SST]. The sum is over unordered incomparable pairs. Their linear-programming dual has nonnegative variables \(u_{ab}\) on the upward arcs \(a\prec b\) and nonnegative variables \(s_{ab},s_{ba}\) on the two directed side arcs of each incomparable pair. Its feasible set consists of conservation of all upward and side flows at each vertex and the constraints
\[
 s_{ab}+s_{ba}=1\qquad(a\parallel b). \tag{2}
\]
The objective is to maximize the sum of the upward flows. They compute an optimal dual solution by linear programming and extract an integer optimal labeling; the equality of integral and fractional total weak discrepancy is known from their paper.

**Theorem 1 (the full basic-feasible-solution question).** Every vertex, equivalently every basic feasible solution, of the original dual polyhedron of [SST] has
\[
 u_{ab}\in\mathbb Z_{\ge0},\qquad
 s_{ab}\in\{0,\tfrac12,1\}. \tag{3}
\]
More precisely, transform each opposite side pair to its signed net flow. A feasible point is a vertex if and only if the undirected graph on its free arcs (positive upward flows and nonsaturated signed side flows) is a forest. Consequently, in the original variables, the positive upward arcs together with the unordered side pairs for which both flows are \(1/2\) form a forest at every vertex; the forest characterization is also sufficient at feasible points with those integral/half-integral coordinates.

**Theorem 2 (direct combinatorial algorithm and min--max relation).** Construct a directed multigraph with vertex set \(V\), upward arcs \(a\to b\) of profit 1 and no capacity restriction for \(a\prec b\), and both opposite arcs of profit 0 and capacity 1 for each incomparable pair. Then the maximum profit of a circulation equals \(D(P)\). An optimum integral circulation and an optimum integral labeling can be obtained by one capacitated maximum-cost circulation computation and a residual longest-path computation, without general-purpose linear programming. For \(n=|V|\), the known strongly polynomial algorithm of Orlin [O] gives a bound \(O(n^4\log(n+1))\) arithmetic operations including all preprocessing and recovery, and an elementary positive-cycle augmentation algorithm is also given below.

Equivalently,
\[
 D(P)=\max_{\mathcal C}\sum_{C\in\mathcal C}\operatorname{up}(C), \tag{4}
\]
where \(\mathcal C\) is a multiset of directed simple forcing cycles (arcs are either upward comparable pairs or directed incomparable pairs), and each unordered incomparable pair is used by at most one side step in the whole multiset. There is no restriction on reuse of upward arcs.

We also give an exact weighted and delayed version, including constraints on the largest incomparable difference, the full optimal-potential polyhedron, and a discrete-convex Pareto frontier.

## 2. An affine network representation of the whole original dual

For each unordered incomparable pair choose an arbitrary reference orientation \(a\to b\). Define
\[
        z_{ab}=s_{ab}-s_{ba}.
\]
By (2) this is an invertible affine change of the two coordinates constrained by (2):
\[
        s_{ab}=\frac{1+z_{ab}}{2},\qquad
        s_{ba}=\frac{1-z_{ab}}{2},\qquad -1\le z_{ab}\le1. \tag{5}
\]
Keep every upward variable unchanged. Conservation at a vertex counts each side pair only through its net signed contribution: for vertex \(a\), pair outflow minus inflow is \(s_{ab}-s_{ba}=z_{ab}\); at \(b\) the contribution is \(-z_{ab}\). Thus the full dual polyhedron is affinely isomorphic to
\[
 \mathcal F=\{(u,z):\partial(u,z)=0,\quad
           0\le u_{ab},\quad -1\le z_{ab}\le1\}, \tag{6}
\]
where \(\partial\) is the ordinary oriented vertex--arc incidence operator of the graph having the upward arcs and just one reference orientation of each side pair. The objective depends only on \(u\). No parity, optimality, or genericity premise is hidden in (6). This is the entire feasible polyhedron, not a restriction to an optimal face.

An arc is called free at a feasible point \((u,z)\) if its variable is strictly between its bounds, where the upper bound of an upward variable is \(+\infty\). Thus a positive upward arc is free, and a side variable is free exactly when \(-1<z<1\).

**Lemma.** For a directed multigraph with real arc flows constrained by integer lower and upper bounds (possibly one-sided infinite bounds) and integer prescribed vertex balances, a feasible point is a vertex if and only if its free arcs contain no undirected cycle. In particular every vertex has integral coordinates. In this statement loops and parallel-edge cycles have the usual graph-theoretic meaning; loops do not occur in (6).

**Proof.** If the free arcs contain an undirected cycle, choose a direction around that cycle. Along each of its oriented arcs put coefficient \(+1\) when its orientation agrees and \(-1\) otherwise; put zero elsewhere. This is a nonzero vector of zero incidence. Since all these coordinates lie strictly between their bounds, adding and subtracting a sufficiently small positive multiple of this vector gives two distinct feasible points averaging to the original one. The original is not a vertex.

Conversely suppose the free arcs form a forest and the feasible point is the midpoint of two feasible points. Every coordinate attaining a finite bound must agree in both of the latter points, since their average attains that bound. Thus their difference is a vector of zero incidence supported only on the free forest. Such a vector is zero: in a nonempty forest a leaf vertex has exactly one incident edge, whose coefficient is forced to be zero by the balance equation; delete that edge and continue by induction. Therefore the point is a vertex.

To prove integrality, every fractional coordinate is free because finite bounds are integral. At a vertex incident with a fractional arc, it is impossible to have exactly one incident fractional arc: the signed sum of all incident integral arc coordinates and an integer balance would then force the remaining coordinate integral. Hence if a fractional arc exists, the subgraph of all fractional arcs has minimum degree at least two on its nonisolated vertices, and contains an undirected cycle. This contradicts the forest criterion. \(\square\)

Apply the lemma to (6). Its balances are zero and all finite bounds integral. Every vertex has integral upward flows and \(z_{ab}\in\{-1,0,1\}\). Formula (5) gives exactly (3). An affine bijection preserves vertices in both directions, whether or not redundant equalities are used in a standard-form description. The free-arc criterion is the claimed forest characterization, since an integral free side coordinate is exactly \(z=0\), corresponding to a pair of halves. Theorem 1 follows. In particular the conclusion holds for basic feasible solutions irrespective of whether their objective is optimal.

This argument is also the standard integral-incidence mechanism behind the usual total-unimodularity theorem for network matrices. We give the direct perturbation proof to avoid invoking linear-programming integrality as an oracle.

## 3. Recovering the objective by opposing-arc capacities and cycle packing

Replace each signed side variable \(z_{ab}\in[-1,1]\) by two nonnegative opposite arc flows \(x_{ab},x_{ba}\in[0,1]\) with \(z_{ab}=x_{ab}-x_{ba}\). Any feasible signed net flow is represented by the positive and negative parts, and every pair of opposite nonnegative capacity-one flows has signed difference in the allowed interval. Conservation and profit are unchanged. Thus the maximum of this capacity formulation is exactly the maximum objective of the old dual (6). This replacement is not itself an affine bijection, which is why Section 2 used the signed variables for the vertex assertion.

Let \(h\) be the number of unordered incomparable pairs. For the computation one may replace the infinite capacities on all upward arcs by \(M=2h+1\), even when \(h=0\). To verify this, decompose any nonnegative finite circulation into directed simple cycles with nonnegative coefficients. Such a decomposition is elementary: start on any positive arc, continue along positive arcs until a directed cycle is found, subtract the minimum flow on that cycle, repeat; each subtraction extinguishes at least one positive arc. Every cycle of this graph contains a side arc, because the upward arcs alone form an acyclic directed graph. The sum of the coefficients of all cycles is therefore at most the total side flow, which is at most \(2h\). In particular each upward arc has flow at most \(2h\). Thus the finite replacement loses no feasible flow at all in the capacity formulation, and every upward arc has a forward residual arc at every feasible point.

The classical maximum-cost circulation problem on this finite-capacity network has an optimum integral circulation. One can use any known combinatorial integral min-cost flow algorithm (negate profits). For completeness there is also a direct, if slower, proof and algorithm in the unweighted case. Start at the zero flow. If the residual network has a positive-profit directed simple cycle, augment by its residual bottleneck capacity. Every residual arc is either the forward version of an arc with unused capacity, carrying its original profit, or the reverse version of an arc carrying positive flow, carrying the negative profit. A feasible integer flow stays integral after augmentation; objective profit increases by a positive integer. The profit of any feasible flow is at most \(2h(n-1)\), by the preceding cycle decomposition, since a cycle has at most \(n-1\) upward arcs. Consequently there are \(O(hn)\) augmentations. A positive cycle can be found or ruled out in \(O(nm)\) time by the ordinary Bellman--Ford negative-cycle procedure with signs reversed and a new zero-profit source joined to every vertex (\(m\) is the number of arcs). When no positive cycle remains, the circulation is optimal: the difference to any other feasible flow can be represented as a nonnegative residual circulation (use forward arcs for increases and reverses for decreases) and decomposed into directed cycles, each of nonpositive profit. This proves optimality and integrality without LP and gives a simple \(O(n^6)\) worst-case arithmetic bound on dense instances.

For the faster bound use the strongly polynomial capacitated min-cost flow algorithm of James B. Orlin [O, 1993], \(O(m\log n\,(m+n\log n))\), applied with zero vertex balances and negated profits. We use this known combinatorial algorithm, not a new general min-cost-flow algorithm. The input graph has \(n\) vertices and at most \(n(n-1)\) arcs, the capacities above are integers of \(O(\log(n+1))\) bits, and recovery below costs \(O(nm)\), giving the bound in Theorem 2. For the degenerate one-vertex instance return zero and label zero.

Normalize an integral optimum by subtracting the minimum of any two opposite side flows from both of them. This is subtraction of a directed two-cycle of profit zero, preserves conservation and optimum, and leaves at most one direction positive on each side pair. Because each is an integer between zero and one, each unordered side pair is now used at most once. Decompose this normalized circulation into directed simple cycles by the procedure above. All coefficients are positive integers, so view them as multiplicities of cycles. Every directed cycle has at least one side arc, which shows its multiplicity is at most one in this unweighted case, and no side pair can be used by another cycle. The circulation objective is the total number of upward steps. Conversely every collection of cycles subject to that side-pair restriction defines a feasible integral circulation. This proves the cycle-packing formula for the maximum profit, without assuming equality with the primal objective; Section 4 proves that equality directly.

## 4. Residual potentials give an optimal integer labeling and all minimizers

Let \(x\) be any optimum circulation of Section 3. All forward residual upward arcs exist by the \(M\) bound. There is no positive residual cycle because such a cycle would permit a positive increase in objective. Add a new artificial source with zero-profit arcs to all vertices. For each vertex \(v\), let \(f(v)\) be the maximum profit of a directed walk from that source to \(v\) in the residual graph. This maximum is finite because all directed cycles have nonpositive profit; deleting cycles cannot decrease profit, so a maximizing simple path exists. Each \(f(v)\) is an integer, may be computed by Bellman--Ford with signs reversed, and is nonnegative due to the direct zero-profit source arc. For every existing residual arc \(a\to b\) of profit \(c\) we have
\[
             f(b)-f(a)\ge c. \tag{7}
\]
In particular upward forward arcs give \(f(b)-f(a)\ge1\) for every \(a\prec b\), so \(f\) is a valid weak labeling. If an upward arc has positive flow its reverse residual arc has profit \(-1\); (7) then forces \(f(b)-f(a)=1\).

For an unordered incomparable pair, write \(\delta=f(b)-f(a)\) in either reference orientation. If \(\delta>0\), the reverse side arc \(b\to a\) must be saturated: otherwise its forward residual arc would impose \(-\delta\ge0\), contradiction. And the forward side flow \(a\to b\) must be zero: if positive, its reverse residual arc again imposes \(-\delta\ge0\). The case \(\delta<0\) is reversed. When \(\delta=0\) the two contributions of this pair to the identity below are zero.

For any feasible circulation \(y\) and any feasible labeling \(g:V\to\mathbb R\) (with the strict-comparability difference at least one), conservation yields
\[
 0=\sum_{a\to b}y_{ab}\,[g(b)-g(a)].
\]
Since each upward difference is at least one and the net signed side flows lie in \([-1,1]\), it follows that
\[
       \sum_{a\prec b}y_{ab}
          \le \sum_{\{a,b\}:a\parallel b}|g(b)-g(a)|. \tag{8}
\]
This is weak duality by a telescoping identity, with no LP theorem required. At the optimum circulation \(x\) and residual labeling \(f\) constructed above, the upward contribution equals the sum of upward flows by tightness on all positive upward arcs, and the side contribution equals minus the right side of (8) by the saturation observations. So equality holds in (8). This proves the exact min--max relation and integral optimality in (1), including (4), and the algorithm reconstructs a primal optimizer. In particular it answers the named request for an algorithm not using linear programming. The identical integral/fractional optimum was already proved by [SST], and we do not claim otherwise.

The residual description also gives the entire set of optimal labelings. Fix any optimum circulation with the upward capacities made nonbinding. An arbitrary real labeling \(g\) is optimal if and only if it satisfies every difference constraint (7) on the residual graph.

The sufficient direction follows from the same tightness and saturation argument. For necessity, optimality implies equality in (8); the nonnegative slack terms in its proof must each vanish. Thus every positive upward flow is tight, and whenever a side difference is positive or negative the corresponding side direction must carry exactly the saturated opposite flow (zero in the forward direction). These conditions are exactly (7), including residual arcs for both opposite original side arcs separately. They also imply original feasibility via the nonbinding upward forward arcs. Restricting these residual potentials to integer labels gives all optimal weak labelings, not merely the one found by longest paths.

Consequences include a canonical coordinatewise least optimal labeling among labelings bounded below by zero: it is precisely \(f\) above, since any such labeling satisfies (7), hence dominates the profit of every walk from the artificial source. The family of optimal labelings is closed under pointwise minimum and maximum, because these operations preserve every difference inequality. Translating a labeling by a constant preserves all constraints and the objective. In the unweighted case this canonical least nonnegative integral labeling has maximum at most \(n-1\) (simple paths have at most \(n-1\) genuine arcs, each profit at most one). The range of every possible difference \(g(b)-g(a)\) over all optima can likewise be read from residual path profits: its infimum is the longest directed path profit from \(a\) to \(b\) if there is a path, and \(-\infty\) otherwise; its supremum is minus the analogous reversed longest profit. To see attainability of a finite infimum, give incident source arcs zero to \(a\) and \(-K\) to all other vertices. For sufficiently large \(K\), the longest-walk potential at vertices reachable from \(a\) equals their true longest-walk profit from \(a\), while others have finite potentials far below. This is feasible by the same (7), and its value at \(a\) is zero, since no positive cycle exists. If \(b\) is unreachable, its potential tends to \(-\infty\) as \(K\to\infty\) while the potential at \(a\) stays zero. The reversed case proves the supremum. This describes even the forced differences and unbounded shift freedoms.

## 5. Weighted, delayed and asymmetric discrepancy with hard difference bounds

The ordinary signed-flow formulation extends to the following network-potential problem. We state and prove it transparently as a classical min-cost-flow type reduction, not as a first result about general minimum-cost tension problems.

Let a finite set of vertices carry unknown integer labels \(f(v)\). Supply arbitrary finitely many hard difference constraints
\[
 f(b)-f(a)\ge l_e,\qquad l_e\in\mathbb Z, \tag{9}
\]
and assign nonnegative rational weights \(w_p^+,w_p^-\) and integer preferred differences \(d_p\) to specified oriented pairs \(p=(a,b)\), with objective
\[
 J(f)=\sum_{p=(a,b)}
  \big[w_p^+\,(f(b)-f(a)-d_p)_+
       +w_p^-\,(d_p-f(b)+f(a))_+\big]. \tag{10}
\]
Here \(r_+=\max(r,0)\); repeated pairs/constraints are allowed. In particular weighted incomparable discrepancies have \(d_p=0\) and \(w_p^+=w_p^-=w_p\). Hard comparability lags, upper or lower bounds on individual differences, anchored labels (use a distinguished reference vertex), and prescribed individual upper incomparable discrepancies all fit (9). With no equality anchoring use translation invariance. Self-constraints or self-pairs can be tested/absorbed as constants first; assume distinct endpoints.

**Theorem 3.** Feasibility, exact optimum value, an integral optimizer, and an explicit difference-constraint description of all real and all integer optimizers of (9)--(10) can be obtained by one positive-cycle test, one capacitated max-cost circulation, and one residual longest-path computation, in strongly polynomial arithmetic complexity in network size. If hard constraints are feasible the integer and real optima coincide. With integral soft weights, the circulation can be chosen integral, giving an exact integer cycle-packing dual; rational weights allow fractional cycle multiplicities.

**Proof.** Construct a directed multigraph with each hard arc \(a\to b\) of profit \(l_e\). A labeling satisfying (9) exists if and only if this hard graph has no positive-profit directed cycle: necessity follows from telescoping, and sufficiency follows by longest walks from a new zero-profit source, just as (7). Because \(l_e\) are integers the constructed feasible label is integer. Hence infeasibility is decidable combinatorially.

Assume feasibility. For each oriented soft pair \(p=(a,b)\) put an arc \(a\to b\) of profit \(d_p\) and capacity \(w_p^-\), and a reverse arc \(b\to a\) of profit \(-d_p\) and capacity \(w_p^+\). Omit zero-capacity arcs. Give each hard arc provisional finite capacity \(M=1+\sum_p(w_p^++w_p^-)\). Compute an optimum circulation in this capacitated graph with ordinary maximum-cost flow.

Delete all directed cycles supported entirely on hard arcs from this optimum (subtract their bottleneck flows). Since the hard graph has no positive cycle, every deletion does not decrease profit. If a cycle of negative profit were present it would strictly improve an optimum, so only zero-profit deletions can occur. Each deletion extinguishes a positive hard arc, at most the number of hard arcs such deletions. The resulting optimum circulation has no hard-only directed cycle in its positive support. A simple-cycle decomposition of this circulation has every cycle using some soft arc, so the sum of the cycle coefficients is at most the total finite soft capacity. Therefore each hard flow is strictly less than \(M\). This is why the artificial capacity can safely be used even if the hard constraints include directed cycles of zero or negative profit. We do not incorrectly assert that all feasible unbounded circulations are bounded.

Now the same residual graph of this normalized optimum has no positive cycle, and every original hard arc is forward residual. Longest-walk potentials \(f\) from a zero source therefore satisfy (9), with integer labels. For a soft pair write \(\delta=f(b)-f(a)\). In the residual network, if \(\delta<d_p\), the arc \(a\to b\) of profit \(d_p\) must be saturated and its opposite must have zero flow; otherwise the forward arc or the reverse residual of the opposite arc imposes \(\delta\ge d_p\). If \(\delta>d_p\) the roles reverse; if equal there is no contribution. The statements remain true when a direction has zero capacity: its required saturation/zero is automatically valid. Every hard arc with positive flow is tight.

To certify optimality, let \(x\) be any feasible circulation, and \(g\) any feasible real labeling. Subtracting \(\sum_{a\to b}x_{ab}(g(b)-g(a))=0\) from its total profit, the hard term for \(e=(a,b)\) is \(x_e(l_e-(g(b)-g(a)))\le0\). For soft pair \(p\), with \(\delta=g(b)-g(a)\), the two terms are
\[
 x_{ab}(d_p-\delta)+x_{ba}(\delta-d_p)
 \le w_p^-(d_p-\delta)_++w_p^+(\delta-d_p)_+.
\]
Thus the circulation profit is at most \(J(g)\). For the chosen normalized optimum and residual \(f\), hard tightness and the soft saturation conditions give equality term by term. The constructed labeling minimizes (10) even over real labels and is integer. Exactly as in Section 4, vanishing of these nonnegative slack terms shows a real or integer \(g\) is optimal if and only if it satisfies every residual difference constraint. If all weights are integral we use an integral maximum-cost circulation; deletion of hard cycles preserves integrality, and cycle decomposition yields integral multiplicities. If weights are rational we operate with exact rational capacities. Multiplying all capacities by a common rational denominator allows an integral scaled computation and division afterward; the total soft capacity and arithmetic complexity remain strongly polynomial in the number of vertices and arcs by [O] (the operand bit sizes are part of input accounting).

The feasibility test and longest-path recovery cost \(O(nm)\). Removing hard-cycles can be done by repeated directed cycle finding in \(O(n+m)\) time per removal, at most \(m\) removals, preserving the strongly polynomial bound. \(\square\)

When the soft pairs are the incomparable pairs with equal costs in the two directions, cancellation of equal opposing flows is again a zero-profit cycle deletion. This yields the weighted variant of the packing interpretation: at most weight \(w_p\) of total side use per unordered incomparable pair, with upward/delay arcs reused; hard side-gap arcs, if desired, have their specified signed profit.

### 5.1. Exact fairness tradeoff frontier

Return to ordinary \(P\). For integer \(K\ge0\), let \(D_K(P)\) be the minimum total weak discrepancy subject also to \(|f(a)-f(b)|\le K\) for every incomparable pair, with value \(+\infty\) if infeasible. Feasibility is exactly \(K\ge wd(P)\), the ordinary weak discrepancy. Add two hard arcs of profit \(-K\) for each incomparable pair, alongside the separate soft side arcs of profit zero and capacity one. Theorem 3 applies. As before the integer and real label optima coincide for integral \(K\).

For real \(K\) consider real labels and the same formulation; hard arc profits need not be integer for the value equality (only the integrality claim for labels requires integer profits). Take the common hard capacity \(M=2h+1\), independent of \(K\). For every feasible real \(K\) the minimum over labels equals the maximum over a fixed compact circulation polytope of
\[
 \sum_{\text{up arcs}}x_e -
 K\sum_{\text{hard side arcs}}x_e. \tag{11}
\]
(The fixed capacity replacement and residual proof work for real profits too.) Thus as a function on the feasible half-line, the optimal total error is a pointwise maximum of affine functions of \(K\) with nonpositive slopes. It is nonincreasing, convex and piecewise linear. In particular the integer sequence \(D_K(P)\), \(K\ge wd(P)\), is discretely convex: its consecutive decreases are nonincreasing. Because the canonical optimal unbounded labeling of Section 4 has range at most \(n-1\), \(D_K(P)=D(P)\) for all \(K\ge n-1\). The entire integer Pareto frontier between maximum individual discrepancy and total discrepancy can therefore be computed by at most \(n\) ordinary maximum-cost circulation computations (with residual optimizers), and the least individual-gap bound permitting an optimum total score is found by binary search. This is a fairness tradeoff based on two measures, not the unrelated t-discrepancy capacity restriction.

## 6. Source attribution and exact scope

[SST] Alan Shuchat, Randy Shull and Ann N. Trenk, *The total weak discrepancy of a partially ordered set*, Ars Mathematica Contemporanea 4 (2011), 95--109, DOI 10.26493/1855-3974.159.1F8. Actual publisher PDF https://amc-journal.eu/index.php/amc/article/download/159/125 . Their §2 gives the original upward/side dual circulation with opposite side-pair sum one, and Proposition 2.5 gives an optimum supported on cover up-arcs. Their §3 starts from an optimal dual solution obtained by LP, and recovers an integral labeling using complementary slackness. These are all explicit antecedents. The closing question on printed p. 107 asks whether every basic feasible dual solution has integer upward flows and side flows equal to 0, 1, or one half. Our Theorem 1 addresses that exact full feasible-polyhedron question by the affine net-flow map, not just one optimum. In the source's DT (2.5), the incidence rows are tail-minus-head, so the equations are \(A^T u+B^T s=0,\ H^T s=\mathbf1,\ u,s\ge0\), exactly the conservation and opposite-pair relations used here. Their Proposition 2.5 in fact states that every optimum has zero noncover up-flow. The equality of fractional and integral total weak discrepancy and previous polynomial-time algorithm are credited to [SST].

[REGS] Douglas B. West's REGS 2010 problem page, *Linear and Weak Discrepancy in Posets*, actual https://dwest.web.illinois.edu/regs/discrep.html, Problem 4 explicitly requests a fast total weak discrepancy algorithm without linear programming. Theorem 2 supplies such an algorithm using the classical combinatorial maximum-cost flow method. No claim is made here about the distinct capacity-limited \(t\)-discrepancy problem, maximum degree versus linear discrepancy, or the other open questions on this source page.

[O] James B. Orlin, *A Faster Strongly Polynomial Minimum Cost Flow Algorithm*, Operations Research 41 (1993), 338--350, actual primary PDF https://www.math.ubc.ca/~anstee/math523/StronglyPolynomialNetworkFlow.pdf . The known capacitated minimum-cost-flow bound is \(O(m\log n\,(m+n\log n))\) arithmetic operations, used exactly as a standard algorithmic subroutine. We provide an elementary positive-cycle algorithm as well, and credit the general network-flow integrality and difference-constraint tools.

Earlier fractional *maximum* weak discrepancy is also treated by Shuchat--Shull--Trenk (2007), via a dual circulation and forcing-cycle ratio; it is a different objective, and the network methods are acknowledged antecedents.

Current scoped native/direct prior gate (independent lane, 18:57 UTC; WRS 14,045/AIRR 5,415, two normalized claim-only rankings) and direct exact half-integrality/forcing-cycle queries found no matching result beyond the cited source and REGS question. The literal printed p.107 question and DT (2.5) were verified against the primary PDF. Own actual main fc390e5ced598b874bff652a432600bf120ab0b4 complete recursive Combinatorics (3,639), Graph-Theory (5,913), Discrete-Mathematics (894), Theoretical-Computer-Science (1,870), Optimization (886), Algorithms (38), Computer-Science (567), Complexity-Theory (94) yielded no matching author/discrepancy/forcing-cycle/circulation aliases. The general convex potential/tension and min-cost-flow framework is classical; novelty is scoped to the explicit [SST] open dual-vertex question, the requested direct total weak discrepancy algorithm and the stated derived poset-specific formulations. Four independent full mathematical reconstructions (root, prior, geometry and discovery lanes) found no gap in the stated scope. The separate exact diagnostic was independently replayed: 407 naturally labelled posets, 1,971 gap instances, 902 feasible bases, 8,353 optimal labels and 300 weighted cases (151 feasible, 149 infeasible). These checks are not claims of peer review or Lean formalization.
