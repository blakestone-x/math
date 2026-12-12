# Derangement limits and extremal graph theory

**Big Math Research · 12 December 2026 · public checkpoint**

The seven manuscripts below are AI-assisted proposals for external review. The links in the first column open typeset papers. The source links include the editable statements, proofs, references and verification instructions. The proofs use mathematical arguments for arbitrary sizes. None is claimed as a proof-assistant formalization.

| Paper | Claim and scope | Source and checks |
|---|---|---|
| [Every limiting derangement proportion](../Derangement-limits/proof.pdf) | Every real number in $[0,1]$ is attainable by a permutation class, even at one fixed algebraic exponential growth rate. | [Proof](../Derangement-limits/README.md) · [Python](../Derangement-limits/check_derangement_limits.py) |
| [Graffiti.pc 302](../graffiti-pc-302/proof.pdf) | False. The first graph of the family requires eight vertices for total domination against a proposed bound of seven. The supremum of the ratio is two. | [Proof](../graffiti-pc-302/README.md) · [Python](../graffiti-pc-302/verify.py) |
| [Graffiti.pc 412d](../graffiti-pc-412d/proof.pdf) | True for all finite bipartite graphs without isolated vertices. Subdividing every edge of a nontrivial tree once gives equality. | [Proof](../graffiti-pc-412d/README.md) · [Python](../graffiti-pc-412d/verify.py) |
| [Graffiti.pc 304 and 305](../graffiti-pc-304-305/proof.pdf) | Both hold whenever the complement has an edge. The paper handles empty maxima separately and classifies all exceptions to rounding down in 305. | [Proof](../graffiti-pc-304-305/README.md) · [Python](../graffiti-pc-304-305/verify.py) |
| [Bicyclic facet minimum](../Bicyclic-minimum/proof.pdf) | The unique minimizing graph for $n\ge5$ vertices and $n+1$ edges is the balanced theta with same-parity paths. A two-candidate rule handles any number of parallel paths with trees attached. | [Proof](../Bicyclic-minimum/README.md) · [Labels](../Bicyclic-minimum/direct_bicyclic.cpp) · [Paths](../Bicyclic-minimum/check_paths.py) |
| [Series-parallel facet maximum](../Series-parallel-facets/proof.pdf) | All orders and all equality cases for graphs with no $K_4$ minor. The values are $6^k$ at $2k+1$ vertices and $2\cdot6^{k-1}$ at $2k$. | [Proof](../Series-parallel-facets/README.md) · [Python](../Series-parallel-facets/check.py) |
| [Periods of the scaled Kurkov diagonal](../A402435/proof.pdf) | With $a$ given by A386381, the least period of $a(2m+2)/4^m$ modulo $2^h$ is $2^{\max(2,h)}$ for every $h\ge1$. | [Proof](../A402435/README.md) · [Lifting](../A402435/verify.py) · [Independent check](../A402435/independent_check.py) |

## The principal question

On [page 18 of Vatter's survey](https://dmtcs.episciences.org/en/articles/17543/download#page=18), the paragraph following Question 4.3 asks which limiting fractions of fixed-point-free permutations can occur. Page 32 credits Wenlin Zhang and Haobo Ma with a sequence of fractions approaching one. Our construction gives the full interval. It leaves the separate characterization of which classes have convergent proportions open.

A long permutation built from bounded direct-sum blocks has bounded displacement. Moving its values up by a sufficiently large amount removes every fixed point. A smaller shift usually leaves a fixed point because a specified decreasing block almost surely appears. Independently selectable letters let us tune the limiting shift distribution. The overlap proof compares both the length distribution and the normalizing factor. Keeping the growth rate fixed requires a second branch whose members almost always have fixed points.

**What to check first.** Sections 4 and 5 show why duplicate representations do not distort the ratio and why every target strictly below one has a convergent generating series at the required evaluation point. Section 7 gives decidable membership for computable targets and a separate, finitely based construction for every rational target.

## Verification and corrections

- Independent review of the derangement proof checked pattern closure, the antichain, the two branch counts, overlap of successive choices and both endpoints. Exact tests verify the numerical estimates at block bound 4096, construct 510 additional permutations, check a small model through length 11 and test all three finite forbidden lists through length seven.
- For 302 the checker covers $4\le k\le12$ and exhausts the minimum total dominating set size on 22 vertices. A previously withdrawn attempt had used a spectral parameter. The proof here uses local independence. For 412d the direct check covers 53,509 connected labeled bipartite instances, with 643 equalities. For 304 and 305 all 27,474 connected labeled graphs of orders three through six were checked, including complete graphs as separate cases. The [curator's list](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/) credits a prior pending proof of 304 to Ji Qa.
- The minimum proof credits the earlier centered-binomial transfer. Direct labeling through order nine and 147,104 path multisets with bridge budgets agree. The earlier bicyclic maximum and the fixed-order minimum with unrestricted edge count are different optimizations.
- The series-parallel test checks all 320 eligible isomorphism types through order seven and path estimates through length 200. A draft bound on every nontriangle block was too strong. The five-cycle has 30 facets. The corrected argument needs the stronger bound only for even-order blocks, one of which must occur at even total order. Braun and Bruegge's unrestricted maximum and windmill conjectures remain outside this proof.
- The [current OEIS record](https://github.com/oeis/oeisdata/blob/main/seq/A402/A402435.seq) credits Angel Miranda for the valuation theorem. An older indexed version still called it a conjecture. Section 5 studies the separate least-period problem posed here. Independent coefficient extraction caught an early first-lag error. The corrected recurrence passes exact comparisons, the complete modulo-16 table and tests from the triangle through index 1,026. The lifting proof establishes all precisions.

No search establishes exclusive priority. No external submission or curator acceptance is implied.

## Next research question

Can a proper finitely based permutation class with a rational counting generating function have a transcendental limiting derangement proportion? The arbitrary-real construction allows infinite bases. The rational construction is finitely based. Countability rules out realizing the full interval with finite bases, but it does not settle the transcendental case.
