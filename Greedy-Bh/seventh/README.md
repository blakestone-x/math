# The first decrease in the seventh greedy Sidon term

[Five-page proof](proof.pdf) · [Editable source](proof.tex) · [Table for every order](formula/polynomials.txt) · [Calculator](formula/evaluate.py) · [All 246 initial rows](terms.txt)

**12 December 2026 · AI-assisted proof proposal for external review**

[Nathanson and O’Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) ask whether the $k$th positive term of the greedy $B_h$-set strictly increases with $h$ for every $k\ge2$. [O’Bryant, §7](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=12) repeats the question. Start with zero and always append the least larger integer keeping all sums of $h$ terms distinct up to permutation. Repetitions are allowed.

**The answer is no.** The seventh positive term first drops at $245\to246$. The sixth term continues to rise.

| Order | Sixth | Seventh |
|---:|---:|---:|
| 244 | 155,847,705,527 | 14,245,232,861,549 |
| 245 | 158,536,544,509 | **14,981,306,408,989** |
| 246 | 161,919,506,030 | **14,962,890,868,513** |
| 247 | 165,809,035,608 | 15,320,543,666,591 |

## Check just the counterexample

Run `bash replay.sh --pair` from this directory with a C++17 compiler, or use the commands below. The [replay script](replay.sh) with no arguments checks the finite prefix, all progressions and the calculator. The earlier formula proofs and the optional Z3 audit have their own replay instructions. The [direct generator](prefix.cpp) takes no numerical input. It starts with 0 and 1 and computes all remaining terms in each row.

~~~sh
g++ -O3 -std=c++17 prefix.cpp -o /tmp/sidon-prefix
/tmp/sidon-prefix --pair
~~~

To check that this is the first decrease in column seven, run the full generator and a second checker.

~~~sh
/tmp/sidon-prefix > /tmp/sidon-table.txt 2> /tmp/sidon-run.txt
diff -u terms.txt /tmp/sidon-table.txt
diff -u prefix.txt /tmp/sidon-run.txt
g++ -O3 -std=c++17 verify.cpp -o /tmp/sidon-verify
/tmp/sidon-verify < terms.txt | diff -u verification.txt -
~~~

- [Direct method](independent.md) searches offset intervals, testing every feasible multiplicity on singletons. [Run summary](prefix.txt)
- [Carry checker](verify.cpp) verifies the proposed rows from the definition. It certifies every smaller candidate by zero-valued changes of digits and tests the proposed term by signed recursion. [Output](verification.txt)
- [Third implementation](audit/README.md) uses nearest-integer digits and Z3 on the two decisive rows. It can export the 24 queries as SMT-LIB.

These checks share the collision criterion. None requires an earlier formula. They answer the original universal question even if the stronger result below is set aside.

## Which steps decrease?

The proposed exact criterion for $\gamma_7(h)>\gamma_7(h+1)$ is

$$
 h\ge245,\qquad h\bmod30\in\{1,5,11,15,21\},\qquad h\notin\{255,275\}.
$$

Every other step increases strictly. Five residue classes out of thirty give a natural density of $1/6$. Along those decreases the relative drop tends to $3/115$. The [geometric proof](../general/README.md) gives an independent explanation of the two leading terms using lattice coverings.

The answer is a quasipolynomial of degree six with **least period 300 and sharp threshold 92**. For $h\ge92$, read the row $r=h\bmod300$ in [polynomials.txt](formula/polynomials.txt). The seven coefficients in descending order give $27000\gamma_7(h)$. Earlier values are in [terms.txt](terms.txt). In the next commands, the calculator tests the table by polynomial identity on every class.

~~~sh
cd formula
python3 -B evaluate.py 245 246 247 1000000
python3 -B evaluate.py --check
g++ -O3 -std=c++17 cover.cpp -o /tmp/sidon-cover
/tmp/sidon-cover | diff -u cover.txt -
python3 -B arithmetic.py | diff -u arithmetic.txt -
~~~

## What the infinite checks prove

The infinite proof uses the [fifth](../README.md) and [sixth](../sixth/README.md) positive term proposals. Their instructions include the required earlier checks. Use Python 3.10 or later. No external solver is required for the main calculation.

1. [Digits](formula/digits.txt) give the candidate for $h=H+300n$ with $247\le H\le546$ and $n\ge0$. A direct search suggested the affine digit increments. Only the proof checks establish them for unbounded orders.
2. [Coverage](formula/cover.cpp) partitions all smaller candidates by the first decreased digit. For each box it either exhibits a common collision or subdivides and checks that no integer point can escape every listed collision. The [300 output rows](formula/cover.txt) give $H$, number of retained translations, boxes, boxes sent to the subset test and elimination calls. A run with undefined-behavior checks reproduced the output.
3. [Admissibility and differences](formula/arithmetic.md) checks all potential signed representations of the candidate by exact coefficient bounds, then verifies the period, exceptions and signs. [Program](formula/arithmetic.py) · [Output](formula/arithmetic.txt)

**Why two copies matter.** A collision can involve the candidate more than once. At every $h=247+300n$ the integer immediately before the answer survives the one-copy test. Two copies always collide. Page 5 exhibits a single identity for that entire progression.

The papers and computations await independent review. A search by question, author and numerical values found no earlier counterexample. Priority and formal verification remain unconfirmed. The next index is eight. The six-weight argument does not justify imposing a two-copy cutoff there.
