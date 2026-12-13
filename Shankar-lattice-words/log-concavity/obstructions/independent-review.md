# Independent review of the nine Shankar stages

13 December 2026 · Internal adversarial review

**PASS.** I found no blocking defect in the proposed sharp exponent
$\log_{8/5}(8369449/3456899)$, the next eight sharp stages, or the subsequent strict exponent $65/34$. The proposed $O_{11}$ answer at the preceding checkpoint was a candidate. The retained comparison $(6,3)$ rules it out. The $O_{11}$ limit becomes sharp only after this comparison is removed.

## Obstructions, bases and equality cases

I computed complete rows through 60 by a positive transition on the original words. The state records the letter counts, last letter and whether a three followed later by a two has barred further ones. I shifted the descent polynomial only when the last letter exceeded the appended letter. Packing with 360 bits per coefficient is sufficient here because $3^{180}<2^{360}$. Every coefficient agreed. In particular the row for six copies reads

$$
1,65,731,2893,4729,3252,874,72,1.
$$

Here $D=8$. The test at $j=3$ survives because the row is even and the initial omission in this row is $j=2$. The ratio is $2893^2/(731\cdot4729)=8369449/3456899$. The three binomial coefficients give $56^2/(28\cdot70)=8/5$. This checks the logarithm base directly. I independently obtained the other finite ratio and base pairs as $(826875/312862,5/3)$, $(92289698/42607215,3/2)$ and $(121/21,5/2)$ in that order.

For each fixed upper offset $r$, I regrouped vacancies into two constrained pairs and two free colors. With $w_i=\sum_{a\le i/2}(i-2a)\binom ia$, the leading coefficient times $2^r(r+2)!$ is

$$
\sum_{i+j\le r+2}\binom{r+2}{i}\binom{r+2-i}{j}
    w_i w_j 2^{r+2-i-j}.
$$

This gave all eight printed step-two differences for $r=21,23,\ldots,35$. The odd bands have $r=2m+1$ and base $(m+1)/m$, because the other factor $(j+1)/j$ tends to one. For an independent logarithm enclosure I used $u=1-1/x$ and summed $u^i/i$ through $i=238$, bounding the positive tail by $u^{239}/(239(1-u))$. Dividing rational enclosures gave the following strictly separated values.

| Obstruction in removal order | Floor of exponent times $10^{12}$ |
|---|---:|
| $(6,3)$ | 1881296340152 |
| $O_{11}$ | 1883083608398 |
| $O_{12}$ | 1891538152759 |
| $O_{13}$ | 1898852562941 |
| $(8,9)$ | 1902589241618 |
| $O_{14}$ | 1905242832790 |
| $(8,3)$ | 1906227935254 |
| $O_{15}$ | 1910873661887 |
| $(4,1)$ | 1911258126873 |

All are strictly between $15/8$ and $65/34$. The finite upper bound at $(10,11)$ uses the ratio $16749018724/8173756085$ and base $16/11$. Its floor is 1914661517657, between $65/34$ and the $O_{16}$ limit with floor 1915872820055. The review makes no claim of sharpness at this next finite bound.

## Exact coverage

I replayed the submitted finite, diagnostic and interval transcripts byte for byte. The two integer row files were reused after checking their hashes against the submitted values and the independently regenerated files from the preceding review. I also reran a separate last-letter recurrence modulo $2^{32}$ on all 56,924 upper entries through row 586. The original prefix reconstruction gave 67,476 distinct encodings through six copies and 409 fixed-surplus identities through nine. The two packing bounds require 858 and 918 bits, below the allocated 896 and 960.

In the finite pass I used parity and $D-j$ directly to decide omissions and formed each base from three binomial coefficients. I compared the powers at every retained position, including those passing the polynomial majorant. At the five adjusted offsets I removed the factor $(m+1)/m$ from the base and divided the observed ratio by the relevant limiting ratio. The 60,492 positions divide into 1,409 omissions, 58,389 ordinary passes, 690 adjusted passes and exactly four failures. Thirteen positions fail the polynomial majorant, of which nine pass the power comparison. All 1,354 positions with $286\le k\le586$ and $193\le r\le201$ of matching parity pass the direct power comparison.

For the infinite bands I interpolated from the **last** available degree-plus-one values, checked the redundant differences and evaluated via binomial sums, looking up both neighbors at the same actual row. The lower-column degree bound follows from total lower binomial indices $2j$ before summing over cuts. The upper degree bound uses $b,c\ge1$ to cancel $xy$ against two vacancy factors. The ordinary polynomial majorant follows from $X^{65/34}\le X(3+31X)/34$. On the adjusted bands the top term cancels because the leading-coefficient ratio was removed exactly.

| Region | Positive Newton coefficients | Leading zeroes |
|---|---:|---:|
| Lower, $1\le j\le140$, both parities | 80,360 | 0 |
| Upper ordinary, $2\le r\le192$ | 37,072 | 0 |
| Upper adjusted, $r=23,25,27,29,31$ | 280 | 5 |
| Total | 117,712 | 5 |

The adjusted counts are $48,52,56,60,64$. I checked that the last offset needed for an upper neighbor, 194, has its final defining value at row 586. The complementary region has $t\ge142$, $L\ge97.5$, $K\ge430$ and either $L\ge102$ or $K\ge881.5$. The half-step at $k=587$ is included. In particular $\mu>75$. I found no omitted parity or boundary position.

## New analytic estimates

