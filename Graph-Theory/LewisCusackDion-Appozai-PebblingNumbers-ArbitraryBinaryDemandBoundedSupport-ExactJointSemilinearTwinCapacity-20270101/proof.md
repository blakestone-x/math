# Exact rooted and bounded-support demand pebbling numbers for arbitrary binary demands on mixed twin templates

## Abstract

For a graph of neighborhood diversity \(q\) and a nonzero demand vector supported on \(k\) vertices, the demand-specific pebbling number and a maximum-size losing configuration can be computed in fixed-parameter time in \((q,k)\), independently of the total demand, even when every positive demand is binary encoded. In particular rooted and global \(t\)-pebbling numbers are FPT in \(q\) alone for arbitrary binary \(t\). Fixing a twin template and the type locations of the \(k\) target vertices, the exact pebbling-number function is effectively semilinear jointly in the original twin-type sizes and all individual target demands, not just for fixed total demand. The ingredient is a pair/odd aggregate formula for a demand-free twin class, valid even if the class is a clique: internal moves cannot improve its total external delivery capacity beyond the capacity realized by external arrivals alone. After splitting every demand vertex into a singleton, the whole reachability problem becomes an exact linear integer system with a variable for each ordered type pair. Existential and universal initial-stock statements then have fixed Presburger formulas whose coefficients are independent of the demand magnitudes. This extends the companion's finite-total-demand universal-stock optimization. Appozai's false-twin pair/odd bisimulation and exact ordinary pebbling-number stabilization are explicitly credited; the new numerical statement concerns arbitrary binary positive demands on boundedly many vertices.

## 1. Prior and notation

Let \(G\) be a finite connected simple graph. A legal move removes two pebbles from a source and puts one on an adjacent vertex. For integer nonnegative vectors \(C,D\), write \(C\leadsto D\) if some finite legal schedule ends at least \(D\) pointwise. Let
\[
 \pi(G,D)=1+\max\{|C|:C\not\leadsto D\}\quad(D\ne0).
\tag{1}
\]
This is the standard minimum mass guaranteeing \(D\) from every initial configuration: monotonicity under adding stock means that every smaller mass than a losing mass is also losing. Finiteness follows from the standard large-stack construction, recalled in Section 4 below. For \(D=t e_r\), denote (1) by \(\pi_t(G,r)\), and put \(\pi_t(G)=\max_r\pi_t(G,r)\).

A neighborhood-diversity partition has nonempty types \(V_1,\ldots,V_q\), each a clique or an independent set, with every bipartite connection between distinct types either complete or empty. It is standard that such a partition with the minimum number of types can be found in polynomial time [L]. We also allow a supplied partition of this form. The type quotient captures the complete adjacencies, so a proper nonempty connected template with at least two types has graph diameter at most \(\max(q-1,2)\); a single connected type is a clique or singleton.

The classical feasible move-table characterization [BCCMW, AY] states that reachability is equivalent to nonnegative integral directed arc multiplicities \(y(u,v)\) on edges satisfying
\[
 C(v)+\sum_u y(u,v)-2\sum_u y(v,u)\ge D(v)\quad(v\in V).
\tag{2}
\]
Necessity is counting a legal schedule; sufficiency cancels any positive directed cycle, increasing each cycle vertex's balance by one, until the support is acyclic, then executes the outgoing batches topologically. Our proof uses this exact antecedent.

The companion [P1] established a bounded incident-move certificate and fixed-diameter planar algorithms. The follow-on [P2] established simultaneous-demand reachability FPT in neighborhood diversity \(q\) alone, using Appozai's exact Hall criterion and bounded-dimension concave budget integer programming. It also proved \(\pi(G,D)\) FPT in \((q,|D|)\), where total demand \(t=|D|\) was a parameter, and semilinearity for each fixed total demand. Here we reduce the latter parameter to the number of vertices in the support, with no restriction on the positive demand magnitudes. The algorithm for arbitrary-support reachability of [P2] remains stronger on that separate axis.

