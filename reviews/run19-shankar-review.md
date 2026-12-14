# Hostile review of the second accumulation of sharp descent exponents

14 December 2026 · Internal mathematical review · [Proof](../Shankar-lattice-words/log-concavity/second-accumulation/proof.pdf) · [Exact schedule](../Shankar-lattice-words/log-concavity/second-accumulation/schedule.tsv) · [Reproduction](../Shankar-lattice-words/log-concavity/second-accumulation/README.md)

**PASS in the stated scope.** I found no blocking error in the new stages, the infinite alternation or the residual guarantee $3909/2000$. I used the combinatorial degree, support, sampling and packing results of the [six-stage paper](../Shankar-lattice-words/log-concavity/six-stages/proof.tex), the earlier exclusions and conditional bounds in the [first accumulation paper](../Shankar-lattice-words/log-concavity/accumulation/proof.tex) and the normal approximation, tilt and central reduction of [checkpoint 18](../Shankar-lattice-words/log-concavity/beyond-omega/proof.tex). This is a review of a computer-assisted proof proposal. External specialist review, formal verification and priority confirmation remain open.

## Independent reconstruction of the order

I checked the omissions against the stage definitions. Odd distances from the upper edge 1 through 22 remove the odd offsets 3 through 45. On even rows the two families $j=3n-4,3n-5$ for $k=2n$ together remove offsets 6 and 8 from row 14. The second family includes the limiting band after its point exceptions. The original twelve singletons, the twelve other first-accumulation points and $(12,4)$ give the 25 listed cases. Deleting a comparison changes neither its row's coefficients nor the normalization degree.

I reran the supplied finite and diagnostic programs on copies of the two row files matching the published hashes. The transcripts and recomputed schedule matched byte for byte. The row generator agrees with checkpoint 18. Its bounds on the retained blocks need 858 and 1,082 bits, respectively, below the prescribed 896 and 1,088. The diagnostic automaton checked the complete words through row 47 and the interpolated formulas gave the remaining 568 point values.

I then classified every retained comparison through row 285 by direct log enclosures, bypassing the finite Taylor filter. I reduced each logarithm by powers of two to $1<x\le2$, then bounded the series for $2\operatorname{atanh}((x-1)/(x+1))$ through power 89 with outward rounding in units of $10^{-42}$. The tail is less than one such unit since the argument is at most $1/3$. Comparing the resulting intervals for numerator and denominator gave separated bins of width $10^{-15}$. For lower leading coefficients I used binomial-weighted differences on rows beginning at 20 with step three. For upper ones I began at $r+18$ with step two, recovering every relevant leading term from the wider data. At an intersection I used the smaller of the two band limits.

| Classification through row 285 | Count |
|---|---:|
| Prior omissions | 3,344 |
| Ordinary above $3909/2000$ | 54,018 |
| Above assigned offset limit | 1,707 |
| Above assigned column limit | 1,076 |
| Point exceptions | 347 |
| Total | 60,492 |

I interpolated columns 4, 5 and 6 on the step-three knots, then added the 158 even rows 286 through 600 and 172 odd rows 287 through 629 in column 5. Sorting the resulting 677 point ratios and 17 limits reproduced every stage, type, index, exact argument, base and truncated exponent in all 694 data rows. The initial 41 agree with the earlier table. The counts for the rest of the table are as follows.

| Stages | Points | Offsets | Columns |
|---|---:|---:|---:|
| $\omega+42$ through $\omega+649$ | 604 | 2 | 2 |
| $\omega\cdot2$ through $\omega\cdot2+44$ | 37 | 6 | 2 |

Offset 53 gives the first new value $1.946103283749487\ldots$. The lower point $(21,4)$ on that band was already removed at $\omega+15$. At $(23,6)$ column 6 removes the comparison before offset 55. Distinct columns and offsets meet in at most one comparison. Every scheduled limiting band retains an unbounded subsequence, and every retained finite member is strictly above its limit. A band can therefore give a strict infimum while a point gives a unique equality. The next entry separates the complement in each case, including the jump after the union at the second limit. This gives the stated characterization of minimizing sequences.

## Parity reversal and the ordinal transition

In column 5 put $T=3k/2-6$ for even $k$ and $U=\lfloor3(k+d)/2\rfloor-6$. I checked $B_k/B_{k+d}=1+(U-T)/(T(U+1))$. Since both bases exceed one, $e_{k+d}>e_k$ is equivalent to $R_k/R_{k+d}<(B_k/B_{k+d})^{e_k}$. For $1<E<2$, the Taylor polynomials of orders one and three for $(1+x)^E$ give lower bounds and order two gives an upper bound. The degree caps $44+2s$ use two degree-11 factors and one each of degrees 9 and 13, plus the cleared power of a quadratic. I rebuilt the signed differences from ratios and the original columns, clearing the variable denominators explicitly. For shifts $2,29,27$ the signs give 45, 49 and 47 positive differences, each followed by two zeros.

The shift-two test starts from $e_{602}>1.949455$, so induction gives increasing even exponents. Their common column limit is
$\log_{6/5}(5226826488/3663254375)=1.949590516164873\ldots<1.949600$.
The two other tests therefore give $e_{k+27}<e_k<e_{k+29}$ and by translation $e_{k+29}<e_{k+2}$. As a separate finite check I verified all 298 opposite comparisons through even row 600 and all alternating pairs through even row 1390. In units of $10^{-15}$, the differences of the two lower bin endpoints at 600 and 602 are $-189077$ and $385907$. Each true difference lies within one unit of its indicated value.

