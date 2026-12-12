# A quantitative bound at the critical exponential rate

Use the [repeated-factor Eulerian transform](theorem.md)
$$
 P_n(x)=\sum_{k=1}^n\binom{n-1}{k-1}\frac{t^{n-k}}{k!}E_k(x),
 \qquad E_k(x)=\sum_{j=1}^k A(k,j)x^j,
$$
where $A(k,j)$ counts permutations with $j-1$ descents. We refine the [log 3 transition](transition.md), not an ordinary or weighted Eulerian square.

**Theorem.** Suppose $t=t_n>0$, $\log(t/n)/n\to\log3$, and put
$$
 \ell_n=\max\!\left(0,\log\frac{1024\cdot3^n}{nt}\right).
$$
For all sufficiently large $n$, the number of nonreal conjugate pairs of $P_n$, counted with multiplicity, is at most
$$
 1+\frac{16}{\pi}\sqrt{\frac{n\ell_n}{7}}.
$$
In particular it is $o(n)$ even though it can tend to infinity at this rate. If $\ell_n=0$, all $n$ roots are simple and real: the origin and $n-1$ roots below $-1$. Thus $t\ge1024\cdot3^n/n$ suffices for the latter conclusion in all sufficiently large degrees, even without a rate hypothesis. No optimality of these constants or converse is claimed.

## 1. Checkpoint heights from four moments

Write $B_j(y)=L_j^{(1)}(y)$, $N=n+1$ and let $y_i$ be the $n$ simple positive zeros of $B_n$ in increasing order. We use the identities in [the transition proof, §3](transition.md), in particular
$$
 y B_j=(j+1)(2 B_j-B_{j-1}-B_{j+1}),
 \qquad y B_n'=n B_n-N B_{n-1}.
$$
We have $2/n\le y_i\le4n$: the lower bound follows from the sum of reciprocals, and the upper bound by applying the recurrence at a largest $|B_j(y_i)|$, $0\le j<n$, with $B_{-1}=B_n(y_i)=0$ at the ends.

Use the weight $y e^{-y}$ on $(0,\infty)$. The $B_j$ are orthogonal with squared norm $j+1$. Indeed the Rodrigues formula given in [the zero-array proof, §1](asymptotic.md) gives this by integrating $j$ times by parts against $B_j$, whose $j$th derivative is $(-1)^j$. Put
$$
 U(y)=y e^{-y/2}B_n(y),\qquad
 d\mu=\frac{U(y)^2}{Ny}\,dy,\qquad X=y/N,\quad Z=X-2,\quad h=1/N .
$$
Then $\mu$ is a probability measure. For $n\ge3$, the recurrence yields
$$
 ZB_n=-B_{n+1}-B_{n-1},
$$
$$
 Z^2B_n=(1+h)B_{n+2}-2hB_{n+1}+2B_n+2hB_{n-1}+(1-h)B_{n-2}.
$$
Consequently the first four moments of $Z$ under $\mu$ are $0,2,4h^2,6+18h^2$: take inner products of $B_n,ZB_n,Z^2B_n$ in the original weight and divide by $N$. Thus
$$
 \int X(2-X)(4-X)^2\,d\mu
 =\int(-Z^4+2Z^3+4Z^2-8Z)\,d\mu
 =2-10h^2\ge1.
$$
The integrand on the left is nonpositive above $X=2$ and at most $32X$ below. Hence
$$
 1\le\frac{32}{N^2}\int_0^{2N}U(y)^2\,dy.
 \tag{1}
$$

By the Laguerre equation $yB_n''+(2-y)B_n'+n B_n=0$ (or direct coefficient comparison),
$$
 U''+Q U=0,\qquad Q=N/y-1/4.
$$
On $0<y<4N$ the function $F=U^2+U'^2/Q$ is increasing and $QF$ decreasing in the weak sense: their derivatives are $-Q'U'^2/Q^2$ and $Q'U^2$. By (1), $F(2N)\ge N/64$. At a node $U=0$ and $U'=-N e^{-y_i/2}B_{n-1}(y_i)$. For $y_i\le2N$ use $QF\ge Q(2N)F(2N)$; above $2N$ use $F\ge F(2N)$. Since $Q\ge1/12$ up to $3n$ and $Q\ge1/(4n)$ up to $4n$, we obtain
$$
 |B_{n-1}(y_i)|\ge e^{y_i/2}
 \begin{cases}
 (768N)^{-1/2},& y_i\le3n,\\
 (256 nN)^{-1/2},& y_i>3n .
 \end{cases}
 \tag{2}
$$

## 2. Gaussian suppression about one location

