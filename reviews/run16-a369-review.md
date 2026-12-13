# Independent review of the A369303 boundary argument

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking error in the [manuscript](../A369303/boundary/proof.tex), [summary](../A369303/boundary/README.md) or [numerical certificate](../A369303/boundary/verify.py). This is a conditional advance using the project's earlier [stabilization](../A369303/stabilization/proof.tex), [recurrence](../A369303/recurrence/proof.tex) and [symbolic](../A369303/symbolic/proof.tex) arguments. I checked the applications of those results here. The **leading-8 bit remains open**.

I checked the [OEIS source record](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq) and ran the three Python scripts with assertions enabled in an isolated copy. The outputs of verify.py, progress.py and check.py matched [verification.txt](../A369303/boundary/verification.txt), [progress.txt](../A369303/boundary/progress.txt) and [checks.txt](../A369303/boundary/checks.txt) byte for byte. The diagnostics include 360 score summaries, 140,000 terminal counts, 480 alphabet checks and 35 artificial runs. I independently rebuilt the twelve-page manuscript with Tectonic. The local pdfLaTeX format was unavailable. The author corrected a page reference and clarified the predecessor condition before the final PDF.

## Rank and entry bounds

Until the first crossing, all choices lie above the clean record because every request contains the old leading digit and every earlier hole lacks it. Selector cutoffs therefore give an exact union of occupied prefixes. For the last time $u$ below or at the next ranked cutoff $L$, apply the slope inequality at $u+1$. The strict inequality $M_{u+1}>L$ gives $\beta(v-u-1)<D+\sigma$, justifying the ceiling. Only the first $i$ selectors can account for choices above $L$. The two-place shift bounds the excess of outside endings above $L$ by the excess of inside endings below it, plus two.

For $d\in I$ each lower-ranked selector is a non-$d$ digit. Aligned tens balance these digits within one per cutoff strip. A prefix and suffix imbalance for the same two digits have opposite signs. Thus the charge average pays at most $24(10-i)$ for imbalances, covered by the residual allowance. Sorting before clipping is necessary below the level threshold. The strip containing any lower-ranked answer is reached by at least as many cutoffs as the rank of that answer, so the nonincreasing charge factors have the correct direction. When $d\notin I$, the improved four-digit estimate is applied only after the preceding level has been cleared of its older active holes. For the analogous hole count I directly checked $A_3(s,0,p)/A_4(s,0,p)\le1000/(10000-108s)$ for $0\le s\le6$ and each possible join flag.

In the global maximum argument, the coefficient $8/9$ on the lower bound for the bare potential exceeds both exceptional-contact coefficients. Hence testing at the proposed cap suffices even if the maximum is larger. In the doubled-digit case the resulting slack permits the second rank bound. The bare upper bound is below $1.595\cdot10^{24}$ while the required lower bound exceeds $1.724\cdot10^{24}$. The high-level transfer uses the true entry hole count in the duration estimate. The worst value is the cap $P$ since the leftover coefficient is $1-\delta>0$. This also forces clearance of the earlier active holes before descent to the next level.

## Backward contacts

I checked the enlarged-selector argument with $i=|I|$, $a=3/40$, $E=750,000,000$, $D=i(B-N)+C_I$. At an outside choice $z$ matching $r'\in I$, the cutoff of $r'$ is strictly below $z$. No guaranteed type can have reached above $z$, since $z$ was still available. Thus the upper holes in each nonempty strip avoid at most $b-1$ other missing pairs. Adding $r'$ to the avoidance automaton can only increase the join flag. The three tested join cases cover this, including the case when the prefix itself already matches $r'$. The two partial blocks per strip cost at most $a\cdot2\cdot10^9\cdot5=E$.

For an ordinary contact with another missing type $s$, every hole matching $s$ is above $z$. Write $Y$ for the number above $z$ and $C^+$ for those already counted by $I$. The inequality $aY\le C^++E$ gives

$$
C_{I\cup\{s\}}\le C_I-C^++Y
\le C_I/a+E/a.
$$

