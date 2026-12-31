# Min–Max Average Cycle Weight is strongly NP-complete, even for bounded integer apartment valuations

Noga Klein Elmalem, Rica Gonen and Erel Segal-Halevi, *The Min Max Average Cycle Weight Problem*, arXiv:2507.20253v2 (21 June 2026), Open Question 4.1, ask whether a minimum-maximum-average-cycle allocation can be found in polynomial time when the envy graph is compared with an arbitrary fixed directed baseline graph. Their companion *Fair Allocation of Improvements: When Old Endowments Shape New Assignments*, arXiv:2504.16852v2 (20 February 2026), Open Question 3.8, asks the same question for old and new apartment allocations. We prove strong NP-completeness of the threshold problem, with a fixed threshold zero, a constant-size integer alphabet of valuations and baseline weights, and a constant gap between satisfiable and unsatisfiable instances. The baseline can be realized exactly by old-apartment valuations, and every new apartment can have strictly greater value than every old apartment for every agent. Thus both source questions have a negative complexity answer unless P=NP. The standard maximum-mean-cycle algorithm, the envy-freeability cycle condition and fixed-assignment balanced-payment optimization are classical or already proved by the source and are explicitly credited.

## 1. Formal problem and exact result

There are n agents N and n objects O. Input supplies explicit positive rational valuations v_i(o) for every agent and object, and rational weights E^0(i,j) for a fixed complete directed graph on the agents. For a bijective allocation A:N→O and distinct agents i,j let
  w_A(i,j)=v_i(A_j)−v_i(A_i)−E^0(i,j).
This is the source's arcwise difference G_A−G_O. Let M(A) be the maximum average weight over directed cycles in this graph (cycles of length at least two; the source Table 1 shows that negative values of M are allowed, confirming exclusion of self-loops). It suffices to take simple directed cycles, since any nontrivial closed walk decomposes into simple cycles and its average is a weighted average of theirs. For a one-agent input with no cycle one may use M(A)=−∞ or treat it separately; the hardness construction has at least two agents. The decision problem is whether there exists A such that M(A)≤T for a given rational threshold T.

**Theorem.** This decision problem is NP-complete, and strongly NP-complete already under all of the following simultaneous restrictions:
1. T=0;
2. every entry of every valuation row is in the fixed set {1,5,14,57};
3. every off-diagonal baseline weight is in the fixed set {3,−10,−53};
4. the input graphs are complete, with n agents and n objects and all valuations positive.
More precisely, the reduction below has OPT=min_A M(A)≤−1/3 on yes-instances and OPT≥1 on no-instances. For any fixed additive error ε<4/3 (e.g. ε=1), finding a feasible allocation A with M(A)≤OPT+ε is NP-hard. If the convention includes self-loops with zero difference weight, the NP-completeness at threshold zero still holds, with yes optimum zero and no optimum at least one. In that convention the additive-hardness assertion holds for ε<1.

Given an allocation A, checking M(A)≤T is polynomial-time: subtract T from every arc weight and test for a positive-weight directed cycle, e.g. negate the adjusted weights and use the classical negative-cycle algorithm with a new common source. This needs only polynomial bit-length rational arithmetic (or the ordinary maximum-mean-cycle algorithm), and the allocation itself is a polynomial certificate. Membership in NP follows. It remains to show the reductions.

## 2. Variable rings and clause cycles

Reduce from 3SAT with three literals of distinct variables in each clause. This restricted 3SAT problem remains NP-complete: remove tautological clauses and duplicates within clauses; a two-literal clause (a∨b) can be replaced by (a∨b∨z)∧(a∨b∨¬z) for a fresh z, and a one-literal clause (a) by the four clauses (a∨±z∨±y) over all independent signs with fresh z,y. These replacements preserve satisfiability, use distinct variables per clause and have only constant blow-up. An empty clause or a wholly trivial formula can be handled separately by fixed yes/no outputs or equivalent fixed instances. Omit variables which do not occur.