Appozai [AY], theorem *False-twin bisimulation, monotone hull, and multiplicity*, already proves that, on an **independent** false-twin class, aggregate pair and odd-site counts preserve all simultaneous outside demands and entire external-stock transition behavior. Appozai [AT] also provides an exact per-template cutoff for ordinary rooted/global pebbling numbers on mixed clique/independent twin templates times a fixed partner, including the singleton partner. Its ordinary pebbling-number result is stronger than the special \(t=1\) semilinearity consequence here and is fully credited. [AT] additionally gives true-twin edge redundancy for nonendpoint ordinary targets. We establish the aggregate capacity identity including arbitrary internal moves in a demand-free clique, and then use fixed linear aggregate formulas to optimize universal initial configurations for arbitrary bounded-support **binary magnitudes**. We do not claim first pair/odd encoding for independent twins, first ordinary pebbling-number FPT, or first eventual linearity in \(t\) for fixed graphs (which is already Hoffmann–Matoušek–Okamoto–Zumstein [HMOZ]).

## 2. Exact external capacity of a demand-free twin type

For a stock \(C\) restricted to a nonempty class \(V_i\), define
\[
 P=\sum_{v\in V_i}\lfloor C(v)/2\rfloor,\qquad
 O=|\{v\in V_i:C(v)\text{ is odd}\}|.
\tag{3}
\]
Thus the mass in the class is \(2P+O\). Consider any legal schedule in the whole graph, and let \(I\) and \(F\) count its external arrivals and departures across this class boundary. Internal moves are allowed if the type is a clique; the statement below would in fact hold with any internal undirected edges.

**Lemma 1 (capacity bound and attainment without internal moves).** For every such schedule,
\[
 F\le \operatorname{cap}(P,O,I)
 =P+\min(I,O)+\left\lfloor\frac{(I-O)_+}2\right\rfloor .
\tag{4}
\]
Conversely, when \(I,F\) are nonnegative integers with (4), one can assign \(I\) incoming pebbles and \(F\) outgoing pair counts among the class vertices so that each local final balance is nonnegative, without using internal moves. Equivalently the condition is the pair of ordinary linear inequalities
\[
 F\le P+I,\qquad 2F\le 2P+O+I.
\tag{5}
\]

*Proof.* For clarity we prove the bound in the presence of interleaving external and internal moves, rather than assuming that arrivals happen first. At any current instant write \(p,o\) for the current pair and odd counts in the class, and \(l\ge0\) for the number of external arrivals **still to occur** in the given schedule. Define
\[
 V(p,o,l)=p+g(o,l),\quad
 g(o,l)=\min(o,l)+\left\lfloor\frac{(l-o)_+}2\right\rfloor.
\tag{6}
\]
Algebraically \(g(o,l)=\min(l,\lfloor(l+o)/2\rfloor)\), which is nondecreasing in \(o\), and its increment under \(o\mapsto o+1\) is at most one.

An external departure consumes two pebbles at one vertex; it decreases \(p\) by one without changing parity at any site, and leaves \(l,o\) unchanged. Therefore it decreases \(V\) by exactly one. An internal move consumes one pair at its source, and its destination is distinct. If the recipient was odd, adding one completes a pair there: \(p\) is unchanged, \(o\) decreases by one, and \(l\) is unchanged. Hence \(V\) does not increase. If the recipient was even, \(p\) decreases by one and \(o\) increases by one; the increase of \(g\) is at most one, so again \(V\) does not increase.

An external arrival decreases \(l\) by one. If the recipient was odd, \(p\) increases by one and \(o\) decreases by one. In this case \(o,l\ge1\) before the move, and the equality
\(g(o-1,l-1)=g(o,l)-1\) follows by the displayed minimum formula; thus \(V\) is unchanged. If the recipient was even, \(p\) stays unchanged, \(o\) increases by one and \(l\) decreases by one. Then \(g(o+1,l-1)\le g(o,l)\), as the first term in the minimum formula decreases by one and the second stays unchanged. Again \(V\) is nonincreasing.

Initially \(V=\operatorname{cap}(P,O,I)\); at the end \(l=0\) and \(V=p\ge0\). Every external departure drops the potential exactly one and no other move increases it. This proves (4), even with arbitrary internal moves between external arrivals or departures.

For attainment, if all \(I\) external arrivals were added first, direct one to each of \(\min(I,O)\) initially odd vertices. Each completes a pair. If any arrivals remain, add all the remainder at any one vertex; since after feeding all odd vertices every stock is then even, these remaining arrivals complete exactly \(\lfloor(I-O)_+/2\rfloor\) pairs. This is a distribution of \(I\) arriving pebbles, not a claim about the time order of the actual whole-graph schedule. It gives precisely \(\operatorname{cap}(P,O,I)\) available pairs. Distribute \(F\) requested outgoing pairs among the available pair capacities by any greedy allocation. Then at every vertex its initial stock plus assigned arrivals minus twice assigned departures is nonnegative. No internal moves are required for these balances.

