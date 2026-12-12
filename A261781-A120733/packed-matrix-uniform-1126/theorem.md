# Packed matrices: a relative asymptotic uniform over the entire dimension triangle

A **packed** matrix has nonnegative integer entries, positive row and column sums, and ordered rows and columns. Write $M(n;k,m)$ for their number with total $n$ and shape $k\times m$. By transposition assume $1\le k\le m\le n$. If rows may be empty, the count is
$$
B(n;k,m)=[z^n]\big((1-z)^{-k}-1\big)^m.
$$
Put $f_i(t)=i!\left\{\begin{smallmatrix}t\\i\end{smallmatrix}\right\}$ (onto maps), $p_i(t)=f_i(t)/i^t$, $x_i=n/i$, and take the nonnegative root
$$
\frac{\rho_i}{1-e^{-\rho_i}}=x_i
$$
by continuity at zero. Write $L=\log 2$.

**Full-shape theorem.** As $n\to\infty$, uniformly over **all** $1\le k\le m\le n$,
$$
\boxed{\displaystyle
\frac{M(n;k,m)}{B(n;k,m)}
=p_k(n)\exp\left(\frac{(\rho_k-x_k)\rho_m}{2}\right)(1+o(1)).} \tag{1}
$$
In particular this is a relative estimate even if the row-coverage probability is exponentially small. For $k\ge n/(8\log n)$ there is also the symmetric form
$$
M(n;k,m)=\frac{f_k(n)f_m(n)}{n!}\exp(\rho_k\rho_m/2)(1+o(1)). \tag{2}
$$
The [saddle formulas](saddles.md) replace $B$ and $p_i$ by explicit equivalents everywhere, including the fixed-shape and bounded-deficit edges. For example, at $m=n$ the correction in (1) is exactly one: the columns are single balls.

