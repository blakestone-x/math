# Prior work and novelty assessment

**26 December 2026.** The assessment is provisional. The [earlier comparison](../PRIOR.md) gives the graph literature in more detail. The [manuscript bibliography](context.tex) identifies the sources used in this step.

## Directed edges, vertex hits and the deficit

Breen, Kempton, Knudson and Shumway [distinguish the vertex quantities](https://doi.org/10.1016/j.laa.2026.02.034). Section 5, Question 3 of [arXiv:2510.06650v1](https://arxiv.org/abs/2510.06650v1) asks about their difference. The trace in this project uses the centered inverse, and hitting the start takes zero steps. The hitting mean by itself, the directed-edge constant and the gap studied here have different objectives. See also [Li, Sun and Yang](https://arxiv.org/abs/2612.12817) for extremal Kemeny times.

Zixuan He's [projection-gap abstract](https://api.datacite.org/dois/10.5281/zenodo.25130684) describes a nonnegative representation, a linear upper bound and examples. The [extremal times abstract](https://api.datacite.org/dois/10.5281/zenodo.25125312) includes the degree-dependent resistances. The comparison with these records is at abstract level.

The [first repository draft](https://github.com/blakestone-x/math/commit/de6bd8665ac15384d206a0a53845154e61ddf32d) gave the square-root scale and the binary construction. The [second draft](https://github.com/blakestone-x/math/commit/ac253a724e9a5ea00ba2f33e2adf8cceed839a65) proposed the sharp coefficient, logarithm, stability up to bounded exceptions, an exact formula for triangle completions of trees and a better construction with 32 groups. Its methods include the tau bound of [Çinkir](https://arxiv.org/abs/0901.0407v3) and a resistance identity of [de Jong and Shokrieh](https://arxiv.org/abs/1810.02639). The fixed construction in the second draft had oscillations. It left the residual of the optimum open.

The present proof uses that work at [specified points](inputs.tex). New steps include a comparison against more than one possible replacement tree for each bounded block, control of redistributed masses across the bridge tree, and a signed rounding calculation accurate to scale $1/L$. These promote bounded exceptions to an eventual classification.

## Tree optimization and coding

* Gutman, Furtula and Petrović [introduced the terminal Wiener index](https://doi.org/10.1007/s10910-008-9476-2). The edge decomposition occurs in [Chen and Zhang, equation (2)](https://arxiv.org/abs/1305.6196). See also [The Terminal Wiener Index of Trees with Diameter or Maximum Degree](https://arxiv.org/abs/1510.03126). Prescribing order, degree or diameter gives distinct constraints from pricing every interior junction while fixing the leaf count.
* [Goubko, Definition 4 and Theorem 1](https://arxiv.org/abs/1502.01216v2) identifies the weighted minimizers at prescribed degrees with a generalized Huffman family. This input was also used in the second repository draft. [The independent review](reviews/ties.md) supplies a separate argument for the two special weight laws and a quantitative comparison of distance sums. Fixed-degree Huffman optimality belongs to the literature.
* The present use of a strict saving at 46 groups eliminates all but a finite upper part of the tree for the walk price. For general degree prices we get a uniform approximation from a single integer choice, a bound on the number of noncubic junctions, and sharp examples at logarithmic growth. The elementary potential for the lower bound is adapted from the preceding manuscript's depth lemma.

## Dyadic series and tree balance

* [Fischer, Herbst and Wicke](https://arxiv.org/abs/1904.09771v2) and [Coronado, Fischer, Herbst, Rosselló and Wicke](https://arxiv.org/abs/1907.05064v2) explicitly connect the minimum Colless index with the Takagi curve. In Theorem 3 of the latter, dyadic distances measure absolute differences of child counts. The greedy binary tree is an established object. [Cleary, Fischer and St. John](https://arxiv.org/abs/2502.12854v3) discuss its extremality for a class of imbalance indices.
* [Bartoszek, Coronado, Mir and Rosselló](https://doi.org/10.1016/j.mbs.2020.108503) study the quadratic Colless index. The sum of squared differences here is exactly this statistic on the forest of binary merges. Our optimization targets paid degrees and pair distances. The optimality argument for the forest comes from that distance problem.
* Zixuan He's [two-weight Smallest abstract](https://api.datacite.org/dois/10.5281/zenodo.25128305) gives an imbalance theorem with two leaf weights for power-of-two leaf count under a dominance hypothesis. It explicitly uses the minimum Colless formula. The actual walk has a variable leaf count, degree-weighted centers and a signed adjustment for long paths.
* [Allaart and Kawamura, §7.2](https://arxiv.org/abs/1110.1691v2) and [Galkin and Galkina, equation (1)](https://arxiv.org/abs/2003.08540v1) give the classical family of tent series. A further comparison is [Minabutdinov on weighted digit sums](https://arxiv.org/abs/2407.15201v3). Parameter derivatives and digital fluctuations have a prior history. The identity for the square series here follows by summing a simple duplication rule.

The proposed contribution is the exact way a differentiated dyadic series enters a free-degree minimum, its interaction with the 29 changes of optimal plan, and the proof that it survives global graph optimization. The strictly winning profile with nine degree-four vertices and one degree-13 vertex requires a separate calculation at a three-way irrational switch.

## Search scope

Follow-up searches used the arXiv, Crossref and DataCite APIs. Terms included nonbacktracking, projected Kemeny, Wiener index, vertex-weighted and terminal Wiener, Huffman, degree penalties and costs, average distance, optimal communication trees, Takagi, Landsberg, parameter derivative, binary trees, greedy from the bottom, Colless, quadratic Colless and Smallest. We checked the directly relevant theorem statements and their hypotheses where the text was accessible. Other records, including several recent deposits, were available as metadata or abstracts only. We did not locate a prior statement of the optimized phase, degree classification, rare-profile law or general price theorem. Alternate terminology, unpublished work and simultaneous results remain possible.
