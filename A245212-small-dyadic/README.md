# Krizek’s second divisor identity with a small exponent of two

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal awaiting independent review*

**Theorem.** For primes $5\le p<q<r$ and integers $2\le a\le9$, $b,c,d\ge1$, the number $n=2^a p^b q^c r^d$ satisfies $\mathrm{A245212}(n)\ne\sigma(n)$.

[Jaroslav Krizek’s conjecture](https://oeis.org/A245212) asks whether equality characterizes the powers of two. Combined with the [earlier four-prime results](../A245212-four-primes/README.md), the theorem forces any counterexample with at most four distinct prime factors to be divisible by $1024$ and coprime to three. There is no hypothesis on the sizes of the odd primes or their exponents.

The [verifier](verify.cpp) first checks a short list of rational obstructions. It then uses the resulting size bound to run an exhaustive search. A difficulty at $a=6$ is that the first bound on $q$ reaches $900{,}071{,}424$. The same rational estimates, applied to intervals of powers, discard most of this range before prime enumeration.

## 1. Bounding the first two odd primes

Write $U(m)=2m\tau(m)$ and $H(m)=\sum_{j\mid m}j\tau(j)$. With this convention the equation is $H(n)+\sigma(n)=U(n)$. For $i^e\Vert n$ put $E=e+1$ and

$$
h_i=\frac{H(i^e)}{E i^e}=\frac{i-s_i}{i-1},
\qquad s_i=\frac{\sigma(i^e)}{E i^e}=\frac{1+i^{-1}+\cdots+i^{-e}}{E}.
$$

These formulas follow by summing the two series. The second ratio decreases strictly with $e$, so the first increases. By multiplicativity of $H,\sigma$ and $m\tau(m)$ the equation becomes

$$
\prod_i h_i+\prod_i s_i=2. \tag{1}
$$

Let $A=a+1$, $B=b+1$, $C=c+1$, $D=d+1$, $P=p-1$, $Q=q-1$ and

$$
X=a2^A+1,\quad Y=2^A-1,\quad M=A2^A.
$$

These are $H,\sigma,U$ at $2^a$, with $X+Y=M$. In (1) vary the three odd $s_i$ over the unit cube. At the all-ones corner the expression equals two. Every other corner is at most $h_2 pqr/(PQ(r-1))$, with strict inequality at a corner having just one zero. The function is affine in each variable separately, so equality at an interior point forces

$$
Xpqr>MPQ(r-1).
$$

For each $2\le a\le9$ the first three primes at least $3a$ already fail this inequality, as checked in the program. Thus $p\le3a-1$.

Put $H=H(2^ap^b)$, $S=\sigma(2^ap^b)$, $U=U(2^ap^b)$ and $G=U-H$. Necessarily $G>0$ and $E=CD>S/G$, since both remaining $h_i>1$ and $s_qs_r>1/E$. The bounds $h_i<i/(i-1)$ and $(e+1)s_i<i/(i-1)$ give $U(1-1/q)^2<H+S/E$. Retaining also the terms of order $1/q$ in the two positive series yields

$$
\frac{cDH+S}{EG-S}<q<\frac{2UE}{EG-S}
\le\frac{2Uw}{wG-S},\qquad w=\max(4,1+\lfloor S/G\rfloor). \tag{2}
$$

Also $q>H/(2G)$ by $h_q\ge1+1/(2q)$.

**The unbounded tail in $b$.** The program examines each $b$ until $G\le0$, which persists by monotonicity, or the first $b_0$ with $p^{b_0}\ge2^{1600}$. In the latter case it verifies

$$
MP>Xp,\qquad 2MP/(MP-Xp)\le2ab_0<2^{30}.
$$

For all $b\ge b_0$ we have $q<2MP/(MP-Xp)$ by the corner bound and $r>q$. For the earlier $b$ the last bound in (2) has floor below $2^{30}$ in every case. This proves $q<2^{30}$ before any bound on the powers is assumed.

## 2. No intermediate equality

We include the argument behind the [geometric truncation method](../A245212-two-primes/README.md) for this family. Keep the pair at two exact. Each odd pair may be exact or **truncated**, with only $r$ also allowed to be **initial**. The initial pair is $(1,1/E)$. For the truncated pair use

$$
s_i^0=\frac{i}{E(i-1)},\qquad h_i^0=\frac{i-s_i^0}{i-1}.
$$

Set $J_i=E(i-1)-1$, $\epsilon_i=i^{-E}$. The exact coordinates are $h_i^0(1+\epsilon_i/J_i)$ and $s_i^0(1-\epsilon_i)$. Write $\lambda_i=h_i/s_i$ for the ratio at the current stage. Its truncated value is $E-1/(i-1)$, its exact value is larger and its initial value is $E$. In particular every ratio exceeds its exponent, including $\lambda_2=X/Y>a$.

Suppose (1) holds both exactly and at an earlier stage. Let $I$ be the truncated primes. Restoring an initial pair increases both products, so $I$ must be nonempty. Restoring just the truncated pairs must weakly decrease the sum, strictly if $r$ is initial. Dividing the change by the current product of the $s_i$ gives a lower bound

$$
\sum_{i\in I}\left(\frac{\prod_{j\ne i}\lambda_j}{i-1}-1\right)i^{-E_i}. \tag{3}
$$

Here $E_i$ denotes the exponent at $i$ plus one. This follows from keeping the linear terms in the positive product of $1+\epsilon_i/J_i$ and using $\prod(1-\epsilon_i)\ge1-\sum\epsilon_i$. The lower bound is strict with two or more truncated primes.

If $I=\{i\}$ with no initial prime, equality requires $H(m)=(i-1)\sigma(m)$ for $m=n/i^{E_i-1}$. Substitution gives $i\sigma(m)=U(m)$. Yet every $E_j$ with $j\ne i$ is smaller than $i$ by the ratio condition, contradicting $i\mid 2m\tau(m)$.

In every other case some $i\in I$ has $i-1>\prod_{j\ne i}\lambda_j$, so $E_j<i$ for every $j\ne i$. Set $R=\max I$. After multiplying (1) by $T=ABCD$, both products have numerator divisible by $R$ and denominator coprime to $R$. Indeed, truncated denominators divide $(j-1)^2$, exact denominators divide powers of primes outside $I$, and initial factors are integral. Both truncated numerators at $R$ contain $R$. Thus $R\mid 2T$, forcing $R\mid E_i$.

If $j\in I$ differs from $i$, its coefficient in (3) is at least $(R-1/2)/(j-1)-1$. When $i=R$ this exceeds $1/R\ge\epsilon_i/\epsilon_j$. When $i<R$, it is at least $1/(2(R-1))$ whereas

$$
\frac{\epsilon_i}{\epsilon_j}\le\frac{R^{i-1}}{i^R}<\frac1{2R}.
$$

Indeed $R^i/i^R$ decreases for real $R\ge i\ge5$ and at $R=i+2$ is at most $\exp(2)/i^2<1/2$. Thus the $j$ term outweighs the entire possible loss at $i$, a contradiction.

Only a single truncated $i$ with $r$ initial remains. If $i=p$ then $\lambda_2\lambda_q D>2a(2-1/6)>P$, impossible. Hence $i=q$, with $p$ exact, $Q>DH/S>2ab$ and $C=kq$ for some positive integer $k$. In particular $b\ge b_0$ from Section 1 is impossible here. Substituting the truncated pair at $q$ and the initial pair at $r$ gives

$$
k=\frac{QS-DH}{DQ(QG-H)},\qquad
\frac H G<Q<\frac{H+S/2}{G}. \tag{4}
$$

The interval follows from positivity of the numerator and $k\ge1$. The program checks all integer $q$ in this interval for $Q=q-1$, subject to the upper bound (2) and $q\ge p+2$, and every integer $D\ge2$ with $DH<QS$. Even allowing composite $q$ gives no integral value of (4). This proves that all eleven nonfinal stages have nonzero discrepancy.

## 3. A uniform bound for the powers

At any nonfinal stage let $L_i$ equal $1$ for an initial pair, $(i-1)^2$ for a truncated pair and $i^{E_i-1}$ for an exact pair. Use these numbers only at odd primes. After extracting $1/E_i$ from each pair, both remaining denominators divide $L_i$. Section 2 therefore gives a lower bound $1/(2^a T L_p L_q L_r)$ for the absolute discrepancy in (1).

Let $z$ be the minimum of the following entries present at this stage.

* Include $r$ if its pair is initial.
* For each truncated pair include $E_i(i-1)i^{E_i-1}$.

Every coordinate differs from its exact value by at most $2/z$. For a truncated pair this follows from the exact tails in Section 2. For the initial pair use the geometric series in $1/r$. All coordinates are at most two. Telescoping the two products gives a total error at most $128/z$. Combining the bounds gives

$$
z\le128\cdot 2^a T L_p L_q L_r. \tag{5}
$$

For a coarser version, sort $p^b,q^c,r,r^d$ in increasing order, placing $r$ first in a tie with its power. Start with $p,q$ truncated and $r$ initial. At the entry $r$ switch to truncated, and at each power switch to exact. Let $V$ be the product of processed entries with $r$ counted twice. The next entry is at most $z$, so it is bounded by $K V$ where

$$
K=128\cdot2^a T P^2 Q^2.
$$

The exponent of $K$ in successive bounds starts at one and doubles after a power, or triples after the entry $r$. The last entry is a power, hence $W=\max(p^b,q^c,r^d)\le K^{12}$. Put $\ell=\log_2 W$. As $P<2^5$, $Q<2^{30}$, $a\le9$ and $B,C,D\le\ell+1$, we have

$$
2^\ell<[2^{90}(\ell+1)^3]^{12}.
$$

This fails at $\ell=1600$ by integer comparison and the ratio of left to right increases thereafter. Consequently **all three odd powers are below $2^{1600}$**. In particular, the long tails of $b$ treated in Sections 1 and 2 are now excluded completely.

## 4. The exhaustive check

**Shortening the range for $q$.** The function `possible` tests (5) simultaneously for a whole interval $2^t\le q<2^{t+1}$. Starting at the upper bound (2), the program discards the top interval if impossible and repeats until $t<16$ or an interval survives. For every $1\le c,d\le1600/t$, it checks parity as described below, $EG>S$ and both strict bounds on $q$ from (2) against the interval endpoints. It tries every $v$ with $t\le v\le1600/d$, corresponding to $2^v\le r<2^{v+1}$.

For each of the four stages with $r$ initial and seven other nonfinal stages, it compares integer bounds for $\log_2 z$ and the logarithm of the right side of (5). Write $f(x)=\lfloor\log_2 x\rfloor$ for positive integers, $e_p=b$, $e_q=c$, $e_r=d$. For $i=p,q,r$ respectively let $u_i=f(P),t,v$. These are lower bounds for $\log_2(i-1)$ since $q,r$ are odd. The logarithms of the three powers lie between

$$
(\alpha_p,\alpha_q,\alpha_r)=(f(p^b),ct,dv),\qquad
(\beta_p,\beta_q,\beta_r)=(f(p^b)+1,c(t+1),d(v+1)),
$$

with strict upper bounds. Thus the minimum of $\alpha_i+u_i+f(E_i)$ for truncated $i$, also including $v$ when $r$ is initial, is a lower bound on $\log_2 z$. Begin the strict upper bound on the right at $1+f(128\cdot2^a T)$, then add $0$, $2(u_i+1)$ or $\beta_i$ according as each odd pair is initial, truncated or exact. If the lower bound meets or exceeds the upper bound, this combination is impossible. These tests reduce every upper bound for $q$ below $2^{22}$.

**Determining $r$.** Enumerate the remaining primes $q$ by sieve and positive $c$ with $q^c<2^{1600}$. At $m=2^ap^b q^c$ put $h=H(m)$, $s=\sigma(m)$, $u=U(m)$ and $g=u-h$. As before $g\le0$ rules out this and all larger $c$. Expanding in $1/r$ gives

$$
\Delta=Dg-s=\sum_{j=1}^d\frac{(D-j)h+s}{r^j},
\qquad \frac{dh+s}{r}\le\Delta<\frac{dh+s}{r-1}.
$$

This determines $r=\lceil(dh+s)/\Delta\rceil$. Put $D_0=\max(2,1+\lfloor s/g\rfloor)$. Since $D\ge D_0$ and $(Dh+s)/(Dg-s)$ decreases with $D$, we have

$$
r\le R_0=1+\left\lfloor\frac{D_0h+s}{D_0g-s}\right\rfloor.
$$

**Restricting $d$.** Set $l=f(q)$, $t'=1+f(R_0)$ and $m_0=\lfloor1600/l\rfloor$. Then $c,d\le m_0$ and $2^l<r<2^{t'}$. Let $k$ be the binary length of $K$ with $C,D$ replaced by $m_0+1$. Sort the binary lengths of $p^b,q^c$ increasingly. Just before a length $j$, let $F$ be $k+2t'$ plus the sum of the earlier lengths.