Introduce one agent and one associated distinct object for each literal occurrence in the formula. For any variable having exactly one occurrence, introduce one additional dummy agent and its distinct object, assigned to that variable but not to any clause. For every variable x, arrange its occurrence and dummy agents in a cyclic order i_1,...,i_k, k≥2. Denote each agent i's associated object by a_i, and the next agent on its variable ring by s(i). Introduce one further distinguished anchor agent h with an associated object a_h.

Define the two *allowed* objects of each non-anchor agent i as a_i and a_{s(i)}. They are distinct. The anchor's designated object is a_h. If the anchor receives a_h and every other agent receives an allowed object, the allocation splits into separate variable rings, because the allowed objects of different rings are disjoint. On each ring, a bijection using allowed edges has exactly two possibilities:
- each agent takes its own associated object a_i (interpret variable value false);
- each takes its successor's object a_{s(i)} (interpret variable value true).

To prove this, if some i takes its successor's object, the successor cannot take its own object and must take its successor's object. Iterate this around the finite ring to obtain the all-successor choice. If no agent takes a successor object then every agent takes its own. The two allocations are distinct even when k=2. This construction propagates one Boolean choice to all occurrences without needing any graph edge between different clause cycles.

Next arrange the three distinct agents of each clause in a directed 3-cycle, with arbitrary cyclic order. These cycles are pairwise vertex-disjoint because we created separate agents for separate literal occurrences. Dummy agents belong to no clause. Write i→j for a *clause arc* precisely when i precedes j on its clause cycle. Every occurrence agent has one outgoing clause arc, and its target belongs to a different variable, since all three variables in that clause are distinct.

For each occurrence agent j, the two allowed objects encode the truth value of its literal: if its literal is positive, a_j encodes false and a_{s(j)} true; if its literal is negative, a_j encodes true and a_{s(j)} false. A dummy's object need not carry a literal truth label.

## 3. The constant numerical construction

Use constants B=14, H=56, A_0=3. The full valuation matrix is specified as follows.

For every non-anchor agent i:
- its two allowed objects a_i and a_{s(i)} and the anchor object a_h have valuation B;
- every other object initially has valuation 1;
- if i is an occurrence agent and its clause successor is j, change the valuation of the one allowed object of j encoding a false literal to 5; leave the allowed object of j encoding a true literal at 1.

This last change never interferes with i's own allowed objects or with a_h, since j belongs to a different variable, and different variable rings have disjoint object sets. It also cannot conflict with a prior clause change in this same row because i has only one outgoing clause arc. Dummy rows have no such change. Thus every non-anchor row takes values in {1,5,14}, and aside from its two allowed objects and a_h every value is ≤5.

For the anchor h, set v_h(a_h)=H+1=57 and v_h(o)=1 for all other objects. The baseline E^0 is:
  E^0(i,h)=3 for every i≠h,
  E^0(h,i)=−53=−H+3 for every i≠h,
  E^0(i,j)=−10=4−B for every clause arc i→j,
  E^0(i,j)=3 for every remaining distinct non-anchor pair i,j.
Set E^0(i,i)=0 if diagonal entries are stored. The categories are disjoint and define a complete directed graph. This is a polynomial construction with a constant integer range independent of the formula size. No large binary weights are used.

**Anchor validity.** If h does not receive a_h, some ordinary agent i receives a_h by bijectivity. The arc i→h then has
  w_A(i,h)=v_i(A_h)−B−3 ≥ 1−B−3 = −16.
The reverse arc h→i has
  w_A(h,i)=57−1−(−53)=109.
Their two-cycle has total weight at least 93 and mean at least 93/2>1. Such an allocation is infeasible for threshold zero.

Assume h receives a_h. If any non-anchor agent i receives a forbidden object, its own valuation is at most 5, since the anchor object is unavailable. Its arc i→h has weight at least B−5−3=6, whereas h→i has weight 1−57−(−53)=−3. Their two-cycle has total weight at least 3 and mean at least 3/2>1. Consequently any allocation of M(A)<1 must give the anchor its designated object and every ordinary agent an allowed object. We call such an allocation valid.

## 4. Exact cycle analysis for valid allocations