For $0<y\le4n$ write $v=y/n$ and $\Delta=v-8/3$. We claim
$$
 |B_{n-1}(2y)|\le 2\min(1,3/\sqrt y)\,
 3^n e^{y/2}\exp(-7n\Delta^2/256).
 \tag{3}
$$
Summing the coefficient formula gives
$$
 \sum_{j\ge0}B_j(2y)z^j=(1-z)^{-2}\exp(-2yz/(1-z)),\qquad |z|<1.
$$
Use Cauchy's formula at $z=-a e^{i\theta}$, $1/4\le a\le1/2$. For $|\theta|\le\pi$,
$$
 \frac a{1+a}-\Re\frac{a e^{i\theta}}{1+a e^{i\theta}}
 =\frac{a(1-a)(1-\cos\theta)}{(1+a)(1+2a\cos\theta+a^2)}
 \ge \frac{2\theta^2}{27\pi^2}.
$$
Thus
$$
 |B_{n-1}(2y)|\le
 \frac{a}{(1-a)^2} \exp\!\left[n\left(-\log a+\frac{2va}{1+a}\right)\right]
 \min(1,3/\sqrt y).
$$
Here the normalized angular integral is bounded by one and by the whole-line Gaussian integral $\sqrt{27\pi}/(4\sqrt y)$. The prefactor $a/(1-a)^2$ is at most two.

At $a=1/3$ the exponent in parentheses equals $\log3+v/2$ and its first derivative in $a$ equals $9\Delta/8$. The second derivative $1/a^2-4v/(1+a)^3$ is at most 16 throughout. Take $a=1/3-\Delta/32$ in the allowed range. Taylor's inequality improves the exponent by at least $(9/256-8/1024)\Delta^2=7\Delta^2/256$, proving (3).

## 3. Counting possible lost sign changes

As in [the transition proof](transition.md), at $x_i=1-t y_i<-1$ the polynomial divided by $t^{n-1}(x_i-1)^2$ is $\sum_{r\ge1}T_r$ with
$$
 T_r=\frac{r x_i^{-r}}{n} B_{n-1}(r y_i).
$$
Here $|x_i|\ge t/n$ for all sufficiently large $n$. The dilation estimate there gives, uniformly in $i$,
$$
 \sum_{r\ge3}|T_r/T_1|
 \le n^2\sum_{r\ge3}\left((\sqrt5)^n n/t\right)^{r-1}=o(1),
$$
since $t=\exp(n\log3+o(n))$. For $r=2$ take $y=y_i$ in (2)–(3). If $v\notin[2,3]$ then $|\Delta|\ge1/3$ and
$$
 |T_2/T_1|=\frac{2|B_{n-1}(2y)|}{|x_i|\,|B_{n-1}(y)|}
 \le O(n^2)\,\frac{3^n}{t}e^{-7n/2304}=o(1).
$$
For $2\le v\le3$, $|x_i|\ge nt$ for large $n$, and
$$
 |T_2/T_1|\le 12\sqrt{768N/y}\frac{3^n}{nt} e^{-7n\Delta^2/256}
 \le 512\frac{3^n}{nt}e^{-7n\Delta^2/256}.
$$
Therefore if $\ell_n=0$ every checkpoint has the alternating sign of $T_1$ for all sufficiently large $n$. The intermediate value argument gives all roots as claimed. For the unconditional sufficient condition, the estimates also hold uniformly for $t\ge1024\cdot3^n/n$ by replacing $t$ by this lower bound in all upper bounds, without assuming any rate limit.

If $\ell_n>0$, the only checkpoints whose signs we may lose satisfy
$$
 |y_i-8n/3|<16\sqrt{n\ell_n/7}.
 \tag{4}
$$
Indeed outside (4) the bulk bound is at most $1/2$. As $\ell_n=o(n)$, this interval lies within $[2n,3n]$ for sufficiently large $n$. Throughout it $Q\le1$. Two successive zeros of $U$ there are at least $\pi$ apart: on their intervening interval of length $d$, integration by parts and the Dirichlet interval inequality give
$$
 (\pi/d)^2\int U^2\le\int U'^2=\int Q U^2\le\int U^2.
$$
Thus the number $m$ of nodes in (4) is at most $1+(32/\pi)\sqrt{n\ell_n/7}$. They form one consecutive block, so at most $m+1$ of the $n-1$ intervening sign changes need be discarded. Each remaining interval gives a distinct negative real zero, and the origin is another. There is room for at most $(m+1)/2$ nonreal pairs counting multiplicity, as asserted.

Run `python3 -B critical-check.py` for exact finite checks of the normalization, moments, differential equation and numerical bounds. They are not used in place of the uniform estimates.