**Fourier phase.** For $t\le2/\sqrt\nu$ and $\nu\ge16$ each Bernoulli factor has squared modulus at least $15/16$. The derivative of its phase minus its mean is $b(1-b)(2b-1)(1-\cos t)/d_b$. Summing, integrating and using the logarithm bound gives the stated errors $8\nu t^3/45$ in phase and $8\nu t^2/15$ in log modulus. After rescaling the lower phase factor is $s(a-2s^2/45)_+$ and the upper one is $(3/2+8/45)s$. The quartic cosine bound keeps a positive weight on $0\le s\le2$. Independent rational integration at Taylor degrees 25 and 26 gave $I_0/(22/7)>0.306073333$ and $2I_2/(45I_0)<0.023326050$. Jensen therefore gives the advertised constants. The interval code drops the improvement if the standardized-mean interval crosses 1.5, so no continuity assumption at the cutoff is needed.

**Slope and covariance.** The forced-success comparison gives
$[1-(1-2\pi_0)\tau]/2\ge\pi_0$ for $\pi_0\le1/2$. A step increasing $A$ removes an available draw precisely on a feasible $m\ge1$ step. In the step decreasing $C$, the complemented draws have size $s-r\ge1$. Both tests include ties in the favorable event. I computed the full conditional positive means by hypergeometric sums for $1\le y\le13$, $y\le x\le25$, with every draw count in each remaining population. Subtracting $y^2(r-m)_+/(sS)$ left the correct monotone signs on 181,922 unit steps, including 20,722 equalities. Covariance applies to the two increasing functions of the independent pair $(A,-C)$. Since $\Pr(u>0)\le1/2$, Cauchy–Schwarz gives both lower bounds on $\operatorname{Var}(u_+)$ used in Appendix F.

**Orientations.** Given the intersection, unmatched labels and unordered pairs, each orientation has the same probability. The unmatched score has modulus at most $|n_1-n_2|=|u-v|$, so $Z<0$ implies a negative component even when the unmatched labels all favor the same side. The coefficient of the oriented difference in $H-J$ is $1/t-L/(L^2-d^2)=M(q-p/(1-w^2))$. Its sign can change. Conditional symmetry puts half the centered square on the chosen side, and at most half the residual square there. The reverse triangle inequality therefore gives the positive part squared in Appendix G. The factors $1/8$ and $1/2$ yield the final $M/16$. I also tested 25,200 fixed-size cases with $2\le k\le14$, summing the two independent color counts directly with affine coefficients of both signs, a zero pair and an equal pair. All passed, including 720 nontrivial square comparisons.

## Signed comparison and intervals

The two mean-zero swaps use weak indicators for a joint increase and strict indicators for a joint decrease. The sign of $r_--r_+$ decides which extra first difference is needed. If it is positive the term is $F_t-F_{t+1}$, otherwise it is $F_t-F_n$. The multiplier of the common second difference is the larger ratio. I checked the factorization $c_0^2H_0^2=1+M E_0$, the positive and negative parts in the cost decomposition and the first-difference estimates. Since $b_0=p+q/3$, the estimate on $\rho/\rho_0$ is at most $1+1.36M$. The endpoint case $w=1$ uses the one-sided estimate. The displayed inverse binomial ratio reduces to $1-M-(\epsilon p^2-pq)M^2/(1-\epsilon pM)$, so the mean-value comparison with $0.9565$ works for both parities.

The submitted interval replay gave 1,215,982 calls and worst half-integral upper bound $-32617/1600000000$. I compiled a second partition of the submitted arithmetic with signed overflow trapping and undefined-behavior checks. With $41\times23$ starting rectangles, 192 intervals per unit, and a stricter threshold $-0.00003$, it completed 1,513,904 tests and had worst upper bound $-57718/1920000000$. No sanitizer issue arose.

I separately adapted the preceding review's interval evaluator to the new formulas. It uses units $10^{-10}$, integer-checked square roots, the 65,536-power exponential squeeze, a $51\times29$ starting partition up to $h=0.116$, alternating binary splits and a signed upper endpoint for cost minus gain. The first attempt kept enlarged integration cells until spacing $0.025$ and did not certify the requested margin in a rectangle near $p=0.2497$. Switching to direct lattice centers from spacing $0.013$ resolved that enclosure loss. The completed cover made 2,274 splits and skipped 489 impossible leaves.

| Method | Certified leaves | Bound calls | Worst half-integral upper bound |
|---|---:|---:|---:|
| Enlarged cells, 216 per unit | 550 | 650,160 | $-51756574/2160000000000$ |
| Direct centers, both parities | 2,714 | 1,125,609 | $-43379611/2160000000000$ |

Both maxima are less than $-0.00002$. The ratio envelope is safe with the upper bound used for positive contributions and the lower bound for negative ones. A negative cell requires $z\le1$, ensuring a genuine cut entirely inside the truncated interval. For the direct sum the zero center receives half weight, and a negative total uses the lower spacing endpoint. Doubling, adding the two tails and both endpoints below $3\cdot10^{-6}$ together, and then the correction below $0.00003$, still leaves a negative result.

At a limit stage the adjusted inequality uses the strict factor $((j+1)/j)^{65/34}$ and $65/34>\eta_m$. Hence no retained test attains the limit, while the fixed-offset asymptotic reaches it along the indicated band. The next stage supplies a uniform gap off that band. At each finite stage the one displayed comparison gives equality and the later obstructions are strictly larger. This establishes all stated uniqueness claims and the final strict comparison at $65/34$ under the specified cumulative omissions.

This is an internal computer-assisted review. External peer review, priority and formal verification remain open.
