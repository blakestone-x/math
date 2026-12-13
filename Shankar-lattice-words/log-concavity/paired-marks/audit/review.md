# Adversarial review of the paired-mark estimate

**12 December 2026 · PASS for the stated partial theorem**

I found no gap in the paired-mark argument. The central claim is strict log-concavity of $Q_j/\binom Dj$ for $1\le j<D$ and $m=kp(1-p)\ge360000$. The row cutoff $k\ge41\cdot10^{18}$ also uses the [earlier growing edge bands](../bands.tex). This does not settle Shankar’s all-row conjecture. The remaining gap specified in the README concerns the stronger normalized inequality.

I reviewed source SHA-256 `69f21f732a40e47532c21be9489f23ff58b73fd3662131055869c2961fc77a2d`. I compared the input formulas with the previous proof and its bands, upper-edge and ratio sections on main. I use the previously reviewed edge margins as inputs. This audit rechecks how the bands and cutoff follow, without claiming a fresh derivation of the previous differential certificate.

## Exact transport and the missing-parent test

1. The cut variables give $e=(i,i+u,b+v-\delta,i',i'+v,b+u-\epsilon)$ with $b=J-i-i'-u-v+\epsilon+\delta$. Recover $i,i'$ from slots 1 and 4 and the marks $u,v$ by differences. The total occupancy is $2J+\sigma$. Consequently the fixed tilt leaves the factor $p^{2-\sigma}q^\sigma$ outside the six probabilities. These factors sum to one over the four bit pairs. Separated words are outside this transport.
2. Each move increments exactly one of $i,i',b$, with $J$ increasing by one. The marks and prefactor stay fixed. For the shifted pair, binomial cancellation gives the two factors $(N_l-e_l)/(e_l+1)$ and $(N_h-e_h)/(e_h+1)$ and the common tilt $(p/q)^2$. This proves (2). Splitting an upper neighbor by $A_t/A$ requires the denominator at that neighbor. The corresponding lower split uses $B_t/B$ there. Regrouping gives exactly the two denominators in (3). Dropping the inclusion test on the parent side only adds nonnegative terms.
3. A lower level with $b=1$ really can obstruct a reverse move even at a positive rate. In the central box $|w|\le4R+1/\sqrt m$ forces $|z-1/2|<0.034$. Each occupancy and vacancy exceeds $0.96$ times its mean because $R/(0.46\sqrt m)<0.037$. Also $b\ge0.46kp-3R\sqrt m>1$. This handles both directions, including $i,i'$ at zero and the third pair at $b=1$. A neighbor bounded by $H$ has every parent bounded by $H+1/\sqrt m\le R$. Only those neighbors need complete splitting.

## Curvature

With the third multiplier $k/(2xy)$ the constant part of $A$ equals $Lp^2$. The linear part is $p\sqrt m$ times the sum of the six deviations plus $(z-Y)(s_6/Y-s_3/z)/2$ inside that same factor. Substituting $z-Y=qw/\sqrt m$ and $\sum s_l=\sigma/\sqrt m$ gives the stated expansion. For vacancies the linear part changes sign and replaces $p$ by $q$. The mixed product in $U+T$ cancels since $1/z+1/Y=1/(zY)$.

On the lower side completing squares costs $E^2/(8zY)$. On the upper side, $s_1(s_1+d_1)$ is convex between $-R$ and $R-d_1$, with equal endpoint values. The other ballot pair behaves identically. The penalty $Yd_1+zd_2$ is at least $0.46\max(d_1,d_2)$, leaving at most $0.08R^2+R/(2\sqrt m)$ in addition to $1.5R^2$. Both rates differ from one by less than $0.0027$, and the direct bound for $\sqrt m|a-c|$ is below $0.713$. The proof's looser bounds suffice. The dimensionless ratios $R^2/\sqrt m$, $R/\sqrt m$ and $1/(R\sqrt m)$ all decrease.

For pair three, $\lambda_t(N_l+N_h)=1/(2zY)\ge2$. The other two values equal two. Thus shifting the relevant pair gains at least $1.28q/m$ and $1.28p/m$ in the respective denominators. Subtraction from the unshifted fractions gains more than $1.26/m$ in total. The unshifted excess is at most $(0.725/0.996)^2/m<0.54/m$. This is a simultaneous comparison of the neighbors.