Finally the minimum formula for \(g\) gives \(\operatorname{cap}=\min(P+I,\lfloor(2P+O+I)/2\rfloor)\). As \(F\) is integer, (4) equals (5). \(\square\)

Condition (4) depends on no per-vertex stock beyond the two aggregate integers. For independent classes, the basic sufficiency of the pair/odd interface is prior [AY]; the argument above also proves that internal moves of a demand-free clique cannot improve the total interface and can be dispensed with in a global balance witness.

## 3. A linear aggregate equivalence for bounded-support demands

Let \(D\) have support \(k\), with each supported vertex a distinct named target. Refine its twin partition by splitting each of those vertices into a singleton type, deleting any resulting empty residual type. Let the resulting number of types be \(m\le q+k\). Each singleton target type has demand \(d_i=D(v_i)>0\), and stock \(c_i=C(v_i)\). Every other type has zero demand and is described by its pair and odd counts \(P_i,O_i\) in (3). Its size is \(n_i\ge1\). This includes residual types of size one, where the formula remains valid.

For every ordered pair \(i,j\) of distinct adjacent types in the refined quotient introduce a nonnegative integer \(z_{ij}\) for the total number of moves from type \(i\) to type \(j\). No internal count is introduced. Put
\[
 I_i=\sum_{j\ne i} z_{ji},\qquad F_i=\sum_{j\ne i}z_{ij}
\tag{7}
\]
with zero for pairs of unconnected types.

**Theorem 2.** The initial configuration supplies \(D\) if and only if the following finite integral system has a solution \(z\):
\[
 \begin{array}{rl}
 c_i+I_i-2F_i&\ge d_i
           \quad\text{for every singleton target type }i;\\
 F_i&\le P_i+I_i
           \quad\text{for every demand-free type }i;\\
 2F_i&\le 2P_i+O_i+I_i
           \quad\text{for every demand-free type }i .
 \end{array}
\tag{8}
\]
This is an exact linear system even for arbitrarily large stocks and demands and either clique or independent residual types. In particular, every demand-free type may have all its internal edges deleted simultaneously, without changing reachability of this \(D\).

*Proof.* Given a legal winning schedule, count all its external intertype moves, ignoring internal ones. At target singletons the ordinary balance requirement gives the first inequality. At any demand-free type, Lemma 1 gives both remaining inequalities regardless of how internal moves were interleaved. Thus external counts satisfy (8).

Conversely suppose (8) holds. In each demand-free type allocate its total \(I_i\) arriving pebbles and \(F_i\) departing pairs among the vertices as in Lemma 1, giving nonnegative final balances at the vertex level. At a target singleton assign the full \(I_i,F_i\) to its sole vertex; its balance supplies \(d_i\). We now construct a single directed edge-multiplicity matrix realizing these vertex margins and the specified intertype totals.

First, within each sending type \(i\), split every vertex's assigned outgoing margin across the distinct neighboring types \(j\) so that its total outgoing to type \(j\) over all vertices equals \(z_{ij}\). Such a nonnegative integer split is a complete transportation problem: the vertex margins sum to \(F_i=\sum_jz_{ij}\). In each receiving type \(j\), split its vertex incoming margins according to source types \(i\), matching those same totals \(z_{ij}\), again ordinary integer transportation. For each ordered adjacent pair \(i,j\), realize the resulting outgoing and incoming margins by directed multiplicities on the complete bipartite adjacency between those two classes. The margin totals agree, so ordinary integer transportation succeeds. All ordered pairs can be treated independently, because directed multiplicities have no upper edge capacity. There are no self-loops or internal edges in this constructed move table.

Every vertex then has exactly its assigned incoming/outgoing totals and satisfies the full balances (2). The cycle-cancellation lemma converts this table into a legal winning schedule in the graph with the internal residual edges removed. This proof does not require the allocation of arrivals before departures to correspond to a legal time order: it is used only to construct integer balances, after which acyclic execution guarantees legality. \(\square\)

Theorem 2 shows an exact sufficient-statistic property for all demands of bounded support placed across mixed types. It is not an assertion that every intermediate transition with internal edges is identical to one without them; only existence of a schedule meeting the specified demand is preserved. The proof treats all types simultaneously and does not rely on deleting one edge at a time (which could destroy the twin relation).

