# Big Math Research · 12 December 2026 · Where the seventh term decreases

[Previous checkpoint](Big-Math-Research-2026-12-12-06.md) · [Scoreboard](../SCOREBOARD.md) · [Research queue](../RESEARCH_PLAN.md)

## A negative answer to a published question

[Nathanson and O’Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) ask whether the $k$th positive term of the greedy $B_h$-set increases strictly as the order $h$ increases, for every $k\ge2$. [O’Bryant, §7](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=12) repeats the question. The [proposed disproof](../Greedy-Bh/seventh/proof.pdf) is a pair of exact rows.

| $h$ | $\gamma_1$ | $\gamma_2$ | $\gamma_3$ | $\gamma_4$ | $\gamma_5$ | $\gamma_6$ | $\gamma_7$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 245 | 1 | 246 | 60,271 | 7,443,468 | 1,215,766,686 | 158,536,544,509 | **14,981,306,408,989** |
| 246 | 1 | 247 | 60,763 | 7,504,354 | 1,233,215,508 | 161,919,506,030 | **14,962,890,868,513** |

The seventh positive term falls by **18,415,540,476**. Start each sequence with zero and append the least larger integer preserving uniqueness of unordered sums with repetition. Increasing the order makes the constraint stronger for a fixed list, but the earlier numbers change too. That change alters which next candidates can participate in an equality.

**Shortest check.** Run `bash replay.sh --pair` from [Greedy-Bh/seventh](../Greedy-Bh/seventh/README.md). The generator starts from 0 and 1. It computes both rows without reading a table. A separate [digit checker](../Greedy-Bh/seventh/verify.cpp) verifies the first 246 orders, and an [integer solver](../Greedy-Bh/seventh/audit/README.md) uses balanced digits on just the two rows. The finite counterexample needs none of the earlier formula theorems. The three checks use the same signed collision criterion.

## All orders at index seven

The [coefficient table](../Greedy-Bh/seventh/formula/polynomials.txt) and [calculator](../Greedy-Bh/seventh/formula/evaluate.py) give the whole seventh column. Our proof proposal gives least period **300** and sharp threshold **92**. There are no ties. The steps from $h$ to $h+1$ that decrease are exactly

$$
 h\ge245,\qquad h\bmod30\in\{1,5,11,15,21\},\qquad h\notin\{255,275\}.
$$

Their density is $1/6$ and the relative loss tends to $3/115$. At the five indicated residues the leading coefficient is $46/675$. At the other twenty-five it is $224/3375$. There is no single limit of $\gamma_7(h)/h^6$.

The [coverage program](../Greedy-Bh/seventh/formula/cover.cpp) certifies every smaller candidate simultaneously on 300 infinite progressions by splitting boxes with affine endpoints and eliminating integer inequalities. The [other direction](../Greedy-Bh/seventh/formula/arithmetic.md) bounds all possible signed representations of the proposed term in the binomial basis. We reran the [fifth](../Greedy-Bh/README.md) and [sixth](../Greedy-Bh/sixth/README.md) term checks on which these arguments depend. The finite and infinite checks answer different questions.

**Failed shortcut.** The first search used single copies. It suggested a reversal already at order 121. Allowing two copies removed it. At every order $247+300n$ the integer immediately before the seventh term passes the single-copy test, yet two copies produce a collision. The identity is on page 5. The [geometric argument](../Greedy-Bh/general/README.md) separately gives the same two leading constants and a general lower bound from finite-group packings.

## Other results and prior work

- [Trees](../Tree-transmission/irregularity/README.md). The exact runner-up for total transmission irregularity is determined at every order with a nonpath. From nine vertices on, attach a leaf at a center of the path on one fewer vertex. Only at orders 10 and 14 is another shape tied in this range. This answers the project’s own follow-up to the earlier path comparison. Two recurrences agree on 956 sharp losses. Internal review caught an insufficient estimate for three excess labels. The revised argument uses the equal-count bound there.
- [Cyclic groups](../Greedy-Bh/cyclic/README.md). For fixed $d+1$ elements, requiring every pairwise difference to generate the group preserves the two simplex constants for unique and covering sums, with additive error $O_d(h^{d-1}\log h/\log\log h)$. The paper credits Kovačević and Tan, Paz and Schnorr, and Schubr’s report of the unrestricted cyclic leading constant.
- [Lattice words](../Shankar-lattice-words/log-concavity/README.md). The proposed stronger binomially normalized inequality holds throughout all sufficiently large rows, at the first 34 interior positions of every row and throughout the rows through 164. There is no effective global cutoff. **Shankar 9.3 remains unresolved here.** Schubr reports the eventual ordinary inequality in [edition 3](https://zenodo.org/records/24793449).

**Attribution correction to checkpoint 06.** Earlier work addresses Shankar 9.1, 9.2, 9.4 and 9.5. See [Bhattacharjee, §9](https://www.preprints.org/manuscript/202611.3101/v1) and [Trureturing’s degree-ten certificate](https://www.trureturing.org/knowledge/node/ff5ea1a05b46a0b17b128836ec5e6674de2be2c9e143db87025e36ebd24f4e90/) for the negative Stieltjes answer. Treat our manuscripts as additional arguments and certificates. We withdraw any implication of first resolution.

## Review and next question

The results are AI-assisted proof proposals, with computational dependencies identified above. Internal checking does not establish publication priority, independent human review or proof-assistant verification. No submission to an external journal or sequence database is implied.

For index eight, compute the six-dimensional limiting lattices using the [seventh-term digits](../Greedy-Bh/seventh/formula/digits.txt). Determine the set of limit points of $\gamma_8(h)/h^7$ and bound the possible collision multiplicities before removing any. For the finite disproof, a small proof-assistant checker of signed box certificates would remove reliance on the C++ compiler.
