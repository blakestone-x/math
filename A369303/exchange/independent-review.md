# Independent review of cutoff exchanges in A369303

**13 December 2026 · PASS for the eight finite continuations, conditional on the preceding restarts.** The [exchange manuscript](../A369303/exchange/proof.tex) and [transcript](../A369303/exchange/trials.txt) agree with an independent computation. The sum of additional outputs is over eight separate trials. The eventual leading-8 bit remains open.

## Source and scope

I checked [Shannon's sequence entry](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq) and the [definition of comma transform](https://github.com/oeis/oeisdata/blob/main/seq/A367/A367360.seq). The older final digit selects the request and the newer first digit ends it. A zero selector leaves just the newer first digit.

The [grouped-request proof](../A369303/groups/proof.tex), page seven, supplies the eight restart states. I used its eight values of $K$, recomputed the $K$th positions, and checked the preceding output residues $8,9$ from $E-2,E-1$. The absence of accessible earlier holes is an inherited hypothesis. I did not reprove the earlier large-history transfer or the equivalence to the final bit.

**Two details were clarified during review.** The trial-eight prefix of $E$ ends in 8. The original draft's unconditional claim about the last prefix digit was false. Recomputing all eight prefixes gives terminal digits $0,2,3,4,5,6,7,8$. Their missing pairs are exactly the prescribed two per trial. Every final occupied offset is below $10^{13}$, so the first digit of its padded 14-digit suffix, and that of every smaller contender, is zero. That blocks cross-boundary hits throughout these computations. The corrected manuscript distinguishes virtual rank queries from actual choices. Also, the exchange proof now needs no assumption that a trailing ordinary cutoff always lies below the old leader. The third tape is unaffected by exchanging the exceptional labels.

## Independent long calculation

I ran the submitted Python programs with assertions enabled. Both outputs matched byte for byte.

~~~sh
python3 -B trial.py | diff -u trials.txt -
python3 -B check.py | diff -u checks.txt -
~~~

Separately I wrote a C++17 evaluator starting with the eight values of $K$. It encodes two seen-pair bits and the last digit's class among the two exceptional selectors and all other digits. Its search uses a maximum **excluding** each block's terminal endpoint, hence a zero prefix maximum at a singleton regardless of the unit score. For rank reconstruction I used a 78-step history, intersecting all three count intervals with the fixed-sum plane, the two-rank difference bound when applicable, and the maximum increase of two per lag. I attempted endpoints 17 to 43 steps earlier than the safe bound. The long shared stretches were simulated one choice at a time with a four-digit suffix lookup for the ordinary list. This avoids the compressed shared-run recurrence in that part of the verification.

| Trial | First exchange | Last 8-pair answer | New answer |
|---:|---:|---:|---:|
| 1 | 59,660,409,754 | 72,899,204,637 | 72,899,204,679 |
| 2 | 80,136,951,885 | 88,194,702,122 | 88,194,702,171 |
| 3 | 76,350,447,677 | 84,162,829,665 | 84,162,829,672 |
| 4 | 76,251,360,341 | 83,976,259,664 | 83,976,259,673 |
| 5 | 76,996,637,793 | 84,960,234,402 | 84,960,234,474 |
| 6 | 77,740,563,864 | 85,953,410,747 | 85,953,410,750 |
| 7 | 80,562,273,724 | 88,638,675,256 | 88,638,675,356 |
| 8 | 80,628,540,788 | 88,738,379,530 | 88,738,379,557 |

Both answer columns are offsets. Every new answer contains both exceptional pairs. In trial seven the former leader is shared, so the trailing tape after repartition ends at 88,638,675,255. This is one less than the actual old answer. The two notions cannot be substituted.

The independent run found **76,656** order changes before the first contact. At step 580,269,415,916 the selector is 6 and the output offset is 575,466,070,200. The last two offsets before this step are 626,437,599,876 and 569,999,999,999. I matched all numeric fields of all 91 batch rows, including singleton batches. The two later shared stretches took exactly 4,223,516 and 478,365,442 choices in the literal replay. No count of order changes after first contact is needed.

The final counts were $(1023123932702,919908588865,6858778387424)$ in priority order $57,87\text{ only},\text{ neither}$. The two latest offsets were 8,799,999,999,998 and 8,799,999,999,999. All values below $H=8800000000000$ are used. A separate two-state avoidance count verifies the number of 57 matches from $H$ through $8820834573389$ inclusive. If $a_j,b_j$ count avoiding continuations after a non-5 and a 5 respectively, the initial pair is $(1,1)$ and the next is $(9a_j+b_j,8a_j+b_j)$. Subtracting avoiding counts in decimal prefix blocks gives 1,810,908,991 matches. Thus
\[
8800000000000+1810908991-556697791=8801254211200.
\]
The first seven exchange times sum to 527,698,645,038. Adding these once gives **9,328,952,856,238**.

## Why the tests are sufficient

* **Occupied identities.** Every used exceptional match is on the consumed prefixes of the first two disjoint tapes. Before an exchange all exceptional positions through the old leader are occupied. No exceptional position above it has appeared. The first trailing match above it may be shared and precede the next trailing-only position. Reassigning the union through the old leader and including that single new answer preserves the exact occupied set. Before first contact the leading tape ends at the actual latest answer to its selector. In a shared run the order changes precisely at changes in the exceptional selector subsequence.
* **Event exclusion.** In an aligned ten, terminal digits $r,s$ always have the same class, so the three partial tens and the two pending selectors contribute at most five in the difference bound. At an exchange test the next trailing-only position, even if the winner is earlier. At contact every smaller position has appeared. Every $C$ answer was an ordinary minimum, so the contact also exceeds the old $C$ cutoff. The final manuscript makes that fact explicit. For a contact below the initial leading cutoff the already occupied later $A$ positions supply exactly the extra term in the third prefix test.
* **Bounds and reconstruction.** When the first possible trailing rank is reached, maximizing the leading rank in the count of terminal $s$ digits gives a lower bound for the required third-tape count. The time bound subtracts one before reconstruction. The pending selectors at a given step supply exactly the next two tape increments. The interval map overestimates feasible states because each terminal count is monotone in its own rank. Singleton results at three times determine the exact last two answers. The program checks that the necessary tape entries exist. There is no assertion that arbitrary intervals converge.
* **Other groupings.** During a contact batch the first unused $C$ position is fixed. If $A$ could first precede $B$ below it, every earlier offset would be used and the score $D$ there would be at least $I-2$. The strict test rules this out. The pending leading count is nonincreasing in its rank when the other two counts are frozen. In a common run, the sum of both pending counts would exceed two if the ordinary tape reached $U$ before the target. These are separate safety arguments. Both are required before the lag calculation.
* **Extrema.** Concatenation keeps both endpoint maxima and the cross sum of the left suffix with the right prefix. An empty interval contributes zero. Scores still change with the final digit after a pair has matched. The author's inclusive upper bound in pruning may lead to extra searching, but the leaf comparison tests the strict prefix. My strict-prefix implementation obtained the same events.

## Randomized and damaged states

With seed 36930315 I checked 4,032 independent total, prefix, suffix and interval tuples on aligned thousands, including continuations after hits, and 8,064 bounded first-crossing searches against direct enumeration. I generated 500 small trials across 100 distinct ordered digit triples. The common prefixes contain every nonexceptional request. Random list cuts respected complete occupation through the last ordinary selection. Ten independent decimal request cursors and a set of used values provided the reference through the first event or 1,400 choices. I checked 14,319 sampled single steps, 1,143 reconstructed endpoints, all 500 occupied sets, 238 exchanges with repartition and 34 contacts.

In every trial I also replaced one interior occupied leading match by a later unused match ending in the same digit. The total occupancy and every terminal-digit count survived. The next leading answer changed in all 500 cases. The proof needs the prefix property.

A second damaged example illustrates why complete occupation through the ordinary cutoff matters. For $(d,r,s)=(3,1,6)$ take ranks $(91,11,1135)$ and pending offsets $(-6,-54)$. The cuts are $(1357,634,1188)$. An ordinary contact at 635 is immediate, yet the search assuming a legitimate history returns trailing rank 22. This artificial state could never have followed a greedy ordinary choice at 1188 with 635 still unused. It does not contradict the claimed continuations.

This is an internal review of the finite proof and computations. It supplies neither formal verification nor a resolution of the eventual leading-8 bit.
