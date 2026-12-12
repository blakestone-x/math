# All zeros in the closed unit disk of a weighted Eulerian square

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

**Theorem.** Write $A(n,k)$ for the number of permutations with $k-1$ descents and $E_n(x)=\sum_{k=1}^n A(n,k)x^k$. For every $n\ge1$ and every $\lambda>0$, **every zero of**

$$
P_{n,\lambda}(x)=\sum_{k=1}^n A(n,k)\lambda^{n-k}E_k(x)
$$

**in $|x|\le1$ is simple and belongs to $[-1,0]$.** The only possible unit-circle zero is $-1$. As $\lambda$ increases from zero to infinity, exactly $\lfloor(n-1)/2\rfloor$ zeros leave the disk, one at a time. Their crossing parameters are precisely the positive roots of $P_{n,\lambda}(-1)$ as a polynomial in $\lambda$. All its roots are real and simple.

At $\lambda=1$ this treats the closed unit disk in the Eulerian part of [Mao and Wang's square conjecture](https://arxiv.org/abs/2607.01572v1). The [subsequent proof for the ordinary square](../Eulerian-matrix-powers/all-degrees/README.md) also covers the exterior at weight one. The general positive-weight exterior remains open here. The [earlier sign argument](../Eulerian-matrix-powers/stability-lift/root-bridges.md) works for sufficiently large degrees and counts sign changes. The [eventual theorem](../Eulerian-matrix-powers/stability-lift/eventual-real-rootedness.md) covers the entire plane above an unspecified degree threshold on compact positive weight intervals. Here the estimates have no degree or weight cutoff.

The proof uses two comparisons. On the upper unit semicircle, a product estimate makes one half of a pole sum strictly larger in modulus than the other. This counts **all** zeros in the disk, including any nonreal zeros and multiplicities. Along the real interval an alternating sequence of signs accounts for the entire count.

## 1. A larger class of Eulerian transforms

Consider $P(x)=\sum_{k=1}^n a_k E_k(x)$ under the hypothesis

$$
B(z)=\sum_{k=1}^n k!a_k z^k=bz\prod_{\ell=1}^{n-1}(1+c_\ell z),
\qquad b>0,\quad c_\ell>0.
\tag{1}
$$

We prove the disk assertion for every such $P$. Empty products are allowed. Set

$$
M=1+\frac1\pi\sum_\ell\arctan(2c_\ell/\pi),\qquad L=\lfloor M\rfloor.
$$

The number $N$ of zeros in the **open** unit disk, including the origin, is exactly

$$
N=
\begin{cases}
L+1 &\text{if }(-1)^L P(-1)<0,\\
L &\text{otherwise.}
\end{cases}
\tag{2}
$$

For the weighted square, (1) follows from the [factorial Eulerian lemma](../Eulerian-matrix-powers/square-rate.tex). To recall its proof, let $B_n(z)=\sum_k k! A(n,k)z^k$. The Eulerian recurrence gives $B_1=z$ and $B_{n+1}=zS_n B_n$, where

$$
S_n f=(n+1)f+(1+(n-1)z)f'-z^2f''.
$$

Its degree-$n$ symbol is

$$
S_n[(z+w)^n]=(z+w)^{n-1}
\left((n+1)(z+w)+n+n(n-1)\frac{zw}{z+w}\right).
$$

For $z,w$ in the open upper half-plane the last fraction lies there too. By the finite-degree symbol criterion of [Borcea and Brändén, Theorem 4](https://doi.org/10.4007/annals.2009.170.465), $S_n$ preserves real-rootedness on polynomials of degree at most $n$. Induction and positivity give (1) for $\lambda^n B_n(z/\lambda)$.

We use the partial fractions, for $x=e^{-p}\ne1$,

$$
E_k(x)=k!(1-x)^{k+1}\sum_{j\in\mathbb Z}(p+2\pi i j)^{-k-1},\qquad k\ge1.
\tag{3}
$$

Indeed the identity for $k=1$ is the partial fraction expansion of $1/(4\sinh^2(p/2))$. Differentiate $k-1$ times with $-d/dp$ and use $\sum_{h\ge1}h^k x^h=E_k(x)/(1-x)^{k+1}$ for $|x|<1$, then continue analytically. All pole sums below converge absolutely.

## 2. Counting every zero in the disk

Take $x=e^{i\theta}$, $0<\theta<\pi$, and set

$$
d=\theta/\pi,\quad D=2-d,\quad z=e^{i\theta/2},\quad
s=2\sin(\theta/2),\quad C_\ell=c_\ell s/\pi.
$$

Splitting (3) at $j=0$ gives

$$
P(x)=b(s/\pi)^2 e^{i\theta}(A_++\overline{A_-}),\qquad
A_\pm=\sum_{j\ge0}U_{\pm,j},
$$

$$
U_{+,j}=(d+2j)^{-2}\prod_\ell\left(1+\frac{C_\ell z}{d+2j}\right),
\quad
U_{-,j}=(D+2j)^{-2}\prod_\ell\left(1-\frac{C_\ell\bar z}{D+2j}\right).
$$

We show that $|A_-|<|A_+|$. Put $\rho=U_{-,0}/U_{+,0}$, $w_j=(1+2j)^{-2}$ and $S=\sum_{j\ge1}w_j=\pi^2/8-1$. Since $\Re z>0$,

$$
|\rho|\le(d/D)^2,\qquad
|U_{+,j}/U_{+,0}|\le w_j.
$$

The key estimate is

$$
|U_{-,j}-\rho U_{+,j}|\le 2w_j |U_{+,0}|(1-|\rho|),\qquad j\ge1.
\tag{4}
$$

**Proof of (4).** Write $U_{\pm,j}/(w_j U_{+,0})$ as products of factors $r_\pm$ and $\rho$ as the product of the corresponding $q$. For the initial inverse squares take

$$
r_+=\frac{d^2}{w_j(d+2j)^2},\quad
r_-=\frac{d^2}{w_j(D+2j)^2},\quad q=(d/D)^2.
$$

Then $q r_+\le r_-\le r_+\le1$, so $|r_- - q r_+|\le1-q$.

For a product factor let $C=C_\ell$, $a=1/d$, $h=1/D$, $a'=1/(d+2j)$ and $h'=1/(D+2j)$. Put

$$
V=1+Caz,\quad W=1-Ch\bar z,\quad
V'=1+Ca'z,\quad W'=1-Ch'\bar z.
$$

Take $r_+=V'/V$, $r_-=W'/V$ and $q=W/V$, all of modulus at most one. Write $X=\cos(\theta/2)$ and $Y=\sin(\theta/2)$. Expanding gives

$$
W'V-WV'=C[(a-a')z+(h-h')\bar z]+C^2(ha'-h'a).
$$

The absolute values of the real and imaginary parts of the bracket are bounded by $X(a+h)$ and $Y(a-h)$, respectively, since $0\le a'-h'\le a-h$. Also

$$
\frac{Y(a-h)}{X(a+h)}=(1-d)\cot(\pi(1-d)/2)\le 2/\pi,
$$

and $|ha'-h'a|=2j(a-h)/((d+2j)(D+2j))\le a^2-h^2$. Consequently

$$
|W'V-WV'|\le 2CX(a+h)+C^2(a^2-h^2)=|V|^2-|W|^2.
$$

Division by $|V|^2$ proves $|r_--q r_+|\le1-|q|^2\le2(1-|q|)$. Telescope the difference of the two products. In each term the preceding factors $q r_+$ cost at most the product of the preceding $|q|$, and the remaining $r_-$ cost at most one. The sum is bounded by $2(1-\prod|q|)$, proving (4).

Since $|A_+|\ge(1-S)|U_{+,0}|$, summing (4) gives

$$
|A_+|-|A_-|
\ge (1-3S)(1-|\rho|)|U_{+,0}|>0.
\tag{5}
$$

In particular $P$ has no nonreal unit-circle zero. As $\theta\uparrow\pi$, the right side is bounded below by a positive constant times $\pi-\theta$ because $1-|\rho|\ge1-(d/D)^2$. Thus any zero at $-1$ is simple.

Let $\epsilon=1$ if $P(-1)=0$ and $0$ otherwise. Follow the continuous argument of $P(e^{i\theta})$ starting at zero. By conjugation and the argument principle its limit at $\pi$ is $\pi(N+\epsilon/2)$, as seen by removing $(1+x)^\epsilon$ first. On the other hand the argument is

$$
\theta+\sum_\ell\arg(1+C_\ell z/d)
+\arg(A_+/U_{+,0})+\arg(1+\overline{A_-}/A_+).
$$

The final two arguments are principal, tend to zero at $\theta=0$, and are bounded in magnitude by $\arcsin S$ and $\pi/2$ respectively. These facts follow from the tail bound and (5), with $U_{+,0}$ of order $d^{-2}$ at zero and the other terms bounded there. At $\pi$ the first two terms tend to $\pi M$. Therefore

$$
|N+\epsilon/2-M|\le 1/2+\arcsin(S)/\pi<1.
\tag{6}
$$

## 3. A sign test in every degree

For $u\ge0$ put $x=-e^{-u}$, $s=1+e^{-u}$ and $\beta_\ell=c_\ell s$. With $\arg$ in $[0,\pi/2]$ on the first quadrant, set

$$
\Phi(u)=2\arg(u+i\pi)+
\sum_\ell\big[\arg(u+i\pi)-\arg(u+\beta_\ell+i\pi)\big].
$$

It decreases strictly from $\pi M$ to zero. Indeed each difference decreases because $\beta_\ell$ decreases and the magnitude of the derivative of $\arg(u+i\pi)$ decreases for $u\ge0$.

**Sign lemma.** If $\Phi(u)=k\pi$ for an integer $k\ge1$, then $(-1)^k P(-e^{-u})>0$.

At $u=0$ this follows from the unit-circle expansion at $\theta=\pi$. Here $A_-=A_+$, the leading term including $e^{i\theta}$ has argument $M\pi$ and the relative tail is at most $S<1$.

For $u>0$ write $a=\pi/u$, $q_\ell=u/(u+\beta_\ell)$, $m=2+\sum_\ell(1-q_\ell)$ and $t=a\sqrt m$. Up to a common positive multiplier (3) gives the sum of the real parts of

$$
R(ja),\quad j=1,3,5,\ldots,\qquad
R(y)=(1+iy)^{-2}\prod_\ell\frac{1+iq_\ell y}{1+iy}.
$$

Write $R(y)=|R(y)|e^{-i\phi(y)}$ with $\phi(0)=0$. For $w(r)=2+\sum_\ell \mathbf1_{[q_\ell,1]}(r)$ on $[0,1]$,

$$
\phi(y)=\int_0^1\frac{y w(r)}{1+r^2y^2}\,dr,\qquad
\log |R(y)|=-\int_0^1\frac{r y^2 w(r)}{1+r^2 y^2}\,dr.
$$

In particular $\phi(a)=k\pi\le ma$ and for $j\ge1$,

$$
0\le j\phi(a)-\phi(ja)\le m(ja)^3,\qquad
|R(ja)|\ge e^{-m(ja)^2}.
\tag{7}
$$

For a relative upper bound, each factor's squared modulus ratio is

$$
\frac{1+q_\ell^2 j^2a^2}{1+q_\ell^2 a^2}
\frac{1+a^2}{1+j^2a^2}.
$$

Put $r=(1+a^2)/(1+j^2a^2)$. The last display equals $1-(1-r)(1-q_\ell^2)/(1+q_\ell^2a^2)$. Hence

$$
\frac{|R(ja)|}{|R(a)|}\le r e^{-c(1-r)}
\le\frac{1}{1+B_*(j^2-1)},\quad
c=\frac{m-2}{2(1+a^2)},\quad
B_*=\frac{a^2(1+c)}{1+a^2}.
\tag{8}
$$

Here we used $e^v\ge1+v$. Comparing directly with $R(0)$ in the same way gives

$$
|R(ja)|\le f_m(jt),\qquad
f_m(v)=\frac{1}{1+v^2/m}\exp\!\left(-\frac{(m-2)v^2}{2(m+v^2)}\right).
\tag{9}
$$

This function decreases in $v>0$ and is nonincreasing in $m\ge2$ since $\partial_m\log f_m(v)=-(m-2)v^4/(2m(m+v^2)^2)$.

**Case $t\ge 3/4$.** We have $B_*\ge1/4$. Indeed this follows from $a^2/(1+a^2)$ for $a\ge1/\sqrt3$. For $a\le1/5$, use $B_*\ge t^2/(2(1+a^2)^2)$. In between use $ma\ge\pi$ to get $B_*\ge\pi a/(2(1+a^2)^2)$, an increasing lower bound on this interval. Since $\sum_{j\ge3,\ j\text{ odd}}1/(j^2-1)=1/4$, (8) shows that the entire tail has modulus strictly smaller than $|R(a)|$.

**Case $1/4\le t<3/4$.** Now $m\ge\pi^2/t^2>17$. All terms with $jt\le1.85$ have positive real part after multiplication by $(-1)^k$, by (7) and $1.85^3/\sqrt{17}<\pi/2$. The first contributes at least $e^{-t^2}$. By (9), monotonicity and spacing $2t$, all terms with $jt>1.85$ cost in total at most

$$
f_{17}(1.85)+\frac1{2t}\int_{1.85}^\infty f_{17}(v)\,dv
<0.24+\frac{0.27}{2t}.
$$

For $t\le0.45$ this is at most $0.78<e^{-0.45^2}$, and for $t\ge0.45$ it is at most $0.54<e^{-0.75^2}$.

**Case $0<t<1/4$.** Here $m>100$ and the phase error through $jt\le2.4$ is at most $2.4^3/10<\pi/2$. For $jt\le1$ the oriented real part is at least $e^{-1}\cos(0.1)>0.35$. There are at least $(1-t)/(2t)$ such odd indices. The remaining tail beyond $2.4$ costs at most

$$
f_{100}(2.4)+\frac1{2t}\int_{2.4}^\infty f_{100}(v)\,dv
<0.07+\frac{0.06}{2t}<0.35\frac{1-t}{2t}.
$$

This proves the sign lemma.

For clarity, the numerical upper bounds above follow by left rectangles using the following endpoints and upper bounds for $f_m$ there. Beyond the last endpoint $H$ the integral is at most $f_m(H)(m+H^2)/H$, by comparison with $v^{-2}$.

| $m$ | Endpoints | Upper bounds |
|---|---|---|
| 17 | 1.85, 2.25, 2.75, 3.5, 4.5, 6, 9 | .237, .138, .069, .0252, .0078, .002, .00036 |
| 100 | 2.4, 3, 4, 5, 8 | .066, .0161, .00101, .000045, .000001 |

The entries can be checked by replacing $e^v$ in the denominator by $\sum_{h=0}^{40}v^h/h!$ for $v\ge0$. The [exact checker](check.py) verifies both tables.

## 4. Matching the count and tracking the weights

The sign lemma supplies $L$ ordered points in $[-1,0)$ with signs $(-1)^L,\ldots,-1$. Between successive points there are at least $L-1$ distinct zeros. With the simple origin this yields $N\ge L$. By (6), $N\le L+1$. If $P(-1)\ne0$, then $\operatorname{sgn} P(-1)=(-1)^N$ by the argument principle calculation above. In the case $N=L+1$, the additional change of sign between $-1$ and the first point supplies the missing distinct zero. If $P(-1)=0$, the endpoint $A_+$ is purely imaginary and nonzero. Thus $M+\arg(A_+/U_{+,0})/\pi$ is a half-integer, necessarily $L+1/2$ since the correction has magnitude less than $1/2$. The last argument in the formula preceding (6) contributes at most $\pi/2$ in magnitude. Hence $N+1/2$ is the same half-integer and $N=L$. This proves (2). In all cases the distinct real zeros account for every multiplicity in the open disk, and (5) already handled its boundary.

Finally put $a_k=A(n,k)\lambda^{n-k}$. For $n>1$ the $c_\ell$ in (1) equal fixed positive constants divided by $\lambda$. Thus $M$ decreases strictly from $(n+1)/2$ to $1$ as $\lambda$ increases from zero to infinity. At each integer level the sign of $P_{n,\lambda}(-1)$ is given by the sign lemma. At the limiting level $1$ for $\lambda\to\infty$ it is negative by the leading term. For odd $n$ the upper endpoint is an integer as well, with sign $(-1)^{(n+1)/2}$ by the same unit-circle computation for $E_n$ alone, using $S<1$.

There are therefore at least $\lfloor(n-1)/2\rfloor$ distinct positive weight roots, one between each pair of consecutive integer levels in $[1,(n+1)/2]$. Eulerian symmetry gives $E_k(-1)=0$ for even $k$, so the polynomial in $\lambda$ has parity $n-1$ and degree $n-1$. The opposite roots and the forced zero for even $n$ now exhaust its degree, proving simplicity and excluding any further crossings. Within a gap $j<M<j+1$, formula (2) gives $N=j+1$ before the crossing and $N=j$ at and after it. The case $n=1$ follows directly from $P_{1,\lambda}=x$.

In particular for the ordinary square, one can count the open-disk zeros by adding one to the number of positive roots of $P_{n,\lambda}(-1)$ strictly above $\lambda=1$. The [checker](check.py) independently counts weight roots by rational Sturm sequences in small degrees. Run it with `python3 -B check.py`. The [recorded results](verification.txt) include the two tail integrals and ordinary counts through degree 32. These finite checks are supplementary to the argument for all degrees.