The coefficient on $B-N$ increases by $(i+1)/i\le2$, while $1/a=40/3$ and $E/a=10^{10}$. This proves the factor **14** with the stated additive reserve. A contact by a guaranteed type instead leaves all holes above $z$. Combining $H\ge9N-200$ with $i\ge9a$ pays $a(9B-200)-E$, exceeding every allowed loss.

The smaller factor **2** is used only for $b=2,i=1$. The two missing types then both match $z$, as does every guaranteed type. Any earlier greater answer would have passed the unused $z$, contradicting minimality. Thus $Y=0$ and adding the choosing type contributes no new matches. With three possible missing types a greater answer by a third type need not have seen $z$. The general factor is indispensable for that logic.

I independently recomputed the scores from cumulative minima, maxima and maximum rises on decimal strings, retaining only the two Boolean states for membership of the previous digit and whether a hit has occurred. I checked every subset of every applicable marker group, including the drift on already matched blocks. Each rounded maximum and accumulated loss agreed with the transcript. The final losses in row order are bounded above by

$$
67\,225\,132\,039\,353,\ 4\,681\,427\,808\,414,\ 1\,617\,455\,437\,656,\
342\,847\,283\,648,\ 105\,652\,712\,944,\ 31\,958\,954\,109,\ 9\,728\,357\,622 .
$$

Both strict comparisons survived using the rounded-up initial bound and rounded-down budget. On each repeat row the old endpoint supplies the next initial zero count. Holes may still lie below that cut, but all lie in the same guaranteed prefix interval. This is precisely the invariant the score proof needs. The increase in the record is at least the new length minus 100. The drop in slope does not require carrying the previous affine majorant. At the final level the maximum number of exceptional requests prevents $10^{11}-2$ consecutive-in-value records before clearance. Hence the two last records are consecutive in time as well.

## Endpoint advance, transition and terminal holes

I extracted the old marker words from the symbolic manuscript, the eight drained durations from [groups/splits.txt](../A369303/groups/splits.txt), and the first seven exchange times plus batch 91's endpoint from [exchange/trials.txt](../A369303/exchange/trials.txt). For old first-free position $X_0$ and drained duration $D$, the reconstructed $E=X_0+D-K$ is exactly the next multiple of $10^{14}$. Each new first-free position $X$ contributes $X-X_0-D-t$ further outputs. At the common $10^{31}$ scale the drained and exchange totals are 115,004,406,131,650 and 9,328,952,856,238. The new advance is exactly **41,707,605,252,385,401,166,641,012,112**. This counts forced endpoint displacements without asserting an explicit intervening order.

I checked all eight nested prefix starts and every required length, including the sums for repeated rows. At scale $10^{29}$ the largest trial bound is 873,828,687,858,384,800,000,000,000. The joins retain at least two nines on the left and two zeros on the right, preserving all pair tests at larger scales. Frozen older omissions are bounded using the original strip counts before deletion. Excluding a predecessor digit also excludes every word whose fixed prefix already contains that digit. For a surviving prefix the join flag is unchanged. The transition union counts used values even when they were taken by a different request. After the last two possible zero endings are discarded, each old answer can spoil at most two zero witnesses. Thus the stop is forced within the budget.

I independently counted bare suffixes by a left-to-right automaton tracking whether the lower limit had been exceeded and whether the preceding digit was nonzero. In all seven cases I checked the maximizing width, the count at $L$ and the increment at $L+1$. For $d=7$ one maximizing width is $2\cdot10^{24}$. The suffix maximum is $108\,669\,392\,372\,599\,141\,180\,500$. The last band has length **95,045,658,763,195,997,638,984** and contains exactly **10,866,939,237,259,914,118,047** bare values. Excluding 8 leaves exactly **762,499,536,049,318,910,019**.

The first singleton selecting inside the larger band excludes all lower accessible candidates. Counting zero endings from there, with two pending selectors, gives the contradiction used in the proof. The crossing itself cannot remove a smaller hole. These are counts of a specified subset at first crossing. A return to an older leading digit can still remove such a hole before the output equals $8T$. Neither the manuscript nor the summary claims that the necessary supply of predecessor steps is impossible. External review and formal verification remain pending.
