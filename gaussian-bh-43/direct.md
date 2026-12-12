# Direct finite certificate at a larger nominal level

Use the model and notation of proof.md with $s=5.26,a=-6.26,u=28$ and the same choices $d=1,0.99$. Here $q=2\bar\Phi(28)\approx1.62477389393\times10^{-172}$. Both laws have FDR exceeding $1.0000035q$. The level is still exceedingly small. The proof uses the baseline recursion and the single-null argument of proof.md, but no approximation of Gaussian quantiles or density weights.

Define $t_j=u[\sqrt2\,\mathrm{erfc}^{-1}(qj/K)-u]$, so $u+t_j/u$ is the exact critical magnitude. For a common standard normal factor T use $|T|=u+v/u$ with $v\ge-u^2$. Its q-normalized density is
$$
 w(v)=C e^{-v-v^2/(2u^2)},\qquad C=\phi(u)/(u\bar\Phi(u)).
$$
Let $\rho_V=\sqrt{1-V/u^2}$. For a standard normal null of form $\rho_V T+W_i/u$ with independent-of-T residual of variance V, a pass in the direction of T has conditional probability
$$
 F_j(v,V)=\bar\Phi\left(\frac{t_j+V/(1+\rho_V)-\rho_V v}{\sqrt V}\right).
$$
Across all indices, a pass opposite to T for any null has q-normalized probability at most $E=n\exp(-u^4/(2s^2))/q$ when $V\le s^2$, since the reflected residual must be at most $-u^2$.

## Exact decomposition

Let $B_1,B_0$ be the two FDPs obtained by forcing the alternative always and never to pass. Let A denote the actual FDP. On $Y>0$ the alternative always passes. By joint sign symmetry of the centered statistics, each baseline has identical conditional mean on the two signs of Y. Consequently
$$
 \mathbb EA/q=(\mathbb EB_0+\mathbb EB_1)/(2q)
 +\mathbb E[\mathbf1_{Y<0}(A-B_0)]/q .
$$
The unconditional null covariance is equicorrelated with off-diagonal $1-s^2/u^2$, so for the first term alone we may use a fresh standard T and independent residuals of variance $s^2$. Apply the baseline recursion of proof.md with $p_j=F_j(v,s^2)$ and integrate the average against w on $[-32,14]$, subtracting E for opposite passes. Restricting that integral is valid by nonnegativity.

For the second term use $T=Y$, $V=D$ and the actual dependent residuals, reflected for the negative sign. Disregarding opposite null passes costs at most another E, since the difference of two FDPs changes by at most two and the sign probability is one-half. On this branch the alternative statistic equals $u+(a-v)/u$. Its pass occurs for $v\le a-t_j$ or $v\ge 2u^2+a+t_j$. The whole latter region costs at most $Ce^{-(2u^2+a)}/2$ by bounding the signed correction from below by -1. On the remaining region the alternative only has its first pass condition.

For $v<-42$ a loss requires a passing null at K. For $-42\le v\le a$, apply the single-null argument of proof.md with $t_j$ replacing $L_j$. The gain is
$$
 \int_{-42}^{a-t_2} w(v)\frac n2[F_2(v,D)/2-F_1(v,D)]\,dv.
$$
When the largest possible null count R equals $r\ge2$, the error against this proxy is zero unless $v\le a-t_{r+1}$. Indeed, if the alternative fails at $r+1$, it fails at all smaller indices, no larger index can succeed even with an always-passing alternative, and the proxy is zero. For other v bound the error as before by $1+r/2$.

For each required j,b put
$$
 m_j(b)=\rho_D(t_j+D/(1+\rho_D)-\rho_D b)/D,\qquad
 J(j,b,r)=C e^{-b}F_j(b,D)^r/(rm_j(b)-1).
$$
The script checks denominator positivity. As in proof.md the Gaussian tail translation inequality yields $F_j(v,D)\le F_j(b,D)e^{m_j(b)(v-b)}$ for $v\le b$. Thus J bounds the integral of $wF_j^r$ up to b. By the same negative-covariance argument, the left-tail and proxy losses combined are at most
$$
 \frac n2 J(K,-42,1)+\frac12\sum_{r=2}^n(1+r/2)\binom nr J(r+1,a-t_{r+1},r).
$$

## Quadrature

Use 26-node Gauss–Legendre on each of 23 equal baseline panels and 18 equal gain panels. On a circle of radius 5 about a panel center c the weighted integrands have absolute value bounded by
$$
 C H \exp[-c+5+25/(2u^2)+25n/(2\cdot27)],
$$
where H is 1 for the baseline and n for the gain. The weight gives the first three exponent terms. The complex Gaussian density argument in proof.md gives the last, since the mean slope is at most one and each residual variance exceeds 27. For the gain each marginal CDF uses just one normal and its coefficients have absolute sum below n. Multiplying the displayed bound by $4h(h/5)^{52}/(1-h/5)$ bounds the quadrature error on a panel of half-width h by Taylor truncation and exactness through degree 51.

Run `python moderate.py` with python-flint 0.9.0. The full ball enclosures are recorded in moderate.txt. The final lower bounds exceed 1.0000066 in the simplex case and 1.0000035 in the positive-definite case. For sources and scope see proof.md.

## Supplement to the manuscript · a larger level

The same finite proof works at $u=27$, $s=5.26$, $a=-6.26$ with $d=1$ or $d=0.9999$. Now $q=2\bar\Phi(27)\approx1.477896201377\times10^{-160}$. The positive-definite example has $\mathrm{FDR}/q>1.000002$.

In [refined.py](refined.py), the lower limit of the switch integral and its matching left-tail penalty move from $-42$ to $-56$. The retained baseline range becomes $[-46,24]$. All ranges are inside $v\ge-u^2$ and $D>27$ still holds. Use 35 baseline panels and 24 switch panels, with 34 Gauss–Legendre nodes on each panel. Exactness is now through degree 67. In the same contour bound replace the exponent 52 by 68. The largest panel half-width is below 1.001. Precision is 320 bits. The [ball output](refined.txt) includes the error deductions. The [independent calculation](refined-independent.txt) agrees on the unpenalized integrals within $2\cdot10^{-13}$.

At $u=26$ and $26.5$, trial lower bounds with the same extended panels, $d=1,0.99$ and $s,a$ unchanged fell below one. That calculation was inconclusive about the actual FDR at those parameters.