**Free-column theorem.** Write $T(n,k)=\sum_m M(n;k,m)$ for [A261781](https://oeis.org/A261781) and $A(n,k)=\sum_m B(n;k,m)$ for [A261780](https://oeis.org/A261780), here without imposing $m\ge k$. Uniformly for $1\le k\le n$,
$$
\boxed{\displaystyle
T(n,k)=c_k d_k^n\,p_k(n)\exp\left(\tfrac L2(\rho_k-x_k)\right)(1+o(1)),\qquad
d_k=\frac1{1-e^{-L/k}},\quad c_k=\frac1{2k(e^{L/k}-1)}.} \tag{3}
$$
Here $A(n,k)\sim c_kd_k^n$ uniformly. The coverage adjustment to the ordinary coupon probability tends to $1/\sqrt2$ at $k=n$, not one. If $n/k-\log k\to b\in\mathbb R$, then $T/A\to\exp(-e^{-b})$: the adjustment tends to one, and the usual coupon limit follows by inclusion-exclusion, since for each fixed $j$ the $j$th term $\binom{k}{j}(1-j/k)^n$ tends to $e^{-bj}/j!$ and is bounded by $(ke^{-n/k})^j/j!$.

For fixed $k$, (3) recovers the known single-pole result. Kotěšovec's growth-increment conjecture in A261781 follows immediately from $d_k=k/L+1/2+O(k^{-1})$. In fact the increments increase strictly to $1/L$: on the positive reals $d'(x)=L^{-1}(u/\sinh u)^2$ with $u=L/(2x)$; $u/\sinh u$ decreases strictly for positive $u$.

## Proof

### 1. An exact common transform

Let $C(n,t)$ be unsigned Stirling numbers of the first kind, and $F_t=\sum_i f_i(t)$ the ordered Bell numbers. Burnside's lemma on the $n$ labels of balls placed in cells gives
$$
n!M=\sum_t C(n,t) f_k(t) f_m(t),\qquad
n!B=\sum_t C(n,t) k^t f_m(t). \tag{4}
$$
Indeed fixed placements are constant on the $t$ cycles, and each occupied side requires an onto map from those cycles. The orbits are precisely cell multiplicity matrices. Summing the column dimension replaces $f_m(t)$ by $F_t$ in both identities.

Write $E_r=C(n,n-r)$, the elementary symmetric polynomial of degree $r$ on $0,1,\ldots,n-1$. For $r\le R=\lceil(\log n)^3\rceil$,
$$
E_r=\frac{(n^2/2)^r}{r!}(1+O((r+1)^2/n)).
$$
In fact the factor converting $(\sum j)^r/r!$ to $E_r$ is the probability of distinct draws from weights proportional to $j$, so the collision union bound suffices. The upper bound $(n^2/2)^r/r!$ holds for all $r$.

### 2. Uniform occupancy ratios

For $i\ge n/(8\log n)$ set $q_i=1-e^{-\rho_i}=\rho_i/x_i$. Whenever $n-R\le t\le n$ and $t\ge i$,
$$
i f_i(t-1)/f_i(t)=q_i+O(n^{-1/4}). \tag{5}
$$
Indeed the left side is the probability that deleting the last ball of a uniform onto map leaves it onto. It equals one minus the expected number of singleton boxes divided by $t$. At $t=i$ this is zero. Otherwise let $r$ solve $r/(1-e^{-r})=t/i$. The occupancies have the distribution of $i$ independent positive Poisson variables of parameter $r$, conditioned on sum $t$ (weights proportional to $1/\prod a_j!$). Before conditioning, the singleton count has mean $t e^{-r}$. Its chance of differing from that mean by $n^{3/4}$ is at most $2\exp(-2n^{3/2}/i)$ by Hoeffding's inequality. By the [local estimate](saddles.md) the conditioning event has probability $\gg n^{-1/2}$: the variance of one variable is at most $t/i$ and the bounded-deficit corrections are bounded below. Thus the conditional mean differs by $O(n^{3/4})$. Finally $|r-\rho_i|\le 2R/i$, since the derivative of $r/(1-e^{-r})$ is at least $1/2$ (equivalently $\sinh r\ge r$). This proves (5).

Consequently, for $\epsilon=C n^{-1/4}$ sufficiently large in constant and $0\le h\le R$,
$$
(q_i-\epsilon)_+^h\ \le\ i^h f_i(n-h)/f_i(n)\ \le\ (q_i+\epsilon)^h. \tag{6}
$$
Use the product of (5); if $n-h<i$, one factor already vanishes at $t=i$, hence the lower bound vanishes too. All zeroth powers are one. The middle term is at most one for every $h\le n$ by extending onto maps.

### 3. Both dimensions large

Divide each expression in (4) by its $t=n$ term. In the resulting sums the $r$th term is at most $\mu^r/r!$ with $\mu=n^2/(2km)\le32\log^2 n$. For $r>R$ the total is $o(1)$ even absolutely by the factorial bound. By (6) and the estimate for $E_r$, the first sum up to $R$ is between the corresponding truncated exponential sums at
$$
\mu(q_k-\epsilon)_+(q_m-\epsilon)_+
\quad\text{and}\quad
\mu(q_k+\epsilon)(q_m+\epsilon)
$$
up to factors $1+O((R+1)^2/n)$. The two exponents differ from $\mu q_k q_m$ by $o(1)$, and the upper comparison tail is still $o(1)$. Hence the factor is $\exp(\rho_k\rho_m/2)(1+o(1))$. For $B$ use one in place of both bounds on the $k$ side, giving $\exp(x_k\rho_m/2)(1+o(1))$. Division proves (1) and (2) in this range.

### 4. Smaller dimension thin

Suppose $k<n/(8\log n)$ and $m\ge k$. The case $k=1$ has no empty row. Otherwise the probability of a specified empty row among the $B$ objects is $B(n;k-1,m)/B(n;k,m)$. Dropping the column requirement can only increase it: weight $t$ proportionally to $C(n,t)(km)^t$. The probability in question is then the mean of $(1-1/k)^t$ under the additional tilt $p_m(t)$, which is nondecreasing by adding balls. The covariance of a decreasing and an increasing function is nonpositive (compare two independent copies). Thus an upper bound is
$$
\prod_{j=0}^{n-1}\frac{(k-1)m+j}{km+j}
\le \exp\left(-m\log(1+n/(km))\right)
\le \exp\left(-k\log(1+n/k^2)\right).
$$
The first inequality uses a decreasing integral bound and the second monotonicity in $m$. Even multiplied by $k$ this tends uniformly to zero: for $k\le n^{1/4}$ the exponent's magnitude is at least $(k/2)\log n$; up to $\sqrt n$ it is at least $k\log 2$; above $\sqrt n$ it is at least $n/(2k)$. Hence $M/B=1-o(1)$. Also $p_k(n)\ge1-ke^{-x_k}$, and $(x_k-\rho_k)\rho_m\le x_k^2 e^{-x_k/2}=o(1)$ since $\rho_k\ge x_k/2$ for large $x_k$. This proves (1) everywhere.

### 5. Summing over column counts

The exponential generating function $1/(2-e^z)$ gives $F_t=t!/(2L^{t+1})(1+O(c^t))$ for some $0<c<1$ by removing its nearest simple pole. In particular $F_{n-r}/F_n\le C L^r/(n)_r$ for the falling factorial $(n)_r$, and for $r\le R$ this ratio is $(L/n)^r(1+O((R+1)^2/n))$. For $k\ge n/(8\log n)$ repeat §3 with $\mu=Ln/(2k)$ and just one $q_k$ for $T$ (one for $A$). The global tail bound is now $C(e\mu)^r/r!$ since $(n)_r\ge(n/e)^r$ by the geometric mean of the largest $r$ factors. We get $T/A=p_k(n)\exp(L(\rho_k-x_k)/2)(1+o(1))$.

For all $k$, the ordinary generating function of $A(n,k)$ is $(1-z)^k/(2(1-z)^k-1)$. Its $k$ poles are $z_j=1-e^{-L/k}e^{2\pi i j/k}$, and the contribution of each for $n\ge1$ is $(1-z_j)/(2kz_j^{n+1})$. Every nonprincipal pole has $|z_j|/z_0\ge\sqrt{1+8/L^2}>1$, by $\sin(\pi/k)\ge2/k$ for $k\ge2$. Thus $A(n,k)\sim c_kd_k^n$ uniformly for $k\le n$. For thin $k\ge2$,
$$
1-T/A\le k A(n,k-1)/A(n,k)=O(k e^{-n/(2k)})=o(1),
$$
because $c_k$ is bounded above and below, and $(\log d)'(x)=L/[x^2(e^{L/x}-1)]\ge1/(2x)$ for $x\ge1$. At $k=1$ coverage is automatic. This finishes (3).

## Scope and prior work

- Munarini, Poneti and Rinaldi, [*Matrix compositions*](https://cs.uwaterloo.ca/journals/JIS/VOL12/Rinaldi/rinaldi.pdf), study both the no-zero-column and the packed counts. The latter are the columns of [A261781](https://oeis.org/A261781), by recording letter multiplicities within each sorted word. The inclusion-exclusion and column generating functions are preexisting.
- [Left to Solve](https://lefttosolve.com/p/oeis-a261781) credits @nijv, [PR 88019](https://github.com/lefttosolve2/open-math-agents/pull/88019), with a Lean-accepted fixed-column minimal recurrence and leading asymptotic, statement review pending at inspection. No new fixed-column solve is claimed. The growth-increment limit is a direct corollary of the explicit pole.
- Kotěšovec's [2015 A120733 attachment](https://oeis.org/A120733/a120733.pdf) already uses the unsigned-Stirling/ordered-Bell transform, nearest pole and exponential correction for unmarked totals. [Cameron, Prellberg and Stark](https://arxiv.org/abs/math/0511008), especially Theorem 7, treat the related **zero-one** incidence-matrix count, not the nonnegative-entry model above. The focus here is uniform relative shape and coverage estimates and the [joint marked extension](joint.md), not an exhaustive priority claim or a Lean formalization.

