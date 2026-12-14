# Sources and checks

## Scope and prior art (2026-12-14)

The metric here is cyclic on positions only. Counting positions on a circle modulo rotation does **not** quotient standardized deletion patterns by rotation. In particular the interpretation differs from circular-pattern equality and the insertion tree does not model a greedy pattern-maximization rule.

* E. Bagno, E. Eisenberg, S. Reches and M. Sigron, [Counting King Permutations on the Cylinder](https://ecajournal.haifa.ac.il/Volume2022/ECA2022_S4PP5.pdf#page=10), Enumerative Combinatorics and Applications **2:4** (2022), S4PP5. Section 6 defines cyclic breadth and Theorem 6.2 characterizes the prolific property inside cylindrical king permutations. We use that interpretation, not a new criterion.
* D. Bevan, C. Homberger and B. E. Tenner, [Prolific permutations and permuted packings](https://arxiv.org/pdf/1608.06931v3#page=11), JCTA **153** (2018), 98–121, Theorem 2.25, Corollary 4.3, Theorem 4.5. With both coordinates linear the minimum at distance r is one smaller than here. Their insertion construction for that problem is a different setting.
* E. Boutillon and D. Gnaedig, [Maximum Spread of D-dimensional Multiple Turbo Codes, §3.1](https://labsticc.univ-ubs.fr/~boutillon/articles/IEEE_COM_spread.pdf#page=11) records the familiar even toroidal interleaver, slope 2t−1 at length 2t². In (1) this is the reflected choice π(j)=−j mod t. T. B. Hughes, [Minimal k-Prolific Permutations for Every Odd k, Theorem 2 and Proposition 4](https://mathdiscoveries.org/static/papers/minimal-prolific-permutations/2026-12-07-v5/minimal-prolific-permutations-2026-12-07-v5-paper.pdf#page=5), edition 5, December 2026, states the full even sheared strip family and its torus-separated converse. A normalized toroidal minimum here is the same plot after the origin is adjoined. The preprint is unrefereed. This proof does not use its formalization.
* C. M. Qureshi and S. I. R. Costa, [Classificação dos códigos perfeitos bidimensionais na métrica de Lee](https://biblioteca.sbrt.org.br/articlefile/1073.pdf), SBrT 2013, Theorem 1 and Corollary 1, classify perfect two-dimensional Lee codes. In the odd case at the displayed length, a **toroidally** separated plot has N points and its disjoint Lee balls of radius t contain N points each, so is perfect. This already predicts the two slopes after normalization. We do not assume toroidal separation to start.

Thus we do not claim new toric codes. The cylindrical-to-toroidal implication and the first legal-insertion branching law are the distinctions to check when comparing prior work. Searches for cyclic breadth, cylindrical king prolific permutations, minimum prolific permutations, maximum-spread interleavers, perfect Lee codes and diameter-perfect codes did not identify those statements in the sources checked. This is not an exhaustive priority determination.

## Reproduction

Run in this directory with Python 3.10+ and assertions enabled:

    python3 -IB verify.py > actual.txt
    diff -u replay.txt actual.txt

* The checker enumerates the entire normalized cylindrical solution set for r=3 through 10 at the asserted minimum and one below. It uses only a distinct-position mask and the original pair inequality against earlier indices at lag below r. All larger index lags are automatically valid, so this search does not assume the sharp windows, cyclic value distances or signs.
* For r=3 through 13 it generates the normalized formulas, checks the toric distances and three larger blocked lifts, and recursively tries every breadth-preserving gap up to and including the first possible nonbinary step. At that last step it checks the third-choice test and fraction. The separate r=3 control counts the three gaps directly.
* At r=3 through 5 it literally standardizes the ordinary deletions of each rotation of every generated minimum word. It separately checks cylindrical king prolificness at r=4,5. Patterns are compared within a rotation.
* These finite checks illustrate and stress the analytic arguments, and are not prerequisites for their validity. No formal verification or external peer review is asserted.
