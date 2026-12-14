# Independent review of A369303 predecessor budgets

14 December 2026 · [Manuscript](../A369303/predecessors/proof.pdf) · [Source](../A369303/predecessors/proof.tex) · [Certificates](../A369303/predecessors/README.md)

**PASS.** I found no blocking error in the six necessary pre-test counts or in the conditional three-answer order. The bounds do not show that a minimizing history can occur. The actual inherited trial has yet to supply any of the three counts, and the eventual leading-8 bit remains open.

## Inherited history and timing

I checked the [boundary reduction](../A369303/boundary/proof.tex), especially the starts on page 6 and the transfer and protection arguments on pages 10–12, against the [earlier retirement argument](../A369303/retirement/proof.tex). The restart preserves the individual older omissions. At $qT$ the active omissions are within the last $10^{27}$ positions and have cardinality at most $19\cdot10^{23}+100$. Stopping at each successive singleton removes every surviving smaller value containing its digit. An answer below $pT$ during the eighth transition is therefore an omission from some $q\le p$ lacking $q,\ldots,7$. Running a fresh artificial history at the eighth start would lose this information.

At $\tau_p$ all smaller unused values below $pT$ also lack 8. The answer leads in $[p,8]$ because the transition stays below $9T$. Every subsequent request ends in this range, and no such request can use a smaller hole. The test request itself is the singleton 8. Thus all requests ending in 9 occur strictly before $\tau_1$ and those ending in $t=1,\ldots,6$ strictly before $\tau_{t+1}$. This argument allows coincident tests. No count substitutes the state after a test that might itself remove an element of $A$.

## Interval penalties and conditional suffix counts

I recomputed the five families of 512 interval scores independently. I traversed the 27 free digits in decreasing lexicographic order, with state given by the full previous digit and a viability flag for the deleted alphabet. Each leaf carries the positive reward less the penalty or just the negative penalty. A banned transition contributes an all-zero run. For each concatenation I tracked the minimum and maximum running sum and the largest rise above an earlier minimum. Reflection preserves the maximum interval. I retained 9 as the incoming digit. For $q=1$ a prefix already containing a forbidden 99 would make the true score identically zero, and ignoring the earlier hit can only increase its nonnegative maximum.

All 50 maxima by cardinality agreed. Active selector sets are nested as values increase, so the same size cannot return with a different set. This justifies adding one maximum per size, including the strip of size zero. Charging the common penalty on at most the crossing bound and flooring each contribution gave cumulative budgets

$$
3,299,655,071,434,\quad
2,701,637,488,394,773,\quad
459,404,287,615,396,401,
$$
$$
28,223,477,490,602,088,164,\qquad
878,933,278,762,627,182,072.
$$

For the pair transfer it matters that high-ending cutoff prefixes are removed first. A surviving earlier match of the required pair was used, yet could only have been used by a low-ending request. Its immediately preceding output is below $bT$ because a leading 9 above $8T$ would require reaching $9T$. Distinct answer positions give distinct predecessors. The removal can discard other matches, which only weakens the bound.

There is no independence assumption for overlapping pairs. After fixing the prefix, a miss at the preceding starting position can forbid the next digit $v$ if the prefix ends in $u$. Since $u\ne v$, placing $uv$ now remains legal. Conditioning can only decrease the denominator in this comparison. Earlier misses are already decided. The last two positions permit at most $10+9\cdot9=91$ continuations, and the containment estimate uses only internal starts. A singleton in the low alphabet gives the same implication by choosing a different nonzero low digit before it.

I checked the continuation bounds at outward grid size $10^{-16}$. For sorted counts $c_i$, among endpoints with exactly $i$ upper choices the numerator of the next upper ratio is fixed. Its denominator is minimized by putting the upper choices on the $i$ smallest counts. Evaluating just these ordered vertices independently gave 1,890, 2,142 and 1,596 profile-depth checks, with upper bounds below 205.997, 156.189 and 130.576. The denominator includes the 7 continuation after zero. For the split loss I iterated the unrestricted ten ending-digit counts with the new 7 count equal to the old zero count. There are at most $10(8-b)+3$ cuts including endpoints. The resulting bounds on unused members of $A'$ were