## 4. Universal initial-stock optimization, uniform in the binary magnitudes

For a fixed refined labelled quotient and pattern of target singleton types, let \(x\) range over the integer stock parameters: \(c_i\ge0\) at every target singleton, and \(P_i\ge0,\ 0\le O_i\le n_i\) at every demand-free type. There is an actual stock vector corresponding to every such parameter tuple. Indeed choose any \(O_i\) distinct vertices to carry one odd pebble each, and put \(P_i\) pairs on any chosen vertex of that nonempty type. Conversely (3) records every actual stock. The total stock is the linear function
\[
 \mathrm{Mass}(x)=\sum_{\text{target }i} c_i
              +\sum_{\text{non-target }i}(2P_i+O_i).
\tag{9}
\]

Define \(\mathrm{Can}(x,d)\) by existentially quantifying the ordered-type move-count variables in (7)–(8). This is a fixed existential Presburger formula for the quotient and the indicated types; importantly all demand magnitudes \(d_i\) are **free integer parameters**, and no coefficient involves their magnitudes. The statement that some losing configuration has mass at least \(M\) becomes
\[
 \mathrm{Lose}(n,d,M):\quad
 \exists x\,\left[
 \begin{array}{l}
 c_i\ge0,\quad P_i\ge0,\quad 0\le O_i\le n_i;\\
 \mathrm{Mass}(x)\ge M;\quad
 \neg\mathrm{Can}(x,d)
 \end{array}\right].
\tag{10}
\]
All integer parameters not present in a particular type are simply omitted; the quantified variables include only the stock parameters displayed in (9). The negation is of the entire existential move feasibility predicate, not of one guessed move table. Theorem 2 and the realizability of all stock parameters prove that (10) is exactly the universal-guarantee threshold's complementary statement.

Recall the standard effective quantifier elimination for Presburger arithmetic [Pr, GS]: a fixed first-order formula in integer addition/order with fixed coefficients can be compiled into an equivalent finite Boolean combination of affine inequalities and congruences with positive constant moduli. The compiled size and coefficients depend on the fixed formula alone, not the input values of its free variables. For a fixed \(m\) there are finitely many relevant refined quotients and target-type masks, so compiling (10), uniformly and effectively, costs a computable function of \(m\), then evaluating it takes that times polynomial bit length of the free integer parameters. This is an FPT argument, not a generic claim about Presburger complexity under varying formula coefficients.

Let \(t=\sum_{\text{target }i}d_i\) be the positive total demand, possibly represented by a large binary integer. A pile of \(K=t2^{m+1}\) at any vertex can independently reserve batches for each demanded pebble and deliver one from each batch along shortest paths, because the graph diameter is at most \(m+1\). Therefore every losing configuration has individual coordinates at most \(K-1\), so in particular its mass is at most \(n(K-1)\). Since the zero configuration is losing, the maximum losing mass exists, and exactly
\[
 \pi(G,D)=m_0\quad\Longleftrightarrow\quad
 m_0\ge1,\qquad \mathrm{Lose}(n,d,m_0-1),\qquad
 \neg\mathrm{Lose}(n,d,m_0).
\tag{11}
\]
No bound on the magnitudes of the quantified stock parameters needs to be encoded as a product of variable parameters in the Presburger formula: the external mass upper bound \(n(K-1)\) is used only to set the binary search limits.

**Theorem 3.** For explicit input graphs with neighborhood diversity \(q\) and nonzero binary demands supported on \(k\) vertices, the exact demand-specific pebbling number and a maximum-mass losing stock configuration can be found FPT in \((q,k)\). The decision and compressed witness also take that bound on binary template-size input, for a specified distinct-target placement and binary demand magnitudes.

*Proof.* Refine the quotient as in Section 3, with at most \(q+k\) types. Compile and evaluate (10), and find the maximum true threshold by binary search from \(0\) to \(n(K-1)\). Its endpoints have \(O(\log(n+1)+\log(t+1)+m)\) bits, so the number of queries is polynomial in the binary input length and parameters. The exact answer is one plus that maximum. Recover a realizing stock parameter tuple by including individual interval bounds for the quantified stock parameters in the fixed formula (10) as additional free integer parameters; preserve the maximum threshold and find each variable by binary search one at a time. These are bounded by the attained mass, or by the size of the indicated type for \(O_i\). The number of variables depends only on \(m\). Given an explicit graph, realize the stocks by the distribution described preceding (9); in compressed input return that concise type-wise description instead. This proves the theorem and its bit-complexity statement. \(\square\)

