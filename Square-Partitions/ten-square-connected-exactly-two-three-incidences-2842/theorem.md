# Three incidences for connected-label global minima of the ten-square problem (2842)

Let \(Q=(0,1)^2\). Minimize \(L=\tfrac12\sum_{i=1}^{10}P(E_i;Q)\) over all labeled BV partitions of \(Q\) with \(|E_i|=1/10\). Thus an internal interface is charged once and the square wall is not charged. Assume that an actual global minimizer has one geometric chamber in its regular open representative for each label. This assumption concerns the minimizer; the competitor class remains all equal-area BV partitions.

**Corollary.** Every such minimizer has exactly two wall-free chambers, and its internal interface graph, including wall tips but not square wall segments, is connected. Up to a square isometry and relabeling, its incidence belongs to the following necessary roster. Write \(0,\ldots,7\) for the wall chambers in counterclockwise order from the bottom and \(8,9\) for the wall-free chambers. The wall corner word is \(01010101\), so every second chamber owns a corner. In each row an unordered pair \(ij\) denotes one internal interface.
\[
\begin{array}{c|l}
14427&01,02,06,07,08,09,12,23,29,34,39,45,48,49,56,58,67,68,89\\
14428&01,06,07,08,09,12,19,23,29,34,39,45,48,49,56,58,67,68,89\\
14470&01,07,08,09,12,19,23,29,34,39,45,48,49,56,58,67,68,78,89 .
\end{array}
\]

**Proof.** Let \(x\) count nondominant corner components of the internal graph, and \(q\) the geometric chambers with no positive wall trace. These are the same \(x,q\) in the three results below. [2833][lower] gives \(x=0\), hence one connected internal graph, and \(q\ge2\). [2805][upper] applies under the same one-geometric-chamber-per-label assumption and gives \(q\le2\). Therefore \(x=0,q=2\). These are the remaining hypotheses of [2802][roster], and its incidence table is the one displayed above. \(\square\)

This is a necessary roster, not a realization claim for every row. In particular, the result neither forces connected labels for an arbitrary global minimizer nor asserts that any global minimizer has connected labels. It does not determine an optimal perimeter, decide whether the Cox incidence (14470) is globally optimal, or establish uniqueness. No new enumeration or numerical estimate enters the synthesis.

[lower]: https://github.com/blakestone-x/math/blob/207bdb893046aaef3a9547a1e51b64f6cb13ea53/Square-Partitions/ten-square-connected-no-corners-at-least-two-2833/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/6096a99af2166b751f288d07e631b11d017da5c5/Square-Partitions/ten-square-three-interior-exclusion-2805/theorem.md
[roster]: https://github.com/blakestone-x/math/blob/bba2d6dd7419868cdc57cdddf48cc7939bd393c9/Square-Partitions/ten-square-two-interior-three-candidate-2802/theorem.md
