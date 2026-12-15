# Two simple exponent roots for moving Franel rows

**Abstract.** On the rows $(p-b)p^q-1$, with a fixed offset $b\ge1$ and a fixed even class $e\ge2$, the normalized ordinary Franel sum has exactly two simple roots in $\mathbb Z_p$ for every $q\ge1$ and all but effectively finitely many primes. We give the two residues and the exact valuation at every exponent. We identify **all** first-digit exceptions by two rational numbers independent of $p$ and prove both are nonzero. In fact, for a relative-density-one set of primes the two-root law holds simultaneously for every $be\le\sqrt p/(\log p\log\log p)$. At offset three we give complete all-level answers in classes two and four, including three split double residues and one three-root branch.

This concerns zeros as functions of the **exponent**, not zeros of differences between row levels. A first-digit exception need not be an exception to the root count.

## 1. Definitions and theorem

Let $p\ge5$ be prime. Take integers $1\le b<p$, $q\ge0$ and even $e\ge2$, and write $a=p-b$, $P=p^q$. For a $p$-adic unit $u$ put
$$
\psi_e(u;r)=\omega(u)^e\exp_p(r\log_p(u/\omega(u))),\qquad r\in\mathbb Z_p,
$$
where $\omega(u)$ is its Teichmüller representative. Set
$$
F_q(r)=\sum_{k=0}^{aP-1}\psi_e\left(\binom{aP-1}k;r\right),\quad
L_q(r)=(1-aPr)\frac{F_q(r)}P,\quad S(r)=F_0(r).
$$
All binomial entries are units by Lucas' theorem, since the bottom $q$ digits of the row index are all $p-1$. At nonnegative integers $r\equiv e\bmod(p-1)$, $F_q$ is the literal unsigned sum of $r$th powers. Elsewhere it denotes only this interpolation. In particular $r=0$ need not give the length of the row.

Put $d=be$, $f(X)=(1/b!)\prod_{j=1}^b(X+j)$ and $G=f^e$. Define the rational functional $I(X^k)=B_k$, with $B_1=-1/2$ and $B_k$ the Bernoulli numbers. Define
$$
 U=I(G),\qquad
 C=\sum_{j=2}^b\int_{-j}^{-1}\frac{G(x)}{x+j}\,dx,\qquad
 J=C-\frac{e-1}{e}U,\qquad D=J+beC.                         \tag{1}
$$
The integrals in $C$ are ordinary integrals of polynomials; $C=0$ for $b=1$ and $C>0$ otherwise.

**Theorem 1.** For every $b\ge1$, even $e\ge2$, both $J$ and $D$ are nonzero in $\mathbb Q$. If $p>d+1$, all numbers in (1) are $p$-integral and
$$
 \frac{S(r)}p\equiv -eC+Jr,\qquad
 \frac{L_q(r)}p\equiv (1+br)(-eC+Jr)\pmod p \quad(q\ge0).   \tag{2}
$$
These are coefficientwise congruences of integral restricted series. For each $q\ge1$:

* If $p$ divides neither $\operatorname{num}(J)$ nor $\operatorname{num}(D)$ (numerators in lowest terms), there are exactly two simple roots $\rho_q,\sigma_q\in\mathbb Z_p$, respectively in $-1/b,eC/J\bmod p$, and
$$
 v_p(F_q(r))=q+1+v_p(r-\rho_q)+v_p(r-\sigma_q).            \tag{3}
$$
* If $p\mid\operatorname{num}(J)$ but $p\nmid\operatorname{num}(D)$, only the simple center-disc root $\rho_q$ occurs. Omit the $\sigma_q$ term in (3).
* If $p\mid\operatorname{num}(D)$ but $p\nmid\operatorname{num}(J)$, the first digit has exactly a double residue at $-1/b$. If both divide, the whole first digit vanishes, equivalently $U\equiv C\equiv0\bmod p$. In these last two cases (2) does **not** by itself specify the actual roots. Section 5 treats a splitting criterion and complete examples.

For a simple residue in the first two cases the level-$q$ root and all matched higher roots, including the limit, agree modulo $p^{3q+2}$. Formula (3) uses $v_p(0)=+\infty$.

If $p=d+1\ge5$ instead, $S\bmod p=-(b!)^{-e}$ is a unit; at each $q\ge1$ there is just one simple root in the residue $-1/b\bmod p$, with valuation law $q+v_p(r-\rho_q)$. We make no general assertion for $p<d+1$.

