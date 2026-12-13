# The rare-distance distribution on rectangular integer grids

Let $G=\{0,\ldots,m-1\}\times\{0,\ldots,\ell-1\}$, $N=m\ell$, and let $\mu(s)$ count **unordered** pairs in $G$ at squared distance $s$. For fixed $\lambda>0$ define
$$
               R_N(\lambda)=\#\{s\in\mathbb Z_{>0}:0<\mu(s)\le\lambda N\}.
$$
In particular $R_N(1)$ counts distinct rare lengths in the sense of [Erdős–Pach #132](https://www.erdosproblems.com/132). The notation suppresses the aspect ratio.

For a positive integer $s$ let $r(s)$ be one fourth the number of Gaussian integers of norm $s$, and put $\mathcal S=\{s:r(s)>0\}$. Gaussian factorization says that $s\in\mathcal S$ exactly when every prime $3\bmod4$ has even exponent, and then $r(s)=\prod_{p\equiv1\bmod4}(v_p(s)+1)$. Indeed an inert prime must contribute equal factors to a number and its conjugate, a ramified prime gives no choice up to units, and at a split prime one can distribute its exponent between the two conjugate primes arbitrarily.

Set
$$
 a=2^{-4/3},\qquad
 C_*=\frac{1}{\Gamma(a)}\prod_p
 \left[(1-1/p)^a\sum_{\substack{j\ge0\\p^j\in\mathcal S}}
                   \frac{r(p^j)^{-1/3}}{p^j}\right].
$$
The product is taken in increasing prime order, and $0<C_*<\infty$ by §1.

**Theorem.** As $N\to\infty$, uniformly when $\ell/m$ stays in any fixed compact subinterval of $(0,\infty)$,
$$
 \boxed{\displaystyle
              R_N(\lambda)\sim (12\pi\lambda)^{1/3} C_*
                         \frac{N}{(\log N)^{\,1-2^{-4/3}}}.}       \tag{1}
$$
Consequently a uniformly sampled **rare length** has normalized multiplicity $\mu/N$ with limiting distribution function $t^{1/3}$ on $0\le t\le1$. The number of unordered pairs whose length is rare is asymptotic to $N R_N(1)/4$.

The exponent of the logarithm in the denominator is about $0.60315$. The leading constant is independent of the aspect ratio. The reason is geometric: the mean overlap near a corner scales as the cube of the distance to the endpoint **in units of the area**. The arithmetic average that results is weighted by $r^{-1/3}$, not by the reciprocal cube root of a typical value of $r$.

**Context.** For fixed convex sections the earlier [lattice note](https://github.com/blakestone-x/math/blob/d982ec1aad079de1b9a2c81ebbd0de92be38a4bc/Erdos-132-convex-lattice/README.md) bounds rare counts between $\gg_k N(\log\log N)^k/\log N$ for every fixed $k$ and $o(N/\sqrt{\log N})$. For square-grid translation counts see [Boldyriew et al., Lemma 2.5](https://arxiv.org/pdf/2009.12450#page=4); for high multiplicities see [Clemen, Dumitrescu and Liu, Theorem 1.7 and Proposition 1.8](https://arxiv.org/pdf/2505.04283#page=3). For angular averages on individual norm circles see [Erdős and Hall](https://www.sciencedirect.com/science/article/pii/S0012365X9800329X) and [Fainsilber, Kurlberg and Wennberg, §§2–3](https://arxiv.org/pdf/math/0405171#page=9). We give the short-window angular estimate needed here, including its dependence on scale. This comparison was checked on 2026-12-13. There is no priority claim and no assertion for arbitrary point sets, incomplete grids, or unbounded aspect ratio.

## 1. A moving endpoint window

In this section $X$ tends to infinity independently of the grid. Put $L=\log X$ and $u_s=1-s/X$. For every fixed $z>0$ we claim
$$
  \#\{s\le X:s\in\mathcal S,\ u_s r(s)^{1/3}\le z\}
       \sim z C_* X L^{a-1}.                                      \tag{2}
$$
This is uniform for $z$ in compact subintervals of $(0,\infty)$, since the left side is nondecreasing in $z$ and the limiting normalized count is continuous (squeeze on a finite mesh).

For real $t$ define the multiplicative function $f_t(s)$ to be $r(s)^{-(1+it)/3}$ on $\mathcal S$ and zero otherwise. Write $A_t(Y)=\sum_{s\le Y} f_t(s)$. At split primes its value is $2^{-(1+it)/3}$; at inert primes it is zero. Thus, uniformly in $t$,
$$
 \sum_{p\le Y}f_t(p)\log p=\alpha_t Y+O(Y(\log Y)^{-7/4}),
 \qquad \alpha_t=2^{-(4+it)/3},\qquad |\alpha_t|=a .
$$
Here and below we use the classical prime number theorem modulo four, for example [Koukoulopoulos, Theorem 1.1](https://arxiv.org/pdf/1203.0596#page=2) with fixed modulus. The prime-power terms removed from its von Mangoldt sum contribute $O(\sqrt Y\log^2 Y)$ and the prime 2 contributes $O(1)$.

Apply [Granville and Koukoulopoulos, Theorem 1, (1.5)](https://arxiv.org/pdf/1710.01389#page=3) with their $k=1$, $A=7/4$, $J=1$. The divisor majorant is $|f_t|\le1$. The theorem makes the remainder uniform in this family, since its constants depend only on those fixed parameters and the common prime-sum bound. Hence
$$
 A_t(Y)=Y(\log Y)^{\alpha_t-1}
              \left(c_0(t)+\frac{c_1(t)}{\log Y}\right)
             +O(Y(\log Y)^{-7/4}).
$$
Both coefficients are uniformly bounded: divide by the leading scale and evaluate at two distinct fixed sufficiently large $Y$, using $|A_t(Y)|\le Y$ and $|\alpha_t|=a$ to bound both right-hand linear combinations. At $t=0$ the leading coefficient is $C_*$ by the Euler product in that theorem. Its logarithmic prime terms are $(f_0(p)-a)/p+O(p^{-2})$; the first-order sum converges by partial summation using the prime number theorem above, and each factor is positive.

In particular $A_0(X)\sim C_* XL^{a-1}$. Since $\log Y=L+O(1)$ for $X/2\le Y\le X$, and $-7/4<a-2$, the expansion gives
$$
              A_t(Y)=\frac YX A_t(X)+O(XL^{a-2})                   \tag{3}
$$
uniformly for all real $t$ and $X/2\le Y\le X$. The same theorem with weight $r^{-2/3}$ on $\mathcal S$, zero elsewhere, gives a sum $O(XL^{2^{-5/3}-1})$. It follows that the number of $s\in\mathcal S$ up to $X$ with $r(s)$ bounded by any fixed constant is $o(XL^{a-1})$.

Let $\phi$ be smooth on $[0,\infty)$ with compact support, possibly nonzero at zero. Set $\eta=L^{-4/5}$. In the sum of $\phi(u_s r(s)^{1/3})$ over $s\in\mathcal S$, $s\le X$, deleting $u_s<\eta$ costs $O_\phi(\eta X+1)=o(XL^{a-1})$. Deleting $u_s>1/2$ costs $o(XL^{a-1})$ by the bounded-$r$ observation.

For $v>0$ write
$$
 \phi(v)=\frac1{2\pi}\int_{\mathbb R}\widehat\phi(t)v^{-1-it}\,dt,
 \qquad
 \widehat\phi(t)=\int_0^\infty\phi(w)w^{it}\,dw.
$$
This is Fourier inversion on the logarithmic variable. All derivatives of $e^y\phi(e^y)$ are integrable, so $\widehat\phi$ decays faster than any inverse power. On the retained interval, partial summation of (3) against $u^{-1-it}$ gives
$$
 \sum_{\eta\le u_s\le 1/2} f_t(s) u_s^{-1-it}
     =A_t(X)\int_\eta^{1/2} u^{-1-it}\,du
      +O\left((1+|t|)\eta^{-1}XL^{a-2}\right).
$$
The supremum plus total variation of the weight is $O((1+|t|)/\eta)$; endpoint conventions cost at most $O(\eta^{-1})$. After multiplication by $\widehat\phi(t)/(2\pi)$ and integration the error is $o(XL^{a-1})$ since $\eta^{-1}/L\to0$. Inverting on the right, the main term becomes
$$
        \sum_{\substack{s\le X\\s\in\mathcal S}}\int_\eta^{1/2}
                              \phi(u r(s)^{1/3})\,du.
$$
Restoring $0\le u<\eta$ costs $O_\phi(X\eta)$; extending from $1/2$ to infinity again costs only the bounded-$r$ exception since $r\ge1$. The full integral is $r(s)^{-1/3}\int_0^\infty\phi(v)\,dv$. This proves the smooth version of (2), and smooth bounds above and below the indicator of $[0,z]$, with arbitrarily small integral difference, prove (2). In particular no independence of the radial location and the number of representations was assumed.

## 2. Angular control on short radial intervals

For an integer $k\ge1$ put
$$
 F_k(s)=
 \left|\frac{1}{4r(s)}
   \sum_{\substack{w\in\mathbb Z[i]\\ |w|^2=s}} e^{4ik\arg w}\right|
                  \quad(s\in\mathcal S),\qquad F_k(s)=0\quad(s\notin\mathcal S).
$$
This function is multiplicative and bounded by one: at coprime norms the choices of Gaussian factors are independent up to units, and the harmonic is invariant under units. At a split prime $p$ with a Gaussian factor of argument $\theta_p$ it is $|\cos(4k\theta_p)|$.

We need a bound uniform for $1\le k\le L^2$ and $\eta\le h\le1/4$:
$$
 \sum_{h\le u_s\le 2h} F_k(s)
        \ll hX L^{-5/8}(\log L)^3.                                \tag{4}
$$
We will also have this bound over all $1\le s\le X$ with $h=1$.

### 2.1. Prime estimate

For $\sigma>1$ the absolutely convergent product over Gaussian primes up to units gives
$$
 Z_k(\sigma)=\frac14\sum_{0\ne w\in\mathbb Z[i]}
                        e^{8ik\arg w}|w|^{-2\sigma},\qquad
 \log|Z_k(\sigma)|=
    2\sum_{p\equiv1\bmod4}\frac{\cos(8k\theta_p)}{p^\sigma}+O(1).
$$
The product is nonzero there; inert primes of norm $p^2$, the ramified prime and all higher powers give a uniformly bounded remainder.

In fact $|Z_k(\sigma)|\ll\log(3k)$ for $1<\sigma\le2$. The undamped sum of the harmonics over $0<|w|\le R$, $R\ge1$, is $O(kR)$. Compare the unit squares centered at the lattice points with the disk, on which the integral vanishes. The boundary strip has area $O(R)$, and off the squares near zero the gradient has size $O(k/|w|)$, summing to $O(kR)$ since each unit annulus at radius $j\ge1$ has $O(j)$ sites. Sum the damped series absolutely up to radius $k$, at cost $O(\log(3k))$, and use partial summation beyond $k$, at cost $O(k^{2-2\sigma})$.

Choose $\sigma=1+1/L$. Replacing the prime sum by the sum up to $X$ at exponent one costs $O(1)$: the change below $X$ is at most $L^{-1}\sum_{p\le X}\log p/p=O(1)$, and the tail is bounded by a constant times $1+\int_X^\infty v^{-\sigma}/\log v\,dv=O(1)$ by the prime number theorem. Since $|\cos v|\le(1+\cos^2 v)/2=3/4+\cos(2v)/4$,
$$
 \sum_{p\le X}\frac{F_k(p)}p
 \le \frac38\log L+\frac18\log\log(3k)+O(1).
$$
Here $\sum_{p\le X,\ p\equiv1\bmod4}1/p=\tfrac12\log L+O(1)$ by partial summation. The nonnegative Euler product bound, with the prime powers of exponent at least two contributing $O(1)$ in its logarithm, now gives
$$
              \sum_{d\le X}\frac{F_k(d)}d
                \ll L^{3/8}(\log L)^{1/8},\qquad 1\le k\le L^2.  \tag{5}
$$

### 2.2. Short intervals

Write $y=X^{1/\log L}$. Integers $s\le X$ with no prime factor above $y$ number $O(XL^{-3})$. Indeed set $\sigma_0=1-4\log L/L$; eventually $\sigma_0>3/4$. Their count is at most
$$
       X^{\sigma_0}\prod_{p\le y}(1-p^{-\sigma_0})^{-1}
                 \ll XL^{-4}\log y .
$$
For the product bound, $p^{1-\sigma_0}-1\ll\log p/\log y$ for $p\le y$ by convexity on $[0,1]$ of $v\mapsto e^{4v}$. Thus the first-order change in the logarithm is $O(1)$ by $\sum_{p\le y}(\log p)/p\ll\log y$, and higher powers are bounded. Integers divisible by $p^2$ for some $p>y$ number $O(X/y)$.

For the rest select the largest prime $p>y$ and put $s=dp$. We have $p\nmid d$, $d\le X/y$, and $F_k(s)\le F_k(d)$. For fixed $d$ write $U=X/d\ge y$. The allowed primes are in $[(1-2h)U,(1-h)U]$. Their number is
$$
                 \ll hU(\log L)^2/L.
$$
Indeed take $B=\lfloor(1-h)U\rfloor$ and $j=\lceil hU\rceil+1$. Each such prime lies among the last $j$ factors of $B!$ and is at least $U/2>j$ for large $X$, so the product of the primes divides $\binom Bj$. Now $\log\binom Bj\le j\log(eB/j)$, $hU\to\infty$ uniformly, $\log(eB/j)\ll\log L$ and $\log(U/2)\gg L/\log L$. For the full range $s\le X$ use instead $\pi(U)\ll U/\log U$. Summing over $d$ using (5) proves (4), including the two discarded exceptional sets. Dropping the largest-prime restriction when bounding the number of choices can only enlarge the upper bound.

## 3. The rectangular corner and its harmonics

Return to the grid. Set
$$
 b=\ell/m,\qquad B=b+b^{-1},\qquad X=m^2+\ell^2=NB .
$$
Then $X$ is an upper endpoint, not the largest realized squared distance. For $0\le u\le1$ define
$$
 H_u(\theta)=
 \left(1-\frac{\sqrt{X(1-u)}}{m}|\cos\theta|\right)_+
 \left(1-\frac{\sqrt{X(1-u)}}{\ell}|\sin\theta|\right)_+,\qquad
 \overline H_u=\frac1{2\pi}\int_0^{2\pi}H_u(\theta)\,d\theta.
$$
Here $v_+=\max(v,0)$. For $s\le X$ in $\mathcal S$ let $H_s^*$ denote the average of $H_{u_s}(\arg w)$ over all $4r(s)$ representations. A displacement $(i,j)$ contributes $(m-|i|)_+(\ell-|j|)_+$ **ordered** translations. Dividing by two yields the exact formula
$$
                       \mu(s)/N=2r(s)H_s^*.                       \tag{6}
$$

All constants in the geometric estimates below are uniform in the specified compact range of $b$. In the first quadrant set $\theta_0=\arctan b$ and $\theta=\theta_0+v$. As $u\downarrow0$, the support interval has endpoints
$$
 \begin{aligned}
 \arccos(\cos\theta_0/\sqrt{1-u})-\theta_0&=-u/(2b)+O(u^2),\\
 \arcsin(\sin\theta_0/\sqrt{1-u})-\theta_0&=bu/2+O(u^2)
 \end{aligned}
$$
in the $v$ coordinate. Inside, the two factors before truncation are $u/2+bv+O(u^2)$ and $u/2-v/b+O(u^2)$. The leading product is $(v+u/(2b))(bu/2-v)$. Its integral between its roots equals the cube of their separation divided by six. Moving the endpoints by $O(u^2)$ and using the Taylor errors changes the integral by $O(u^4)$. The four quadrants give
$$
          \overline H_u=\frac{B^3u^3}{24\pi}+O(u^4),\qquad
          \overline H_u\asymp u^3\quad(0<u\le1).                  \tag{7}
$$
The global comparison follows from monotonicity in $u$ at every angle and the bound $H_u\le1$.

Let $c_j(u)$ denote the Fourier coefficient of $H_u$ with harmonic $e^{ij\theta}$. Uniformly for $j\ne0$,
$$
                   |c_j(u)|\ll\min(u^3,u/j^2).                   \tag{8}
$$
The first bound follows by nonnegativity and (7). For small $u$ the positive pieces have total length $O(u)$, first derivative $O(u)$ and second derivative $O(1)$, by the product formula and the support bounds. There are boundedly many endpoints, with derivative jumps $O(u)$. For $u$ bounded away from zero the piecewise derivative bounds and number of pieces are uniformly bounded, including when a support endpoint is on an axis. Thus the first derivative has total variation $O(u)$; integrating twice, allowing derivative jumps, gives the second bound.

### Replacing the norm-circle average on the rare scale

For each fixed $\varepsilon>0$, outside $o(XL^{a-1})$ exceptional squared lengths in $\mathcal S$ with $s\le X$,
$$
                  |H_s^*-\overline H_{u_s}|\le\varepsilon u_s^3. \tag{9}
$$
To see this discard $u_s<\eta$ as in §1. The Fourier expansion from (8) is absolutely convergent. Multiplication of Gaussian integers by units kills every harmonic not divisible by four, even for a nonsquare rectangle. The nonconstant contribution is therefore bounded in absolute value by
$$
              2\sum_{k\ge1}|c_{4k}(u_s)| F_k(s).
$$
For $k>L^2$ the tail is $O(u_s/L^2)=o(u_s^3)$ uniformly because $u_s\ge L^{-4/5}$. For $h\le u_s\le 2h$, $\eta\le h\le1/4$, the sum over $k$ of the suprema of the coefficient bounds in (8) is $O(h^2)$, by splitting at $1/h$. By (4) the sum over this shell of the truncated absolute bound is $O(h^3 X L^{-5/8}(\log L)^3)$. Hence at most $O_\varepsilon(X L^{-5/8}(\log L)^3)$ distinct integers $s\in\mathcal S$ in this shell violate (9). For $u_s\ge1/4$ use the full-range version of (4) and $\sum_{k\ge1} k^{-2}<\infty$. The dyadic shells starting at $\eta$ together with this last range cost at most
$$
               O_\varepsilon(XL^{-5/8}(\log L)^4)=o(XL^{a-1}),
$$
since $a>3/8$ (cube both sides). This last comparison is why a qualitative angular equidistribution assertion would not have sufficed.

## 4. Squeezing the count

Fix $0<\xi<1$. By (6)–(9), for all sufficiently small $u_s>0$ outside $o(XL^{a-1})$ exceptions, we have
$$
 (1-\xi)\frac{(B u_s r(s)^{1/3})^3}{12\pi}
       \le \frac{\mu(s)}{N}
       \le (1+\xi)\frac{(B u_s r(s)^{1/3})^3}{12\pi}.             \tag{10}
$$
Indeed choose the constant in (9) small enough relative to the lower constant in (7) and $\xi$, then choose the small-$u$ cutoff in (7). For $u_s$ above this fixed cutoff, outside the same exceptional set, (7) and (9) give $H_s^*$ bounded below by a positive constant. Thus $\mu(s)\le\lambda N$ forces $r(s)$ bounded there. So does any fixed upper bound on $u_s r(s)^{1/3}$. Both possibilities have count $o(XL^{a-1})$ by §1. The endpoint $u_s=0$ affects at most one integer.

On the retained values, (10) gives strict positivity and sandwiches the desired count between those of (2) with
$$
 z_-=\frac{(12\pi\lambda/(1+\xi))^{1/3}}{B}
 \quad\text{and}\quad
 z_+=\frac{(12\pi\lambda/(1-\xi))^{1/3}}{B},
$$
up to the stated negligible errors. Since $X/B=N$ exactly and $\log X\sim\log N$ uniformly, (2) followed by $\xi\downarrow0$ proves (1).

Finally $R_N(t)/R_N(1)\to t^{1/3}$ for fixed $0<t\le1$, and the ratio is zero at $t=0$. Integrating its complement on $[0,1]$ and using bounded convergence gives
$$
 \frac{1}{N R_N(1)}\sum_{s:0<\mu(s)\le N}\mu(s)
     \longrightarrow \int_0^1(1-t^{1/3})\,dt=\frac14 .
$$

**Diagnostics.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The checks use exact integers and rationals for finite grid counts, normalized harmonics, constants and exponent comparisons. The asymptotic proof is analytic; finite data are not extrapolated.
