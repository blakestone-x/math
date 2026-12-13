# Independent review of A369303 clearance before the singleton-8 test

13 December 2026 · Internal adversarial review of the [manuscript](../A369303/clearance/proof.pdf)

**PASS after correction.** The first draft omitted two possible suffix requests ending in 9. The author repaired pages 3–4 and the accompanying explanation. The weaker count suffices for all the numerical claims. I found no remaining blocking error. Clearance and the eventual bit remain open.

## Scope and order of events

I checked the hypotheses against the [boundary proof](../A369303/boundary/proof.pdf), especially pages 10–12, and the [stabilization argument](../A369303/stabilization/proof.pdf). The history is the exact eighth trial at $T=10^{29}$ with the inherited holes from the preceding trials, or the true process at sufficiently large scales. A freely chosen earlier history could change the answers.

At the previous stop $7T$ every remaining smaller hole lacks 7. The first crossing of $B=8T$ uses a pair ending in 7 and leaves the specified set $A$ untouched. The transition stays below $B+10^{27}<9T$. The first occurrence of $B$ can answer only a singleton 8 since every other contiguous word of length one or two in $B$ ends in zero. This ensures the test exists by the stop. An earlier singleton 8 answered **below** $7T$ need not exhaust the inherited values containing 8.

At the first singleton 8 answered at or above $7T$ from the crossing onward, minimality exhausts every smaller match. Any inherited hole still available lacks both 7 and 8. The test answer leads with 7 or 8, so the next request ends in 7 or 8 and cannot use an inherited hole. The upper bound keeps this induction valid through the stop. The test can be the stop itself. Its answer contains 8, so it never consumes a target in $X$.

## Lag two and two different counting intervals

For a post-test target $a_j$ in $W_w$, the preceding output leads with 7 because the target lacks 8. Since the target has no pair $r7$ for nonzero $r$, the request is singleton 7 and $a_{j-2}$ ends in zero. The first such answer exhausts all smaller leading-7 values. After discarding the first two such targets, both predecessor times are at or after that first answer. Thus $a_{j-1}$ lies in $W_w$. If it contains 8, charge that position. Otherwise the request that took it could not end in 8, so $a_{j-2}$ leads with 7 and belongs to $W_w$ as well. Charge that zero-ending position. Both inventories were unused immediately before the test. Each time shift is injective, and overlap between the two classes is harmless. This proves $x\le y+z+2$.

For the last thousand, starting earlier at the crossing, an immediate inherited predecessor costs one of the $G$ edges. Among the rest the first two singleton targets again suffice as exceptions. A zero-ending output two steps back might now be inherited, but it is followed by a member of the last thousand and belongs to $G_0$. No crossing answer is a target. With 528 targets and capacities 271, 100 and 2 the inequality gives $G+G_0\ge155$. Since $G_0\le G$, one needs $G\ge78$.

## Suffix audit and correction

I enumerated the 90 possible requests on the actual terminal words for $8\cdot10^{29}$. The last ten have eight targets, one number containing 8 and one ending in zero. After excluding the common requests $7,9,79,99$, the targets ending in 0 and 9 have no possible request. Each of the other six permits just $t$ and $9t$ for its own last digit. To clear the eight, at least four distinct low digits must have been used in this way before the test. A common request reaching any of the last hundred would already exhaust all of $A$ outside that interval.

With exactly four digits and no corresponding singleton, the four pair requests must all have reached their last match in the last ten. Greedy minimality removes every position in the last hundred matching any of those pairs. For all 15 masks I independently counted the following populations.

| Population | Targets | Contains 8 | Ends in 0 |
|---|---:|---:|---:|
| Last hundred | 65 | 19 | 10 |
| After deleting four pair classes | 29 | 15 | 6 |

At least $29-15-6-2=6$ residual targets appeared before the test under the clearance assumption. The first draft counted all six requests as pairs of low digits. For $D=\{1,2,3,4\}$, suffixes 59 and 69 both survive and match their own pairs. An inherited predecessor below $T$ could lead with 9. For every mask the residual possibilities are exactly 14 suffix requests, with tens digit outside $D$ in $1,\ldots,6$ and final digit in $1,\ldots,6,9$. Each can take just one such suffix. Only two end in 9, leaving at least four low-digit pairs forced. The corrected proof uses only three. No threshold depends on the discarded stronger assertion.

## Independent integer counts

I reproduced all three submitted transcripts and rebuilt the corrected six-page PDF from source with identical extracted text. I used a third count on full 30-digit decimal strings. For each forbidden set form the ten-state transition matrix allowing a digit exactly when its singleton and incoming pair are admissible. Starting with all ten terminal counts equal to one, tabulate unrestricted completion counts by length. Scan an endpoint from the left, summing completion counts below the current digit along its surviving prefix. Subtract the rank at $B-L$ from that at $B-100$, and separately from the rank at $B$. This uses the entire common prefix and its join to the free digits. Leading padding cancels between the endpoints.

I constructed the lists independently and compared all 6,792 component counts against both the author's forward recursion and the reverse complementary-offset calculation. The full counts were 10,866,939,237,259,914,118,047 and 762,499,536,049,318,910,019. Removing the last hundred subtracts 82 and 65. Subtracting the additional avoidance counts gives these minima outside that hundred.

| Class | Lists | Minimum in $A'$ | Minimum in $X'$ |
|---|---:|---:|---:|
| Five pair classes | 6 | 9,924,336,348,768,124,518,781 | 731,727,551,258,172,315,670 |
| Four and one singleton | 90 | 10,710,662,019,708,865,691,379 | 757,652,288,187,111,912,444 |
| Four and three further pairs | 3,300 | 10,116,142,147,323,887,964,961 | 738,270,873,734,772,139,673 |

Both first-row minima occur at digits $1,2,3,4,5$. Writing $U$ for that row's second minimum, $10000U-9596|X|=329,964,652,458,896,157,676>0$. The fraction is approximately $95.9643274\%$. These are lower bounds on distinct uses strictly before the test. The proof already works assuming clearance of $X$ in the last hundred alone. Thus failure of either minimum forces a member of that smaller target set to survive the stop. By the inherited stopping criterion this forces the sparse bit.

## Actual-seed counterexample

I independently materialized sorted candidate lists for every request by inspecting the digits of all positive integers through one million. Starting with seeds $1,2$ I discarded used candidates from the indicated list and took its smallest remaining value. Every requested list remained nonempty at selection through the output 800,000, so truncation could not change any answer. First occurrence times reconstruct the tests, stops and inventories.

| Boundary | Crossing index | Test index | Stop index | Maximum | Later below $7T$ |
|---|---:|---:|---:|---:|---:|
| 8,000 | 2,065 | 8,252 | 8,740 | 10,711 | 39 |
| 80,000 | 69,185 | 78,853 | 83,460 | 92,801 | 362 |
| 800,000 | 731,300 | 787,664 | 825,000 | 895,617 | 0 |

At 8,000 the crossing took 8,011 by request 11. The test took 7,080. The six still-open last-ten targets 7,990, 7,991, 7,992, 7,993, 7,994 and 7,999 subsequently all answered request 99 following outputs above 9,000. This exposes the failure of the two-leading-digit restriction. At 800,000 I confirmed that 456 of the 528 last-thousand targets survive. Neither finite history determines the eventual bit.

The review checks the stated uses of the inherited boundary and stabilization results. It does not reprove all earlier papers or evaluate the actual large-scale test. External review and formal verification remain outstanding.