## Reference mass and omitted terms

- The five box coordinates are free once the two bits are fixed. The $x$ interval has length $\sqrt m/(2p)$ and each other interval length $\sqrt m/4$. Losing one integer per interval leaves the claimed counts. The displayed equations for slots 3 and 6 follow by substituting $b$. They give $|s_l|\le0.75+1/\sqrt m<0.76$ in the box, where $z,Y\ge0.49$. The relative errors in both $t$ and $1-t$ are below $0.003$. Taylor's bound on entropy and the three Stirling corrections yield a probability above $e^{-1.01}/(2\sqrt m)>1/(20\sqrt m)$. The count times $m/(4k^2)$ and the six probability bounds gives more than $10^{-12}C$ after summing the bit weights.
- In a balanced shell $|w|\le4(h+1)+1/\sqrt m$ gives the claimed number of integer cuts, and $zY\ge0.24$ bounds the mark product. Injectivity is needed only after fixing cut, bits and shift. Bernstein applies under the product law, with variance at most $0.6m$ for each entry. The function $h/(1.2+2h/(3\sqrt m))$ increases, so its value at $H$ gives the exponent $0.82Hh$. Multiplying $2\cdot6\cdot25\cdot12$ gives 3600. Including equality at $H$ in both upper bounds is harmless. Successive shell terms have ratio below $1/2$. The resulting cost divided by $C/m$ has logarithmic derivative at most $19/H-1.64H<0$. Its endpoint is below $10^{-17}$.
- On the complementary cuts use $n=kp$. Some original absolute deviation exceeds $n/20-1/4$. Both size biases preserve injectivity and change the affected means by $q\le1$. Thus the new deviation is at least $n/25$. Each variance is at most $n$, giving the claimed $1/1300$ exponent. For separated words the tilted upper bound has the extra $p^2$, and $|j+d-n|\ge n/2-1\ge n/3$. Combining the two estimates and dividing by $C/m$ gives at most $28n^3\sqrt m\exp(-n/1300)$. Replacing $\sqrt m$ by $n$ leaves a decreasing bound below $10^{-90}$ at the endpoint. No factor diverges as $p$ tends to zero.
- Even the manuscript's two $10^{-15}C/m$ allowances sum to less than $0.01F_0/m$. AM–GM cancels the two opposite tilts. For odd $k$ the half-unit loss in $D+1$ gives the correction $1/(1-1/(3kq))$. At $m=360000$ the claimed strict inequality holds, and the margin increases thereafter.

## Coverage and replay

The previous lower band applies for $j\ge2$ and $k\ge32j^3$ with correction at most $17j^2/k<3/(4j)$. The earlier finite-difference proof covers $j=1$. The upper band uses $r\ge2$ at every interior index and compares offsets $r-2,r,r+2$. At $k\ge32r^3$ all three satisfy the affine-factor requirements. The largest denominator correction is $256/244<21/20$, and $24r^2/k\le3/(4r)$ is sufficient because the input margin is strict.

For $m<360000$ and $k\ge41\cdot10^{18}$ the smaller of $p,q$ is below $0.001$. If it is $p$, then $j=1.5m/q$. If it is $q$, then $r=3m/p-2$. Hence $\min(j,r)<1082000$ and
$32\cdot1082000^3=40535147776000000000<41000000000000000000$.
The new central estimate covers the equality $m=360000$. Negating the earlier and new normalized ranges gives the necessary remaining conditions in the README, including the strict inequality on $k$.

The supplied checker reproduced its expected output. It checks symbolic identities and scalar bounds. It does not check completeness of the parent maps or derive the probability estimates. My [independent standard-library check](audit.py) compares the positive six-binomial contributions with a word automaton for $2\le k\le12$ and inspects both orientations of every move targeting an interior parent level. There are 190,662 feasible directed moves. All 29,282 complete splits recover the full original weight. There are 20,044 missing edges with positive rate, confirming the need for the tail argument. Independent rational bounds use $e>2.7$ for the tails.

Run from this review directory with Python 3.10 or later. The manuscript checker additionally needs SymPy.

```sh
python3 -B audit.py | diff -u audit.txt -
python3 -B check.py | diff -u checks.txt -
```

These diagnostics support the analytic argument. They are neither an all-row computation nor a formal proof.
