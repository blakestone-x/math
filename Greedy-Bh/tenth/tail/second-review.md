# Second independent review of the tenth greedy term

**PASS · 13 December 2026 · AI-assisted internal review**

I found no blocking error in the formula from order 23,324, its earliest possible onset, the least quasipolynomial and sign periods, the density of decreases or the two collision-cost classes. I used the preceding project formulas through the ninth term as inputs. This review does not resolve any of the remaining orders from 172 through 23,323.

## Reconstructing the polynomial table

I checked that the submitted package and the copy used with the earlier dependencies agreed. In a separate calculation I assigned models directly by residue modulo 30. I obtained the increments by subtracting the old basis at the first and second positive multiples of the model step added to its label. I reconstructed the nine contact shifts of each model by scanning integer carries from $-10$ to $10$ and testing both budgets on each completed suffix. This bounded scan suffices for reconstructing the displayed inequalities. The exhaustive exclusion for admissibility is a separate check below.

The determinants of the nine-row contact matrices in the paper's order $0,2,3,13,1$ were $12,12,-12,12,30$. I independently inverted the matrices over the rationals and multiplied back. The last rows of the scaled inverses agreed with the paper. Instead of the submitted dynamic program, I enumerated every nonnegative slack vector whose last-row weight is below the modulus. The totals over all weights were 1,321 for each ordinary model and 3,356 for model 1. I minimized the reversed nine-vector of scaled digits at each slack weight. All 57,000 classes yielded integral digits matching the calculator.

For each old class I verified the affine increment using its step 3,000 or 10,800. I reconstructed each degree-nine polynomial by evaluating the affine continuations at the ten formal arguments $0,1,\ldots,9$ and applying the inverse integer-node Vandermonde matrix. The common scale was $9!\,324000^9$. I compared selected values with the calculator at three separated steps per class, including the onset region.

I used prefix-function period finding on the expanded circular tables. Each coefficient in degrees zero through eight has least period 324,000. Degree nine has least period 30. Its two rational values and their location on the five distinguished classes and the remaining 25 classes agree with the manuscript. An alternative eventual period must preserve the polynomial table, since every nonempty progression in the common refinement contains infinitely many agreement points.

## Every adjacent sign

For each residue $r$ modulo 324,000 I formed $F_r(h)-F_{r+1}(h+1)$, reducing the next residue cyclically. I translated this polynomial to the first argument $h_0\ge23324$ in its progression. After multiplying by the sign of its value there, **every coefficient in $h-h_0$ through its true degree was strictly positive**. This is an alternative to the submitted Horner test at the common threshold.

| Degree | Increases | Decreases |
|---:|---:|---:|
| 9 | 54,000 | 54,000 |
| 8 | 215,856 | 144 |

The sign table's least period is 36,000. In addition to $0,4,10,14,20$ modulo 30, I obtained exactly the following residues modulo 36,000.

~~~text
2394 2694 2844 5394 5694 8394 11394 24144
27144 29844 30144 32694 32844 33144 35694 35844
~~~

These sixteen classes are disjoint from the first five progressions. Hence the decrease density is $(5\cdot1200+16)/36000=188/1125$. The wrap from residue 323,999 to zero is included in the comparisons.

## Onset and independent signed searches

I used the actual ninth term $702209592521304758986104727797236$ from the finite exceptions table at order 23,323. The digit formula's polynomial continuation there equals $5783611574953046269192228454607931578$. My signed search found the vector

$$
(-5038,-5717,-3213,-6366,337,2367,8798,2193,8236).
$$

Its positive and negative costs are respectively 21,931 and 20,334, within the one-copy budgets. Its dot product with the actual weights is exactly the continued value. This excludes any earlier onset, since the common-refinement argument also fixes the continuation at 23,323. Admissibility at 23,322 alone would say nothing about minimality there.

