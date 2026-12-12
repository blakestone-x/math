# Two and three steps past a power of two

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

For $n\ge 2$ put $d=\lfloor n/2\rfloor$ and

$$
f_n(X)=\sum_{j=0}^d a_j X^j,\qquad
a_j=\binom nj^2\binom{2n-2j}{n}.
$$

**Theorem.** The sets of positive exponents $t$ in the following table have the indicated lower natural densities. Irreducibility is over $\mathbb Q$.

| Condition | Lower density strictly greater than |
|---|---:|
| $f_{2^t+2}$ is irreducible | 62.2% |
| $f_{2^t+3}$ is irreducible | 47.4% |
| Both are irreducible | 46.8% |

Here lower density means $\liminf_{T\to\infty} T^{-1}\#\{t\le T:\text{condition holds}\}$. The last row uses the **same** exponents for both offsets.

The same bounds hold with $2^t$ replaced by $b2^t$ for every fixed positive odd $b$ prime to 3 satisfying the endpoint hypothesis in the [dyadic paper](https://github.com/blakestone-x/math/blob/main/A000172/dyadic.tex). This includes every such $b\le127$ and every such $b$ with no consecutive ones in binary. For the local conclusion of **no root in $\mathbb Q_3$**, the bounds hold for every positive integer $b$ prime to 3. Over all positive indices $n\ge2$, the set with no root in $\mathbb Q_3$ has lower density greater than **36.5%**.

The proof uses a local test at 3 on just 17 coefficients at each end. We bound the density of exponents where a more distant coefficient can affect the test. A separate argument at 2 converts the absence of rational roots to irreducibility on the two rays. The proof for $b=1$ is self-contained apart from the finite calculation reproduced in [verify.py](verify.py).

## Why a linear factor is the only issue

Write $s(m)$ for the binary digit sum. The alternative formula

$$
a_j=\binom n{2j}\binom{2j}j\binom{2n-2j}{n-j}
$$

gives $v_2(a_j)\ge s(j)+s(n-j)\ge s(n)$ by the factorial valuation formula. Equality throughout requires precisely that every set bit of both $j$ and $2j$ occur in $n$. Indeed, equality in the digit sum means that $j+(n-j)$ has no carries, and the first binomial is odd exactly when $2j$ is supported on the bits of $n$.

Let $m=2^{t-1}$ for $t\ge3$. At $n=2m+2$ or $2m+3$ we have $d=m+1$ and $v_2(a_d)=s(d)+s(n-d)=4$. The factor $\binom n{2d}$ is odd in both cases.

* For $n=2m+2$ the unique minimum is $v_2(a_0)=2$. At $j=m$ the first binomial is odd and the two digit sums are 1 and 2. The lower Newton polygon has vertices $(0,2),(m,3),(m+1,4)$.
* For $n=2m+3$ the minimum 3 is attained exactly at $j=0,1$. The vertices are $(0,3),(1,3),(m+1,4)$.

In each case an edge of slope $1/m$ and length $m$ forces a factor of degree at least $m$. Indeed, the horizontal lengths at any fixed slope add in a product. To see this, minimize $v_2(c_i)-ui$ on the nonzero coefficients of each factor for slope $u$. The extreme minimizing indices add under multiplication since the extreme minimal terms cannot cancel. Their difference is the horizontal length at $u$. Integral endpoints force each nonzero length at $1/m$ to be divisible by $m$. Thus a reducible polynomial of degree $m+1$ here has a linear factor.

For general $b$ in the theorem, the earlier fixed-offset theorem gives the same conclusion for all sufficiently large $t$. Its hypothesis is that for some $s\ge1$ both $v_2(f_{b2^s}(1))$ and the valuation of the leading coefficient of $f_{b2^s}$ are at most $s$. This is the only use of that result.

## A finite local test

Write $v=v_3$. No $f_n$ has a 3-adic unit root. In the three-binomial formula above, Lucas's theorem permits a nonzero coefficient modulo 3 exactly when, at each ternary digit $u$ of $n$, the corresponding digit $w$ of $j$ satisfies

$$
\max(0,u-1)\le w\le \lfloor u/2\rfloor .
$$

Indeed the two central binomials require carry-free doubling of $j$ and $n-j$, and the first binomial then requires $2w\le u$. There is exactly one permitted $w$ for each $u=0,1,2$, so the reduction is a nonzero monomial.

For nonunit roots consider the two lists

$$
A_j=a_j/a_0,\qquad B_j=a_{d-j}/a_d.
$$

They are the coefficients of the normalized polynomial and its normalized reciprocal, respectively. A nonzero root of negative valuation becomes one of positive valuation on taking the reciprocal. Neither endpoint coefficient vanishes. With $e=n-2d$, direct cancellation gives

$$
\frac{A_j}{A_{j-1}}
=\frac{(n-j+1)(n-2j+2)(n-2j+1)}{2j^2(2n-2j+1)},
$$

$$
\frac{B_j}{B_{j-1}}
=\frac{2(d-j+1)^2(2d+2j-1+2e)}
{(d+j+e)(2j+e)(2j+e-1)} .
$$

Fix $J=16$ and assume $d\ge J$. For each list $C=A,B$ put $h_j=v(C_j)$ and $u_j=3^{-h_j}C_j\bmod 3$. For each integer $z\ge1$ and sign $a=\pm1$, require

$$
\sum_{\substack{0\le j\le J \\ h_j+jz=\mu}}u_j a^j\ne0\pmod 3,
\qquad
\mu=\min_{0\le j\le J}(h_j+jz).
$$

Only $z\le\max_{1\le j\le J}\lfloor-h_j/j\rfloor$ need testing because otherwise the constant is uniquely minimal. This excludes roots of valuation $z$ with unit part $a$ provided that

$$
v(A_j)>-j,\qquad v(B_j)>-j \qquad (J<j\le d). \tag{1}
$$

In fact all omitted terms then have strictly positive valuation at such an argument, while $\mu\le0$. Dividing the evaluated polynomial by $3^\mu$ and reducing gives the displayed nonzero sum.

Take $M=3^{11}$. For $n=R+2,R+3$ with $R$ even and prime to 3, the tests depend only on $R\bmod 2M$ if we declare a test unsuccessful whenever any individual linear factor in its displayed ratios is divisible by $M$. All other factors have valuation and leading unit determined modulo $M$. The division by two forming $d$ accounts for the modulus $2M$.

The [recorded calculation](verification.txt) loops over the $118098$ even residues prime to 3 modulo $2M$, using positive representatives $R=r+2M$ so that both lists exist. It gives the counts below **before** imposing (1).

| Test at $R+2$ | Test at $R+3$ | Count |
|---|---|---:|
| Pass | Pass | 55,289 |
| Pass | Fail | 18,175 |
| Fail | Pass | 757 |
| Fail | Fail | 43,877 |

A failure is inconclusive. For $R=b2^t$ the classes occur with equal frequencies since 2 has order $2\cdot3^{k-1}$ modulo $3^k$ for $k\ge1$. Indeed $v(4^u-1)=1+v(u)$ by factoring off cubes, and odd powers of 2 are $-1$ modulo 3.

## Controlling the omitted terms

For $j>16$ let $L_j=\lfloor\log_3(2j+1)\rfloor$. We claim that failure of (1) at $j$ implies one of the congruences

$$
\begin{aligned}
 2n-2i+1&\equiv0\pmod{3^j} &&(1\le i\le j),\\
 n+2i+e&\equiv0\pmod{3^{j-L_j}} &&(1\le i\le j).
\end{aligned} \tag{2}
$$

To prove this, separate factorial valuations by level $q=3^k$. The contribution of $\binom xy$ at level $q$ is $\lfloor x/q\rfloor-\lfloor y/q\rfloor-\lfloor(x-y)/q\rfloor$, either zero or one. It is one precisely when $y\bmod q>x\bmod q$.

For $-v(A_j)$ the contribution at each level is at most one since $a_0=\binom{2n}n$. At $q>2j+1$, a positive contribution requires $q\mid 2n-2i+1$ for some $1\le i\le j$ by the first ratio formula. The formula is valid level by level because each factorial difference counts multiples of $q$ in the corresponding interval. Thus a total of at least $j$ requires a positive contribution with $k\ge j$, giving the first congruence.

For $-v(B_j)$ each level contributes at most two. Indeed $a_d=\binom nd^2\binom{n+e}n$. When the last binomial contributes one we have $e=1$ and $n\equiv-1\bmod q$, so the squared binomial contributes zero. At $q>2j+1$ the second ratio formula leaves only the denominator factors $d+i+e$, $1\le i\le j$, as possible multiples of $q$. At most one is divisible, so the contribution is at most one. A total of at least $j$ requires some positive level with $k\ge j-L_j$, since $j>2L_j$. Doubling $d+i+e$ gives the second congruence.

For fixed $j$, the union of (2) for **both** offsets has upper density at most

$$
3j\left(3^{-j}+3^{-j+L_j}\right). \tag{3}
$$

Each row gives at most $2j$ congruences as the offset varies. Each has the form $a2^t+c\equiv0\bmod 3^k$ with $a=b$ or $2b$ prime to 3. Such a congruence gives at most one exponent class modulo $2\cdot3^{k-1}$. Crucially $c\ne0$, since the first row gives an odd shift and the second a positive shift.

### Justifying the infinite union

Upper natural density alone does not permit countable subadditivity. For $t\le T$ failure at $j$ requires $j\le\max(v(a_0),v(a_d))=O_b(T)$, using the same level bounds. For $17\le j\le T^{1/3}$, counting each class by its expected count plus one costs $O(T^{2/3})$ in total beyond $T$ times the sum of (3).

For $j>T^{1/3}$ both exponents of 3 in (2) are at least $H=\lfloor T^{1/3}/2\rfloor$ for large $T$. Every exceptional $t$ therefore satisfies

$$
a2^t+c\equiv0\pmod{3^H},\qquad 0<|c|\le C_b T
$$

for one of the two fixed $a$. Split the exponent interval into blocks of length $H$ and work separately for each $a$. In a nonempty block choose the first exceptional exponent $t_0$ with shift $c_0$. Any other exceptional exponent satisfies $c\equiv2^{t-t_0}c_0\bmod 3^H$. The absolute difference is at most $C_b T(1+2^H)<3^H$ for large $T$, forcing equality. Since $c_0\ne0$, we have $t-t_0\le\log_2(C_bT)$. This counts only $O_b(T^{2/3}\log T)$ exponents in all the blocks, which is $o(T)$.

It follows that the total upper density lost is at most the sum of (3). At $j=17+2k,18+2k$ one has $3\le L_j\le3+k$ by induction. Thus a common upper bound for the loss is

$$
D=3(1+3^{-3})3^{-14}\sum_{k\ge0}(35+4k)3^{-k}
=\frac{518}{14348907}<0.00004.
$$

Subtracting $D$ from each of $73464/118098$, $56046/118098$ and $55289/118098$ proves all three bounds in the table.

For the assertion over **all indices**, instead let $R$ range over even integers prime to 3. Modulo $3^k$ the units again have equal frequencies, so the same finite counts and (3) apply relative to these $R$. For $R\le X$, failure requires $j=O(\log X)$ by the level bound. The total rounding error over the congruences is then $O(\log^2 X)$. The two shifted sets have opposite parity, and each unrestricted shift of the allowed $R$ has density $1/3$. Hence the lower density with no root in $\mathbb Q_3$ is at least

$$
\frac13\left(\frac{73464+56046}{118098}-2D\right)>\frac{73}{200}.
$$

## Reproduction and prior scope

Run `python3 verify.py` with standard Python 3.9 or later. It cross-checks both ratio lists against the defining integer coefficients for $32\le n\le160$, enumerates the residue classes and verifies the rational inequalities. No random choices, prime tables or third-party packages are needed.

* Zhi-Wei Sun stated the irreducibility conjecture in the March 21, 2013 comment on [OEIS A000172](https://oeis.org/A000172).
* The earlier [dyadic paper](https://github.com/blakestone-x/math/blob/main/A000172/dyadic.tex) bounds the total complementary degree at fixed offset $c$ by $\lfloor c/2\rfloor$ for sufficiently large exponents on the indicated rays. The [odd-prime paper](https://github.com/blakestone-x/math/blob/main/A000172/digits.tex) gives the digit factorization used here at 3.
* The [Franel polynomial formalization catalog](https://mathematics.distributed.systems/problems/open-galois-arithmetic-frontiers.html) lists $2^r$ and $2^r+1$ among its families. The displayed list does not cover these two offset families in full.

The unrestricted conjecture and the assertion for **every** exponent on either offset ray remain open in this argument. The densities are certified lower bounds, with no assertion that they are optimal.
