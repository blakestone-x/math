# Independent review of queue balances for A369303

13 December 2026 · Internal review of [the manuscript](proof.pdf), both theorems and the finite checks

**Pass after correction.** The eight prescribed trials at the substitute scale $10^{31}$ each need fewer than $10^{28}$ greedy outputs. The active-hole bound of $6\cdot10^{24}$ starts at a clean record in the immediately preceding block. Two individual cutoffs switch relative order more than $6\cdot10^{21}$ times in each trial and in the indicated part of every sufficiently late genuine history for fixed seeds. The result leaves open aggregation and other ways to skip choices. It does not evaluate the eventual bit.

An early version of the interval calculation discarded a matched subtree after retaining only its total. For a proper set of pair types the positive drift makes some matched leaves positive. The corrected calculation retains the full tuple for matched branches. I independently kept a match flag through the final digit and obtained the same bounds. The revised statement also specifies the block of the clean record.

## Queue identity and rank bounds

At a cutoff every smaller match above the start has appeared by minimality. Taking the union over types gives the used set exactly. The score of new holes equals the score of the newly traversed interval less the score of all outputs. Counting matching outputs gives all requests of the chosen types plus the outside choices. The two-step shift contributes the indicator sum of the two entering digits less that of the two leaving digits, of absolute value at most two. In particular the outside-choice term has a plus sign. I also checked this identity directly after each of 8,100 steps across nine artificial histories with five sets per history.

I used a ten-state transfer retaining the last digit. At each extension the new coordinate is the sum of the old coordinates, omitting forbidden predecessors when the new digit is $d$. Subtracting the two avoidance vectors for nested sets reproduces the extrema $125102/526781$ and $21672735744559960/145580595285369619$ at suffix lengths eight and eighteen. The rounded excess is $148198100452030579$. The four-digit inequalities also hold.

The extra weight for final digits outside the top group is valid because the other outputs in the terminal interval of steps are restricted by a single value threshold. The selector lag and ceiling fit inside the additive three. Matches introduced by extending the tested suffix to the left form a nonnegative periodic increment, so one period suffices for each increment's error.

I minimized forward over nondecreasing weights for each rank, allowing all suffix lengths from 0 through 30. For an intermediate weight $c_s$, add $e_s+c_s(D_s-D_{s+1})$ to the least preceding cost at weight at most $c_s$. At the final rank add $e_i+c_iD_i$, include the selector error and divide by $c_i-1/\beta$ when positive. This optimization can improve the backward choices in the manuscript. After maximizing over the permitted ranks of $dd$, I obtained the following bounds using the same suffix lengths as in its table.

| Missing pairs | Independent bound | Quantity |
|---:|---:|---|
| 9 | 23,611,356,693,069,110,239,439 | Holes above rank nine |
| 8 | 41,221,969,763,492,705,791,803 | Holes |
| 7 | 26,645,025,388,009,454,606,280 | Holes |
| 6 | 2,855,297,812,348,094,802 | Holes |
| 5 | 10,310,789,724,819,700 | Holes |
| 4 | 1,988,648,962,147,659 | Holes |
| 3 | 291,187,049,693,426 | Holes |
| 2 | 2,538,352,374,521 | Distance |
| 1 | 219,765,314,128 | Distance |

## The whole-block cap and the last two levels

At the last singleton selecting a nonbare value $z$, fix a pair $r$ matched by $z$. Both that pair and the singleton have cutoffs at most $z$. Every value above $z$ through the current maximum avoiding the other eight pairs is therefore a hole. This gives the reset bound on a single interval. Maximizing over all actual digits and predecessor flags gave a reset error ceiling of $349805216700412814599$. By tracking extrema of prefix sums and the largest rise, I obtained a bare-score maximum of $1374943677330085315398501$, including suffix-plus-prefix intervals. A full 30-digit block has negative total for each digit. These values, even with the manuscript's rounded rank-nine allowance, give the stated global cap.

I reconstructed every marker at $10^{31}$ including its join to the preceding nine. The successive levels are nested. The draining inequalities through level three have minimum slack $3667979999999486/5$. At levels two and one the first clearing phase gives upper bounds of $348600000000100$ and $9280000000100$ holes against budgets of at least $507139999999980$ and $12921999999980$ respectively. The one-type and two-type interval maxima in integer units are $527014329588900$ and $1314830304072240$.

The first-failure argument correctly treats an outside choice at the failure step. A universal choice fills a hole or increases the maximum by one, so the hole count is at most the new budget plus $0.1$. At the selected value, all earlier holes have been cleared and the contacted pair cannot have a higher cutoff. The other missing type can remove matches in only the initial strip. Among ten-digit suffixes avoiding that optional type, the minimum fraction matching the contacted pair was $872348501/10^{10}$ over all allowed digits and prefix states, exceeding $0.08$. The two strips leave at most four partial blocks.

When one missing pair selects a match to the other, every possible type matches the selected value. Consequently it is a record, and no hole matches the selecting pair. The joint potential estimate must be established first, since the individual estimate uses it at the same time. Subtracting the selecting pair's final-digit count is then exact. I checked all the margins, including the no-contact case and final clearance of level zero.

## Crossings, order switches and implementation

At each crossing the old omissions are restored. With the stated $N_q$ the inherited zero-selector inequality exceeds twice the allowed omissions plus one. The first selection of $qT$ can only use the singleton $q$. On the right, even one zero between $q$ and the padded 30 digits suffices under scale substitution, since no requested pair ends in zero. On the left there are enough nines to preserve every eligible pair. The largest conservative bound $B-Z+N_q$ is $9188587868482818000000000001$.

The selected types match the entire remaining part of level seven and both differ from $d$. The previous slope bound keeps the next $10^{24}$ choices there. Within a cutoff strip the two final digits have identical eligibility on each full ten. The two partial tens have opposite possible signs of imbalance, so together contribute at most one in absolute value. The twenty strips and the lag therefore give discrepancy at most 24 on every interval of steps. Every run in the restricted subsequence has length at most 24. Each chosen cutoff passes the other because these types take the least unused value. This proves the switch count, including in genuine histories since the common clean record is attained there. It only obstructs partitions fixing every individual order.

I replayed the verification, short trial and literal-check transcripts and rebuilt the eleven-page source. For artificial widths 52, 187 and 279, literal simulations at $10^{31}$ and $10^{76}$ had identical translated choices and retained holes, using 1,412, 3,804 and 5,640 outputs respectively per scale. The cutoff code agreed with the literal choices. I also tested 1,500 additional bounded digit searches against direct enumeration.

I did not run the full eight trials. This review uses the earlier density, stabilization, recurrence and window results where cited. It is an internal mathematical and computational check, without formal verification.
