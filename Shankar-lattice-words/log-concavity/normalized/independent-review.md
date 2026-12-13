# Independent review of the normalized Shankar inequality

**13 December 2026 · AI-assisted internal review · No blocking error found**

The claim reviewed is strict log-concavity of the full three-letter descent row after division by the binomial row of degree $D=\lfloor3k/2\rfloor-1$. The stronger statement concerns the sum of the cut contributions, with the exact surplus subtracted. The proof relies on the combinatorial representation, absolute moment estimate, degree bounds and enumeration in the preceding ordinary log-concavity paper. Its central argument is new.

## Normalization and signed terms

For $t=j+1$ and $\epsilon=0$ or $1/2$ according to parity, $D-j+1=L-\epsilon$. The required upper bound on $Q_{j-1}Q_{j+1}/Q_j^2$ is

$$
(1-1/t)(1-1/(L-\epsilon)).
$$

In the central range $1/t+1/L=M\le1/75$, so this product is at least $1-(150/149)M>(1-0.51M)^2$. The tilted sum therefore gives the claimed strict inequality. I checked the binomial ratios in both directions. In particular the second difference is multiplied by $r_-$ and the one-sided loss by $r_--r_+$. The reference change uses $\rho_0$, whereas the surplus ratio uses $\rho$ and contributes $(t-1)/(t+1)$.

For the sample calculation I separately enumerated all nine pairs of color choices for each of the four operations at each feasible observed state with $2\le k\le20$, $1\le x<k$ and $1\le t<\min(U,V)$. I weighted by the exact inside or outside counts and put the four conditional means over the common denominator $t^2(U-t)(V-t)$. All **3,502,186** comparisons with the stated swap expression passed. There were **33,874** positive and **304,354** negative boundary terms, and **69,340** states with both differences zero. The simultaneous-increase product uses weak thresholds and the decrease product uses strict ones. Replacing the former by strict thresholds would lose double-zero contributions.

Independently, at $u=0$ completing the square in $d^2 A^2-(tx-KA)^2$ gives the claimed upper bound after division by $t^2(L^2-d^2)$. The other boundary exchanges colors. Both mixed covariances are negative. Summing the variances of the two linear forms gives $M(P-Q)$, with the factor four in $Q$ arising from two covariance terms in each form. The mean-square contribution to the cross bound is $8\delta^4/(RT)^2$.

## Independent enclosure

I replayed the submitted 1,800,000 boxes with GCC signed-overflow trapping and the undefined-behavior sanitizer. The output agrees with all 60 recorded strips. I also wrote a separate fixed-point checker from equations (5), (7) and (8), with endpoints in units of $10^{-10}$, 128-bit products, checked narrowing, square roots adjusted by integer comparisons, and exponential bounds using 65,536 in place of 4,096. The second checker formed a signed upper endpoint for $\mathcal C-\mathcal G$ before choosing the upper or lower moment. Its mesh used 63 strips in $p$, 27 in $h$ and 1,280 integration intervals on $[0,5]$, enlarged by half a possible cut-cell width.

| Domain | Largest certified upper bound for the half-integral |
|---|---:|
| $p\le 2/3$ | $-21{,}393{,}466{,}729/2{,}560{,}000{,}000{,}000$ |
| All $p$ | $-12{,}768{,}579{,}978/2{,}560{,}000{,}000{,}000$ |

All **2,177,280** independent boxes passed. In each checker a negative integrand bound requires $z\le1$. This ensures the cut exists, the sample sizes are admissible and the lower exponential bound applies. Bounding an absent cut by a negative value would be invalid. I checked the absolute-value half-cell convention at the center for even and odd $k$, the change to a one-sided estimate near $Y=0$, and the tail inequality for $z\ge4.94$. The two tails and both binary endpoints cost less than $3\cdot10^{-6}$ together. Only $p<2/3$ can incur the positive surplus cost below $0.012$, which fits after doubling the half-integral.

## Integer rows and infinite edge bands

The author's model and finite transcripts both replayed exactly. For a separate check I reused the earlier two integer datasets with their prescribed SHA-256 digests and adapted the preceding independent row audit. I checked direct binomial comparisons at **60,492** interior positions. I interpolated each column from its last available degree-plus-one values, checked all surplus differences, and extended using direct binomial-basis evaluation. The resulting cleared differences had **41,200** positive lower-band and **37,436** positive upper-band Newton coefficients.

The prior degree lemmas apply before normalization. At fixed $j$, both quadratic terms have degree at most $4j+2$, and the new affine factor raises this to $4j+3$ on each parity. At fixed $r$, the two neighboring offsets are $r+2,r-2$, so both quadratic terms have degree at most $2r$. The affine factor raises this to $2r+1$. The earliest evaluation exceeds $r+6$, and the last required interpolation point is $k=586$ for $r=194$. The prior packing ceilings require 858 and 918 bits, within the chosen 896 and 960. The residual region satisfies $t\ge102$, $L=(r+2)/2\ge97.5$ and $K\ge430$. The conservative coverage test $97(430-97)-75\cdot430=51>0$ closes the gap.

I found no required correction. This review reused the old integer row files and did not regenerate those two large jobs. The separate numerical experiments test the submitted proof and do not constitute a proof-assistant verification or an external priority review.