**Transfer used.** The [cubic tower theorem](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/cubic-tower.md) gives
$$
 L_q-L_{q-1}\in p^{3q}\mathbb Z_p\langle r\rangle\quad(q\ge1).
$$
Indeed $L_q=aD_{aP}$ in that theorem, the signed powers agree with the ordinary branch by evenness of $e$, and changing coordinates from $t$ to $r=e+(p-1)t$ is an integral affine automorphism. Thus $L_q\equiv(1-ar)S\bmod p^3$ and $L_q$ converges coefficientwise in the restricted-series norm. The only other prior tower input, used in Section 5, is the leading digit of this difference. Public versions are pinned in `antecedents.tsv`.

## 2. The moving-anchor calculation

We first work with $p>d+1$. For any polynomial $T$ of degree at most $d$ with $p$-integral coefficients,
$$
 \sum_{n=0}^{p-1} T(n)\equiv p I(T)\pmod{p^2},\qquad
 I(T(X+1)-T(X))=T'(0).                                    \tag{4}
$$
Both follow from the Bernoulli power-sum formula (or $z/(\exp z-1)$); the denominators through degree $d$ are units since $d+1<p$.

At $0\le n\le p-b-1$, the signed row entry is
$$
 (-1)^n\binom{p-b-1}{n}= f(n)\prod_{h=b+1}^{b+n}(1-p/h).
$$
For an integer $u$ prime to $p$, let $Q(u)=(u^{p-1}-1)/p$, extended additively modulo $p$ to products and quotients of units. Since $\omega(u)\equiv u^p\bmod p^2$, the analytic weight here is
$$
 G(n)\big[1+p((e-r)Q(f(n))-r(H_{n+b}-H_b))\big]\pmod{p^2},
 \qquad H_j=\sum_{h=1}^j h^{-1}.
$$
The expansion is coefficientwise: the principal logarithms have order at least one and $k-v_p(k!)\ge2$ for $k\ge2$. The sign does not matter. In the constant sum we may include $n=p-b,\ldots,p-1$, where $G(n)$ is divisible by $p^e$. This contributes $U$ after division by $p$ and reduction.

For the harmonic part put $T(Y)=G(Y-b)$. Its roots $0,\ldots,b-1$ have multiplicity at least two, and $I(T)=I(G)$ by translating one unit at a time in (4), since $G'(-j)=0$ for $1\le j\le b$. The $H_b$ term sums to zero modulo $p$. The remainder is
$$
 \sum_{y=0}^{p-1}T(y)H_y\equiv
 -\sum_{h=1}^{p-1}\frac1h\sum_{y=0}^{h-1}T(y)\equiv I(T)=U\pmod p .
$$
Indeed the inner sum divided by $h$ is a polynomial of degree $\le d$ with constant term $I(T)$; all positive powers through $d$ sum to zero modulo $p$ on the units.

For the Fermat quotients the term $Q(b!)$ similarly drops out. In each $Q(n+j)$ sum, translate $y=n+j$ modulo $p$. Original arguments satisfy $1\le n+j<p$, and every missing nonzero residue corresponds to a zero of $G(n)\bmod p$. Thus the sum becomes
$$
 \sum_{j=1}^b\sum_{y=1}^{p-1}G(y-j)Q(y)\pmod p .
$$
For $1\le k\le d$, one has $\sum_{y=1}^{p-1}y^kQ(y)\equiv-B_k/k\bmod p$: expand $\sum_y\omega(y)^k=0$ to precision $p^2$ and apply (4). Since $G(Y-j)$ has zero constant term, set
$$
 R_j(X)=\int_{-j}^X\frac{G(x)}{x+j}\,dx .
$$
The last double sum equals $-\sum_j I(R_j(X-j))=-\sum_j I(R_j(X))$ modulo $p$. The second equality follows again by (4): $R_j'(-h)=0$ for $1\le h\le j$, including $h=j$ because $e\ge2$. The derivative of $\sum_j R_j$ is $G'/e$ and the sum has value $C$ at $-1$, so $\sum_j R_j=G/e+C$. Collecting contributions gives
$$
 S/p\equiv U-rU-(e-r)(U/e+C)=-eC+Jr\pmod p.
$$

