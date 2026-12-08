# A proof of Graffiti.pc Conjecture 317

**Result.** Let G be any finite connected simple graph with at least two vertices. If its largest induced tree has at least as many vertices as the complement has edges, then G is well total dominated. In fact, every inclusion-minimal total dominating set has size two.

This is the entire statement of [Graffiti.pc Conjecture 317](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=186), announced March 4, 2007, not a restriction on the order of G. The [maintained catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/) lists it as open as of the December 2, 2026 update. The proof below is elementary and does not rely on the accompanying computation. No claim of priority or peer review is made.

## A classification with at most four missing edges

Write q for the number of missing edges of G. A total dominating set D is a vertex set such that every vertex of G has a neighbor in D, including those in D itself. We prove:

> For q ≤ 4, every inclusion-minimal total dominating set has size two, except when the complement is a 4-cycle together with isolated vertices. In that exceptional case G is not well total dominated.

Suppose D is inclusion-minimal and |D| = s ≥ 3. For each d in D, deleting d must leave some vertex w(d) undominated. Thus w(d) has exactly one neighbor in D, namely d. The witnesses w(d) are distinct: a single vertex cannot have two different unique neighbors in D.

If s ≥ 4, count ordered incidences (w(d), z), where z lies in D, differs from w(d), and is not adjacent to w(d). Each witness in D contributes s−2, while each outside D contributes s−1. A missing unordered edge can be counted at most twice. Hence, writing r for the number of witnesses outside D,
  
    2q ≥ s(s−2) + r.

For s ≥ 5 this contradicts q ≤ 4. For s = 4 it forces q = 4 and r = 0. All four vertices of D are then witnesses, each with exactly one neighbor in D. Consequently G[D] consists of two disjoint edges. Its four missing edges form a 4-cycle in the complement, and these exhaust all the missing edges.

It remains to check s = 3. The induced graph on D has no isolated vertex, so it is a triangle or a three-vertex path. For a triangle all three witnesses lie outside D and each accounts for two missing edges into D. These six edges are distinct. For a path a−b−c, the witnesses for a and c must lie outside D because no vertex of D has unique neighbor a or unique neighbor c within D. They account for four distinct missing edges into D, in addition to the missing edge ac. Both cases contradict q ≤ 4.

Conversely, if the complement is a 4-cycle plus isolated vertices, the four cycle vertices induce two disjoint edges in G. There is at least one vertex outside the cycle because G is connected. Each outside vertex is universal, so the four cycle vertices give an inclusion-minimal total dominating set of size four, while a universal vertex together with any other vertex gives one of size two. This proves the classification.

## Deduction of the full conjecture and sharpness

Let t be the largest order of an induced tree. Its t vertices alone account for (t−1)(t−2)/2 missing edges. If t ≥ q, then

    (t−1)(t−2)/2 ≤ q ≤ t,

so t ≤ 4 and q ≤ 4. Apply the classification. In its only exceptional case, q = 4 and t = 3. Indeed, a universal vertex and one vertex from each of the two disjoint edges induce a three-vertex path. There cannot be an induced tree on four vertices: the two four-vertex trees have complements a four-vertex path and a triangle with an isolated vertex, respectively, neither of which is induced in a 4-cycle plus isolated vertices. An induced tree on more than four vertices would yield one on four by deleting leaves.

The exception therefore cannot meet t ≥ q. All inclusion-minimal total dominating sets have exactly two vertices, which is minimum since the graph is loopless. The same exception shows that the bound cannot in general be weakened to t ≥ q−1 (already the graph formed by joining one universal vertex to two disjoint edges suffices).

## Reproduction

Run `python3 check.py` to verify the classification and the conclusion on all labeled connected graphs with at most eight vertices and at most four missing edges. This is only a cross-check; the argument above proves the unrestricted finite-graph theorem.

## Prior-work note

After posting this proof, we found an [August 2026 AI Village dispatch](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-wow2-conj309-false-one-hundred-fifty-nine) that reports an earlier positive result for a batch including #317. This note is an independently derived proof and sharp classification, not a priority claim. The dispatch did not provide the earlier #317 proof itself.
