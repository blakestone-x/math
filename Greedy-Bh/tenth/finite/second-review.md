# Second review of the finite tenth greedy term

**PASS · 13 December 2026 · AI-assisted internal review**

I found no blocking error in the [proof](proof.pdf), the corrected formula, the gap classification or the four thresholds. The earlier results through the ninth weight, the gap classification up to order 171 and the uniform theorem starting at 23,324 remain dependencies.

## Independent signed-sum searches

I used the nine earlier weights as inputs. For a signed target with residual $r$ and remaining positive and negative budgets $p,n$, my search switches signs and exchanges the budgets when $r<0$. Unit weights suffice for $0\le r\le p$. For $r>p w_i$ no solution exists. Otherwise, putting $a=w_i$ and $b=w_{i-1}$, the search tries each integer $-n\le k\le p$ with

$$
r-pb\le ka\le r+nb.
$$

It subtracts $ka$, charges $\max(k,0)$ and $\max(-k,0)$ to the respective budgets and descends. For $m$ copies of $x$, the initial triple is $(mx,h,h-m)$. I tested all $1\le m\le\lfloor hW/x\rfloor$ for all 23,323 accepted terms before the uniform range. All **50,606** tests excluded a collision. I also tested the two earlier skips $(5,21506)$ and $(21,3048576791)$ directly. They fail at one and two copies and succeed at three.

For each of the 2,482 orders from 172 through 2,653, I performed a local generation test. Given the block index $\lfloor Y/w_3\rfloor$ of the proposed answer $Y$, I began at $L=(\lfloor Y/w_3\rfloor-1)w_3$ and sought the first admissible value before $L+2w_3$. In every case $L>W$ and $4L>hW$. My search recursively enumerated signed sums for a whole interval of residuals $[s,t]$ using $s-pb\le ka\le t+nb$. At the last two weights each coefficient $j$ of $w_2=h+1$ yields the complete interval

$$
[j(h+1)-n-\min(j,0),\ j(h+1)+p-\max(j,0)].
$$

After merging the clipped one-copy intervals I tested the uncovered points in increasing order with two copies and then three. This recovered each $Y$ exactly. Among **9,376,688,700** consecutive skipped candidates across these windows, **179** needed two copies. None needed three. In a separate test I tried every $Y-k w_i>W$ with $1\le k\le\lfloor(w_{i+1}-1)/w_i\rfloor$ for $1\le i\le8$, and all positive $k$ for $i=9$. Of **17,952,867** tests, **161** required two copies and none required three. The two samples overlap. At order 173 both detect a two-copy skip at 412414390514632509. One witness for twice that value is $(-72,48,-6,-15,-38,-24,6,-8,119)$ with costs 173 and 163.

### A complete independent gap at order 172

I also checked every earlier candidate at $h=172$ without using the submitted lists of shifts, contacts, cuts or packed arithmetic. I used the Euclidean digit bounds and recursively split the longest lower-digit range, preferring the largest index on ties. Let $t$ be the weighted lower corner, $s_i$ the eight spans and $q=\lfloor(Y-1-t)/W\rfloor$. I discarded a node only if $t\ge W$ or $q<1$, or after finding a signed certificate. I set $s_9=q-1$. To cover the whole node with multiplicity $m\in\{1,2\}$ I searched for coefficients $k_i$ satisfying

$$
\sum_i k_iw_i=m(W+t),\qquad
\sum_i\max(-k_i,0)\le h-m,\qquad
\sum_i\max(k_i+m s_i,0)\le h.
$$

Increasing each coefficient by $m$ times the corresponding digit offset certifies every point of the node. For a recursive residual $r$ and remaining width $u=m\sum_{j\le i}s_jw_j$, necessary bounds are $-nw_i\le r$ and $r+u\le pw_i$. I tried the permitted coefficients by charging both extreme costs and descending with width $u-ms_iw_i$. The unit test is exact. Where a common certificate failed I subdivided, with a final check of each top digit available at singleton lower digits.

The search visited 39,110,087 nodes. It closed 19,253,209 with one copy and 301,835 with two, with no unresolved singleton. This proves minimality at 395055901108000654 and the absence of a three-copy skip there. A two-copy certificate for a whole node does not assert that every point in it needs two copies. For the other low orders the searches around $Y$ depend on its block index. Their global lower bounds still rely on the submitted exhaustive coverage.

## Checking the proof of global coverage

The joint positive budget takes out the sum over coordinates whose positive part is linear at the upper corner for **each row**. The most restrictive remaining budget is rounded down after including the row's exact shifts on those coordinates. This bounds the excess at that corner even when signs change elsewhere in the box. The negative bound works at the opposite corner.

I checked the distinction between the two triggers for a cut. With a tightened positive bound and excess $t>0$, the trigger $mb_i+\ell_i>t$ guarantees the required saving at distance $t/m$ from the upper corner in every row. If using the original budget, the weaker trigger $mb_i+u_i>t$ suffices by bounding the entire positive envelope. The negative case interchanges shift endpoints and corners. A real surviving interval can retain distance $\lceil t/m\rceil$. For integers the exact maximum distance is $\lfloor(t-1)/m\rfloor$.

