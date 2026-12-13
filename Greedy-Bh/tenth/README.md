# Three copies in the tenth greedy Sidon gap

**13 December 2026 · Blake Stone math project · AI-assisted, computer-assisted proof proposal**

[Proof](proof.pdf) · [LaTeX](proof.tex) · [Small example from scratch](five.py) · [First 171 terms](terms.txt) · [Replay](replay.py)

Start with zero and repeatedly append the least larger integer preserving uniqueness of sums of $h$ members up to reordering. Repetitions are allowed. Write $\gamma_i(h)$ for the $i$th positive term and $W=\gamma_9(h)$. For each skipped integer $W<x<\gamma_{10}(h)$, its cost is the least number of uncancelled copies of $x$ in a collision.

## The sharp answer is three

The two-copy theorem for the [preceding gap](../ninth/finite/README.md) fails already at order 5. The greedy row starts

$$
0,1,6,31,108,366,926,2286,5733,12905,27316.
$$

Among the 14,410 skipped integers after 12,905, exactly one has cost three. It satisfies

$$
3\cdot21506+6+1=5\cdot12905.
$$

No collision with one or two copies exists. The [standalone enumeration](five.txt) checks every skipped integer, then verifies the three-copy lower bound again by signed recursion. The only two-copy skip at order 5 in this gap is 22,663. The remaining 14,408 cost one.

**Three always suffice.** Every integer $W<x\le hW/4$ has a one-copy collision. Above that interval four copies would exceed $hW$, the largest possible old sum. The proof covers all positive orders without needing an exact formula for the tenth term. Only two skips have cost three through order 171.

| Order | Ninth term | Skip requiring three copies | Tenth term |
|---:|---:|---:|---:|
| 5 | 12905 | 21506 | 27316 |
| 21 | 472608812 | 3048576791 | 3049442371 |

## First decrease and infinite families

The first tenth-column decrease is **170 to 171**, a loss of 4,378,921,341,116,637. All 169 earlier steps increase strictly.

| Order | Ninth term | Tenth term |
|---:|---:|---:|
| 169 | 5686115503458335 | 337674451626539942 |
| 170 | 6095926558857400 | **357095147942363122** |
| 171 | 6845419680485422 | **352716226601246485** |

Let $S=\{1,5,11,15,21\}$ modulo 30. For $h\ge10^{10}$,

* On $S$, the ratio $\gamma_{10}(h)/h^9$ is below 0.002779. Every step leaving $S$ increases.
* Outside $S$, this ratio exceeds 0.002805. Every step entering $S$ decreases, at residues $0,4,10,14,20$. Throughout these 25 classes every skipped integer has cost at most two.

These bounds separate the leading coefficients. There is no limit of $\gamma_{10}(h)/h^9$. Every eventual quasipolynomial period is divisible by 30. Decreases have a natural density of at least $1/6$. The threshold is conservative. We have not determined the exact tenth-column formula, its least period or the signs of the other 20 classes.

## Replay

Use Python 3.10 or later and a C++17 compiler with signed 128-bit integers. Run from this directory in a checkout containing the previous term files. The small calculation uses only Python and can run on its own. The full replay uses the previous term results. Their own proofs and replays are separate.

~~~sh
python3 -B five.py
python3 -B replay.py --part quick
python3 -B replay.py --part pair --generate --jobs 2
python3 -B replay.py --jobs 4
g++ -std=c++17 -O3 -march=native pair.cpp -o /tmp/greedy-tenth-pair
/tmp/greedy-tenth-pair < pair.in | diff -u pair.txt -
tectonic proof.tex
~~~

The optional [independent pair check](pair.cpp) reads [both complete rows](pair.in) and verifies every addition from the definition. Its [transcript](pair.txt) counts 104,570,286 boxes. This check can run without any earlier files.

Quick mode checks the small rows, all 171 proposed tenth terms for admissibility, the two three-copy examples, the asymptotic slope errors and the upper exclusion. Pair mode selects just the first drop. Full mode adds every box proof. Allow several minutes. The default is one worker. The optional generation switch searches from provisional caps and compares values and rare skips instead of requiring identical box counts.

| Certificate | Program and output | Scope |
|---|---|---|
| Small rows | [five.py](five.py) · [five.txt](five.txt) | Every term through ten at orders 1 to 5, using old sumsets |
| Prefix | [prefix.cpp](prefix.cpp) · [prefix.txt](prefix.txt) | 220,236,061 boxes and four direct fallback tests |
| Point audit | [check.py](check.py) · [check.txt](check.txt) | A separate signed recursion and all 170 step comparisons |
| Direct quarter cover | [low.cpp](low.cpp) · [low.txt](low.txt) | 127,476,119 boxes over 517 orders |
| Simultaneous quarter cover | [cover.cpp](cover.cpp) · [coverage.txt](coverage.txt) | 14,340,218 boxes in 20 batches covering all remaining orders |
| Leading lower bound | [separate.cpp](separate.cpp) · [strict.txt](strict.txt) | 16,344,782 boxes on four limiting matrices, with margin $1/300000$ |
| Leading upper bound | [separate.py](separate.py) · [separate.txt](separate.txt) | No limiting collision with one, two or three copies on model 1 |

[Input construction](inputs.py) imports the old rows and relation increments from the [ninth-term result](../ninth/README.md) and its [all-order supplement](../ninth/finite/README.md). The last five batches contain the 4,300 infinite progressions. After division by the order, the relation matrix on each progression lies on the segment joining the initial matrix to its limit. Interval bounds on the endpoints suffice for the entire progression.

## Context and failed approaches

[Nathanson and O'Bryant](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) gave the fourth term and asked about growth and monotonicity. [O'Bryant](https://doi.org/10.37236/12977) supplied the signed collision criterion and higher-term bounds. Earlier project work already established eventual quasipolynomiality at fixed index, decreases at indices seven through nine, and a two-copy bound in the eighth and ninth gaps. This package concerns index ten. External review, formal verification and priority review remain pending.

Stopping the search at the first point surviving a two-copy test gives a false tenth term at orders 5 and 21. Ordinary Euclidean expansions of earlier exceptional terms can also obscure a shared cover. A fourth digit near zero can wrap to a digit near its upper bound. Recentering the division around the predicted coefficients gives smaller simultaneous intervals. Eight outlying orders still use direct verification.

For the asymptotic proof a strict inequality on a real box is insufficient by itself to certify a specified margin. Every cut uses the reduced integer budget $300000-1$, including when only one cost needs improvement. All counts in the strict transcript use that budget.

**Next question.** Does any order beyond 21 require three copies in the tenth gap? Above $10^{10}$ only the five classes in $S$ remain candidates.
