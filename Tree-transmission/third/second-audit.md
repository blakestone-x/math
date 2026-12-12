# A second check of the runner-up theorem

12 December 2026 · Internal mathematical review, with independent finite coverage

I checked the [runner-up manuscript](../irregularity/proof.pdf) against the earlier signed-edge identity and the definition of the invariant. I found no defect changing the statement. This review and the new proof share the merge identity. They do not constitute a proof-assistant check or independent human review.

## Reconstruction of the sensitive steps

- **Detachment.** If a removed subtree has total sign $q\le0$ and size $x$, its strict ancestor edge of size $j$ and total $p$ gains $2xp-(n-2j+2x)q$ in signed score. At the branch root the gain can be zero when $p=0$. Page 4 only needs a nonnegative gain there. For $p>0$ one edge already supplies $2x$. The bound $Q\ge\min(xc,n-2x-2)$ at total zero then yields the claimed cap $n-2$. Using the weaker $n-2x-4$ would lose two units.
- **Three positive labels in excess.** Two extensions alone need not cover the desired cap. Completing to equal counts at $v=s+p$ for $p\le3$ gives a lower bound $a((n-2v)^2/8-1)$ for $a$ positive labels. At $n\ge64$ and $s\le(n-1)/3$, the parenthesis is at least $(n-16)^2/72-1$. This covers $a\ge3$ and small $k$. The remaining cases in the manuscript use the first square directly or the stronger bound from $v<n/4+2$.
- **Near-full positive splits.** If the two merged chains have total size at least $m-2$, a small number of nonpositive labels forces more than $\lceil m/2\rceil+2$ positives. The whole branch has size at least $m-1$, so it can be extended to $m$ without increasing the deficit. The sorted positive suffix then includes the three indices beginning at $\lfloor m/2\rfloor-2$. Their excess charges alone give the required cutoff.
- **Equality.** At odd order a deficit of one at $k=2$ forces a full chain and a chain shorter by one. At even order the two alternatives are the central leaf and its immediate outward neighbor. For $n\ge16$ the latter loses strictly more at $k=2\lfloor m/2\rfloor$. Direct enumeration covers the exceptional ties at $6,10,14$.

## A separate route to the answer

The [third-place paper](proof.pdf) gets the second maximum at every $n\ge16$ without the neutral-leaf quota estimate on page 6 of the runner-up manuscript. It keeps a whole family of leaf attachments, then compares their ordered lists exactly. The separate low-index argument at odd order is necessary because dropping quotas is insufficient there.

The [new census](census.py) constructs a tree at its unique centroid or a balanced edge. The runner-up program instead generates rooted shapes and deduplicates over all roots. Breadth-first distances reproduce every second-place value and all winning isomorphism classes at orders 4 through 14 and extend this check through 17. The [new recurrence](check.py) uses only one sign total per branch instead of the two sign quotas, and covers all remaining finite orders through 63. These calculations and the argument from 64 give an alternative derivation of the full total-irregularity classification.
