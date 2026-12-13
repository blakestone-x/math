# Every decrease of the eighth greedy Sidon term

[Five-page proof](proof.pdf) · [Editable LaTeX](proof.tex) · [All-orders calculator](allorders.py) · [Exceptional values](exceptions.txt) · [Replay](replay.py)

**12 December 2026 · AI-assisted, computer-assisted proof proposal for external review**

Start with zero and keep appending the least larger integer that preserves uniqueness of sums of $h$ terms up to reordering. Repetitions are allowed. Write $\gamma_j(h)$ for the $j$th positive term. [Nathanson and O’Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) ask about strict increase with $h$. The [initial calculation](../README.md) gives the first drop at index eight. The [eventual theorem](../tail/README.md) gives a degree-seven quasipolynomial $F$ of least period 600 from order 15,000. This supplement determines the entire sequence at index eight.

## Three sharp thresholds

| What holds at all later orders? | First order | What happens one step earlier? |
|---|---:|---|
| Appending $F(h)$ is allowed | **146** | At 145 it has a one-copy collision |
| The signs repeat with period 300 | **3,209** | At 3,208 the value increases by 41,154,633,510,339,100,424 where the eventual rule predicts a decrease |
| $\gamma_8(h)=F(h)$ | **4,124** | At 4,123 both numbers are admissible, but $F$ is too large by 96,381,888,264,065 |

There are exactly **1,735 exceptional positive orders**. On each residue class modulo 600 they form an initial segment of length zero through seven. The [exception table](exceptions.txt) gives only these orders and their correct terms. Elsewhere use the [600 polynomials](../tail/polynomials.txt), divided by 4,050,000.

| Order | Eighth term | Formula |
|---:|---:|---:|
| 4,123 | 526,808,434,662,001,675,901,385 | 526,808,434,758,383,564,165,450 |
| 4,124 | 525,950,222,495,974,046,107,178 | 525,950,222,495,974,046,107,178 |

## All decreases, starting at order one

Exactly the following sixteen disjoint progressions give $\gamma_8(h)>\gamma_8(h+1)$. Choose any start in a row and add any nonnegative multiple of the step in that row. Every other step increases strictly.

| Step | Starts |
|---:|---|
| 30 | 94, 104, 110, 120, 130 |
| 300 | 2203, 2323, 2488, 2509, 2653, 2723, 2773, 2938, 3058, 3173, 3508 |

The natural density is $5/30+11/300=61/300$. The eventual residue rule predicts 112 drops too early and misses none of the actual drops.

Every skipped integer between the seventh and eighth terms has a collision using at most two uncancelled copies. The [27 small orders](../README.md#how-many-copies-are-needed) already known to admit one-copy coverage are the complete list. At every other order some skipped integer requires two.

## Verification and dependencies

Use a checkout with the earlier fifth, sixth and seventh formulas, the [initial eighth terms](../terms.txt) and the [tail package](../tail/README.md). Python 3.10 or later and a C++17 compiler supporting signed 128-bit integers suffice. Build the manuscript with `tectonic proof.tex`.

~~~sh
python3 -B allorders.py 145 146 3208 3209 4123 4124 1000000000000
python3 -B replay.py --quick
JOBS=4 python3 -B replay.py
~~~

The full run uses 35 independent batches and compares the resulting summaries with both stored transcripts. Set `JOBS=1` for a serial run. To inspect the unabridged output, run the following from this directory.

~~~sh
python3 -B orders.py > /tmp/eighth-orders.txt
g++ -O3 -std=c++17 bridge.cpp -o /tmp/eighth-bridge
/tmp/eighth-bridge < /tmp/eighth-orders.txt > /tmp/eighth-rows.txt 2> /tmp/eighth-counts.txt
python3 -B check.py /tmp/eighth-rows.txt /tmp/eighth-counts.txt | diff -u verification.txt -
~~~

1. [Earlier rays](rays.py) · [Output](rays.txt). Recompute the matrix norm bound for the 600 progressions beginning at 146 through 745. Every carry has magnitude below 30. Reuse the corrected search with padding 100 on provisional coordinates. The 565,478 carry choices exclude every target collision on these infinite progressions.
2. [Inputs](orders.py) · [Finite gap proof](bridge.cpp) · [Output](verification.txt). The program computes the terms for orders 96 through 14,999. It reads no exception list. A collision across a whole box of scaled digits rejects that box for every order in a batch. Unresolved boxes are transferred to exact integer coordinates separately for each order. The final argument uses the local integer minimum of [the earlier proof, pp. 2–3](../tail/proof.pdf), exact corner tests and direct signed recursion. The run visits 11,754,273 shared boxes and 2,076,164,998 individual boxes.
3. [Audit](check.py) · [Additional witnesses](witnesses.txt). A separate Python recursion checks all 14,904 accepted points and as many skipped points requiring two copies. For the latter, use the five witness formulas on [page 6](../tail/proof.pdf), with 754 explicit replacements. The quick replay includes the ray proof and point checks. It omits finite gap coverage.
4. The proof uses the earlier [prefix through 95](../README.md) and [infinite coverage from 15,000](../tail/README.md). Their replay commands remain separate. The signed criterion follows by cancellation as in [O’Bryant, Lemma 4](https://doi.org/10.37236/12977).

## Failed routes and next question

Testing the formula alone could give 146 as a false cutoff. Even proving admissibility to infinity cannot exclude a smaller admissible integer. A single common bound on all digit errors also loses too much near the boundary when pushed down toward the exceptional orders. Splitting into batches and transferring unresolved boxes to the actual order preserves the effect of integrality there.

Why do the value exceptions on each class modulo 600 form an initial segment? The proof certifies this for index eight by the exact data and the infinite theorem. It gives no general reason for such a property at higher indices. The result awaits external review and formal verification.