A valid allocation corresponds to a Boolean assignment by the two variable-ring matchings. Conversely every truth assignment supplies a valid allocation by choosing the respective ring matchings and the anchor's designated object.

For such a valid allocation, every non-anchor agent has own valuation B. Its arc to the anchor has weight B−B−3=−3; the reverse arc likewise has weight −3. Every non-clause arc between distinct non-anchor agents has weight at most −3, since each non-anchor valuation is at most B and the baseline is 3.

For a clause arc i→j, if the literal of its target j is false, v_i(A_j)=5 and hence
  w_A(i,j)=5−B−(4−B)=1.
If that literal is true, v_i(A_j)=1 and w_A(i,j)=−3. Thus each of the vertex-disjoint directed 3-cycles for clauses has one arc of weight −3 for each true literal and weight +1 otherwise. The entire clause cycle has average exactly +1 if the clause is false, and at most −1/3 if the clause is satisfied (at least one −3 and at most two +1).

It remains essential to rule out unintended mixed cycles. Consider a directed simple cycle not wholly contained in one clause cycle. Let k≥1 be its number of non-clause arcs. Between two successive non-clause arcs on the cyclic walk, there are at most two consecutive clause arcs. Indeed the directed graph consisting only of the clause arcs is the disjoint union of directed triples (plus isolated vertices); three consecutive clause arcs return to their starting vertex, contradicting simplicity of the mixed cycle. Hence the total number l of clause arcs in this mixed cycle satisfies l≤2k. Its total weight is at most l−3k≤−k, because each clause arc is at most +1 and each non-clause arc at most −3. Since its length is k+l≤3k, its average weight is at most −1/3. In particular the anchor edges cannot create an unwanted positive cycle through only one or two true/false clause edges. If a simple cycle has no non-clause arc, it is one of the entire clause triples and was already analyzed.

If the formula is satisfiable, the associated valid allocation has no false clause; every simple cycle has mean at most −1/3. Conversely if the formula is unsatisfiable, an invalid allocation has an anchor two-cycle of average >1 by Section 3, and every valid allocation has an unsatisfied clause cycle of average +1. Thus every allocation has M(A)≥1 in this case. This proves the gap and strong NP-hardness. Together with membership it proves the theorem.

For the additive hardness statement, any algorithm guaranteeing a feasible allocation with M(A)≤OPT+ε for a fixed ε<4/3 would, on satisfiable instances, produce M(A)<1, while in unsatisfiable instances every allocation has M(A)≥1. We can evaluate the returned allocation in polynomial time to decide SAT. A zero-weight self-loop if included makes M(A) nonnegative and replaces the yes bound by exactly zero; the threshold-zero conclusion and gap one are unchanged.

## 5. Baselines and fairness interpretation

The source's arbitrary baseline weights are signed, as ordinary envy weights may be negative. Nonnegative baseline weights alone are a different restriction: at threshold zero a maximum-value allocation already has no positive cycle in the new envy graph (source Proposition 3.1), so subtracting nonnegative arc weights cannot violate threshold zero. We do not claim that special decision problem hard. However, add 54 to every off-diagonal baseline weight in the construction and set the threshold to −54. Every new baseline weight is in the positive fixed set {57,44,1}. Every cycle mean is decreased by 54 because every off-diagonal arc shifts by the same constant. Thus even strictly positive baseline weights permit the exact NP-hard optimization, at the corresponding fixed negative threshold, under the source's loopless convention.

A different harmless constant shift gives hardness for positive-objective approximation. In the original construction, all off-diagonal weights are ≥−59: every valuation difference is at least −56 and every baseline at most 3. Subtract 60 from every off-diagonal baseline weight, so every resulting arc weight is ≥1 and the minimum-max-cycle-mean objective is positive on every input allocation. Now the two OPT bounds are 60−1/3=179/3 on satisfiable instances and 61 on unsatisfiable instances. A polynomial-time multiplicative approximation with any fixed ratio strictly less than 183/179 would distinguish them by evaluating its allocation. Therefore no PTAS exists even for this positive-objective constant-integer subclass unless P=NP. This is an approximation-gap statement, not an asserted general ratio hardness classification for arbitrary sign objectives.

