# Adversarial review of the first accumulation of sharp Shankar exponents

13 December 2026 · Checkpoint 17 · Internal mathematical review

**PASS in the stated scope.** I found no blocking gap in the finite stages, their limiting bands, the first accumulation, or the stage after the union. I checked the final 13-page manuscript, rank table, exact certificates and code. I treat the specified lemmas of the [six-stage manuscript](../Shankar-lattice-words/log-concavity/six-stages/proof.pdf) as dependencies. This review does not constitute external peer review or formal verification.

[Shankar's Conjecture 9.3](https://arxiv.org/html/2608.30002v2) asks about ordinary log-concavity. These sharper normalized comparisons are a separate project question. I used the original degree $D$ and the original coefficients at every omission. Rank 1 here starts after the seventeen odd bands and twelve listed tests have been removed.

## Rows, exceptions and polynomial coverage

I rebuilt the complete packed file through 285 with GCC and GMP. It matches the supplied SHA-256 digest. I verified all three digests and overlaps on the supplied data including the extension through 622. The three packing ceilings require 858, 918 and 955 bits against 896, 960 and 1024 allocated. The overlap includes all 586 rows of the earlier upper file. All four Python transcripts and the 472-entry table regenerated exactly.

An independent positive dynamic program retained the last letter and whether a 32 subsequence had already occurred. Appending 1 is then barred in the latter states, appending 2 after any 3 sets the flag, and the descent count increases exactly on a drop of the last letter. Evaluation at $2^{512}$ separates every coefficient through row 85 because $3^{255}<2^{512}$. Every coefficient agreed through that row.

A separate integer-power scan over the entire complete file avoided the quadratic relaxation. Of 60,492 positions, 2,381 are omitted, 272 reserved, 57,148 ordinary successes and 678 adjusted successes. The other thirteen are precisely the two short singleton lines on page 2 plus $(12,4)$. In an adjusted band the sufficient comparison exceeds $B^{\ell_r}$ since the adjusted exponent exceeds $\ell_r$ and $(j+1)/j>1$.

The upper Taylor polynomial for $(1-u)^q$, $q=2-e\in(0,1)$, has all omitted terms strictly negative on the domain. Clearing denominators therefore proves the intended strict inequality. My separate implementation generated the Taylor weights by explicit products, propagated initial Newton differences forward and looked up each neighbor by row and offset. It gave the following counts.

| Column check | Positive initial differences | Vanishing top differences |
|---|---:|---:|
| $1\le j\le140$, both parities | 80,360 | 0 |
| Ordinary upper comparisons, $r\le204$ | 41,629 | 0 |
| Adjusted upper offsets $37,39,41,43,45$ | 430 | 5 |
| Offset eight, $n\ge461$ | 19 | 1 |

For lower columns the degree bound $4j+4$ includes both factors from the base. For upper columns the neighbor degrees add to $2r$, and the fourth-order majorant adds at most four. The last needed neighbor $r=206$ has its last defining row $3r+4=622$. For the residual even offset eight the cubic adds three to 16. My extra evaluation one degree beyond the latter bound also gave zero. The remaining region $k\ge286,j\ge141,r\ge205$ starts at $t\ge142$, $L\ge103.5$, $K\ge430$. In particular $\mu\ge97(430-97)/430>75$. I found no seam between the finite, column and central arguments.

## Infinite merge and the first limit

I independently interpolated $P_4,P_6,P_8,P_{10}$ over the rationals from the direct rows, in powers of $n-7$. All coefficients are positive. Symbolic differentiation and multiplication gave degree 18 for the cleared polynomial in Section 4, with all 19 coefficients positive. The constant is $1801106484280618032$ and the leading coefficient is $4209426383/3628800$. Thus positivity holds on real intervals, as needed before integrating the derivative. Dividing through by $10j(j+1)LCH$ gives $(\log R-1.9\log B)'>0$. The difference starts positive and $\log B$ is positive decreasing. This proves strict increase for offset six. Offset eight has a different behavior. The first 454 comparisons are below its own limit and all subsequent ones are strictly above by the cubic certificate.

I independently computed the vacancy sums using
$\sum_{a<i/2}(i-2a)\binom ia=i\binom{i-1}{\lfloor(i-1)/2\rfloor}$
for $i>0$, by telescoping. I checked the submitted odd-power logarithm enclosure, whose tail is at most $2z^{101}/(101(1-z^2))$. A separate full numerical merge at 56 decimal digits agreed with every table entry and with all implicit ranks through 27,106. The closest gap in this independent scan is about $4.1283\cdot10^{-11}$, just before $(20,24)$.

| Rank | Obstruction | Truncated exponent |
|---|---|---:|
| 1 | $(10,3)$ | 1.923211822261425 |
| 2 | $(14,17)$ | 1.923413360292553 |
| 3 | $O_{18}$ | 1.924358375139434 |
| 546 | residual even fourth band | 1.936324492986369 |
| 1,527 | $O_{22}$ | 1.937056016984303 |
| 27,102 | $(53274,79907)$ | 1.937112606525292 |
| 27,103 | $(20,24)$ | 1.937112606566575 |
| 27,104 | $(53276,79910)$ | 1.937112606613212 |

There are 472 entries outside offset six. Its prior count at rank 27,103 is 26,631. For any later integer rank $i$ the index is $n=6+i-472$, starting at 26,638. Since all other table entries have already appeared, these are consecutive **unique** equalities. Their first accumulation is $\log_{4/3}(230151292/131823465)$. Each band is removed in its entirety, so each finite stage has a positive gap to all remaining entries outside its own obstruction. In a strict band the bounded rows are finite and bounded away from its infimum. Thus a minimizing sequence must eventually belong to that band with $k\to\infty$. For a singleton it must eventually be constant.

The union over all finite stages includes both entire even families for $n\ge7$. The next sharp value is $\log_{35/26}(3779767188659/2125168589844)$, strictly above the accumulation and below $31/16$, with equality only at $(12,4)$. The subsequent claim is pointwise strictness at $31/16$. The test $(19,4)$ gives a candidate upper bound only.

## Central argument, Sections 7–10

**Phase.** For the Bernoulli characteristic factor the derivative error has magnitude $b'(1-b')|2b'-1|(1-\cos t')/|1-b'+b'e^{it'}|^2$. The lower bound on the denominator for $s\le2$ gives the claimed $g$ and, after integration and scaling, $e=g/(3l)$. The weight stays positive at $s=2$ even in the widest row. The alternating Taylor enclosures at orders 15 and 16 have the correct remainder signs. Jensen applies to the convex squared positive part. Each mean and variance threshold in the code is tested in the conservative direction.

**Tilt.** With $w'=2\sin(t'/2)$ the Jacobian bound follows from $(1+x/6)^2(1-x/4)-1=x(1/12-x/18-x^2/144)\ge0$ on $[0,1]$. At $\nu=16$ the combined atom bound is below 0.405, and both terms decrease thereafter. The strict positive probability uses the cancellation of $e^{\xi/2}$ with the geometric sum. The first moment uses $4\sinh^2(\xi/2)\ge\xi^2$. For the three distinct tilts, substitution of $sr_*^2=ar_*+i+1$ gives the displayed exponent with the minus sign on the entire half-difference. Positivity of the denominator and decay and the lower cutoff on $c$ are checked before applying these estimates.

