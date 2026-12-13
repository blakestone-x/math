# Independent review of the ninth greedy term

**13 December 2026 · Internal mathematical review**

I found no mathematical defect in the proposed first decrease at $111\to112$, the sharp starting order $23{,}324$, the least eventual period $54{,}000$, the five decreasing residue classes modulo 30, or the one-copy versus two-copy claim on the tail. This review treats the earlier term theorems as dependencies. It gives no classification of the intervening orders $113\le h\le23{,}323$.

The author corrected a page reference in the introduction during review. The finite proof is on page eight. The correction leaves the computations unchanged.

## What I checked

1. **Signed collision criterion.** Cancelling common terms leaves a nonzero difference $m$ in the multiplicity of the new candidate, since otherwise the earlier prefix already has a collision. Separating the signs and padding by zero proves the converse. The triangular relations generate the full integral kernel because elimination leaves only a multiple of $w_1=1$. There is no omitted congruence condition.

2. **Lattice formula.** The descending search charges the highest coefficient before recursing on the seven remaining coordinates. Equation (2) uses threshold $h+1-m$ when the negative cost is active. The inverse is checked by multiplication. For the four models with zero first dual weight, reducing a positive first slack preserves integrality and lowers the digit vector in reverse lexicographic order. The computed minimizer attains the smallest possible last digit and passes the full integer system on every ray. The canonicity tests use all forward differences through degree eight. This connects the digit comparison with numerical order.

3. **Coverage.** For smaller candidates $1\le q\le d_8^*$ and $z_7\le m$ force the top signed coefficient to be nonnegative. The upper hull for $q$ and the smaller negative budget are safe in the required direction. The pruning of ordinary shifts can only lose coverage. A completed box either has a collision or forces all eight contact inequalities on any survivor. A negative active row may bypass the sign test only when its fixed subset alone exceeds $h$. For model 13 each reciprocal-order interval uses a common reason for a row at its two ends. Convexity applies to the sum of the positive cost and the unrounded affine upper bound. The endpoint ceilings are conservative. Closed subdivisions have no missing faces. The code aborts on an unresolved terminal box.

4. **Exclusion.** The inverse norm is the maximum absolute row sum after solving for the columns. The finite bound on $\|z\|_\infty$ accounts for the error in the carry matrix itself. The enlarged region uses the full $\ell^1$ error allowance. The fixed subset used for exclusion need not keep its signs. Its linear lower bound on cost is sufficient. The remaining initial interval is checked with both actual costs. The factor $4d_8^*>h$ excludes every $m\ge4$ at the target. For the skipped witness in the four ordinary models, the last digit grows by 1848 per 6000 against 1858 for the target. Strict canonicity on earlier digits keeps it below the target. The separate exclusion with $m=1$ establishes the necessity of a second copy there.

5. **Sharp onset.** The displayed vector at $23{,}323$ has positive sum $23{,}322$ and negative magnitude $19{,}642$. Its weighted value is $702112360398852937470246542703218$, so the continuation fails there. Any earlier quasipolynomial, even with a different period $p$, would agree by polynomial identity along the infinite progression of step $54{,}000p$ through that order, a contradiction.

6. **Initial terms.** The direct partition includes the final partial quotient range and both children of every split. Corner budgets bound the cost of a common witness over the entire box. At a singleton the residual recursion tries all feasible multiplicities. In the second computation, nearest-integer quotients leave residuals between minus and plus half the current weight. Trimming the highest digit by the current best preserves a representation of every possible improvement. The heuristic shift selection is harmless because unresolved singleton tests are exhaustive. The checked input bounds keep signed 64-bit products in range.

## Independent calculations

I used the older ordinary coefficient tables for the first eight terms and the proposed ninth digits. I re-evaluated the degree-eight polynomials by Newton differences on the 4,300 shorter progressions, then sampled each difference $F(h)-F(h+1)$ on nine points spaced by 54,000 starting at its first order at least 23,324. The signed Newton coefficients were all nonnegative with positive constant after orienting by the claimed sign. There were 9,000 degree-eight decreases, 9,000 degree-eight increases and 36,000 degree-seven increases. The decreases start exactly at $1,5,11,15,21$ modulo 30. None of the shifts $15,10,6$ preserves this set.

A separate minimality check gave the following ninth forward differences of $F$.

| Step $p$ | Start $h$ | $\Delta_p^9 F(h)$ |
|---:|---:|---:|
| 27,000 | 23,325 | 13494613205013599442522748179064043392 |
| 18,000 | 23,325 | 359478675046430574606841704289202628 |
| 10,800 | 23,324 | 66841044546378648482339668384141710 |

Each nonzero difference excludes that period. An eventual period would preserve the coefficient vector under cyclic shift by polynomial identity, so it would apply throughout the proposed formula, including these test starts. The least period divides 54,000 and any proper divisor divides one of its prime quotients above. To reproduce the table from the calculator, run the following in the ninth-term directory.

```python
from math import comb
from ninth import ninth
for p,h in [(27000,23325),(18000,23325),(10800,23324)]:
    print(p,h,sum((-1)**(9-i)*comb(9,i)*ninth(h+i*p) for i in range(10)))
```

I also used an independent signed descent. At remaining target $y$, positive and negative budgets $p,n$, and successive weights $w>l$, a nonnegative leading coefficient $a$ must satisfy

$$
\max(0,\lceil(y-pl)/(w-l)\rceil)\le a\le\min(p,\lfloor(y+nl)/w\rfloor).
$$

For a strictly negative coefficient negate the target and swap budgets. Recurse after charging the coefficient and finish at the unit weight. This reproduced 3,985 distinct inadmissible target orders over $4{,}124\le h\le35{,}323$, the last at 23,323. All had one-copy obstructions. In the four models outside the five special residues I tested 10,000 witness values over $23{,}324\le h\le35{,}323$. Each needed two copies. The finite row table passed 1,004 signed tests of accepted terms. Direct enumeration of multisets reproduced all nine terms independently for $1\le h\le5$.

## Replay and limits

The compiled direct replay of the decisive pair passed. The two rows required 4,938,815 and 2,072,147 boxes respectively, giving $218551529924845-218279646001937=271883922908$.

All nine imported source and data files matched their Git blobs at commit `5272466c6c101a50e9b380f69bfb5a692427ec16`. The older proofs themselves were not rerun. The finite and symbolic checks here are an internal review of a computer-assisted argument. External assessment and formal verification remain open.
