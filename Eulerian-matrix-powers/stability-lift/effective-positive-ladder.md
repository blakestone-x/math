# Effective positive sign ladder and the lower-root count from row 1121

For every integer $n\ge1121$, let $v$ be the cut from the [effective winding proof](effective-lower-cut.md), and let its exact index be $M=n-N_I-N_H$. The ordinary Eulerian-square row has **at least $M-1$ distinct sign-changing negative roots of modulus strictly less than $e^v$**. This is the quantitative lower-side root count needed by the eventual proof. It does not count any annular roots or by itself prove all-degree real-rootedness.

The argument continues the [effective negative sign ladder](effective-central-negative.md) to the positive end, using two different overlapping phase descriptions. All finite-constant inequalities in the new estimates are verified by [the rational replay](effective-positive-ladder-verify.py). Every index and real parameter in the stated ranges is covered.

## A factorial symmetry bound on the tilt mean

Write $\mathcal H_n(T)=\sum_{j=0}^{n-1}(n-j)!A(n,j+1)T^j$ and $\eta(T)=T\mathcal H_n'(T)/\mathcal H_n(T)$. Then
$$
T\le n/e\quad\Longrightarrow\quad \eta(T)\le(n-1)/2.
$$
Indeed the mirrored indices $j$ and $n-1-j$, for $j<(n-1)/2$, have equal Eulerian coefficients. The ratio of the factorials is the product of the integers from $j+2$ to $n-j$. Its geometric mean is at least the geometric mean of $2,\ldots,n$: each successive pair removed from the ends of this initial interval has the smallest remaining log-pair average, because the product of two integers symmetric about $(n+2)/2$ increases toward the center. The initial geometric mean is $(n!)^{1/(n-1)}\ge n/e$ by $\log(n!)\ge\int_1^n\log x\,dx$. Thus the smaller index in each mirrored pair has weight at least that of the larger index when $T\le n/e$, proving the mean bound.

## Nearest-pair dominance on the central positive side

Take $0\le u\le(4/3)\sqrt n$, $s=1+e^{-u}$, and write $-\alpha_i$ for the roots of the factorial Eulerian polynomial, $\beta_i=s\alpha_i$. Let $w=\sqrt{u^2+\pi^2}$ and $\tau=w/s\le n/e$; the latter follows from $e<3$ and $(16/9)n+\pi^2<n^2/9$. For odd $b\ge3$, writing $D=(b^2-1)\pi^2$ and $S_b^2=(u^2+b^2\pi^2)/(u^2+\pi^2)$, the relative pole ratio is $S_b^{-2}$ times a product of square roots of
$$
1-\frac{D}{u^2+b^2\pi^2}\left(1-\frac{w^2}{(u+\beta_i)^2+\pi^2}\right).
$$
The bracket after the prefactor inside the subtraction is at least $\beta_i^2/(w^2+\beta_i^2)\ge(\beta_i/(w+\beta_i))^2$. By Cauchy's inequality and the tilt mean bound, these brackets sum to at least $(n-1)/4$, since
$$
\sum_i\frac{\beta_i}{w+\beta_i}=n-1-\eta(\tau)\ge(n-1)/2.
$$
The product excluding $S_b^{-2}$ is therefore at most $\exp(-(n-1)D/(8(u^2+b^2\pi^2)))$. The terms $b\pi\le u$ sum to less than $.07$, by the exponent bound $-.34(b^2-1)$ from $u^2\le (16/9)n$. The terms $b\pi>u$ have the exponent at most $-(n-1)/18$ since $D/(u^2+b^2\pi^2)\ge4/9$. Their prefactors sum to at most $2(1+u^2/\pi^2)<n$, by comparison with all positive integer inverse squares, so these terms contribute less than $.001$. This proves nearest-pair dominance throughout this positive interval.

## Integer effective-phase signs from $\sqrt n$ to the last edge

For $u>0$ put $T=u/s$ and define $K(u)=(n+1-\eta(T))/u$. The derivative of $\eta$ with respect to $\log T$ is a variance, and $T$ strictly increases. Since its numerator is positive, $K$ is continuous and strictly decreasing from infinity to zero. Thus each positive integer $j$ has exactly one sample $K(u)=j$, with $u\le n+1$.

We prove the sign $(-1)^j$ for all such samples with $u\ge\sqrt n$. Append two zeros to the $n-1$ values $r_i=u/(u+\beta_i)$ to give $n+1$ values in $[0,1]$, and write $B=\sum_i(1-r_i)=n+1-\eta(T)=ju$ and $D_2=\sum_i(1-r_i^2)\ge B$. If $u\le n/e$ then $T\le n/e$ and the tilt bound gives $B\ge(n+3)/2$. Otherwise $B=ju>n/e$. In either case $D_2\ge n/3$.

Normalize the pole of ordinate $y=(2k+1)\pi>0$ by the positive hypothetical value of the same expression at ordinate zero, obtaining
$$
Q_y=\prod_i\frac{1+ir_i q}{1+iq},\qquad q=y/u.
$$
Its phase is $-jy+\epsilon_y$, where
$$
0\le\epsilon_y=\sum_i\left((q-\arctan q)-(r_iq-\arctan(r_iq))\right)
\le \frac{q^3}{3}\sum_i(1-r_i^3)\le D_2q^3/2.
$$
The first upper bound follows by integrating $x^2/(1+x^2)\le x^2$; the second uses $(1-r^3)/(1-r^2)\le3/2$ on $[0,1)$. For its modulus,
$$
e^{-D_2 q^2/2}\le |Q_y|\le e^{-D_2 q^2/(2(1+q^2))},
$$
since $\log(1+q^2)-\log(1+r^2q^2)$ lies between $(1-r^2)q^2/(1+q^2)$ and $(1-r^2)q^2$. In particular for $q\le1/3$, setting $z=q\sqrt{D_2}$ bounds the upper modulus by $e^{-.45 z^2}$. For $q>1/3$, peel off the two zero factors and apply the same upper bound to the others, giving
$$
|Q_y|\le \frac{e^{-(D_2-2)/20}}{1+q^2}.
$$

