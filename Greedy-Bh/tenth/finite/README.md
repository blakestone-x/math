# The tenth greedy term at every order

**13 December 2026 · Blake Stone math project · AI-assisted, computer-assisted proof proposal**

[Proof](proof.pdf) · [LaTeX](proof.tex) · [All-order calculator](complete.py) · [Finite values differing from the tail](exceptions.txt) · [Step reversals](flips.txt) · [Batch certificates](coverage.txt)

For each positive integer $h$, start at zero and append the least larger integer preserving uniqueness of sums of $h$ members up to reordering. Repetition is allowed. Let $\gamma_j(h)$ be the $j$th positive term. A skip is an integer strictly between $\gamma_9(h)$ and $\gamma_{10}(h)$. Its cost is the least number of uncancelled copies of that integer needed for a collision.

## Exactly two skips ever require three copies

| Order | Ninth term | Skip | Tenth term |
|---:|---:|---:|---:|
| 5 | 12905 | **21506** | 27316 |
| 21 | 472608812 | **3048576791** | 3049442371 |

The [previous prefix proof](../README.md) establishes both examples and treats every order through 171. The **new finite proof** computes all **23,152** remaining values from 172 through 23,323 and rejects every earlier candidate with at most two copies. The [uniform tail theorem](../tail/README.md) supplies the infinite interval starting at 23,324. Together they give the entire tenth column and the complete list above.

## The corrected formula starts at 2,654

Write $F(h)$ for the eventual degree-nine quasipolynomial, using its polynomial continuations even for earlier weights. Write $A(h)$ for the same nine-contact calculation after substituting the actual weights and repairing their relations as on [page 2](proof.pdf#page=2). The latter formula uses previously determined greedy terms.

| First permanent order | Conclusion | What fails one step earlier |
|---:|---|---|
| **2,654** | $A(h)=\gamma_{10}(h)$ | At 2,653 a one-copy collision rules out $A$. |
| **8,024** | $F(h)\le\gamma_{10}(h)$ | At 8,023 the continuation is too large. |
| **11,395** | The eventual sign rule is exact. | The step at 11,394 increases. |
| **23,324** | $F(h)=\gamma_{10}(h)$ | At 23,323 the continuation is too small and forbidden. |

The [7,397 value exceptions](exceptions.txt) give $\gamma_{10}$ in place of $F$ wherever they differ. The actual value at 23,323 is **5784412670474051315433200900788297335**. The inherited least period of $F$ is 324,000. The earlier onset for $A$ uses information from the [all-order ninth term](../../ninth/finite/README.md).

## Every decrease

Start with the following rule for $h\to h+1$. Mark a decrease for $h$ in

* $0,4,10,14,20$ modulo 30, or
* $2394,2694,2844,5394,5694,8394,11394,24144,27144,29844,30144,32694,32844,33144,35694,35844$ modulo 36,000.

Then **reverse** the direction at precisely the [683 listed orders](flips.txt). The changes add 636 decreases and remove 47. There are **4,483** decreases among the first 23,323 steps. The first occurs at $170\to171$. Every step outside the corrected list of decreases increases strictly. The tail theorem gives least sign period 36,000 and decrease density $188/1125$.

## What the proof checks

For the nine old weights $w$, a forbidden candidate $x$ has $mx=w\cdot v$ where the positive part of $v$ sums to at most $h$ and the negative part has magnitude at most $h-m$. Adding a zero-sum relation to $m$ times the digits of $x$ can supply such a witness. A shared search works with real boxes of normalized digits. It tightens the budget for a set of coordinates of fixed sign by maximizing their **sum** over each batch. For the high orders a shortest-path potential on 12 or 30 residues bounds the actual weighted value of every survivor in a translated system of nine inequalities.

Unresolved boxes transfer to exact integer searches, with a separate rounding rule. These searches descend to individual candidates when necessary. The program checks multiplicities in increasing order, records every skip needing at least three and drops only records outside the final gap. The 66 deterministic batches use 283,582,166 shared boxes and 7,595,927,951 individual boxes, including 1,490,587 direct singleton tests. The checker verifies the accepted points by complete signed recursion. For a fixed target the program proves admissibility and minimality. For a provisional cap it must find a smaller verified point.

## Reproduction

Run here inside the repository with Python 3.10 or newer and a C++17 compiler supporting signed 128-bit integers. Only the standard library is needed. Budget substantial CPU time for the complete proof. Every batch can be checked independently. On x86 the default build uses AVX2 when available. The scalar path performs the same integer cuts.

~~~sh
python3 -B complete.py 5 21 170 171 1065 2653 2654 11394 23323 23324 1000000000000
python3 -B replay.py --quick
python3 -B replay.py --batch 46 --scalar
python3 -B replay.py --jobs 4 --cache /tmp/g10-cache
tectonic proof.tex
~~~

* [Batch construction](build.py) imports the [preceding inputs](../inputs.py) and [tail systems](../tail/tenth.py). It checks the shortest-path bound separately for every order from 3,300 through 23,323.
* [Checker](verify.cpp) · [Transcript](coverage.txt). Each numbered batch is one line after the header. Orders are selected by model and the half-open interval from `lo` to `hi`. The 21 outliers use single-order batches. `--batch` is repeatable. [Replay](replay.py) checks both SHA-256 digests, all output values, box and point counts, and the exact partition. Cached outputs are revalidated on reuse.
* [Three-copy proof](traces.py) · [Small state counts](traces.txt). This standalone check uses at most 41 states per layer. It verifies both witnesses and eliminates one and two copies for each skip.
* [Point audit](checks.py) · [Transcript](checks.txt). Independent signed recursion, both three-copy examples, all finite targets, both formulas and all step comparisons through the join.
* [Boundary tests](boundary.py) · [Transcript](boundary.txt). Exhaustive membership in 6,000 small boxes, both rounding regimes, digit carries and four rejected damaged inputs. Quick mode runs the small state counts and both audits. It omits the large minimality proof.

## Failures and next question

Testing admissibility alone gives a wrong answer at $h=1065$. Both formulas give the admissible value 4801957620812393303177160 above the true minimum 4786840351422835538246948. Early provisional caps failed at 185 and 301. At 301, a cap of 59970643303771679904 missed 60199736017261512865. The final search enlarges these caps and checks strict improvement. Five outlying orders use upper guesses from a separate direct search. The proof verifies them from the old weights. Shared real cuts round outward. Applying the integer rounding there can lose a survivor such as $9/4$ under a strict $5/2$ bound.

[Nathanson and O'Bryant](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) raised the monotonicity question. [O'Bryant](https://arxiv.org/pdf/2312.10910#page=5) gives the signed criterion in Lemma 3.1 of the preprint. This supplement uses the repository's previous computer-assisted proof proposals. External specialist review, formal verification and priority confirmation remain pending.

**Next question.** Which finite orders require two copies somewhere in the gap? The tail already gives maximum cost one precisely on $1,5,11,15,21$ modulo 30 and two elsewhere.
