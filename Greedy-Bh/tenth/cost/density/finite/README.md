# The finite cost-two population in the tenth greedy gap

**14 December 2026 · AI-assisted, computer-assisted proof proposal**

[Proof and algorithms](proof.md) · [All-order calculator](population.py) · [Verification](replay.py) · [Audit](audit.txt)

For the greedy $B_h$ sequence beginning at zero, a skip lies strictly between the ninth and tenth positive terms. Its cost is the minimum number of uncancelled copies of that integer needed in a collision. Write $N_2(h)$ for the number of skips of cost exactly two.

## Exact results

* The repaired thirteen-inequality count is exact from **6,000** through 23,323. These orders contain **596,028,799,840,263,895,591** cost-two skips altogether. At 23,323 the count is **244,705,412,844,080,734**. The [earlier formula and its signed corrections](../onset/README.md) continue from 23,324.
* On the five eventually zero classes $1,5,11,15,21\pmod{30}$ there are **26,004,094** cost-two skips over all orders, occurring at 51 orders. The last is order 421 with 178.
* At order **4,124** the repaired region misses **6,492** skips. Its count of 50,485,891,927 becomes **50,485,898,419**. The [recovery](example.txt) uses 6,475 residual vectors, some with multiple top digits. The sharp onset of this repaired formula remains open.
* The exact lookup includes **19,561 of 23,323** finite orders, including every order through 121. The other **3,762** have an exact terminating evaluator. A full numerical table remains unfinished. Computation on demand can be expensive.

### Both triple orders

The [canonical cover](canonical.cpp) gives every one-copy escape. Removing one triple in each of the two rows yields the following complete lists, with [signed collision witnesses](audit.txt).

| Order | Cost-two skips | Cost-three skip |
|---:|---|---:|
| 5 | 22663 | 21506 |
| 21 | 3034628085, 3034628547, 3041326314, 3043467803, 3048576813, 3049371202, 3049441909 | 3048576791 |

## How to use the results

In this directory of a checkout, use Python 3.10 or later and GNU C++17 with signed 128-bit integers. The calculator compiles its C++ fallback in a temporary directory only for an untabulated order. Full replay runs all six parts and may take several minutes. The separate parts can be selected by name.

~~~sh
python3 -B population.py 1 5 21 421 4124 6000 23323 23324 53323 53324
python3 -B population.py 122
python3 -B replay.py audit cones
python3 -B replay.py example
python3 -B replay.py
~~~

| Part | Certificate |
|---|---|
| `direct` | [Canonical algorithm](canonical.cpp) · [156 rows](direct.txt) giving order, number of shift rules, boxes, aggregated blocks, one-copy escapes and, through order 21, the sorted escapes. Subtract one at 5 and 21. |
| `cover` | [Actual systems](model.py) · [dual bounds](geometry.txt) · [cover](cover.cpp) · [12 batches](coverage.txt) with 135,649,472 shared boxes, 607,468,909 individual boxes and no unresolved points. |
| `region` | [Cone evaluator](poly.py) · [16,103 ordinary orders](region.txt) giving order, nine-dimensional count and truncated layer in descending order. Their sum is a **lower bound** at 4,000 through 5,999, and exact at 6,000 through 23,323. The five omitted classes are zero in this range. |
| `example` | [Adaptive correction](residual.py) · [4,124 and four controls](example.txt). The calculator uses the canonical algorithm if this shortcut cannot certify an order. |
| `cones` | [Fourteen exact rational checks](cones.txt) with the perturbation order reversed and a different character for Brion's formula. |
| `audit` | [Signed witnesses, totals and joins](audit.txt). The earlier finite, maximum-cost and onset packages have their own replays. |

## Method and limits

Fix the lower eight Euclidean digits. Above the previous quarter cover each feasible one-copy rule covers an initial interval of top digits. Maximizing its endpoint over a finite list of kernel shifts gives an exact count. A disjoint integer box search can count whole blocks at once.

For larger orders, the earlier geometric description still gives an injection after substituting the actual old weights, repairing the relation columns and using the top two digits of the actual endpoint minus one. Proving surjectivity required separating rows by the size of two relation errors and transferring unresolved shared boxes to exact integer searches. An unsplit real cover stalled even when started at 12,000. That failure alone says nothing about equality. The separately verified additional points at 4,124 prove a genuine discrepancy.

The [proof](proof.md) identifies dependencies, bounds and sources, including [O'Bryant's signed criterion](https://arxiv.org/pdf/2312.10910v3#page=5) and [Brion's formula](https://franksottile.github.io/research/pdf/brion.pdf). The older [minimality](../../../finite/README.md), [maximum cost](../../README.md) and [quarter cover](../../../README.md) proofs remain dependencies. No formal verification, external review or priority claim is implied.

**Next question.** Where is the last positive correction to the repaired thirteen-inequality count between orders 4,124 and 5,999? Identify all additional regions and fill the remaining 3,762 exact lookup entries.