Here is the needed elementary discrete moment bound, valid for every $0<t\le3.15$:
$$
\frac{\sum_{b\ge1,\ b\ {\rm odd}}(bt)^6 e^{-.45(bt)^2}}
     {\sum_{b\ge1,\ b\ {\rm odd}} e^{-.5(bt)^2}}<2000 .
$$
For $t\le1.5$, the numerator is at most $14/t+30$. Indeed the integral of $f(z)=z^6e^{-.45z^2}$ on the positive half-line is less than 28 and its maximum is less than 15; a grid sum with mesh $2t$ differs, after multiplying by $2t$, from the integral by at most $2t$ times the total variation, at most twice the maximum. The denominator is at least $(2t)^{-1}\int_t^\infty e^{-z^2/2}\,dz\ge e^{-2}/(4t)$, using just the integration interval $[1.5,2]$. The resulting ratio is at most $236e^2<2000$. For $t\ge1.5$, use the first denominator term $e^{-.5t^2}$. The first numerator term divided by it is at most $(3.15)^6e^{.05(3.15)^2}<1700$. For the remaining terms use that $f$ decreases past $4.5$, so $\sum_{b\ge3,\ {\rm odd}} f(bt)\le\sum_{b\ge3,\ {\rm odd}}f(1.5b)<1$. The latter bound follows from the first term $f(4.5)$ and consecutive ratios at most $(5/3)^6e^{-81/5}<10^{-4}$. Dividing this tail by the first denominator term costs at most $e^5<150$.

Apply this with $t=\pi\sqrt{D_2}/u\le(22/7)\sqrt{1+1/n}<3.15$, and write $S_0=\sum_{b\ge1,\ b\ {\rm odd}}e^{-.5(bt)^2}>e^{-5}$. Because $-jy$ has sign phase $(-1)^j$ at every odd pole ordinate, $\cos\epsilon\ge1-\epsilon^2/2$ bounds the signed real contribution of the near poles. Measured against the near mass, their phase-error cost is bounded in absolute units by
$$
\sum_{q\le1/3}\frac{\epsilon_y^2}{2}|Q_y|
\le \frac{\sum_b (bt)^6e^{-.45(bt)^2}}{8D_2}
<\frac{2000S_0}{8D_2}.
$$
The discarded Gaussian mass and the possibly adverse far real parts together cost at most twice the actual far mass (since the Gaussian bound is a lower modulus bound). Using all positive integer pole indices to overcount, and integrating the decreasing $(1+(b\pi/u)^2)^{-1}$ from zero to infinity, shows this cost is at most $u e^{-(D_2-2)/20}$. Relative to $S_0$ it is less than $(n+1)e^{-n/60+1/10+5}<1/100$ for $n\ge1121$. Meanwhile $1-2000/(8D_2)>3/10$. Hence the signed sum of positive pole real parts is strictly positive after multiplying by $(-1)^j$. Conjugation and the positive normalization preserve its sign in the original polynomial. This proves the sign at every stated sample, including $j=1$ if it lies in this range.

## Join the two ladders and count roots below the cut

Use the unwrapped nearest-pair phase $\Theta(u)$ from the winding proof, continuous for real $u$. It is strictly increasing: writing $k=e^{-u}/(1+e^{-u})$, its derivative divided by $\pi$ is
$$
\frac{n+1}{u^2+\pi^2}-
 \sum_i \frac{1-k\beta_i}{(u+\beta_i)^2+\pi^2}.
$$
Each summand is at most $(u^2+\pi^2)^{-1}$. For $u\ge0$ this is immediate, and for $u=-v<0$ it follows after cross multiplication from $\beta_i(k(v^2+\pi^2)-2v+\beta_i)\ge0$, using $k\ge1/2$ and $(v^2+\pi^2)/2-2v>0$. At positive $u$ the same phase expansion as above gives
$$
-\Theta(u)/\pi=K(u)-\epsilon_\pi/\pi,\qquad
0\le\epsilon_\pi/\pi\le (n+1)\pi^2/(2u^3)<1/5
\quad (u\ge\sqrt n).
$$

Let $a=\sqrt n$, $c=(4/3)\sqrt n$. The overlap length in $K$ coordinates satisfies
$K(a)-K(c)\ge(n+3)(1/a-1/c)/2>\sqrt n/8>4$ by the factorial tilt bound at $c$. Choose an integer $J$ with $K(c)+1<J<K(a)-1$, and let $u_* \in(a,c)$ solve $K(u_*)=J$. Since $-\Theta(a)/\pi>J+4/5$ and $-\Theta(u_*)/\pi\le J$, each phase label $M,M-1,\ldots,J+1$ has an ordered sample between the selected cut $u=-v$ and $u_*$ (this list is empty if $M=J$). Here $M=\lfloor-\Theta(-v)/\pi\rfloor=n-N_I-N_H$ by the winding proof; there is no integer at the cut itself. The nearest-pair estimates, effective on the whole interval in question, give the alternating signs $(-1)^M,\ldots,(-1)^{J+1}$ there. For labels $J,J-1,\ldots,1$, use the $K$ samples from $u_*$ onward, with their signs just proved. The signs alternate across the splice. These $M$ ordered samples give $M-1$ distinct sign-changing roots strictly on the lower-modulus side of the cut. No conclusion about annular root existence or multiplicity is used.