**Conditional residual.** On $u\ge0$ use $t-C_1\ge(t-x)_+$. On $v=0$ use $t-B_1\ge(t-y)_+$ and compare the two negative mean magnitudes using $R-X=T-Y$ and $X(2Y+N)\ge Y(2X+N)$. The same lower bound $m_0$ works. The residual decreases with $m_0$. The covariance term in $W$ has coefficient $1/(ht)=qh$, and the event indicators have identical first and second moments. The product bound uses $G=hu_+$, only on the event where the conditional mean is nonnegative. I found no invalid exchange of conditional or unconditional estimates.

**Assembly.** The change in $-2\sigma$ gives $1.9384\psi$. The bound $1.36+1.9384\psi<3.80$ preserves the one-sided estimate for small colors, including the case $w=1$. All substitutions of upper estimates in the error term have nonnegative coefficients. The orientation correction and leave-one-out lower bounds are unchanged. A negative contribution requires $z\le1.25$ and both variance tests. Then $d\le1.25K/\sqrt{75}<k/2$ and $w<1$, so the center represents a genuine interior cut and the lower binomial estimate is valid.

## Interval replay

The inverse base on odd rows is $1-M-(p^2/2-pq)M^2/(1-pM/2)$ and on even rows it is $1-M+pqM^2$. The chosen $\psi$ gives the correct common lower bound. The derivative estimate at $147/149$ controls $B^{-31/32}$ with the stated constant. Both parities are covered, with half weight at the even zero center and full weight at positive centers. Cells clipped near 5 have nonnegative upper bounds. The small-width branch enlarges each integration interval by the maximum half-width. The tail and endpoint allowances cost at most $3\cdot10^{-6}$ together. For $t\le k$ the correction uses $\mu>95$ and the monotonicity of $t^3(8/9)^{t-1}$ from $t=142$. Thus the final signed sum is strictly negative.

My GCC build with signed-overflow trapping reproduced the submitted 2,776,576-box transcript byte for byte, including the half-integral bound $-32812/1600000000$ and all four diagnostic modes. A second build changed the scale to $2\cdot10^7$, the exponential powers to 8,192, the partition to $36\times24$, the mesh to 192 intervals per unit and the direct-width threshold to $1/135$. With this larger scale the floating-point root guess failed its integer check once during development. I corrected the guess in the review variant by integer comparisons in both directions before retaining the original squared bounds check. The submitted checker with its original scale passed unchanged. The altered cover certified 3,129,118 boxes, 1,503 splits and worst bound $-76918/3840000000<-0.00002$.

For an additional rational check on the merge I used $u=1-1/x$ and summed $u^i/i$ for $1\le i\le162$ with directed rounding at scale $10^{42}$. The tail is at most $u^{163}/(163(1-u))$. These alternative intervals independently separated every one of the 472 entries from its adjacent offset-six entries, with just the upper neighbor needed at the left boundary. All 472 reported decimal bins agreed.
