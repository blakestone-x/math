# The first decrease in the eighth greedy Sidon term

**[All orders now classified](cutoff/README.md).** The eventual quasipolynomial value holds from $h=4{,}124$, the sign pattern from $3{,}209$, and every decrease belongs to one of sixteen explicit progressions. The exception table plus the 600 tail polynomials determine $\gamma_8(h)$ for every positive order.

[Three-page proof](proof.pdf) · [LaTeX](proof.tex) · [All 95 rows](terms.txt) · [Replay](replay.sh)

**12 December 2026 · Computer-assisted proof proposal prepared with AI for external review**

Start at zero and repeatedly append the least larger integer preserving uniqueness of sums of $h$ terms, up to permutation and allowing repetitions. Count only the positive terms. [Nathanson and O’Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) ask whether $\gamma_k(h)<\gamma_k(h+1)$ for every $h\ge1$ and $k\ge2$. [O’Bryant, §7](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=12) restates this question.

**The eighth term first drops at $94\to95$.** The loss is 589,904,238. Across all transitions from $h$ to $h+1$ with $1\le h\le94$ and positive indices $2\le k\le8$, every other comparison is a strict increase. This reversal occurs before the [seventh-term example](../seventh/README.md) at $245\to246$. The proof here uses no formula or table from that project.

| Order | Sixth | Seventh | Eighth |
|---:|---:|---:|---:|
| 93 | 1,275,826,368 | 45,138,530,573 | 1,640,593,905,387 |
| 94 | 1,351,056,952 | 47,817,001,442 | **1,784,452,381,502** |
| 95 | 1,412,083,969 | 51,560,081,926 | **1,783,862,477,264** |

## How many copies are needed?

Write $w$ for the positive terms already chosen, with largest entry $W$. For a candidate $x>W$, the exact test for failure is a signed integer representation

$$
 mx=d\cdot w,\qquad 1\le m\le h,\qquad
 \sum_i(d_i)_+\le h,\qquad \sum_i(-d_i)_+\le h-m .
$$

Cancel shared terms in two equal sums or separate the signs and pad with zeros. Here $m$ counts uncancelled copies of $x$. See [O’Bryant, Lemma 4, equation (2)](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=3). When certifying an accepted term, both implementations consider every $m$ with $mx\le hW$. Larger multiples are impossible.

Every skipped integer up through index eight and order 95 has an obstruction with at most two copies. This is a conclusion of the finite coverage check. In the gap immediately before the eighth term, one copy alone rules out every skipped integer at just 27 of these orders.

$$
 1,2,3,4,6,7,11,12,14,24,25,26,27,28,30,34,35,38,39,40,46,48,52,54,58,59,79.
$$

For each of the other 68 orders, a line of the form `two h x` in [the verification output](verification.txt) identifies a skipped integer $x$ admitting no one-copy collision. At order 5, for example, $2286<5709<5733$ and $2\cdot5709+2\cdot6+0=5\cdot2286$. At order 95 the candidate $x=\gamma_8(95)-95$ requires two copies, with signed coefficients $(-10,12,-57,-2,7,7,69)$ in increasing weight order. A one-copy test would stop too early.

## Reproduce the finite proof

Run in this directory with Bash, a C++17 compiler and Python 3. The first command computes only the decisive pair from scratch. The second runs all three checks and compares their outputs with the recorded files.

~~~sh
bash replay.sh --pair
bash replay.sh
~~~

- [Direct generator](generate.cpp) · [Run summary](generation.txt). Starting at zero and one, a search adapted from the seventh-term generator partitions each candidate interval into boxes of integer offsets. A witness for the entire box rejects it. Otherwise the program subdivides until it can decide a single candidate with every possible multiplicity. It reads no proposed answer. The run visits 56,455,762 boxes.
- [Balanced-digit verifier](verify.cpp) · [Output](verification.txt). Starting with the proposed rows, a separate implementation checks every accepted term by recursion through full coefficient ranges. It rounds successive quotients to the nearest integer and certifies the gaps by shifts of dot product zero. It visits 23,922,522 boxes including the tests with one copy alone. These implementations share the collision criterion and the use of extreme corners. Their interval decompositions and searches for identities differ.
- [Point checks](points.py) · [Output](points.txt). Python integer arithmetic independently tests all 665 choices after one, all 68 examples requiring two copies, and the example at distance 95 from the eighth term. It leaves coverage of the 23,533,113,580,584 skipped candidates to the C++ programs.

Build the manuscript with `tectonic proof.tex`. The finite theorem makes no claim of a first decrease across unrestricted indices. A search by author, question and the two large values found no earlier report of this pair. Priority and external review remain unconfirmed. The next question is whether infinitely many decreases occur at index eight and whether two copies ever fail to cover an entire gap at a larger order.