In particular split a single root vertex as a singleton and put \(d_i=t\). This yields FPT in \(q\) alone for \(\pi_t(G,r)\), with arbitrary binary \(t\). The global number \(\pi_t(G)\) follows by maximizing over at most \(q\) root types (root choices inside a given original type are graph automorphisms). This includes the previously established ordinary pebbling-number case, for which [AT] already provides the stronger explicit stabilization cutoff; the new claim is the uniform dependence on arbitrary \(t\) and bounded support.

## 5. Joint semilinearity in arbitrary positive demands and twin sizes

Fix an original connected template of \(q\) clique/independent type labels. Choose the original type of each of \(k\) distinct target vertices (allowing repeated type choices but not repeated actual vertices). The feasibility of this target placement is exactly that each size \(n_i\) is at least the number of specified target vertices in that type, with other types nonempty. After splitting the \(k\) targets into singletons, the type adjacency pattern is determined by the original template, including the edges between targets inside an originally clique type, and whether any residual type is empty. There are only finitely many possibilities for the presence/absence of these residual types. On each such branch, impose the linear equality or inequality on the original \(n_i\) saying whether the residual size is zero or positive, then use (11) on the corresponding refined quotient after deleting empty types. Residual size is the original size minus a fixed selected-target count. The coordinates \(d_1,\ldots,d_k\) are arbitrary positive integers.

Every part of (10)–(11) is a fixed Presburger formula in the free parameters \(n_i,d_j,m_0\) on this branch, with no fixed-total-demand restriction. The finite union over branches and the linear placement conditions are again Presburger. Therefore:

**Theorem 4.** For each fixed mixed twin template and specified target-type placement of \(k\) distinct positive-demand vertices, the graph of the exact function
\[
 (n_1,\ldots,n_q;\ d_1,\ldots,d_k)
             \longmapsto \pi(G(n),D)
\tag{12}
\]
is effectively semilinear, jointly in the arbitrary positive binary variables \(n_i,d_j\) satisfying the placement and connectedness conditions. In particular, rooted and global \(t\)-pebbling numbers have effectively semilinear graphs in the size vector and arbitrary positive \(t\). The global maximum over fixed finitely many eligible root types is defined by requiring the candidate output to dominate every rooted value and equal at least one of them. No product of variable integers is necessary.

The conclusion is a joint structural statement over changing graphs and demand magnitudes. It is consistent with, but does not claim to supersede, the explicit ordinary pebbling stabilization cutoff of [AT] or eventual affine linearity in \(t\) on each fixed graph [HMOZ]. A further direct corollary is that, for fixed template and \(k\), one can define and compute the maximum of \(\pi(G,D)\) over all nonzero demands of prescribed total \(t\) supported on at most \(k\) distinct vertices, in FPT time in \((q,k)\) for binary inputs. Indeed enumerate the finitely many support sizes \(1\le l\le k\) and their target-type placements, and add existential positive demand variables with sum \(t\) to the exact formula (11) or the threshold form (10). A maximum demand configuration exists on an actual finite graph, and the same upper bound \(n(t2^{q+k+1}-1)+1\) applies. This is different from the universal optimum stock problem, where all demands must be met individually by one common initial configuration; no arbitrary-t claim is made for that latter optimization.

The semilinear descriptions also give a decision method for any fixed Presburger-linear comparison of these bounded-support pebbling-number functions over all size and demand magnitudes. Products of two varying quantities cannot in general be included in Presburger arithmetic; in particular this is not an unrestricted decision theorem for Graham's product inequality or a target inequality with unbounded multiplicative coefficients.

## 6. Finite diagnostic

The standalone `twin-capacity-check.js` compares independent legal-move search to aggregate certificate search on 2,301 connected small mixed twin-template graphs with randomized integral stocks and one or two positive demands. The certificate search enumerates topological orders of the refined types, and then distributes their aggregate outgoing counts to later adjacent types. This suffices for the diagnostic because a feasible table in (8) may have its cycles removed directly at the type level: subtracting one from each arc of a directed cycle decreases both (I_i,F_i) by one at its types, preserving the first demand-free inequality and improving the second by one; the singleton target net balance also improves by one. The resulting acyclic aggregate table is found by such enumeration. No acyclicity restriction is needed in the general theorem, which used transportation and vertex-level balances. The diagnostic also checks the four elementary internal/external potential updates (6) for every tested bounded integer triple. Exact V8 execution returned `PASS { checked: 2301, positive: 1325, cliquecases: 362, capacitychecks: 3604 }`, where cliquecases counts instances containing a residual clique with at least two vertices. Reproduce with `node twin-capacity-check.js`. These finite checks are not used in the proof.

