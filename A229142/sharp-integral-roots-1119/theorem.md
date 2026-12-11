# Two sharp integral roots for the generalized central Delannoy family

For integers $r\ge2$, let $A_r(n)$ count paths to $(n,\ldots,n)$ with steps the $r$ unit vectors and the all-ones vector. Grade by $k$, the number of steps of *each* unit-vector type. The other $n-k$ steps are diagonal. Thus
$$
B_r(n,k)=\frac{(n+(r-1)k)!}{(n-k)!\,k!^r}
=\prod_{j=0}^{r-1}\binom{n+jk}{k},\quad
A_r(n;u)=\sum_{k=0}^n B_r(n,k)u^k,\quad A_r(n)=A_r(n;1).
$$

**An indexing distinction matters.** With the published offset zero, the formula in the eight entries below uses $A_r(n)$ in the exponential, but the printed coefficients use $A_r(n-1)$. For example, in dimension three the literal formula begins $1+7x+82x^2+1250x^3$, whereas the displayed series begins $1+x+4x^2+42x^3$. The two series are unequal. The proposed **integrality holds in both conventions**.

**Theorem.** Put $H=(r-1)!$, $K=(r-2)!$. Both
$$
F_r(x,u)=\exp\left(\sum_{n\ge1}\frac{A_r(n;u)-1}{Hn}x^n\right),\qquad
G_r(x,u)=\exp\left(\sum_{n\ge1}\frac{A_r(n-1;u)-1}{Kn}x^n\right)
$$
belong to $1+x\mathbb Z_{\ge0}[u][[x]]$. Their Euler factors have nonnegative integer multiplicities. Both denominators are **maximal**, even after putting $u=1$: replacing $H$ or $K$ by a positive integer $h$ gives integral coefficients if and only if $h$ divides the corresponding denominator.

In particular the literal exponential is $F_r(x,1)^H/(1-x)$ and the shifted exponential is $G_r(x,1)^K/(1-x)$. Both have nonnegative integer coefficients. The subtracted 1 in the stronger theorem removes just the all-diagonal path, including the empty path when $n-1=0$. The maximal exponents refer to these adjusted series, not to roots of the unadjusted exponentials.

## Scope and provenance

