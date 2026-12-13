# Independent review of five restricted Shankar exponents

**13 December 2026 · AI-assisted internal review · No blocking error found**

I checked the five claimed sharp exponents, their order, the equality cases and the remaining strict $7/4$ theorem. The argument uses the preceding papers for the cut representation, polynomial degrees, row algorithm and hypergeometric factorization. I checked those inputs against the cited arguments and reused the two large integer files with their published SHA-256 hashes. I did not regenerate those files. All three submitted transcripts reproduced exactly. The submitted grid also passed with GCC signed-overflow trapping and undefined-behavior sanitization.

## Sharpness and omissions

For $1\le j<D$, the normalized comparison is precisely $R_j\ge B_j^\eta$, with $B_j>1$. This uses the original two neighboring coefficients even if an inequality at one of their indices has been omitted. Since $D-j=\lfloor r/2\rfloor$ and $r$ has the parity of $k$, removing $O_m$ means removing exactly $r=2m+1$. At $(2,1)$ the constraint is $9\ge4^\eta$. At $(4,2)$ the exact ratio is $84^2/(22\cdot96)=147/44$ with base two. Both positions are even and survive the respective odd-column removals.

I independently summed the six-vacancy expression. In the manuscript's notation the constraints are $c>a,\ b>e$ and $a+b+f+e+c+g=r+2$. The samples have the same size exactly when $2x-k=a+b+f-e-c-g$. This determines $x$ integrally and puts it strictly between zero and $k$ for $k\ge r+4$ of matching parity. The leading weight after division by $xy$ is $(c-a)(b-e)/(2^r a!b!f!e!c!g!)$. My sums and full six-binomial values agreed with each available upper column from $r+4$ to $586$ of matching parity.

| Offset | Positive tuples | Coefficient of $k^r$ |
|---:|---:|---:|
| 3 | 28 | $43/24$ |
| 5 | 108 | $137/240$ |
| 7 | 308 | $30493/322560$ |
| 9 | 728 | $111773/11612160$ |
| 11 | 1512 | $2262613/3406233600$ |
| 13 | 2856 | $26409277/797058662400$ |

The limit at each odd offset is $c_r^2/(c_{r-2}c_{r+2})$, since the degrees in the denominator add to $2r$. I checked the following order by rational enclosures of the logarithms using $2\operatorname{arctanh}((x-1)/(x+1))$ through order 159 with a geometric tail.

| Source of upper bound | Exponent | Floor after multiplication by $10^{12}$ |
|---|---|---:|
| $(2,1)$ | $\log_4 9$ | 1584962500721 |
| $O_2$ | $\log_{3/2}(12612768/6555995)$ | 1613775693417 |
| $O_3$ | $\log_{4/3}(2789469147/1715044912)$ | 1690797190320 |
| $(4,2)$ | $\log_2(147/44)$ | 1740240726199 |
| $O_4$ | $\log_{5/4}(2748504776380/1862834171643)$ | 1743084071422 |
| $O_5$ | $\log_{6/5}(1796915573306919/1298811411973240)$ | 1780492019839 |

In particular the second exponent is below $5/3$, and the fifth is below $7/4$. On $O_2,O_3,O_4$, the adjusted bound uses the factor $((j+1)/j)^{7/4}$, strictly exceeding the factor at the corresponding limit exponent. This gives strictness at every finite comparison in each limit case. The exception $(3,1)$ passes because $25^3>4^3 3^5$ and is omitted with $O_2$ before any claim above $5/3$. The strict order of the bounds leaves only the two stated individual equality cases in their respective problems. The $O_5$ calculation provides an upper bound beyond the five sharp results. Its sharpness remains open.

## Integer rows, interpolation and coverage

A separate audit adapted the previous review code to the new powers and offsets. I tested 67,476 distinct prefix encodings through $k=6$ and 409 fixed-surplus second differences through $k=9$. The earlier packed-row bit estimates are at most 858 and 918, within the 896- and 960-bit allocations. I checked all 60,492 interior positions through $285$, comparing the ordinary fourth-power test against the three binomial coefficients directly. The 142 omissions, 59,924 ordinary positions, 423 adjusted ones and three isolated positions exhaust the total. At $(5,2)$ the stronger polynomial test fails as stated. The exact adjusted fourth-power comparison passes.

For $X>0$, $X^{7/4}\le X(1+3X)/4$ follows by weighted arithmetic–geometric mean. The cleared polynomial on each parity has degree at most $4j+4$ in the lower band and at most $2r+2$ on the upper progression, where neighboring degrees sum to $2r$. For each column I fitted the **last** degree-plus-one values and used direct binomial-basis evaluation. I checked all higher differences in the available inputs. The upper neighbors were evaluated by the actual row $k$, giving the manuscript's shifts $i-1,i+1$. Offset 194 has its last required fitting point at 586. I found 41,400 positive lower coefficients and 37,615 positive upper coefficients. The adjusted top coefficients at offsets 5, 7 and 9 vanish and their remaining 12, 16 and 20 coefficients are positive.

