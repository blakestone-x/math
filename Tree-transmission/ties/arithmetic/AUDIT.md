# Audit handoff

13 December 2026 · Finitely many ties and a sharp gap exponent

This is an author checklist for independent review. Theorems 1 and 2 in [the manuscript](proof.pdf) are analytic. Proposition 3 also depends on the explicit localization on pp. 4–6 of the [preceding manuscript](../proof.pdf) and on a finite enumeration.

## Proof checks

1. **End placements.** The normalization $D/n^3$ leaves two possible limits of $k/n$. At $1/2$, expansion through order $n^{3/2}$ forces the integer $b=n/2-k$ to approach 3. At $b=3$ the term $-16n^{3/2}/3$ survives. Check this term before discarding the end of the placement range.
2. **Lattice signs.** $h=3c+12U-16P$ gives $3L=16P-12U+h-3\beta$ with a plus before $h$. In the second substitution $U=4P/3+(h-3\beta)/12-L/4$. The integrality comes from $2k,2p,2u$ being integers and $5k-6k^2$ being integral on the half lattice.
3. **Fix parameters before applying Schmidt.** A hypothetical infinite sequence permits fixing the bounded integer $h$, parity $e$ and rounding difference $d$. All linear forms for an application must then be fixed over $\mathbb Q(\sqrt2,\sqrt3)$. No varying coefficient is allowed.
4. **Symmetric square.** In the ordered basis $(2k,2p,2u,1)$ the determinant of $(k,P,L,1)$ is $-1/2$. Homogenize $Q$ with the last coordinate. It uses only the six pairwise products from $P,L,1$, so the single replacement leaves determinant $-1/32$. The integer vector of ten monomials has norm comparable to $k^2$. The exponent sum is $-1$ for a tie and $-\min(1,2\varepsilon)$ for a small gap.
5. **Every rational relation.** A proper rational subspace supplies at least one nonzero rational equation. Its restriction to the quadratic vector dehomogenizes injectively. Linear and constant relations are impossible along an infinite subsequence. For degree two, independence of $1,\sqrt2,\sqrt3,\sqrt6$ kills all cross terms. The coefficient $2\sqrt2 A+(8/3)\sqrt3 B$ cannot vanish. The second product uses a fixed algebraic $\lambda$ after choosing one rational relation.
6. **Sharpness.** In each parity place a grid point in $(2/q,3/q]$ modulo one. With $q\le i<2q$ the approximation error is strictly below $2/q$, so the resulting order really is in the earlier one-sided strip $0<f(k)-n<20/k$.

## Finite certificate checks

- Recompute small scores independently by sorting the transmissions along a path with extra leaves. The included checker instead uses edge increments on each arm.
- Recover $j=m-i^2-ei$, so $2(\theta i+\gamma_e-j)=f(k)-n$. The sieve width $10/i$ deliberately includes some extra points in the odd case. Output counts can differ from the preceding search, which used $x=2i+e$ blocks.
- At each block prove the signed floor bounds for $a=pi-qj$ with $qE=Wa+qB_e+gi$. GMP integer right shifts round down even for negative arguments. The short filter encloses $qE/2^b$ between $Z$ and $Z+i+1$. Casting to floating point or truncating toward zero would invalidate this enclosure.
- For a direct comparison, compile with `-DLAST=19`. The independent decimal-grid loop in `check.py` scans all $i$ through $2^{20}-1$. It retains 104 and 106 candidates in the even and odd cases respectively, of which 27 and 37 have positive differences.
- To check the old cutoff, compile with `-DLAST=2047`. This changes the working precision and makes the extra block end at $i=2^{2048}-1$, the same last $x=2i+e$ as the old computation. The retained counts are $14{,}376+14{,}199=28{,}575$ and the positive counts $3{,}987+4{,}832=8{,}819$, matching [the earlier totals](../check.txt). The code prints a more conservative guaranteed exponent based on the last block start. For a full independent enumeration use the previous [unimodular sieve](../audit.cpp) with its own precision increased so its explicit inequalities hold at every block. Compare the actual tie list, since the two filters retain different supersets.

## Scope

Finiteness plus a long exclusion range gives no effective final order. A quantitative bound on the number of exceptional subspaces would not identify their defining equations or bound the heights of their points. The remaining challenge is an effective exclusion or a later explicit tie.
