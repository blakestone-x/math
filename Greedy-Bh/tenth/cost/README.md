# The maximum collision cost in every tenth greedy gap

**13 December 2026 · Blake Stone math project · AI-assisted, computer-assisted proof proposal**

[Proof](proof.pdf) · [LaTeX](proof.tex) · [Calculator](cost.py) · [Exact corrections](changes.txt) · [Counts](ledger.txt)

For each positive order $h$, start at zero and append the least larger integer preserving uniqueness of sums of $h$ members up to permutation, with repetition allowed. Write $\gamma_j(h)$ for the $j$th positive term. For each skipped integer $\gamma_9(h)<x<\gamma_{10}(h)$, minimize the number of copies of $x$ left in a collision after cancellation. Let $C_{10}(h)$ be the maximum of these minima.

## The residue rule starts at 4,124

At **order 1** the gap is empty. The ninth and tenth terms are 9 and 10. The calculator uses 0 internally for the empty gap and displays “empty”.

For every $h\ge2$, start with **one** on $S=\{1,5,11,15,21\}$ modulo 30 and **two** elsewhere. Replace this value at exactly the [1,207 listed orders](changes.txt).

| Correction | Orders | First | Last |
|---|---:|---:|---:|
| Two to one | 1,156 | 2 | 4,123 |
| One to two | 49 | 11 | 421 |
| One to three | 2 | 5 | 21 |

The only three-copy skips are **21,506** at order 5 and **3,048,576,791** at order 21, as established in the [previous complete tenth-term result](../finite/README.md). The new theorem settles the one-versus-two question. Through 23,323 the counts at costs one, two and three are **4,992, 18,328 and 2**.

The cyclic gaps between the five classes are $4,6,4,6,10$. The unique 10 forces least eventual period **30**. The last correction proves sharp onset for every possible period. The natural densities are **1/6, 5/6 and 0**. The maximum costs in the [ninth](../../ninth/finite/README.md) and tenth gaps agree permanently from 4,124, again sharply.

## Decreases and gap costs

From $h=11,395$, the ordered pair of costs at $h$ and $h+1$ and the direction of $\gamma_{10}(h)\to\gamma_{10}(h+1)$ have the following joint distribution per period. This onset and the least period 36,000 are sharp by the earlier sign theorem.

| Costs | Increases | Decreases |
|---|---:|---:|
| One to two | 6,000 | 0 |
| Two to one | 0 | 6,000 |
| Two to two | 23,984 | 16 |

Thus **375/376 of decreases** land in cost one in relative density. The remaining 16 decreases per period occur at orders congruent to 24 modulo 30. The [finite comparisons](ledger.txt) include the exceptional behavior before the joint onset.

## What proves the classification

At $1\le h<23,324$ there are 23,322 nonempty gaps.

* **3,338** orders on $S$ from 3,300 onward are already proved one-copy by batches 5–8 of [the finite cover](../finite/verify.cpp). The fixed model 1 uses one-copy shifts and one-copy contact bounds exclusively.
* **17,030** other orders have [short witnesses](offsets.txt) from the secondary system of the [uniform tail proof](../tail/exclusion.py). Each stored offset proposes an integer. Exact signed recursion verifies that it lies in the gap, rules out one copy and finds a two-copy collision.
* **2,954** remaining orders use [55 exhaustive one-copy batches](coverage.txt). At each order the [checker](cover.cpp) covers every skip or exhibits [an escape](escapes.txt). There are 1,300 escapes, one per listed order. The previous three-copy classification supplies the upper bounds. At order 21 the search returns a cost-two point even though another skip costs three.
* **All orders from 23,324** use the earlier [uniform theorem](../tail/README.md). This is the unbounded part of the argument.

The new batches use 107,635,939 shared boxes, 3,740,733,488 integer boxes and 422,401 direct singleton tests. On a common box the shift inequalities use real coordinates. At integer scale a strict distance below an integer $t$ becomes distance at most $t-1$. The [proof](proof.pdf) gives the rounding details.

## Reproduction

Run from this directory in a repository checkout with Python 3.10 or newer and a C++17 compiler supporting signed 128-bit integers. No additional Python packages are needed.

~~~sh
python3 -B cost.py 1 2 5 8 21 421 4123 4124 23324 1000000000000
python3 -B replay.py --quick
python3 -B replay.py --batch 1 --scalar
python3 -B replay.py --jobs 4
python3 -B ../finite/replay.py --batch 5 --batch 6 --batch 7 --batch 8 --jobs 4
tectonic proof.tex
~~~

The calculator prints order, maximum cost and cumulative counts at costs one, two and three. Quick mode checks the point tests and file consistency. Full mode adds the 55 new searches and can take several minutes. The penultimate command separately replays the four inherited one-copy batches. Earlier minimality and uniform theorems have their own replays.

| Check | Scope |
|---|---|
| [Prior inputs](prior.py) · [Transcript](prior.txt) | Rebuild all 66 previous batch input digests and compare all 20,024 fixed targets. |
| [Independent signed tests](signed_cost.py) · [Transcript](signed_cost.txt) | All 50,606 accepted-point multiplicities, the two triples, the secondary points and a digest of all 23,323 finite rows. |
| [Inputs](data.py) · [Ledger](ledger.py) · [Transcript](ledger.txt) | Partition checks, direct point costs, exact correction list, counts, period and step comparisons. |
| [Damage tests](damage.py) · [Transcript](damage.txt) | 82,059 direct sumset comparisons, cut checks and 21 rejections of damaged reports, inputs or witnesses. |

## Sources, limitations and next question

[Nathanson and O'Bryant](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf) studied the fourth term. [O'Bryant, Lemma 3.1](https://arxiv.org/pdf/2312.10910v3#page=5) gives the signed criterion. This work uses earlier project proof proposals. Rechecking an accepted value for collisions alone does not prove minimality. We have not independently repeated the entire prior minimality search. Formal verification, external specialist review and priority review remain pending.

Fixing the secondary offset at zero missed 2,930 usable witnesses. A failed proposal supplies no lower or upper bound on its own. Wide batches mixing outlying digit relations also consumed excessive memory. The final partition isolates 16 such orders.

**Next question.** On each of the 25 eventual two-copy classes, how many skips require two copies? Determine an asymptotic count or the limiting fraction of the gap.