The untested indices have $k\ge286,\ t\ge102,\ L\ge97.5$ and $K\ge430$. Concavity gives $\mu\ge97(430-97)/430=75+51/430$. The central proof therefore covers the entire complement.

## Sampling, exponential changes of measure and the tilt

I checked the signed swap identity, including the weak test for simultaneous increases and the strict test for simultaneous decreases. The conditional means use $y((t-C)/(V-x)-(t-A)/(U-x))$ for $v$ and the analogous reversed formula for $u$. At a tie $B=E$, the latter is nonpositive. After conditioning, the two remaining variances add to at most $\min(t,L)/2$, by bounding each both by one quarter of remaining draws and by one quarter of remaining vacancies. Their sums are bounded by $2t$ and $2L$ respectively. This gives the claimed $\tau$. The covariance term in the conditional estimate for $V_*$ is bounded above after replacing $d/K=qzh$ by $zh$. I also verified the law of the thinned copy and the second-moment inequality at 13,740 choices through $k=40$.

Under the tilt, the Bernoulli variance multiplier lies in $[\exp(-\xi),\exp(\xi)]$. Integrating the upper bound for the second derivative and using $c(s+ah/3)=a$ gives the log-moment bound $-ac/2$. The test $s(1-\xi)\ge4h^2$ suffices for tilted variance at least four. The three Fourier contributions at the threshold are smaller than $0.418,0.026,0.002$, respectively, and cannot increase above these bounds. The strict positive sum uses $2\sinh(\xi/2)\ge\xi$ and the second-moment series uses $\cosh x\le(\sinh x/x)^3$. At $c=0$ only the atom test is used.

My separate exact hypergeometric convolutions through $k=82$ checked 3,960 applicable atom bounds including 1,186 using the smaller Fourier constant, and 1,759 strict-tail and second-moment tests. I used $(1-a/256)^{256}$ as a rational lower bound for $\exp(-a)$ at the relevant arguments.

The two tilted coefficients differ by $r_--r_+=M\lambda$. Written as a second difference the coefficient of $F_{t+1}+F_{t-1}-2F_t$ is $r_-$, while $F_t-F_{t+1}$ has coefficient $M\lambda$. The subtraction of $2\sigma$ leaves the central constant $1.78$. In the one-sided estimate $1.78+1.02=2.80$ and the extra $1$ on $B_0$ yields $3.80$. Arithmetic–geometric mean cancels the two reciprocal tilts, giving $R_j>\sigma^{-2}$. With $D-j+1=L-\epsilon$ and $M\le1/75$, the inequality $1.78-0.89^2/75>(7/4)(150/149)$ yields $\sigma^2<B_j^{-7/4}$ in the needed direction.

## Independent central enclosure and remaining costs

The submitted interval implementation reproduced 4,526,212 boxes with worst half-integral $-1474256/2500000000$. I checked positive-part subtraction, the guard on the smaller Fourier bound, the alternate estimate near $Y=0$, sign reversals and the missing-cell handling. Negative contributions require $z\le1$, which guarantees an interior cut. They use the lower weight in the binomial envelope, and negative center sums use the lower spacing endpoint. The parity giving a center at zero contributes its half-cell only before doubling.

I adapted the preceding review's independent interval implementation to the new estimates. It used a $104\times60$ grid on $0\le p\le1$, $0\le h\le0.116$, fixed-point units of $10^{-10}$, 128-bit products, integer-checked square roots, and exponential enclosures with 65,536 in place of 4,096. The sign was chosen from the upper endpoint of cost minus gain before selecting the moment. I used 1,440 enlarged integration cells when the strip index was below 34 or the height index below 45, and parity-specific candidate centers elsewhere.

| Method | Boxes | Maximum half-integral upper bound |
|---|---:|---:|
| Enlarged cells | 7,306,560 | $-1844153581/2880000000000$ |
| Centers | 169,105 | $-3297435353/2880000000000$ |

The weaker bound is below $-0.00064$. In a preliminary version using centers as soon as the spacing reached $1/36$, some additional center rectangles only certified $-409876068/2880000000000$. That missed the chosen $-0.0004$ margin. The enlarged-cell treatment on the stated region resolved this sensitivity.

Finally, the lower bound on the sum of the two surplus ratios is $0.94/A+A-0.041>1.89$. At $t=k$ the forward numerator is zero, as required. In the scaled correction $\mu^{3/2}/q^4=t^4/\mu^{5/2}$, and $t^4(8/9)^{t-1}$ decreases for $t\ge102$. Together with the binomial envelope and endpoint bounds this gives a final signed upper bound less than $-2(0.0004)+3\cdot10^{-6}+0.0002<0$. I found no required correction. This internal audit does not constitute formal verification or independent specialist review.