The transfer now gives (2). At the center $r=-1/b$ the linear factor $-eC+Jr$ evaluates to $-D/b$. The four cases follow by ordinary Hensel lifting: on a simple-root disc the divided difference from the lifted root is a unit, whereas off the root discs the reduced series is a unit. For $q\ge1$ the factor $1-aPr$ is a unit. Stability uses the transfer after division by $p$ and the same unit divided difference. At the boundary $d=p-1$, sum $G$ modulo $p$ over the full field: only its leading term survives, with sum $-(b!)^{-e}$. This argument needs no Bernoulli denominator at the boundary.

## 3. Why neither exceptional factor vanishes identically

Nonvanishing is needed: a formula for two rational factors alone would not give the cofinite-prime result.

### 3.1. Bounds on the positive integral

For $b\ge2$, partition the integrals for $C$ at $x=-k-t$, $1\le k\le b-1$, $0\le t\le1$. For $t<1$ the inner reciprocal sum over $j=k+1,\ldots,b$ lies between $(1-t)^{-1}$ and $(1-t)^{-1}+H_{b-2}$. The product satisfies
$$
 |f(-k-t)|\le\frac{t(1-t)}{\binom bk},\qquad
 |f(-1-t)|\ge\frac{t(1-t)}{b(b-1)}.
$$
For the first inequality use $m+t\le m+1$ on the left and $m-t\le m$ on the right of the two nearest factors. For the second, $\prod_{m=2}^{b-1}(1-t/m)\ge1/(b-1)$. The integral of $t^e(1-t)^{e-1}$ is $1/(e\binom{2e}e)$, and adding a factor $1-t$ multiplies it by $e/(2e+1)<1/2$. Hence
$$
 \frac{[b(b-1)]^{-e}}{e\binom{2e}e}\le C\le
 \frac{1+H_{b-2}/2}{e\binom{2e}e}
 \sum_{k=1}^{b-1}\binom bk^{-e}.                             \tag{5}
$$

### 3.2. A sign-definite Bernoulli integral