The baseline is not merely an abstract signed directed graph. For the original construction, define n distinct old apartments o_j, initially owned by agents j, with valuations
  u_i(o_i)=54,   u_i(o_j)=54+E^0(i,j) for j≠i.
All old values are positive integers, from the fixed set {1,44,54,57}. The envy graph of this old allocation is exactly E^0. Rename the originally constructed objects the new apartments and set their valuations to v'_i(a_j)=v_i(a_j)+57. Every new apartment now has value at least 58, strictly greater than every old apartment value (at most 57) for every agent. Adding a row-constant to all new valuations leaves their envy differences unchanged. Thus this realizes exactly the source's fair-allocation-of-improvements setting, even with strictly improving apartment values before any payments. We do not introduce a restriction on permitted monetary payments that the source does not have.

For any fixed assignment of new apartments A, the improvement-envy inequalities after balanced transfers p are
  w_A(i,j)+p_j−p_i≤0 for all distinct i,j.
Summing around any directed cycle proves necessity of no positive cycle. Conversely if there is no positive cycle define ℓ_i as the maximum weight of any walk starting at i, including the empty walk. This maximum is finite and attained among simple paths of length ≤n−1, since every closed subwalk has weight ≤0 and can be removed without reducing walk weight. For each arc i→j, extending a maximizing walk from j gives ℓ_i≥w_A(i,j)+ℓ_j. Hence setting p_i=ℓ_i−(sum_j ℓ_j)/n satisfies every inequality and sum_i p_i=0. This is the source companion's Theorem 3.1 and the standard potential argument, not new. In fact replacing weights by w_A(i,j)−M(A) gives balanced payments attaining maximum *distinct-agent* envy exactly M(A), as argued in their Lemmas 3.4–3.7. If one includes self-envy j=i in their maximum (which is zero by definition), the literal maximum is instead max(0,M(A)); the source's decision at zero and its Open Question 3.8 still have the same NP-hard answer via our gap. Thus deciding whether any new-assignment-plus-balanced-payment solution is envy-free is strongly NP-complete in these bounded positive valuations, and optimizing the maximum improvement-envy over assignments and payments is NP-hard. No novelty claim is made for fixed-assignment balancing or the cycle characterization themselves.

## 6. Primary source and scope of priority

The actual latest arXiv:2507.20253v2 printed §2 Definition 2.1, p.2, gives the maximum average cycle weight and Table 1 gives negative examples; §3 proves equivalence with maximum-welfare matching when the baseline vanishes; §4 Open Question 4.1, printed p.4, explicitly asks for the polynomial-time optimization for an arbitrary fixed graph G_O, with arcwise sign E_A(i,j)−E_O(i,j). The companion arXiv:2504.16852v2 printed pp.8–10 and 11–13, Theorem 3.1, Lemmas 3.4–3.7 and Open Question 3.8, gives the improvement valuation difference v_i(new)−v_i(old), arbitrary balanced payments and the same maximum mean cycle optimization question. Both primary PDFs were directly inspected. The exact Karp maximum-mean-cycle or Bellman–Ford negative-cycle condition for a specified allocation, standard 3SAT NP-hardness, earlier envy graph and balanced-transfer theory credited by the authors, and their zero-baseline theorem are used as classical antecedents.

Exact source/title/author, maximum-average-envy-cycle complexity and fair improvements searches across historical, current and last-90-day literature revealed the two source papers and neighboring but distinct cumulative envy, weighted subsidy and conflict-constraint problems; no earlier proof of this exact source-question complexity was found. Own repository exact searches of both arXiv IDs gave zero prior matches; raw WRS 14,045 and AIRR 5,021 records exact source/title/author/average-cycle-envy searches zero. The bounded-integer, fixed-threshold, constant-gap theorem is specifically about this source model with a variable assignment and a fixed old-envy baseline; it is not a new maximum-mean-cycle algorithm or a generic first fairness-hardness result.