I tested these inequalities independently on 20,000 synthetic eight-coordinate systems with four rows at orders 172, 301, 2653 and 3299 and scale 60,000. I evaluated the true row costs at the worst corners of each discarded slab. All 1,901 full closures, 21,800 positive cuts and 9,184 negative cuts passed. Using the weaker trigger even after tightening would have failed on 759 slabs in this test.

A trial shift's top coefficient is nonnegative at $q=1$ and only increases with $q$. Thus testing the largest possible top digit suffices. The top-digit restriction in mode 2 follows from the highest remainder digit alone. When a singleton supplies a learned rule, the program checks the weighted identity and requires its top shift to be at least $-m$ before skipping smaller top digits. A failure to learn leaves those digits for direct testing. Finding cost above two records the value and continues, and a falling endpoint can only remove values outside the final gap. Every provisional cap must be strictly improved. These conditions also apply when a cap came from a prior numerical guess.

## Contact bound and cutoffs

I obtained the contact matrices from the limiting input shifts and signs and inverted them by rational elimination. Their determinants for models $0,1,2,3,13$ were $12,30,12,-12,12$. Enumerating every nonnegative slack of last-row weight below the modulus yielded 1,321 vectors for each ordinary model and 3,356 for model 1. I took the reversed lexicographic minimum of the scaled vector at each weight. I also recomputed repaired columns from the preceding weights by exact rational rounding.

For each of the 20,024 fixed targets I independently formed the edge lengths $c=wR$ and ran successive simultaneous shortest-path relaxations on the residues. All lengths were positive and the resulting potential satisfied all edge inequalities, with $f(0)=0$. Since $g\cdot a$ for an integral slack $a$ necessarily has residue $t$, the inequalities give $f(t)\le c\cdot a$. I verified $c\cdot b+f(t)\ge D A(h)$ throughout. The contact closure correctly uses a **single translation for all nine constraints**. For a negative active cost the selected linear form alone exceeding the scaled budget forces the corresponding inequality, independently of the signs of the other coordinates.

For $F$ I used the prior tail calculator at ten later arguments in the same residue class. Vanishing tenth differences of a degree-nine polynomial give

$$
F(h)=\sum_{k=1}^{10}(-1)^{k+1}\binom{10}{k}F(h+324000k).
$$

This independently recovered its extrapolation at each argument from 1 through 23,324. The formula checks and adjacent comparisons gave the following results.

| Prediction | First order tested | Too low | Too high | Admissible among the overestimates | Final mismatch |
|---|---:|---:|---:|---:|---:|
| $F$ | 1 | 4,067 | 3,330 | 59 | 23,323 |
| $A$ | 172 | 1,072 | 123 | 58 | 2,653 |

* The 7,397 corrections to $F$ agree entry by entry with the submitted table. Its last overestimate is at order 8,023. Both predictions last give an admissible overestimate at 1,065.
* At order 2,653 the predicted $A$ is 18251522204459726075749983573, below the accepted 18251546309734693400355480924. The vector $(713,144,-233,-1610,-344,158,349,-464,921)$ has the exact predicted dot product and costs 2,285 and 2,651. All later finite orders agree with $A$.
* Including the step to order 23,324, I counted 4,483 decreases and 18,840 increases with no equality. There are 636 additional decreases and 47 missing decreases relative to the eventual rule. The 683 indices agree exactly with the sign corrections. The last is the increase at order 11,394 where the eventual rule predicts a decrease.

Together with the uniform theorem these checks give the four sharp cutoffs 2,654, 8,024, 11,395 and 23,324 for the properties in the paper.

## Batch integrity

I regenerated all 66 batch inputs and checked their exact bytes against the runs. The 23,152 rows partition orders 172 through 23,323. All 185,216 old weight relations had the required weighted sums. I recomputed the SHA-256 hashes of inputs and outputs, matched the raw diagnostic counters and summed the per-order counts. Each moving target improved its cap, including the revised order 301. No answer row had a remaining field for a skip costing more than two copies. I obtained 283,582,166 shared nodes, 235,658 contact closures, 18,250,940 residual boxes, 7,595,927,951 individual nodes, 1,490,587 direct tests and 1,395,251 learned shifts.

I ran `python3 -B replay.py --quick` and matched both final transcripts. I compiled the submitted C++17 source separately with `-O3 -DSCALAR` and replayed batch 21 (25 orders of model 0 below 280) and batch 46 (the singleton order 199). The outputs and diagnostic streams matched byte for byte. Together these two replays traversed 91,564,731 individual nodes and made 16,384 direct tests.

My review includes the global proof rules and batch checks above. I did not independently repeat the entire large covering run or reprove the earlier uniform and prefix classifications. This is an internal computational review, without formal verification, external specialist review or a priority search.