Put $c=-(b+1)/2$ and $T_b(t)=|f(c+it)|$. The classical [Bernoulli integral, Dixit–Moll–Vignat, Theorem 2.3 and (2.20)](https://arxiv.org/pdf/1209.4110#page=5) gives
$$
 U=\frac\pi2\int_{\mathbb R} G(-1/2+it)\operatorname{sech}^2(\pi t)\,dt .
$$
Move the line to $c+i\mathbb R$, equivalently shift $t$ upward by $ib/2$. Every double pole crossed or on the final contour is cancelled by a zero at a negative integer of multiplicity $e\ge2$ in $G$; on the two vertical ends exponential decay beats the polynomial. At even $b$ the kernel is unchanged and $f(c+it)$ is real; at odd $b$ the kernel becomes $-\operatorname{csch}^2(\pi t)$ and $f(c+it)$ is purely imaginary. Therefore
$$
 |U|=\pi\int_0^\infty T_b(t)^e
 \begin{cases}
 \operatorname{sech}^2(\pi t), & b\text{ even},\\
 \operatorname{csch}^2(\pi t), & b\text{ odd}
 \end{cases}dt,                                             \tag{6}
$$
with sign $+1$ at even $b$ and $(-1)^{1+e/2}$ at odd $b$. In particular $U\ne0$. For $b=1$, $C=0$ and this already proves $J=D\ne0$.

For $t>0$, $y=t/b$, set
$$
 \phi(y)=\tfrac12\log(1/4+y^2)+2y\arctan(1/(2y)).
$$
We will use
$$
 \frac{\exp(b\phi(y)-b/(24t^2))}{3\sqrt b}
 \le T_b(t)\le
 \frac{\exp(b\phi(y)+b/(24t^2))}{2\sqrt b}.                  \tag{7}
$$
Indeed the numerator of $T_b$ has log equal to the unit-step midpoint sum of $\frac12\log(x^2+t^2)$ over $[-b/2,b/2]$. The second derivative has magnitude at most $1/t^2$, giving an error at most $b/(24t^2)$ by Taylor integration. The integral is $b\log b-b+b\phi(y)$. For the factorial, $u_b=\log(b!)-(b+1/2)\log b+b$ starts at 1 and
$$
 0<u_b-u_{b+1}=\sum_{k\ge1}\frac{(2b+1)^{-2k}}{2k+1}
 \le\frac1{12b(b+1)}.
$$
Thus $11/12\le u_b\le1$, which proves (7).

### 3.3. All large even exponents in one estimate

Let $e\ge6$ and $b\ge2$. In (5) the binomial sum is at most $(5/2)b^{-e}$: for $b\ge4$ the two end terms give $2b^{-e}$, and after multiplication by $b^e$ the remainder is at most $(b-3)(2/(b-1))^6\le64/(b-1)^5<1/2$; $b=2,3$ are immediate. Also $1+H_{b-2}/2\le b/2$, and $(be+1)/(e-1)\le13b/10$. Thus
$$
 \frac{e(be+1)}{e-1}C
 \le\frac{13}{10}\frac{5}{4\binom{12}6}\,b^{-4}
 <\frac1{560b^4}.                                           \tag{8}
$$

Take $y_0=\sqrt3/2$ and $t_0=by_0$. On $[t_0,t_0+1/2]$ we have $T_b(t)\ge T_b(t_0)>1$ by monotonicity of all absolute factors and (7):
$$
 T_b(t_0)\ge\exp(\pi b\sqrt3/6-1/(18b))/(3\sqrt b)>1 .
$$
For the last inequality the log of the bound increases for $b\ge2$ and is positive already at $2$ (use $\pi>3,\ \sqrt3>5/3,\ \log(3\sqrt2)<3/2$). Now $\phi'(y)=2\arctan(1/(2y))$ and $\phi''(y)=-1/(1/4+y^2)$. Hence $6\phi(y)-2\pi y$ and its derivative vanish at $y_0$, and on $y\ge y_0$ its second derivative is at least $-6$. By (7), throughout that half-unit interval,
$$
 T_b(t)^6\exp(-2\pi t)\ge
 \frac{\exp(-3/(4b)-1/(3b))}{3^6 b^3}>\frac1{2\cdot3^6 b^3}.
$$
Here $13/(12b)\le13/24<\log2$. Both kernels in (6) dominate $\exp(-2\pi t)$. Therefore $|U|\ge\pi/(4\cdot3^6 b^3)>1/(972 b^3)$, strictly above (8). Neither $J$ nor $D$ can vanish.

### 3.4. The two small exponents

For $e=2$, $U=(b!)^2/(2b+1)!$. To see this directly from Section 2, set $r=2$. By Vandermonde $S(2)=\binom{2p-2b-2}{p-b-1}$, while (2) gives $S(2)/p\equiv-U\bmod p$. Removing the one factor $p$ from the upper factorial and applying Wilson's theorem gives $-(b!)^2/(2b+1)!\bmod p$ for every prime $p>2b+1$. Equality of the fixed rationals follows. Thus $U/2\le4^{-b}/2$, since the central binomial coefficient is at least $4^b/(2b+1)$. For $b\ge8$, $4^b>6b^4$ (check 8, then ratios), so (5) gives $C>U/2$.

For $e=4$, odd $b$ gives $U<0$. For even $b\ge20$ we prove $U<3\cdot4^{-b}/b$. Let $h(y)=4\phi(y)-2\pi y$. By differentiation its maximum is $-\log4$ at $1/2$, and $h'(y)<-1$ for $y\ge1$. Also $4\phi(1/10)<-\log4$: indeed $\frac12\log(25/13)>6/19>\pi/10>\arctan(5)/5$. For $t\ge b/10$ the fourth power of the error factor in (7) is at most $\exp(100/(6b))<3$. For $0\le t<b/10$ bound $T_b(t)$ by $T_b(b/10)$. It follows that
$$
 T_b(t)^4\exp(-2\pi t)\le\frac{3\cdot4^{-b}}{16b^2}
 \begin{cases}1,&0\le t\le b,\\ \exp(-(t-b)),&t>b.\end{cases}
$$
Using $\operatorname{sech}^2(\pi t)\le4\exp(-2\pi t)$ in (6) gives $U\le3\pi(b+1)4^{-b}/(4b^2)<3\cdot4^{-b}/b$. Since $4^b>840b^7$ from $b=20$ onward, (5) gives $U<C$.

For completeness the remaining signs below are finite rational calculations from (1). Each row lists the signs in the displayed order; the checker expands the polynomials and integrates monomials exactly.

| $e$ | $b$ | signs of $J$ | signs of $D$ |
|---|---|---|---|
| 2 | 2,3,4,5,6,7 | +,+,+,+,+,+ | +,+,+,+,+,+ |
| 4 | 2,4,6,8,10,12,14,16,18 | −,−,−,+,+,+,+,+,+ | −,+,+,+,+,+,+,+,+ |

This proves the two nonvanishing assertions for every pair.

## 4. Uniformity as both the offset and the exponent class grow

Let $M_n=\operatorname{lcm}(1,\ldots,n)$. A common denominator for $J,D$ is
$$
 B=e(b!)^e M_{d+1}.
$$
For $C$ this follows by integrating integer polynomials after multiplication by $(b!)^e$. For $U$, $M_{k+1}B_k$ is integral: expand $z/(\exp z-1)=\sum_{j\ge0}(-1)^j(\exp z-1)^j/(j+1)$ and note that the exponential-series coefficient of order $k$ of $(\exp z-1)^j$ is an integer, zero when $j>k$.

The bound $|B_k|\le k!$ follows from the Bernoulli recursion by induction, using $\sum_{j\ge2}1/j!<1$. In $(b!)^eG$ the coefficient of $X^{d-h}$ is at most $\binom dh b^h$. Consequently $(b!)^e|U|\le d!\exp(b)$. From (5), $C\le1$ (bound each $\binom bk$ by $b$ from below and use $1+H_{b-2}/2\le b/2$); also $(b!)^e\le d!$. Thus the nonzero integers $BJ,BD$ have absolute values at most
$$
 N_{b,e}=e M_{d+1} d!(3^b+d+1).                            \tag{9}
$$
In particular $p>N_{b,e}$ suffices for (3).

Two uniform consequences follow:

1. For each fixed $\epsilon>0$ and all sufficiently large primes, (3) holds simultaneously whenever $d\le (1-\epsilon)\log p/\log\log p$. Indeed $\log M_n=O(n)$: $M_n/M_{\lceil n/2\rceil}$ divides $\binom n{\lfloor n/2\rfloor}$, since each prime power in $(\lceil n/2\rceil,n]$ contributes one carry and there is at most one such power per prime. Iterate the bound $2^n$. Hence $\log N_{b,e}\le d\log d+O(d)$ uniformly.
2. For a relative-density-one set of primes, (3) holds simultaneously for **all** pairs satisfying $be\le\sqrt p/(\log p\log\log p)$. Indeed the product of $|(BJ)(BD)|$ over all pairs with $be\le Y$ has logarithm $O(Y^2\log^2 Y)$: there are $O(Y\log Y)$ pairs and each costs $O(Y\log Y)$. For primes in $[\sqrt X,X]$ the claimed range is bounded by $Y=4\sqrt X/(\log X\log\log X)$ for $X$ sufficiently large. Every bad prime in this interval divides the product, so their number is
$$
 O\left(\frac{Y^2\log^2 Y}{\log X}\right)
 =O\left(\frac{X}{\log X(\log\log X)^2}\right).
$$
The omitted smaller primes number at most $\sqrt X$. For the comparison $\pi(X)\gg X/\log X$, one may use $\binom{2m}m\ge 4^m/(2m+1)$ and the fact that the contribution of each prime to this binomial coefficient is at most $2m$, by the factorial valuation formula.

The second conclusion excludes primes admitting **any** bad pair in the stated range, not just a sparse set of pairs averaged over primes.

## 5. Splitting a double residue and completing offset three

Assume $p>d+3$, $J\not\equiv0$ and $D\equiv0\bmod p$. Put $\rho=1/a$ and $\beta=S(\rho)/p^2\bmod p$, well-defined by (2). Then
$$
 L_q(\rho+pz)/p^3\equiv -a z(\beta+Jz)\pmod p
 \qquad(q\ge1).                                            \tag{10}
$$
Indeed, for $0\le j<a$ the anchor residues $\left(\binom{a-1}j\right)^e$ equal $G(j)$ modulo $p$. Both their sum and their centered second moment vanish modulo $p$: extend to the full field as in Section 2 and use $d+2<p-1$. Thus the [leading cubic increment formula](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/cubic-defect-digit.md), whose two terms are multiples of these moments, gives $L_q\equiv L_0\bmod p^4$ for every $q$. Here $p\ge7$. Taylor expansion of $S$ at $\rho$ gives $S(\rho+pz)/p^2\equiv\beta+Jz\bmod p$ since $S/p$ is integral and has linear reduction. Multiply by $1-a(\rho+pz)=-apz$ to obtain (10).

If $\beta\ne0$, the double residue splits into two simple roots in $\mathbb Z_p$, with $(r-\rho)/p\equiv0,-\beta/J\bmod p$. There are no other roots. Formula (3) holds with these two lifts: outside the center disc the two distances have valuation zero, and inside, (10) gives offset $q+3$ plus the distances in $z$, exactly (3) after converting to $r$. The same vanishing of the leading cubic digit holds for every increment, so $L_{q+1}-L_q\in p^{3q+4}\mathbb Z_p\langle r\rangle$. After division by $p^3$ and rescaling the two roots agree with their respective higher-level lifts modulo $p^{3q+2}$ in $r$. For $\beta=0$ this is a further singular test, **not** a proof of splitting.

**Corollary.** Take $b=3$. For every prime $p\ge5$ and every $q\ge1$ the following are the complete counts of distinct roots in $\mathbb Z_p$, all simple.

| Class | One root | Three roots | Two roots |
|---|---|---|---|
| $e=2$ | 5, 7 | none | all other primes |
| $e=4$ | 5, 7, 11, 13, 17, 61 | 41 | all other primes |

For $p\le be+1$ in the table the one-root offset is $q$. The remaining one- and two-root offsets are $q+1$; the three-root offset is $q+2$. In all cases add the valuations of the distances from $r$ to all listed lifts. One-root residues are $-1/3\bmod p$.

Indeed, (1) gives

| $e$ | $U$ | $C$ | $J$ | $D$ |
|---|---|---|---|---|
| 2 | $1/140$ | $13/1080$ | $8/945$ | $61/756$ |
| 4 | $-41/60060$ | $41/1197504$ | $42517/77837760$ | $74497/77837760$ |

Here $42517=17\cdot41\cdot61$, $74497=23\cdot41\cdot79$. Below the boundary the literal $S(e)\bmod p$ are 2 at $(p,e)=(5,2)$ and $2,3,9$ at $(5,4),(7,4),(11,4)$, respectively. Thus the reduced $L_q$ is a nonzero multiple of $1+3r$. At $p=5,e=4$ the exponent class is 0, as allowed by the definition. At the two boundary primes use Theorem 1.

For the three double cases, the exact data for (10) are

| $e$ | $p$ | $J\bmod p$ | $\beta$ | two residues of $(r-\rho)/p$ |
|---|---|---|---|---|
| 2 | 61 | 45 | 53 | 0, 30 |
| 4 | 23 | 22 | 7 | 0, 7 |
| 4 | 79 | 71 | 56 | 0, 7 |

For $\beta$, evaluate the literal anchor modulo $p^3$ at an exponent $r\equiv e\bmod p-1$, $ar\equiv1\bmod p^2$. This suffices by integrality of $S/p$. The remaining collapsed case $(p,e)=(41,4)$ already occurs in [the earlier irregular examples](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/deep-franel-residues.md). To include it independently, in $r=e+(p-1)t$ the values of $S/p^2\bmod41$ at $t=0,1,2$ are $8,4,15$. Its reduction has degree at most two by the principal exponential expansion modulo $p^3$, giving $28t^2+9t+8$. Hence $L_q/p^2$ reduces to $(1-ar)(28t^2+9t+8)$ by cubic transfer. Its three simple residues are $t=3,4,18$, i.e. $r=1,0,27\bmod41$. All other two-root residues are those of (3).

## 6. Context and checks

[Wiesner's question](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers) concerns a different row family $p^q-1$ and particular exponents. [Shen and Cai](https://doi.org/10.7169/facm/1694) give earlier fixed-exponent block congruences at the first level. [Lengyel](https://www.mathstat.dal.ca/FQ/Papers1/55-5/Lengyel.pdf) studies related unshifted alternating sums. The repository's [cancelling-class transfer](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/cancelling-classes.md) gives the affine short-row test separately at each prime, and the [Bernoulli family](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/bernoulli-and-double-residues.md) is precisely $b=1$ here. Earlier [double-disc analysis](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/deep-franel-residues.md) gives the general quadratic behind (10).

The contribution relative to these inputs is the rational criterion uniform in the prime, its nonvanishing for every offset and even class, simultaneous ranges and the complete offset-three corollary. A targeted literature and repository check on 2026-12-14/15 did not establish historical priority. This is not a general classification of the exceptional double or collapsed discs outside the stated cases.

Run `python3 -B verify.py`. It computes the finite rational signs, the exceptional factorizations and the stated residues, and compares the formulas with direct binomial sums, including literal long rows. These computations check the finite claims; the unbounded conclusions use the proof above.