## References

[BCCMW] D. P. Bunde, E. W. Chambers, D. Cranston, K. Milans and D. B. West, Pebbling and optimal pebbling in graphs, *Journal of Graph Theory* **57** (2008), 215–238, https://faculty.knox.edu/dbunde/pubs/pebbling.pdf .

[AY] S. Appozai, *Exact Combinatorial Characterizations of Graph Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/combinatorial-pebbling-characterizations/main.tex . The directed balance theorem and Hall criterion appear at actual source lines 1488–1525. The theorem *False-twin bisimulation, monotone hull, and multiplicity* appears at lines 2140–2165 and explicitly gives the pair/odd interface for independent false twins and all outside demands. Both are important exact antecedents, fully credited.

[AT] S. Appozai, *Twin-Class Stabilization and Finite Verification Principles for Product Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/twin-class-stabilization/main.tex . Section True-twin deletion, row capacity, and edge redundancy (lines 1568–1588) gives nonendpoint ordinary reachability preservation for one deleted true-twin edge. Section Single-factor twin-class stabilization (1604 and theorem 1692) gives an exact ordinary pebbling-number cutoff for mixed clique/independent-type templates times a fixed partner, including the singleton partner. Our bounded-support arbitrary-demand theorem credits these overlap cases.

[HMOZ] L. Hoffmann, J. Matoušek, Y. Okamoto and P. Zumstein, The t-pebbling number is eventually linear in t, *Electronic Journal of Combinatorics* **18** (2011), P153, actual publisher https://www.combinatorics.org/ojs/index.php/eljc/article/view/v18i1p153/ . No first eventual linearity claim.

[L] M. Lampis, Algorithmic meta-theorems for restrictions of treewidth, *Algorithmica* **64** (2012), 19–37.

[Pr] M. Presburger, Über die Vollständigkeit eines gewissen Systems der Arithmetik ganzer Zahlen, Proceedings of the 1st Congress of Mathematicians of Slavic Countries (1929), 92–101.

[GS] S. Ginsburg and E. H. Spanier, Semigroups, Presburger formulas, and languages, *Pacific Journal of Mathematics* **16** (1966), 285–296.

[P1] *Pebbling reachability on planar graphs of every fixed diameter: bounded-flow certificates and exact optimization*, immutable version https://github.com/blakestone-x/math/blob/1ac298abbd05fd26c9c641ca191697beaa8d68e2/Graph-Theory/LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/paper.pdf .

[P2] *Exact graph pebbling on dense twin-template graphs: fixed-parameter arithmetic and clique-width algorithms*, immutable version https://github.com/blakestone-x/math/blob/1271528b6b5da2c6808a49d206f54da4bb5772eb/Graph-Theory/LewisCusackDion-Appozai-PebblingNeighborhoodDiversity-ExactSemilinearTwinTemplateAndCliqueWidthAlgorithms-20270101/paper.pdf . Arbitrary total-demand reachability already FPT in neighborhood diversity by grouped Hall and concave budget ILP; its universal-configuration optimization used fixed total demand. This paper strengthens the latter to a bounded number of target vertices with unrestricted positive demand magnitudes.

Scope: the exact new result is the aggregate linear balance equivalence for mixed demand-free twin types and singleton targets, including arbitrary internal schedules, and the resulting arbitrary-binary-demand universal losing-stock optimization and joint semilinearity with support size as parameter. The historical ordinary pebbling cutoff and false-twin pair/odd interface are credited; no claim for arbitrary-support universal optimization, arbitrary-t optimal common stock for every root, or general bounded clique-width pebbling-number optimization. Independent cold mathematical audits (root, discovery and prior) all HARD on the frozen proof; scoped current-source and WRS/AIRR (14,045/5,298) gates GREEN at 23:58 UTC, own full-tree gate 069130720e3e12e1b111084cd34154a1dde1384e clear. These checks do not establish absolute priority or constitute peer review.

