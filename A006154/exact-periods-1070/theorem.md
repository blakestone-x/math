# Exact eventual periods of A006154 at all moduli

Let $a(n)$ count ordered partitions of an $n$-element labeled set into odd-sized blocks, with $a(0)=1$ ([OEIS A006154](https://oeis.org/A006154)). In [batch 1067](https://github.com/blakestone-x/math/blob/413b88d2ded85f4cae84e4379fcae02cf2f4541a/A006154/modular-periodicity-1067/theorem.md) we proved Bala's eventual periodicity conjecture, with exact least periods at powers of 2 and upper bounds at odd prime powers. Here the odd-prime bounds are shown to be sharp.

**Theorem.** For every odd prime $p$ and $e\ge1$, the least eventual period modulo $p^e$ is $p^{e-1}(p-1)$. Therefore for $m=2^b\prod_i p_i^{e_i}$ the least eventual period is the least common multiple of $2^b$ and all $p_i^{e_i-1}(p_i-1)$, with empty least common multiple 1. In particular this is a period classification, not a result on the exact transient length at odd prime powers.

## Laurent moments

Write $Z(y)=(y-y^{-1})/2$. If $T(n,k)$ is the ordered count at precisely $k$ blocks, the signed-power formula in [A196776](https://oeis.org/A196776) writes $T(n,k)$ as the moment of $Z(y)^k$, sending each monomial $y^j$ to $j^n$. Also $k!\mid T(n,k)$. Thus to find $a(n)$ modulo $p^e$, sum the Laurent moments of $Z^k$ for $0\le k<K$, with $p^e\mid K!$. This is valid over integers with 2 inverted and $K$ can be arbitrarily large. The factorial divisibility is of the moments, not of the individual Laurent coefficients.

Work over $\mathbb F_p$, and let $t=y^p$. For modulo $p$ moments, reduce modulo $t-1$. For the first change in a putative shortened period modulo $p^e$, we will reduce modulo $(t-1)^2$. In the thickened ring, $Z^p=(t-t^{-1})/2$ is divisible by $t-1$, so $Z^{2p}=0$. In both rings the relevant truncated sum equals
$$
F(y)=\frac1{1-Z(y)}.
$$
Write $F(y)=\sum_{a=0}^{p-1} y^a(C_a+D_a(t-1))$ in the thickened ring. Coefficients are unique because the quotient has basis $y^0,\ldots,y^{2p-1}$ and $y$ is invertible.

Here are the needed coefficients. In $\mathbb F_{p^2}$ write $r=1+\sqrt2$ and $s=1-\sqrt2$, so $r+s=2$, $rs=-1$, and Frobenius either fixes or exchanges them. They are distinct and neither equals 1. By partial fractions and $(y-r)(\sum_{a=0}^{p-1} y^a r^{p-1-a})=t-r^p$, the coefficient of $y^a$ in the free $t$-basis is
$$
f_a(t)=\frac2{r-s}\left(\frac{s^{p-a}}{t-s^p}-\frac{r^{p-a}}{t-r^p}\right).
$$
Then $C_a=f_a(1)$ and $D_a=f_a'(1)$. The denominators at 1 are nonzero, opposite to each other, and both their squares are 2. In particular $C_a=0$ exactly when $r^{p-a}+s^{p-a}=0$.

## Least period modulo p

For $n\ge1$, $a(n)=\sum_{a=1}^{p-1} C_a a^n$ modulo $p$. For any $1\le a<p$, $C_a$ and $C_{p-a}$ cannot both vanish: otherwise $(r/s)^{p-a}=(r/s)^a=-1$, giving $(r/s)^p=1$ and then $r=s$ in characteristic $p$. Also $C_{p-1}\ne0$ by $r+s=2$.

The least period of these moments is the least common multiple of the orders of $a\in\mathbb F_p^\times$ with $C_a\ne0$. Indeed a period $P$ forces all coefficients $C_a(a^P-1)$ to vanish by the invertible Vandermonde matrix on the distinct nonzero residues, using any $p-1$ consecutive sufficiently large exponents. If $g$ generates $\mathbb F_p^\times$, at least one of $g,-g$ is in the support. The support also contains $-1$, so the subgroup it generates contains $g$ in either case. Thus the least period is $p-1$.

## The p-power factor cannot drop

For $e\ge2$ set $P=(p-1)p^{e-2}$. For $n\ge e$, the unit-base increment satisfies
$$
j^{n+P}-j^n\equiv p^{e-1}j^n q_p(j)\pmod{p^e},
\qquad q_p(j)=(j^{p-1}-1)/p.
$$
This follows by binomial expansion, or lifting $1+p q_p(j)$ through $e-2$ successive $p$th powers. Nonunit bases contribute zero. Hence the period increment divided by $p^{e-1}$, modulo $p$, is the Laurent linear functional with monomial value $j^n q_p(j)$ at units, zero elsewhere. As $j$ changes to $j+p$ in one residue class, $q_p(j)$ changes by $-j^{-1}$ modulo $p$, so the second difference under shift by $p$ is zero. The functional therefore annihilates the Laurent ideal $(t-1)^2$. Taking $K\ge2p$ in the factorial truncation, we may evaluate it on $F$ in the thickened ring. The resulting increment is
$$
\sum_{a=1}^{p-1} a^n\bigl(C_a q_p(a)-D_a/a\bigr)\pmod p.
$$
The coefficient at a residue can alternatively be evaluated with any integer representative of that residue, adjusting the basis accordingly.

If Frobenius interchanges the roots, at $a=1$ the formula for $f_1$ gives $D_1=(r^{p-1}-s^{p-1})/(r-s)=2$, using $r^p=s$, $s^p=r$ and $rs=-1$. Since $q_p(1)=0$, its increment coefficient is $-2\ne0$.

If Frobenius fixes the roots, use the representative $-1$ instead of $p-1$. Its basis coefficient is $t f_{p-1}(t)$, because $y^{p-1}=t y^{-1}$. Its derivative at $t=1$ equals $(r r^p-s s^p)/(r-s)=r+s=2$. Since $q_p(-1)=0$, its increment coefficient is $2\ne0$. Both cases work for every odd prime, including 3.

By Vandermonde again, at least one moment in every block of $p-1$ consecutive $n\ge e$ has nonzero increment. Thus $P$ is not an eventual period. The least eventual period divides the known $p^{e-1}(p-1)$ period and is a multiple of $p-1$ by reduction modulo $p$. Any proper such divisor divides $P$ and would make $P$ an eventual period, contradiction.

The least common multiple assertion now follows from the Chinese remainder theorem, the exact 2-power period in batch 1067, and the fact that every eventual period of a sequence is a multiple of its least eventual period (use the difference of two periods on a common tail). No assumptions about density or exceptional primes are needed.

## Verification and provenance

The independent Python checker implements the Laurent quotient by cyclic multiplication rather than the quadratic-root formula. It compares first moment increments modulo $p^2$ with a direct factorial-truncated signed-power computation and checks the initial values independently from the first-block recurrence. Run `python3 verify.py`. These finite checks support, but do not replace, the all-prime proof. The prior conjecture and signed-power formulas are credited in batch 1067; a targeted check did not find this earlier least-period theorem, which is not a priority claim.