The last finite entries before the alternation are $(629,5),(600,5)$. The next two are $(602,5),(631,5)$, at $\omega+650,\omega+651$. The two parity tails exhaust the remaining large rows of column 5. They miss every scheduled band. Their ordinal length is $\omega$, so the union of earlier removals is taken at $\omega\cdot2$. There is no intervening removal of a whole column at its limit. The jump to the unique equality $(24,33)$ has exact value $\log_{17/11}(26887144729/11506828410)$. In particular $(14,5)$ is still present then and leaves at $\omega\cdot2+4$.

## Both unbounded edges

For an independent Newton calculation I used the last available defining knots in each raw column and propagated trailing differences, checking the two neighbors by their own offsets at the same row. The top input reaches $3\cdot234+4=706$, exactly sufficient. For the Taylor filter I formed each coefficient as $\prod_{i=0}^{s-1}(E-2+i)/s!$ at order $s$. Every nonconstant coefficient is negative. Truncation bounds $(1-u)^{2-E}$ from above for the positive $u$ used here. On an assigned band, rounding its exponent upward on the remaining base factor strengthens the required test.

The lower test has degree at most $4j+4$ and the upper one at most $2r+4$ on a fixed parity. The adjusted top coefficient vanishes by the exact choice of the limiting ratio. Every constant difference is positive, so Newton expansion on nonnegative integral arguments yields strict positivity even when a leading term cancels.

| Family | Positive coefficients | Leading zeros |
|---|---:|---:|
| Lower ordinary | 80,030 | 0 |
| Lower adjusted | 272 | 8 |
| Upper ordinary | 52,846 | 0 |
| Upper adjusted | 1,146 | 13 |
| Three parity polynomials | 141 | 6 |
| Total | 134,435 | 27 |

This leaves $k\ge286,j\ge141,r\ge233$. With $t=j+1$ we have $L=(r+2)/2\ge117.5$, so the strengthened interval filter $pM\le2/235$ is valid even at the first odd offset.

## The new second-moment bound

For $J$ of mean $-b$ and summand $B_i$ with parameter $b_i$, conditioning on the other summands gives
$\mathbb E[(B_i-b_i)J_+]=w_i\mathbb P(J-B_i\ge0)$
because the positive-part increment is a unit step at zero on the integers. Summing yields the displayed second-moment identity. The strict sign estimate of checkpoint 18 applies to $J-B_i+1$. Its normal threshold is $(b+b_i-1/2)/\sqrt{v-w_i}$. This sign and half-unit shift matter. The variance is at least $V=v-1/4$ and the absolute third cumulant is at most $|\kappa|+1/4$.

For $F(x)=\Phi(-x)$ one has $|xF'(x)|=|F''(x)|\le1/\sqrt{2\pi e}<1/4$. Replacing the variance costs at most $1/(32V)$ by differentiation. With weights $w_i/v$ the new argument has mean $(b-\kappa/(2v))/\sqrt v$ and variance at most $1/(4v)$. Taylor's theorem about that mean costs at most $1/(32v)$, so both errors fit inside $1/(16V)$. Replacing the mean by the larger argument using $(-\kappa)_+$ preserves the lower inequality. No restriction on the sign of an individual shifted argument is needed.

I checked the scaling with $s=h^2v$, $g=h^2\kappa$, $V_0=s-M/4$ and $a=hb$. The subtraction uses an upper bound on $h\mathbb E J_+$ and the cumulant term in the argument uses the negative part. The variance guard uses a lower endpoint, the Gaussian integral uses the upper argument, and the order-12 bound gives a lower tail estimate. The Horner multipliers are at most $2/3$ for arguments below two. Positive-part subtraction is safe here, since any clipped negative contribution can only leave the trivial zero lower bound for the second moment. The 63 numerical examples are diagnostics only.

## Central certificate and remaining scope

I compared the interval code to checkpoint 18, checked that the new gain only enters the two increasing lower estimates, and reran both covers. I also used a third grid of $35\times23$ rectangles with 920 mesh intervals and center threshold $1/128$ under the undefined-behavior sanitizer. The first two runs reproduced both supplied transcripts exactly.

| Cover | Boxes | Worst numerator | With possible correction | Denominator |
|---|---:|---:|---:|---:|
| Main | 2,251,111 | −4,942 | −32,642 | 1,600,000,000 |
| Supplied alternate | 2,533,458 | −5,887 | −38,719 | 1,920,000,000 |
| Review grid | 2,454,127 | −5,601 | −37,361 | 1,840,000,000 |

The AM–GM Taylor remainder is safe since $a_0(1-a_0)(149/147)^2<0.023$ at $a_0=3909/4000$. The unchanged tail and endpoint hypotheses hold. Negative contributions require the guarded near-center range and a genuine cut. The parity sums give half mass at zero, the mesh expands by half a cell and signed scaling uses the lower width endpoint for a negative total. For $p\ge2/3$ the surplus correction is nonpositive since $t>k$. Else the stronger half-integral bound applies. Doubling the bounds below $-3$ and $-20$ millionths leaves strictly negative totals even with three millionths for tails and endpoints and, where applicable, thirty for the correction.

The final listed stage is the strict offset-16 limit. The least ordinary exponent I found among remaining rows through 285 is at $(44,4)$ and equals
$\log_{155/122}(2116563438732809275/1325539473563033572)=1.954746313366800\ldots$.
This only bounds the next sharp value from above. Strictness at $1.9545$ on every retained comparison gives the claimed lower guarantee, without deciding sharpness at $\omega\cdot2+45$.
