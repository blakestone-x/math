# Independent review of the A369303 retirement tests

13 December 2026 · Internal adversarial review of the [manuscript](../A369303/retirement/proof.pdf)

**PASS.** I found no blocking error in the two earlier necessary tests or the conditional five-step test. None evaluates the actual late-scale counts. The leading-8 bit remains open.

## History and event order

I compared the initial states with pages 10–12 of the [boundary argument](../A369303/boundary/proof.pdf) and the [stabilization criterion](../A369303/stabilization/proof.pdf). The eighth trial uses the actual inherited hole sets at the prescribed model scale $T=10^{29}$. The alternative hypothesis is a sufficiently large true scale. The result would require separate justification for a different incoming history.

The predecessor stops $jT$ for $1\le j\le7$ consume the singleton $j$. Thus any value below $pT$ still open at crossing lacks every $j$ from $p$ through 7. The boundary estimate keeps all transition outputs below $9T$. The stop at $8T$ requires singleton 8, ensuring all seven tests exist, in weakly increasing order. At $\tau_p$ minimality removes all remaining smaller matches of 8. Induction now excludes later outputs below $pT$ through the stop, since each subsequent request ends in $[p,8]$. Endings $t\le6$ retire strictly before $\tau_{t+1}$ and 9 strictly before $\tau_1$. Coincident tests cause no issue, since their request is 8. That answer cannot remove a target lacking 8.

## Consecutive answers and the aligned ten

For the specified post-test targets the only feasible request is singleton 7. The first such answer clears all smaller leading-7 values. From the third answer onward the two preceding positions are both at or after that first answer. The immediate predecessor leads with 7 and lies in the window. The other ends in zero. If it leads with 7 it can be charged to the zero inventory. Otherwise its leading digit occurs in the immediate predecessor and permits a charge to the other inventory. Each shift is injective. The second answer can be charged the same way if it is at least two positions after the first. Consequently equality in $y+z+2$ requires consecutive first and second answers.

In the absence of a common request reaching the final hundred before $\tau_p$, $f_0$ is still present at the test. It is the first counted singleton by minimality. Its immediately preceding output $U$ must lead with 7 and end in zero because of the two consecutive requests. In particular, $U<f_0$. At the clean record every surviving leading-7 value lies above $Z$ and has all four common words. The value $v_{00}$ admits only those words. If $U<v_{00}$, the latter would have to appear after $U$ yet before $f_0$, which is impossible.

Thus $U=v_{r0}$ for $0\le r\le8$. All nine larger entries in this aligned ten occurred before $U$ and had to use requests absent from $U$. I checked all 90 request words on the final hundred. Rows 0 and 7 fail at their last position. Otherwise $v_{r9}$ needs $r9$, and $v_{rt}$ for $1\le t\le6$ needs $t$ or $rt$. The clean-record segment up to the crossing admits no such endings. Retirement places these choices strictly before their respective tests. A row index in $D$ is impossible because $U$ would have been an earlier match for the direct answer on $f_r$.

## The special row ending in 80

For the conditional ladder at $\tau_7$, four direct answers are necessary. If precisely $p-3$ low digits reach the last hundred by their singleton or $9t$, the four answers must use them and all $7-p$ high digits. The two remaining low digits form $R$. A low singleton already gives its own counting case. Otherwise the direct answers exhaust the four pair classes since $f_t$ is the last match of $9t$.

For each of the 35 choices of $p,R$ I recomputed 29 remaining targets, 15 remaining entries with 8 and six ending in zero. If $U=v_{80}$, the earlier row argument removes $v_{81},\ldots,v_{86},v_{89}$ before $\tau_7$. The entry $v_{87}$ might be taken by 87. It cannot contribute a charge to $y$, because this requires a predecessor leading with 8 and then a request of 8 or 98, both matching the still-open smaller $v_{80}$. Thus seven charges to $y$ remain possible. The six zero charges are still allowed.

Hence $29-7-6-2=14$ targets must already have gone. Of these at most $3(7-p)$ can contain a high digit. Rechecking the remaining suffixes after excluding the common words, low singletons and $9c$ for $c\in R$ leaves exactly $2p$ distinct requests, one per eligible suffix, of the form $ct$ with $c\in R$ and $t$ low or 9. In particular both possibilities ending in 9 were retained. At least $3p-7$ such requests had to arrive strictly before $\tau_p$.

## Independent arithmetic

I reproduced all three supplied transcripts byte for byte and rebuilt the seven-page PDF with matching extracted text. For a third count I used $z=j-1$ for $B-j$, so its low 23 digits are the nines' complement of the padded offset $z$. I read from the units digit upwards, retaining the adjacent digit and the comparison with the offset bound. More significant unequal digits overwrite the earlier comparison. I enforced the final join to 9 and subtracted the rank below 100 from the rank below $L$. Full-set counts were 10,866,939,237,259,914,118,047 and 762,499,536,049,318,910,019. Removing the final hundred subtracts 82 and 65.

I generated the request sets independently, extracting the extra pairs in the row-8 case from the actual terminal words. All 25 families of list sizes and separate minima agreed. In the early test $a_1$ must reach 2,546,350,762,624,227,796,206 for an equality row. The unconditional cases are as follows.

| Event | Pair case in $A'$ | Row case in $A'$ | Pair case in $X'$ | Row case in $X'$ |
|---|---:|---:|---:|---:|
| $\tau_5$ | 3,543,448,163,854,419,891,939 | 7,857,838,422,782,225,496,443 | 292,928,710,989,526,849,594 | 0 |
| $\tau_6$ | 7,880,985,694,159,978,768,575 | 9,949,050,188,935,763,158,526 | 611,103,148,438,666,970,952 | 486,876,886,768,632,858,362 |

The lower bounds use the smaller count in each coordinate separately. They give $a_5>32.60\%$ of $A$, $a_6>72.52\%$ of $A$ and $x_6>63.85\%$ of $X$. In each conditional ladder row the $p-2$ pairs gave both minima. In order from $\tau_3$ to $\tau_7$, the floors in basis points are $(3260,3841),(5603,6385),(7252,8014),(8382,9015),(9132,9596)$. The last row also holds if a common request reached the last hundred earlier, since then the entirety of $A'$ was consumed before $\tau_7$. Earlier rows require the stated hypothesis.

## Independent small-scale replay

I formed sorted candidate lists for all requests from the decimal words of every positive integer through one million. Starting with 1 and 2, I discarded used entries and selected the smallest remaining entry of the requested list. No list ran out before the stop at 800,000, so truncation cannot affect the results. The 66 published terms agree with [OEIS revision 11](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq). All 21 event indices, answers, target inventories and later exception counts matched.

| Boundary | Crossing | $\tau_6$ | Answer | Stop | Later below $6T$ |
|---|---:|---:|---:|---:|---:|
| 8,000 | 2,065 | 7,846 | 6,108 | 8,740 | 36 |
| 80,000 | 69,185 | 75,418 | 61,908 | 83,460 | 208 |
| 800,000 | 731,300 | 757,733 | 618,912 | 825,000 | 0 |

At 8,000 the six remaining targets 7,990 through 7,994 and 7,999 disappeared at indices 8,585, 8,595, 8,601, 8,605, 8,665 and 8,669, all by request 99. The maximum was 10,711. This explicitly breaks the leading-digit restriction needed for the large-scale bound of five. At 800,000 all eight final targets survived.

This review covers the stated dependencies and new arguments. It does not reprove the entire chain of prior papers, establish reachability of minimizing lists or infer any eventual bit from finite replay. External specialist review and formal verification remain pending.
