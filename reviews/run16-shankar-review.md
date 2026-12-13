# Adversarial review of the six Shankar exponents

13 December 2026 · Checkpoint 16 · Internal mathematical review

**PASS in the stated scope.** I found no blocking issue in the six cumulative stages, their equality cases, or the final strict lower bound $123/64$. The candidate at $(10,3)$ is an upper bound for the next stage. Its sharpness remains open.

I checked the original definition against [Shankar, equation (7.4) and Conjecture 9.3](https://arxiv.org/html/2608.30002v2). The source asks about ordinary log-concavity. The normalized comparisons and the sequence of omissions are additional questions of this project. All comparisons use the original coefficients and degree $D$.

## Obstructions and strictness

I recomputed rows through $k=70$ with a positive recurrence on the letters, tracking counts, the last letter and whether a three followed by a later two has barred further ones. A descent shifts the accumulated polynomial by one. Using $420$ bits per coefficient is sufficient because $3^{210}<2^{420}$. All coefficients agreed. I used three adjacent binomial coefficients directly to form each base. For example, at $(10,11)$ the central coefficient is $129418$ and its neighbors are $984197,8305$. The ratio is $16749018724/8173756085$ and the base is $16/11$.

For the odd bands I grouped the six vacancies into two constrained pairs and two free colors. With $n=r+2$ and $w_i=\sum_{a\le i/2}(i-2a)\binom ia$, the expression

$$
  \sum_{i+j\le n}\binom ni\binom{n-i}j w_i w_j 2^{n-i-j}
$$

equals $2^r n! c_r$. This gives the five printed step-two differences at $r=31,33,35,37,39$. The neighboring offsets are $r+2,r-2$, so their total degree is $2r$. The center ratio converges to $\theta_r=c_r^2/(c_{r-2}c_{r+2})$ and the binomial base to $(m+1)/m$. The factor $2^r$ in the step-two interpolation cancels in this ratio.

I bounded each logarithm independently by summing $u^i/i$ through $i=238$, where $u=1-1/x$, with remainder at most $u^{239}/(239(1-u))$. Dividing the resulting rational intervals confirms the strictly separated floors.

| Obstruction | Base | Floor of exponent times $10^{12}$ |
|---|---:|---:|
| $(10,11)$ | $16/11$ | 1914661517657 |
| $O_{16}$ | $17/16$ | 1915872820055 |
| $(10,12)$ | $13/8$ | 1918230207989 |
| $(12,14)$ | $10/7$ | 1920108635086 |
| $O_{17}$ | $18/17$ | 1920340944180 |
| $(12,13)$ | $35/26$ | 1921027521640 |

All six lie strictly between $65/34$ and $123/64$. In an adjusted band the strict comparison
$R_j>\theta_r((j+1)/j)^{123/64}$ exceeds $B_j^{\eta_m}$ because $(j+1)/j>1$ and $123/64>\eta_m$. Consequently each limiting exponent is approached only in its band with $k\to\infty$. Outside the band the next stage supplies a uniform gap, and a bounded part of the band is finite and strict. The same gap forces eventual constancy at a finite minimum, giving the claimed uniqueness. The final retained minimum is bounded below by $123/64$, with strictness at every comparison. The next two upper bounds have floors 1923211822261 and 1924358375139, respectively, from $(10,3)$ and $O_{18}$.

## Finite and infinite coverage

I reused the supplied full and upper row files after checking their SHA-256 digests. Both Python transcripts and the submitted C++ interval transcript reproduced byte for byte. I checked the last-letter recurrence, the ordered descent-pair types $21,31,32$ and the packing widths. The two stated binomial ceilings require 858 and 918 bits against 896 and 960 allocated. Additional enumeration verified 67,476 distinct prefix encodings through six copies and 409 fixed-surplus identities through nine copies.

In a separate pass I determined omissions from parity and $D-j$ and compared the exact powers at every retained finite position. Among 60,492 positions there are 2,103 omissions, 58,111 ordinary passes, 274 adjusted passes and exactly the four finite exceptions. The sufficient polynomial test follows from
$X^{123/64}=X X^{59/64}\le X(5+59X)/64$.
It fails at 22 positions, of which 18 pass the exact test. I checked all 1,354 extra comparisons at $286\le k\le586$, $193\le r\le201$ directly by powers as well.

For the Newton checks I used the last available degree-plus-one values to extrapolate, evaluated by binomial sums and looked up both neighbors at the actual row. At the lower edge the total lower indices in the products of binomials give degree at most $2j+1$ after summing over cuts. At the upper edge $b,c\ge1$ cancel the two denominators, giving degree at most $r$. The combined degrees $4j+4$ and $2r+2$ include the factors from the base. The last upper neighbor at offset 194 needs its last defining value exactly at row 586.

| Infinite band | Positive Newton coefficients | Exact top zeroes |
|---|---:|---:|
| $1\le j\le140$, both parities | 80,360 | 0 |
| Ordinary upper positions through $r=192$ | 36,930 | 0 |
| $r=33,35$ with the leading ratio removed | 140 | 2 |
| Total | 117,430 | 2 |

The remaining domain has $t\ge142$, $K\ge430$, $L\ge97.5$, and either $L\ge102$ or $K\ge881.5$. In particular $k=587$ is included at the half-step. Since $97(430-97)>75\cdot430$, the bound $\mu>75$ follows. I found no gap at either parity boundary.

## Two new estimates

**Orientations and ties.** Given sizes, intersection, unmatched labels and unordered pairs, every orientation has equal conditional weight. The unmatched contribution to $u+v$ is bounded in absolute value by $|u-v|$. This gives both lost squares at $Z<0$ and the strict-test square at $Z=0$. The coefficient of the centered score in $H-J$ is $1/t-L/(L^2-d^2)$. It may be negative or zero. The sign test must remain on $Z$, which the proof does.

Write $W=H+J$, $H-J=Z_0+c$. At a tie the surviving loss has $4J^2=(W-c)^2$. In the three-coordinate vector of Appendix G, the component obtained by setting $c=0$ has conditional squared norm $W^2+\mathbb E[Z_0^2\mid\mathrm{data}]$, and the removed component has conditional squared norm $c^2$. This uses $2\Pr(Z<0)+\Pr(Z=0)=1$, including the case with no mixed pairs. The variance lower bound $V_0$ enters positively under the first square root and negatively under the second. The reverse triangle inequality then gives the factor $M/16$. I checked the loss directly without enumerating the matchings, summing the two independent hypergeometric color counts at each pair of fixed sizes for $2\le k\le16$, $x\ge y\ge1$, with six choices of the affine coefficients and $W$. All 62,424 cases passed. In 2,312 cases dropping the tie term while retaining the proposed lower bound would fail.

**Bernoulli removal.** Gauss–Lucas and specialization from the open upper half-plane give a probability polynomial with nonpositive real zeros. Signs on the individual Bernoulli terms can be removed by complementation and an integer shift. In Appendix H the step of the positive part across one integer is exactly the indicator that the starting value is nonnegative. Consequently
$s+ba\ge v\Pr(U>0)$, and multiplying by $s$ yields $s^2+bas\ge va^2$. The stated root and its scaling by $\mu$ follow, including $a=0$. Both uses of $S_*$ in the lower bound for $F_t/\mu$ are monotone. I checked these two moment inequalities by integer convolution for every multiset of up to nine probabilities in $\{1/7,\ldots,6/7\}$, with integer shifts from minus the number of summands minus one through one. All 53,625 cases passed.

## Analytic comparison and interval cover

The swap cancellation uses a weak test for a simultaneous increase and a strict test for a decrease. In the shifted comparison the common second difference has coefficient $\max(r_+,r_-)$. The correction uses addition when $r_->r_+$ and deletion in the other direction. I checked that $c_0^2H_0^2=1+M E_0$, the split of the signed $D_0(Z_0-E_0)$ cost and the two first differences agree with the code. The small-color bound uses size $n=t-1$, so it remains valid at $w=1$. The interval proof only uses the central lower moment when $z\le1$ and both actual variances exceed 16. Its tilt and Fourier cutoffs are one-sided when a box crosses a threshold.

The inverse binomial base is $1-M-(\epsilon p^2-pq)M^2/(1-\epsilon pM)$. The bound on $\psi$ and the derivative estimate at $147/149$ therefore give the requested strict inequality with $0.96145$. In the envelope for $N_n(d)/N^*$, the arguments of the inverse hyperbolic tangents are at most $w$, and the first-order factor is bounded below by $1-1.5M$. A negative contribution requires a genuine interior cut with $z\le1$. Full inclusion of the uncertain outer cells is safe. The direct sum uses half weight at zero, and negative sums use the lower endpoint of the spacing. The $800$ enlarged integration cells cover the alternative half-integral without a gap.

I recompiled the submitted checker with signed-overflow trapping and undefined-behavior sanitization. It gave the reported 1,591,545 calls and worst half-integral upper bound $-32066/1600000000$. All four modes at $k=286,t=328$ agreed. The positive bounds in the first three modes are inconclusive.

I also adapted the previous review's separate interval evaluator to both new inequalities and the new tilt constant. It uses scale $10^{10}$, adjusted integer roots, 65,536-power exponential bounds, a signed upper endpoint for the cost difference, an initial $57\times31$ partition up to $h=0.116$, and alternating binary splits. It switches from enlarged integration cells to direct centers at lower spacing $0.010$. The cover took 3,944 splits and skipped 752 infeasible leaves.

| Method | Certified leaves | Calls | Maximum upper numerator over $2240000000000$ |
|---|---:|---:|---:|
| Enlarged cells, 224 per unit | 545 | 651,840 | −46,883,988 |
| Direct centers, both parities | 4,414 | 1,831,011 | −44,843,053 |

Both bounds are strictly below $-0.00002$. The positive correction can cost only when $t\le k$, giving $L\ge144$ and $\mu>95$. The decreasing factor $t^3(8/9)^{t-1}$ gives the stated $0.00003$ allowance. Doubling the half-integral and adding the two tails, both endpoints and the correction leaves an upper bound below $-0.000007$. This verifies the analytic bridge at the claimed exponent.

**Scope of review.** I did not regenerate the two large packed files in this review. Their hashes, overlap, independent small rows and the separate interpolation and power checks all passed. I found no overstatement requiring a change. This is an internal review of a computer-assisted argument. External peer review and formal verification remain outstanding.