| $b$ | Upper bound |
|---:|---:|
| 3 | 5,337,359,562,921,993,045 |
| 4 | 226,547,018,015,639,063,627 |
| 5 | 5,443,505,182,177,791,189,960 |

The same absolute residual bounds apply to $X'\subseteq A'$. I checked the sign in the last elimination. The bound $(M+E)/\alpha-M$ increases in $M$, so the upper predecessor budget can be substituted.

## Last ten and strict minima

The counted singleton-7 answers number $p+1-|D|$. After the first two, an answer either spends the unique available leading-7 zero ending $f_0$ two steps earlier, or spends its immediate predecessor containing a digit in $[p,6]\cup\{8\}$. Such a predecessor is among $f_p,\ldots,f_6,f_8$. If the first two are separated, the second is charged too. Consequently $|D|\ge2p-10$ and equality requires consecutiveness.

For consecutive first answers the position $U$ just before $f_0$ leads with 7 and ends in 0. The value $v_{00}$ could only use a common word, and an unused smaller $U$ above the clean record would have matched it. Thus $U=v_{r0}$. Its row mate $v_{r9}$ appeared earlier in time and required a word absent from $U$. Rows 0 and 7 have no such word. The others require $r9$ strictly before $\tau_1$, since the approach to crossing requested words ending in 7. Also $r\notin D$. For each surviving uncut thousand above the singleton $r$ cutoff, appending $0r9$ breaks any blocked join and uses an earlier match of this request. At most $999C_1+73,000=3,296,355,416,435,566$ relevant omissions remain. For $r=8$ the singleton cutoff has not reached the protected region before $\tau_1$, so the full outside band qualifies.

For an independent count I ranked complete 30-digit numbers strictly below each endpoint. For each first differing digit, I summed legal continuations by a ten-state transition matrix with the prior digit as state. I counted outside the last hundred by subtracting ranks at $B-L$ from ranks at $B-100$. I obtained $|A'|=10,866,939,237,259,914,117,965$ and $|X'|=762,499,536,049,318,909,954$. I retained larger direct sets as well as the smallest sets, and handled $r=8$ as its own row. The resulting 22, 66 and 52 cases gave the following separate lower bounds.

| Deadline | $a_p$ | $x_p$ |
|---|---:|---:|
| $\tau_5$ | 5,423,434,055,082,122,928,005 | 292,928,710,989,526,849,594 |
| $\tau_6$ | 10,584,490,831,702,275,069,411 | 611,103,148,438,666,970,952 |
| $\tau_7$ | 10,861,601,877,696,992,124,920 | 757,162,176,486,396,916,909 |

For $p=7$ and $D=\{3,4,5,6\}$ the remaining row is 1, 2 or 8, so the transfer at $b=3$ or the full-band loss bound applies. Exact cross-multiplication confirmed all six strict percentage statements.

## The conditional order and reproducibility

I recovered the two strict deficit thresholds 10,091,699,258,363,787,001,793 and 10,640,392,219,244,275,054,338. The second excludes a common request into the final hundred and excludes $1,2,3$ from $D$ by transfer at $b=4$. The first excludes consecutive first answers by the singleton-row argument. Hence $D=\{4\}$ and $B-6$ was taken before $\tau_5$. Five singleton-7 answers remain, only the first free. All four charges are needed, including the charge to $f_0$. The intervening leading-7 value cannot use the singleton 7 since that would take $f_1$ immediately. The only possible pair is 97 on $f_7$. The next singleton takes $f_1$. This forces the consecutive trace $B-10,B-3,B-9$ via $7,97,7$ strictly after the test.

I reproduced all three package transcripts and the preceding boundary and retirement verification transcripts byte for byte. The literal seed replays are diagnostic. In particular at 8,000 a post-test leading 9 is possible and the large-scale restriction fails. I did not run the decision trial, establish reachability of any extremal count, or infer a value of the bit. This is an internal mathematical review. External review and formal verification remain open.
