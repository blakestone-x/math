# Independent review of eight further sharp Shankar exponents

**PASS · 13 December 2026 · AI-assisted internal review**

I found no blocking error in the eight sharp exponents, their cumulative omission rules, the two equality classifications or strictness at $15/8$ after all eight additional omissions. The $O_{11}$ limit gives an upper bound on the next sharp exponent. Its sharpness is open.

## Replay and independence

I checked the 22-page manuscript, its four appendices, the README, the supplied code and the recorded transcripts. My reproduction used a separate working directory. With the paper's two data files available, the following commands reproduce the submitted checks.

~~~sh
sha256sum -c rows.sha256
g++ -std=c++17 -O3 -ftrapv -fsanitize=undefined -fno-sanitize-recover=all grid.cpp -o replay
./replay | diff -u grid.txt -
python3 -B finite.py | diff -u finite.txt -
python3 -B checks.py | diff -u checks.txt -
g++ -std=c++17 -O3 rows.cpp -lgmp -o rows
./rows 285 855 896 > full2.txt
cmp full2.txt full.txt
tectonic proof.tex
~~~

Both hashes matched. The three transcripts matched byte for byte, the sanitizer reported no error, the fresh complete table through 285 agreed byte for byte, and the manuscript rebuilt. For the full-precision upper data I used the hash-verified earlier table. I also checked all 56,924 upper entries through 586 independently modulo $2^{32}$ using a separate last-letter computation. It kept the prefixes avoiding $32$ split between last letter one and all other endings, and all admissible prefixes split between endings three and all other endings. Appending one creates a descent exactly from the former class's non-one endings. Appending two creates one exactly after a three. This independent residue test supplements the exact checks.

The following independent calculations used separate review programs, including adaptations of the previous review's Newton and interval checkers. They shared the mathematical definitions and, for the Newton checks, the same integer row data.

## Sharpness, omissions and equality

I checked that the binomial ratio is $B_j=(j+1)(D-j+1)/(j(D-j))>1$ and that the normalized comparison is $R_j\ge B_j^\eta$. Deleting an inequality keeps its coefficient and both neighbors available. Since $D-j=\lfloor r/2\rfloor$ and $r\equiv k\pmod2$, only odd offsets $r=2m+1$ represent $O_m$.

I independently grouped the six-vacancy sum using $w_i=\sum_{a\le i/2}(i-2a)\binom ia=i\binom{i-1}{\lfloor(i-1)/2\rfloor}$ for $i>0$. For $n=r+2$, the resulting numerator of $2^rn!c_r$ is

$$
\sum_{i,j\ge1,\ i+j\le n}\binom ni\binom{n-i}j w_i w_j 2^{n-i-j}.
$$

This reproduced all nine step-two differences for $r=9,11,\ldots,25$, including the $2^r r!$ conversion from the leading coefficient. Neighboring degrees sum to $2r$, so the limit ratio is $c_r^2/(c_{r-2}c_{r+2})$. The base tends to $(m+1)/m$ because $B_j=((m+1)/m)((j+1)/j)$ on that band.

For a separate rational logarithm calculation I used $u=1-1/x$, summed $u^i/i$ through $i=136$ and bounded the positive tail by $u^{137}/(137(1-u))$. Dividing the rational enclosures gave the following floors.

| Obstruction | Floor of exponent times $10^{12}$ |
|---|---:|
| $O_5$ | 1780492019839 |
| $O_6$ | 1808461374979 |
| $O_7$ | 1830131133959 |
| $O_8$ | 1847404221590 |
| $O_9$ | 1861492067163 |
| $(6,2)$ | 1866263188322 |
| $(4,3)$ | 1870716983055 |
| $O_{10}$ | 1873200024002 |
| $O_{11}$, upper bound only | 1883083608398 |

The finite obstructions have exact ratio and base $(534361/188045,7/4)$ and $(128/35,2)$. They persist until their respective removals, giving the only equalities in those two problems. The adjusted bound on a retained $O_m$ has a strict factor $((j+1)/j)^{15/8}$, stronger than the required factor at $\eta_m$. At $(7,3)$ the stronger adjusted bound fails, but $(94633984/41833407)^6>(14/9)^{11}$ and $\eta_6<11/6$. That position disappears with $O_6$. These checks give strictness at every retained index in the six limit cases.

## Finite rows, polynomial bands and coverage

The separate finite pass computed $B_j$ from three binomial coefficients and classified the positions using parity and $D-j$. All 60,492 comparisons through 285 are accounted for by 568 omissions, 59,083 ordinary passes, 838 adjusted passes and the three exceptions above. At $(4,1),(6,3),(7,2)$ the polynomial majorant fails although the eighth-power test passes. Those failures do not enter the infinite certificates.

