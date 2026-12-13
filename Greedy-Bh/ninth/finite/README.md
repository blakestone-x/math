# Every ninth greedy Sidon term and every decrease

**13 December 2026 · Blake Stone math project · AI-assisted, computer-assisted proof proposal**

[Proof](proof.pdf) · [LaTeX](proof.tex) · [All-order calculator](allorders.py) · [Value exceptions](exceptions.txt) · [Additional decreases](additional.txt) · [Replay](replay.py)

Start at zero. Repeatedly append the least larger integer that preserves the uniqueness of sums of $h$ members up to reordering, with repetitions allowed. Write $\gamma_j(h)$ for the $j$th positive term. We calculate the entire interval missing from the [eventual ninth-term proof](../README.md). Together these give the following all-order description.

## Five infinite progressions and 433 other decreases

For $h\ge1$, the ninth term decreases from $h$ to $h+1$ exactly when

$$
h \in \{111,131,135,151,155\}+30\mathbb Z_{\ge0}
\quad\text{or}\quad h\in E.
$$

The [433 additional orders](additional.txt) in $E$ are disjoint from those five residue classes. They start at 127 and end at 19,708. Every other step increases strictly. Of the first 23,323 steps, exactly 4,300 decrease. The residue rule $h\bmod 30\in S=\{1,5,11,15,21\}$ is exact **from 19,709**, sharply.

| Order | Ninth term | Direction to next order |
|---:|---:|:---|
| 111 | 218551529924845 | Down |
| 112 | 218279646001937 | Up |
| 127 | 628055410047456 | Down |
| 19,708 | 182553362777511053866224040293027 | Down |
| 19,709 | 182542948546429101612954855893445 | Up |
| 23,323 | 702209592521304758986104727797236 | Up |

The [degree-eight continuation](../ninth.py) $F$ gives every value outside [7,284 exceptions](exceptions.txt). The earlier proof established its least period 54,000 and sharp onset 23,324. Below that threshold the continuation uses the polynomial data for *all* earlier weights, even when an earlier term itself has an exception.

Three earlier thresholds follow from the new calculation.

| First order from which the assertion always holds | Assertion |
|---:|---|
| 342 | $F(h)$ is admissible exactly when it is the greedy choice. |
| 359 | One copy suffices to reject the entire gap exactly on $S$. |
| 1,014 | $F(h)\le\gamma_9(h)$. |

At 341 the admissible value 1695835909737541947 misses the true minimum 1695824362263239492. The [audit](audit.txt) lists all 25 such orders. At 1,013 the true value lies 142735646262933066 below $F$.

## Two copies always suffice in the gap

For each integer strictly between $\gamma_8(h)$ and $\gamma_9(h)$, minimize the number of uncancelled copies of that integer in a collision. Let $C(h)$ be the maximum of these minima. Set $C(1)=0$ for the empty gap.

* For $h\ge2$, start with $C(h)=1$ on $S$ and $C(h)=2$ elsewhere.
* Change to 2 at $11,21,31,35,41,91$. Change to 1 at the [83 orders in ADD](allorders.py), the last being 358.

The maximum is **two**, first attained at order 8. Every one of the 433 additional decreases requires two copies somewhere in its gap. Each decrease on the five infinite progressions needs only one. Ruling out collisions **at the accepted value** can require considering multiplicity three.

## Checks

Use Python 3.10 or later and a C++17 compiler with signed 128-bit integers. Run from this directory in a checkout of Greedy-Bh. No solver or additional Python packages are required.

~~~sh
python3 -B allorders.py 8 111 127 358 359 19708 19709 23323 1000000000000
python3 -B replay.py --quick
python3 -B replay.py --jobs 5
python3 -B replay.py --generate --jobs 5
tectonic proof.tex
~~~

The calculator prints the order, ninth term, direction and $C(h)$. Quick mode checks every proposed value for collisions, the direction table, every two-copy lower bound and 97 direct one-copy covers including the empty gap. Full verification adds the 23,211-row covering proof. Allow several minutes. The default is one worker. Optional generation starts the large search with provisional caps and compares the regenerated values against the table. Only the verification mode has a fixed box transcript.

* [Inputs](orders.py) use the [eighth all-order result](../../eighth/cutoff/README.md) and earlier ordinary polynomial tables. [Coverage](verify.cpp) verifies all shifts by the old weights through the checked generating relations. One-sided budget bounds shrink a box before subdivision. The [80 batches](coverage.txt) require 10,781,092 shared and 1,575,283,637 individual boxes. Every earlier point is excluded with the specified copy bound. No direct fallback point was necessary in verification mode.
* [Single-copy test](one.cpp) · [Transcript](one.txt). At the 97 orders outside the large one-copy runs that claim at most one copy, direct zero-sum shifts and signed recursion account for 9,976,077 boxes and 381,959 point tests. [Separate audit](check.py) · [Output](audit.txt). A Python recursion with sharper coefficient intervals excludes every proposed target and checks 3,395 [stored witnesses](witnesses.txt) plus 15,963 obtained from the [earlier scaled vectors](../exclude.py).
* The previous [prefix and uniform tail proofs](../README.md) and the preceding term proofs have their own replays. This finite check uses those results. The unbounded conclusions follow by adjoining the uniform theorem, including its copy bounds.

## Prior work, failed attempts and next question

[Nathanson and O'Bryant](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) studied the fourth positive term and asked about growth and monotonicity. [O'Bryant](https://doi.org/10.37236/12977) gave the collision criterion and higher-term bounds. Earlier project work disproved monotonicity at indices [seven](../../seventh/README.md) and [eight](../../eighth/cutoff/README.md), and proved the first ninth-term drop. This supplement contributes the finite classification and sharp sign and copy cutoffs. External review, formal verification and priority confirmation remain pending.

Review caught an inward rounding error in the first shared cover. Scaled coordinates need not be integers. If a survivor must be within $t/m$ of an endpoint, the retained real interval must allow $\lceil t/m\rceil$, since $9/4$ is less than $5/2$ but greater than 2. Both cuts now round outward and all 80 batches have been recomputed. The separate integer cuts use $\lfloor(t-1)/m\rfloor$.

Testing the extrapolated value alone misses 25 better choices. A provisional buffer of ten eighth terms above the digit prediction ran out at order 257. At 30 orders the old eighth-term expansion strays far from its predicted digits, making a shared search slow. Separating those rows and changing the provisional cap for generation solves this. Verification uses the actual proposed values, and checks coverage below them from scratch.

**Next question.** Does any order require three uncancelled copies to reject an integer between the ninth and tenth greedy terms? An example would distinguish index ten from the two-copy theorem here. A negative answer requires an unbounded argument.
