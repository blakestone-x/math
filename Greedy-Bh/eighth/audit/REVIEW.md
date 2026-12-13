# Independent audit of the eighth greedy term

**12 December 2026 · Pass, subject to external review.** I found no gap in the finite proof. The only nonincrease in the 658 comparisons with starting order 1 through 94 and positive index 2 through 8 is the strict drop of 589,904,238 from 1,784,452,381,502 to 1,783,862,477,264 at index eight. This gives no minimum over unrestricted indices.

## Source and equivalence

[Nathanson and O’Bryant, pp. 1 and 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf) define the next integer to be strictly larger, allow repetitions in a sorted sum of exactly $h$ terms and ask the strict monotonicity question. Their $a_0$ is zero. [O’Bryant, pp. 2–3 and §7](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/) uses positive indices, gives the collision equation in Lemma 4 and restates the question. The first rows match that paper’s table.

Given the old set including zero, let $S_j$ be its set of sums of exactly $j$ terms. Adjoining a fresh $x$ fails precisely when $S_h$ intersects $mx+S_{h-m}$ for some $1\le m\le h$. Cancel the smaller multiplicity of the new term and pad both sides with zeros. If the multiplicities were equal, the old set would already have a collision. Conversely an intersection directly gives two different multisets. Subtracting old multiplicities gives the signed inequalities in the paper. Larger $m$ than $h\max(w)/x$ are excluded by size.

## Interval coverage

In the generator, quotient and remainder give a disjoint split of all offsets into full lower ranges and one terminal range. The two children of a bisection have adjacent, disjoint digit ranges. Any skipped subtree due to the current best has minimum at least that best, which can only decrease. At a certified box the residual difference remains $m$ times the weighted widths of the as-yet unassigned coordinates. At the unit weight this forces the two residuals to have exactly the required separation. The endpoint budgets suffice by monotonicity. At a singleton both residuals coincide. Bounding the remaining contribution by the next smaller weight times each budget is necessary, and the signed floor and ceiling divisions include the endpoints. Every possible multiplicity is tried there before admission.

In the second verifier a nearest-quotient digit leaves a remainder of magnitude at most half the weight. This proves the stated bounds even at negative ties. Monotonicity of rounding at the first differing high digit places every candidate in one of the initial boxes. The last digit includes equality. Extra digit strings can only make coverage harder. The shift list need not be exhaustive, because the code verifies each retained zero dot product and both corner budgets. Dropping a shift can force further splitting or rejection, never false acceptance. Out-of-range pruning uses positive weights. Every unresolved in-range singleton rejects the cover. A failed one-copy cover at the eighth step is counted only after checking an explicit interior point with no one-copy collision and a two-copy collision. The unrestricted admissibility test separately handles all multiplicities.

The bounds on weights, widths and shifts in the paper fit the indicated integer types. In particular the lower and upper residual tests keep the direct search quotients small before conversion to int. The order-one case has empty gaps. For the decisive pair I enabled signed arithmetic traps and standard-library assertions.

## Reproduction

Run `bash review.sh PATH_TO_EIGHTH` in this review directory, then run `bash replay.sh` in the eighth-term package. The first command uses Python 3 and GNU C++17.

- [Independent arithmetic check](audit.py) · [Output](audit.txt). Direct sum-set bitsets reproduce all greedy steps and eighth-gap one-copy verdicts through order seven. A separate signed recursion charges a coefficient before deriving its admissible range from the smaller weights. This checks all 665 admissions with every multiplicity from 1 through $h$, and all 68 reported two-copy witnesses. The code also compares all 658 adjacent pairs.
- [Damage tests](damage.cpp) · [Output](damage.txt). The harness invokes the package's verification routines without its main function. Changing the eighth term by either sign of one at orders 5, 94 and 95 causes rejection in all six cases. A one-copy-only cover also fails at each order.
- [Pair output](pair.txt). Regeneration from scratch with traps visits 2,224,128 boxes. The full package replay reproduced the table and all recorded checks, including 56,455,762 generator boxes and 23,922,522 verifier boxes.

The two package programs supply full coverage of the 23,533,113,580,584 skipped integers. My independent Python check covers the smaller orders literally and tests individual points at larger orders. This audit is AI-assisted and has no formal verification.