If $j>F$, then $r^d$ must precede this fixed power. Otherwise the coarse bound $KV$ in Section 3 makes the power strictly less than $2^F$. Applying the same bound first to $r^d$ and then to this fixed power gives $ld<F$ and $j\le F+dt'$. The program retains the slightly wider range $\lceil(j-F)/t'\rceil\le d\le\lfloor F/l\rfloor$. With both lengths added to $F$, the upper bound on $d$ always holds.

**Final tests.** At odd $i$, the sum $H(i^e)$ is odd exactly for $e\equiv0,1\pmod4$, and $\sigma(i^e)$ is odd exactly for even $e$. Since $X,Y$ are odd, the parity of the two odd-part products must match. We compute the unique candidate $r$ for each survivor and keep odd integers above $q$, including composites. The original equation modulo $r$ requires $r\mid h+s$. Finally we test the full equation by clearing $(r-1)^2$ in the local sums.

| $a$ | Fractions in (4) | Prefixes $(p,b,q)$ | Tuples $(p,b,q,c,d)$ | Odd candidates | Final tests | Equalities |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0 | 2,713 | 200,325 | 75,307 | 8,010 | 0 |
| 3 | 0 | 8,279 | 489,909 | 182,152 | 11,702 | 0 |
| 4 | 8,077 | 210,549 | 5,161,436 | 799,107 | 6,024 | 0 |
| 5 | 13 | 11,202 | 690,459 | 244,301 | 11,844 | 0 |
| 6 | 299,934 | 573,875 | 8,586,816 | 1,666,087 | 6,148 | 0 |
| 7 | 30 | 9,926 | 809,556 | 280,352 | 9,191 | 0 |
| 8 | 13 | 14,764 | 1,069,070 | 375,899 | 9,936 | 0 |
| 9 | 21 | 25,239 | 1,496,994 | 529,489 | 13,799 | 0 |
| **Total** | **308,088** | **856,547** | **18,504,565** | **4,152,694** | **76,654** | **0** |

This completes the computer-assisted proof. To reproduce the [recorded output](verification.txt), use C++17 and GMP with its C++ bindings. OpenMP is optional.

```sh
c++ -O3 -std=c++17 -fopenmp verify.cpp -lgmpxx -lgmp -o /tmp/krizek-small
OMP_NUM_THREADS=5 /tmp/krizek-small
```

The argument leaves $a\ge10$ open. At $a=10,p=11$, the first-product cutoff in $b$ lies beyond the direct search range used here, and the corner bound does not control $q$ independently of $b$. A useful next step is to replace the tail test in Section 1 with a uniform argument for $p=a+1$.