For an independent signed test, with residual $y$, budgets $p,n$ and two largest remaining weights $a>b$, I scanned all coefficients $k$ with $-n\le k\le p$ and $-nb\le y-ka\le pb$. I then charged the true cost and recursed. My 104 orders included 23,322 through 23,353, five-point neighborhoods of several period boundaries, $10^{12}$ and $10^{18}$, and both sides of all sixteen extra decreases at their first occurrences after the onset. At the 102 post-onset orders the target admitted no collision for one, two or three copies. At all 89 of these outside the distinguished classes the submitted auxiliary value was strictly inside the gap, survived one copy, and failed with two. In particular the 23,324 test used the actual weights. The finite searches supplement the uniform proof.

## Wrapped digits and the full cover

For $My\ge b$ the integer slack $s=My-b$ has $v=g\cdot s\equiv t\pmod D$ and $v\ge0$. When $v>t$, the lower bound $v-t-26(v+t)/5000$ is strictly positive already at $v=t+D$ and increases thereafter. For $v=t$ the first differing coordinate read from the top of $R(s-s^*)$ is at least one, and each smaller coordinate has absolute value at most $52t\le1508$. The old weight sum below any leading coordinate is less than $1/5000$ of that coordinate. Thus the weighted minimum works for signed, noncanonical digits. It does not require any lexicographic ordering of all integer representations.

The contact test uses one shared translation for all nine rows. In particular the shifted trial is $z+\delta$, while the sign pattern is that of the original contact. This is the correct comparison for $y=d+B\delta$, and $w\cdot y=w\cdot d$. The top coordinate is nonnegative since $q\ge1$, $z_8\le1$, and $\delta_8=0$. For an active negative cost the fixed linear form exceeding the full scaled budget already forces its inequality, even if some prescribed signs fail. I also checked the opposite endpoints of the two interval costs, the ceilings for both one-sided cuts and the upper bound on the top digit from the old canonical remainder. Omission of heuristic shifts cannot certify a box.

I rebuilt the cover using the supplied model inputs but changed the recursion to prefer the **last** longest side on ties and take the **upper** integer midpoint. Both real children still include the split plane. I separately counted leaves that needed the translated contact system after the unshifted one failed.

| Model | Boxes | Contact leaves | Translated leaves |
|---:|---:|---:|---:|
| 0 | 5,156,415 | 11,665 | 1,487 |
| 2 | 5,167,781 | 12,078 | 1,590 |
| 3 | 5,635,681 | 4,858 | 0 |
| 13 | 8,306,341 | 166,026 | 50,128 |
| 1 | 4,742,479 | 4,375 | 0 |
| **Total** | **29,008,697** | **199,002** | **53,205** |

All five runs passed. This check reuses the author's rule arithmetic with a different subdivision, so agreement does not independently prove the rule formulas. I checked those inequalities against the manuscript.

## Admissibility and scope

I replayed the complete exclusion transcript with `python3 -B exclusion.py | diff -u exclusion.txt -`. For the cover I generated each input with `python3 -B emit.py MODEL` and compiled my modified copy with `g++ -O3 -std=c++17 -march=native`. The Python and C++ review programs operated outside the submitted files.

The initial carry bound rearranges to $40/(1-2000/23324)<44$. Starting at 45 is safe. Each enlarged-budget pass retains every possible collision since the sum of absolute errors bounds the change of either cost. The selected fixed signed partial sum is a lower bound even when signs change down a progression. Its slope after subtracting the budget is nonnegative. The checks cover 57,000 targets and 22,500 auxiliary classes. The target exceeds $hW/4$, so no multiplicity above three can collide. The witness top-digit separation exceeds five and its lower eight terms contribute less than $5W$, placing it strictly inside the gap. The one-copy cover on model 1 and two-copy covers on the other models therefore give the stated sharp gap costs.

This is an internal computational and mathematical review. It relies on the prior weight formulas and finite ninth-term exceptions. It is not a formal verification, external specialist assessment or priority review.