These are columns $r\ge2$ of [A229142](https://oeis.org/A229142), not its main diagonal or its exceptional one-dimensional convention. The corollary proves Peter Bala's January 13, 2016 integrality statements in [A081798](https://oeis.org/A081798), [A082488](https://oeis.org/A082488), [A082489](https://oeis.org/A082489), [A229049](https://oeis.org/A229049), [A229674](https://oeis.org/A229674), [A229675](https://oeis.org/A229675), [A229676](https://oeis.org/A229676), and [A229677](https://oeis.org/A229677), in order $r=3,\ldots,10$. These are eight instances of **one** family theorem. At $r=6$, for example, the two adjusted series are respectively a 120th and a 24th power, both best possible.

The basic integrality is close to standard constant-term theory. In dimension three see [Straub, Example 2.7](https://arxiv.org/pdf/2511.01174#page=8) for two constant-term representations; the first generalizes immediately and explains positivity below. The [A082489](https://www.trureturing.org/research/oeis-a082489-exact-constant/) and [A229049](https://www.trureturing.org/research/oeis-a229049-exact-constant/) exact leading constants are separate prior work and are not needed here. No claim of literature priority is made.

## Positive Euler exponents

Use independent indeterminates $z_1,\ldots,z_{r-1}$ and set
$$
P=\left(\prod_{j=1}^{r-1}(1+z_j)\right)\left(1+u\prod_{j=1}^{r-1}\frac{(1+z_j)^j}{z_j}\right).
$$
Expanding the last parenthesis in $P^n$ gives $[u^k]\operatorname{CT}_{z}P^n=B_r(n,k)$. Regard each occurrence of a monomial as a separate letter, with its vector of $z$-exponents as displacement and its $u$-exponent as mark. Thus $B_r(n,k)$ counts length-$n$ words of net displacement zero with $k$ marks. A power is balanced exactly when its primitive word is balanced. Each primitive balanced word of length $n$ has $n$ rotations, so for $1\le k\le n$
$$
L(n,k)=\frac1n\sum_{d\mid\gcd(n,k)}\mu(d) B_r(n/d,k/d)
$$
is the nonnegative integer count of primitive balanced necklaces. Taking formal logarithms gives
$$
\exp\left(\sum_{n\ge1}\frac{A_r(n;u)-1}{n}x^n\right)
=\prod_{n\ge1}\prod_{k=1}^n(1-x^n u^k)^{-L(n,k)}.
$$

## Simultaneous divisibility at both lengths

The same Möbius numerator $W(n,k)=nL(n,k)$ counts primitive **literal step words** with $k$ of each of the $r$ ordinary steps and $n-k$ diagonal steps: repeating $d$ times is possible precisely for $d\mid\gcd(n,k)$, with the same scaled multinomial counts. Their length is $m=n+(r-1)k$, not $n$. We prove
$$
H\operatorname{lcm}(n,m)\mid W(n,k).
$$
Thus the number $W(n,k)/m$ of primitive literal step necklaces is also divisible by $H$, best possible already at $n=k=1$, where it is $r!/r=H$.

Take $N=n$ or $N=m$. Write $B_r(n,k)=C M$, where $C=\binom Nk$ and $M$ is respectively
$$
\frac{(n+(r-1)k)!}{n!\, k!^{r-1}}
\qquad\text{or}\qquad
\frac{(m-k)!}{(n-k)!\, k!^{r-1}}.
$$
In both cases $H\mid M$ for $k>0$: permuting the $r-1$ named nonempty size-$k$ blocks of a partition with one additional distinguished block is free (the distinguished block may be empty).

For a prime $p$, put $a=v_p(N)$ and $b=\min(a,v_p(k))$. We claim
$$
B_r(n,k)-\mathbf1_{p\mid n,\ p\mid k} B_r(n/p,k/p)
\equiv0\pmod {p^{a+v_p(H)}}. \tag{1}
$$
The scaled term is omitted when the indicator is zero. Note that $\gcd(N,k)=\gcd(n,k)$. If $a=0$ divisibility by $H$ suffices. If $p\nmid k$, use $kC=N\binom{N-1}{k-1}$. Otherwise take $a,b\ge1$ and denote scaled-down quantities by primes. First, $C-C'$ is divisible by $p^a$: the polynomial identity $(1+z)^N\equiv(1+z^p)^{N/p}\pmod{p^a}$ follows by raising the freshman's congruence to the $N/p$ power (each $p$-th power gains at least one level). Next, $M/M'\equiv1\pmod{p^b}$ in $\mathbb Z_p$. After removing multiples of $p$ in the factorials, the quotient is the product of nonmultiples of $p$ up to the multinomial's total size divided by the corresponding products for its block sizes. All sizes are divisible by $p^b$. Hence the ranges split into a matching number of full length-$p^b$ blocks having identical unit products modulo $p^b$. Consequently $v_p(M-M')\ge b+v_p(H)$. Since $v_p(C')\ge a-b$, the decomposition $(C-C')M+C'(M-M')$ proves (1), including $p=2$.

In the Möbius sum pair divisors $d$ prime to $p$ with $pd$ when present; replace $n,k$ in (1) by $n/d,k/d$. Each contribution is divisible by $p^{a+v_p(H)}$. This holds for all primes and either $N$, proving the simultaneous bound. In particular $H\mid L(n,k)$. Dividing the Euler exponents by $H$ proves the stated positivity.

## The shift costs exactly one factorial step

Put $B_r(n-1,n)=0$. For $1\le k\le n$,
$$
B_r(n-1,k)=\frac{n-k}{m}B_r(n,k).
$$
The multiplier is unchanged under simultaneous scaling of $n,k$. Thus the Euler exponent for the shifted adjusted series *before* taking a root is
$$
L_*(n,k)=\frac{n-k}{mn}W(n,k).
$$
It is nonnegative and divisible by $K$: the simultaneous bound gives a factor $H(n-k)/\gcd(n,m)$, and $\gcd(n,m)$ divides $rn-m=(r-1)(n-k)$. This proves the second integrality statement.

## Why neither divisor can be increased

Let $E_n=\sum_{k=1}^n L(n,k)$ and $E^*_n=\sum_{k=1}^n L_*(n,k)$. At $u=1$, the two series with denominator $h$ have Euler exponents $E_n/h$ and $E^*_n/h$. Integrality requires all exponents to be integers: inductively strip off earlier factors and inspect the degree-$n$ coefficient. Conversely integral exponents suffice. We have $E_1=r!$ and $E^*_2=r!/2$. We show for each prime $p\mid r(r-1)$, with $q=p^{v_p(r(r-1))}$,
$$
\begin{array}{ll}
q E_q/r!\equiv 1\pmod p,&p\mid r,\\
q E^*_q/r!\equiv 1\pmod p,&p\mid r,\\
q E^*_q/r!\equiv -1\pmod p,&p\mid r-1.
\end{array}
$$
Indeed, put $\delta=0$ or $1$ for unshifted or shifted. The left side is the difference of sums of $B_r(n-\delta,k)/r!$ over $1\le k\le n-\delta$ at $n=q$ and $n=q/p$. Factor
$$
B_r(n-\delta,k)/r!=\binom{n-\delta-k+rk}{n-\delta-k}\ T(k),\qquad
T(k)=\frac{(rk)!}{r!\,k!^r}\in\mathbb Z
$$
by counting unordered equal blocks. For $p\mid r$ the binomial is $1\bmod p$: $n-\delta-k<q$ and $q\mid rk$, so extract degree $n-\delta-k$ in $(1+z)^{n-\delta-k}(1+z)^{rk}$ modulo $p$. For $p\mid r-1$ we only need $\delta=1$; now the top is $n-1+(r-1)k$, and $q\mid (r-1)k$, so the same extraction gives $\binom{n-1}{k}\equiv(-1)^k\pmod p$ since $n$ is a power of $p$ (possibly 1). The terms indexed by $pk$ in the first sum cancel those indexed by $k$ in the second: $T(pk)/T(k)\equiv1\pmod p$ by the same unit-block argument, and $(-1)^{pk}\equiv(-1)^k$.

For $2\le k<q$ prime to $p$, $T(k)\equiv0\pmod p$. Indeed, with $s$ the base-$p$ digit sum, Legendre's formula gives
$$
(p-1)v_p(T(k))=r(s(k)-1)+s(r)-s(rk)
\ge (r-s(r))(s(k)-1)>0.
$$
Here $s(rk)\le s(r)s(k)$ by multiplication with carries, $r\ge p$ gives $s(r)<r$, and $k>1$ prime to $p$ is not a power of $p$. This leaves $T(1)=1$ times the asserted sign.

Thus for $p\mid r$ the witness $E_q$ has exactly the valuation of $H$, and for $p\mid r(r-1)$ the witness $E_q^*$ has exactly the valuation of $K$. Other primes are controlled by $E_1$ and $E^*_2$ respectively. Along with the lower divisibility this proves $\gcd_n E_n=H$ and $\gcd_n E_n^*=K$, as required.

## Reproduction

Run `python3 verify.py` (standard library only). Finite checks accompany the proof, not replace it. They use the eight OEIS initial expansions, direct step recursion, exact formal powers and Möbius inversion, including sharpness after forgetting the marks.