I checked the four-list inverse, including the final slot of $P$ when the middle is empty. Reflecting a failed prefix exchanges one unit of list size. In the two-sample factor with the longer list first, the reflected size gap is at least two, so the inverse first crossing occurs before the free final slot. Summing fixed excess $r$ gives $H_r-2H_{r+1}+H_{r+2}$, with the artificial endpoint included. A direct enumeration checked 67,476 distinct prefix encodings through six copies and 409 fixed-excess identities through nine. The packed coefficient ceilings require at most 858 and 918 bits, below the allocations of 896 and 960.

For the lower columns the four binomial lower indices sum to $2j$ before summing over the cut. For upper columns the vacancy constraints force one cut of matching parity and allow cancellation of $xy$ because both positive differences require $b,c\ge1$. These give the respective degree bounds $2j+1$ and $r$. The test polynomial therefore has degree at most $4j+4$ on either lower progression and $2r+2$ on each upper progression. Weighted arithmetic–geometric mean gives $X^{15/8}\le X(1+7X)/8$.

I fitted the **last** available degree-plus-one row values, tested all redundant differences, then evaluated directly in the binomial basis at each needed row. The two neighbors were indexed by their actual row rather than by the author's step offsets. I obtained 80,360 positive lower Newton coefficients and 37,561 positive upper coefficients, totalling 117,921. The upper count comprises 37,357 ordinary and 204 adjusted coefficients. The six adjusted columns have respectively 24, 28, 32, 36, 40 and 44 positive coefficients followed by one exact zero each. Offset 194 is available through its required last row 586.

The complement has $k\ge286$, $t\ge142$, $L\ge97.5$, $K\ge430$. Concavity gives $\mu\ge97(430-97)/430>75$, leaving no uncovered indices.

## Shifted weight and central comparison

I checked the signed swap formula with weak indicators for simultaneous increases and strict indicators for decreases. Conditioning on $A,C$ yields the stated mean of $v$ and the conditional variance bound $\min(t,L)/2$. In the bound on $V_*$, the conditional covariance term keeps the exact factor $d/K=qzh$. The thinning estimate uses $\operatorname{Var}(C-A')\le\mathbb E(C-A')$ and negative covariance with $u_+$. The Bernoulli representation, Fourier split at $\pi/3,2\pi/3$, exponential-tilt variance test and positive-part moment sum give the stated guards and constants.

I symbolically expanded $r_--r_+$ and $r_++r_--2\sigma$ with $q=1-p$, $w^2=Mz^2$ and a free shift $b_0$. The signed identity and cost decomposition hold for both signs of the difference. With $r_->r_+$ the extra first difference is $F_t-F_{t+1}$, bounded by addition. When $r_-<r_+$ it is $F_t-F_n$, bounded by deletion. The latter costs at most $2qM F_t$. At equality both extra terms vanish. The common second difference has multiplier $\max(r_+,r_-)$. The submitted diagnostic checks both alternatives on 574 sample configurations.

The lower-neighbor estimate follows from $\rho/\rho_0\le1+1.79M$, $\rho_0/\rho\le1+M$ and $1.79+1.89<3.80$. It remains valid at $w=1$. The correction estimate uses $(k-t+1)/K\le2q/3$ and $\mu=tq$, turning $\mu^{3/2}/q^3$ into $t^3/\mu^{3/2}$. If $t\le k$, then $L\ge144$ and $\mu>95$, so the correction is below $0.00003$. The weighted comparison implies $R_j>\sigma^{-2}$. The inequality $(15/16)(150/149)(149/147)^{1/16}<0.945$ gives $B_j^{-15/16}>\sigma>0$ and the required strict $R_j>B_j^{15/8}$.

## Independent interval enclosure

The submitted grid reproduced 835,649 tests and worst half-integral upper bound $-33363/1600000000$. I checked the direction of each signed product, including a negative sum times the lower endpoint of the width. A negative cell bound requires $z\le1$, so the cut exists and the entire cell lies inside the integration range. A missing cut or an uncertain final cell therefore never discards a negative term. The zero center receives half weight in the even case. The binomial envelope follows by summing the two inverse-hyperbolic-tangent increments. Its first-order factor is at least $1-1.5M$ because $q+1.5p+0.5pq\le1.5$.

My separate cover used units $10^{-10}$, integer-checked square roots, 128-bit products, the exponential squeeze with 65,536 powers, a $59\times41$ initial partition on $[0,1]\times[0,0.116]$ and alternating binary subdivisions. I applied the moment bound based on the upper endpoint of cost minus gain. The mesh used 1,120 enlarged integration cells whenever the spacing's lower endpoint was below $0.025$. Else I summed both parities directly. There were 601 splits, 419 impossible leaves and 2,601 certified leaves.

| Method | Tests | Worst half-integral upper bound |
|---|---:|---:|
| Enlarged cells | 1,548,960 | $-47490756/2240000000000$ |
| Centers | 375,692 | $-45780466/2240000000000$ |

Both bounds are below $-0.00002$. The two tails and both binary endpoints together contribute less than $3\cdot10^{-6}$. Adding the correction leaves a signed upper bound below $-2(0.00002)+0.000003+0.00003<0$.

This is a computer-assisted internal review. It makes no priority claim and does not supply proof-assistant verification or external specialist review.
