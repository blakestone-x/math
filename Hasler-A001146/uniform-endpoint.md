# Uniform prime-order sieving for Hasler's conjecture

**Research follow-up draft. Analytic partial result; not a classification of solutions.**

Let $S_e=\{n>1:n^e-1\mid 2^n-1\}$ for $e=1,4$.
Hasler's [A001146 conjecture](https://oeis.org/A001146), also
[formalized on Left to Solve](https://lefttosolve.com/p/OeisA1146.conjecture),
asserts $S_4=\{2^{2^j}:j\ge2\}$. The forward inclusion follows from
[Sela Fried's note](https://oeis.org/A000215/a000215_1.pdf). The larger
set $S_1$ is [OEIS A087965](https://oeis.org/A087965).

**Theorem.** For any odd prime power $d=\ell^a$, put
$$
 \delta_d=\frac{\ell^2}{d(\ell^2-1)}.
$$
Uniformly in $d$ and $X\ge3$, with absolute implied constants,
$$
 \#\{n\le X:n\in S_1,\ d\nmid n\}\ll X(\log X)^{-\delta_d},\qquad
 \#\{n\le X:n\in S_4,\ d\nmid n\}\ll X(\log X)^{-3\delta_d}.
$$
The full-condition endpoint for $d=3$ is $9/8$. Moreover for an
absolute $c>0$, both sets satisfy the unconditional global bound
$$
 \#(S_e\cap[1,X])\ll X\exp(-c\sqrt{\log\log X}) \qquad (e=1,4).
$$
The [union-sieve supplement](global-union-sieve.md) improves the global bound further. A [finite diagnostic](verify_order_families.py) checks the underlying order-family identities, not the analytic estimates.

No part of the statement asserts that $S_4$ has no non-Fermat members.

The order-divisibility density $\delta_d$ is classical; see
[Moree's paper](https://arxiv.org/pdf/math/0407421#page=2), which
also discusses Wiertelak's fixed-$d$ counting theorem.
What is used below is a reciprocal-prime estimate **uniform in $d$**,
separately in both classes modulo $4$, and its sieve application.
The uniform range and exceptional zeros are included explicitly.
No historical priority for the application is claimed.

## 1. The prime-order fields

Fix an odd $\ell$, $a\ge1$, and $d=\ell^a$. For $j\ge0$ put
$$
 r_j=\ell^{j+1},\quad K_j=\mathbb Q(\zeta_{\ell^{a+j}}),\quad
 L_j=K_j(2^{1/r_j}),\quad E_j=L_j(i).
$$
The prime $2$ is unramified in $K_j$, so $T^{r_j}-2$ is
Eisenstein in every completion of $K_j$ above $2$.
Consequently $L_j/K_j$ has degree $r_j$, is totally ramified at
each prime above $2$, and is cyclic since $K_j$ contains the
$r_j$-th roots of unity. The Galois extension $L_j/\mathbb Q$
is a compositum of splitting fields. It meets $\mathbb Q(i)$
trivially since its ramification index at $2$ is odd, whereas that
of $\mathbb Q(i)$ at $2$ is $2$. Thus $E_j/\mathbb Q$ is
Galois with product group and degree
$$
 n_j=2(\ell-1)d\,\ell^{2j}=n_0\ell^{2j}.
$$
The absolute discriminant $\Delta_j$ satisfies the uniform bound
$$
 \Delta_j^{1/n_j}\le
      (4\ell^{a+j})(2r_j)
      =8\ell^{a+2j+1}\le6n_j .
$$
Indeed, $\mathbb Q(\zeta_{4\ell^{a+j}})$ has root discriminant at
most $4\ell^{a+j}$ by the cyclotomic discriminant formula. Adjoining
$2^{1/r_j}$ over this field has degree $r_j$, and the relative
discriminant divides the principal ideal of
$\operatorname{disc}(T^{r_j}-2)=\pm r_j^{r_j}2^{r_j-1}$.
The tower discriminant formula proves the displayed inequality.
It also shows that $E_j$ is unramified away from $2,\ell$.

Let $C_j$ be the $\ell-1$ elements of order exactly $\ell$ in
the cyclic normal subgroup $\operatorname{Gal}(L_j/K_j)$.
For either sign $\sigma$ of the action on $\mathbb Q(i)$, define
$\mathcal P_{j,\sigma}$ by the conjugacy-invariant Frobenius set
$C_j\times\{\sigma\}$ in the Galois group of $E_j$.
Its Chebotarev proportion is
$$
 \frac{\ell-1}{n_j}=\frac{1}{2d\ell^{2j}}.
$$
The primes occur in the class $1\bmod4$ for $\sigma=+$, and the
class $3\bmod4$ for $\sigma=-$.

Here is the exact prime-order interpretation. If
$p\equiv1\bmod\ell^{a+j}$, the relative Frobenius ratio on
$2^{1/r_j}$ reduces modulo a prime over $p$ to
$2^{(p-1)/r_j}$; reduction is injective on the $r_j$-th roots of
unity because $p\nmid r_j$. Write $2=g^u$ with $g$ a generator
of $\mathbb F_p^\times$ and $1\le u<p-1$, which is possible
since $2\ne1\bmod p$. The ratio has order $\ell$ iff
$v_\ell(u)=j$. In that case
$v_\ell(\operatorname{ord}_p(2))=v_\ell(p-1)-j\ge a$.
Conversely if this order valuation is at least $a$, then
$j=v_\ell(u)$ satisfies $v_\ell(p-1)\ge a+j$, putting the prime
in the corresponding Frobenius family. The unions
$\mathcal P_{d,\sigma}=\bigsqcup_{j\ge0}\mathcal P_{j,\sigma}$
therefore partition exactly the primes $p$ for which
$d\mid\operatorname{ord}_p(2)$, split by $p\bmod4$.
The two potentially ramified primes cannot qualify: $p=2$ is
excluded from multiplicative order, and $\ell\nmid\ell-1$.

## 2. Uniform truncation and the exceptional-zero term

Let $v=\log t$ and $U=v^{1/4}$; assume
$t\ge T_d=\exp(C n_0^4)$ with one large absolute $C$.
Let $J$ be the largest integer $j\ge0$ with $n_j\le U$.
For each $j\le J$,
$$
 10n_j(\log\Delta_j)^2\le10U^3(\log(6U))^2\le v
$$
once $C$ is large enough. This is the unconditional range of
[Lagarias–Odlyzko, Theorem 1.3](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=5).
For a single conjugacy class, the bound there is the sum of a
possible exceptional term, at most $\operatorname{Li}(t^\beta)$,
and $O(t\exp(-c_1\sqrt{\log t/n_j}))$, with absolute constants.
The exceptional zero, if present, has
$\beta\ge1-1/(4\log\Delta_j)$. It is important that
$E_j/\mathbb Q$ is normal: in exactly this case
Lagarias–Odlyzko's Theorem 1.4, quoting Stark's bound, gives
$$
 \beta<\max\{1-1/(4\log\Delta_j),\
                1-1/(c_2\Delta_j^{1/n_j})\}.
$$
The first alternative is at most $\beta$; hence the second
must exceed $\beta$. It follows that $1-\beta\gg 1/n_j$,
with an absolute constant, by the root-discriminant bound.
Thus the exceptional term is $O(t\exp(-c_3v^{3/4}))$.
The other Chebotarev term is $O(t\exp(-c_1v^{3/8}))$.
A union here uses at most $\ell-1$ conjugacy classes. Summing
over $j\le J$ uses at most $U^2$ classes, which only changes the
absolute exponential constant. This proves a uniform truncated count
$$
 \sum_{j\le J}\#(\mathcal P_{j,\sigma}\cap[1,t])
  =\operatorname{Li}(t)\sum_{j\le J}\frac1{2d\ell^{2j}}
    +O(t\exp(-c_4v^{3/8})).
$$

For $j>J$, all primes in the corresponding sets lie in the **one**
progression $1\bmod M$, $M=d\ell^{J+1}$. Since
$n_J\le U<n_{J+1}$, and since $n_0\le U$,
$$
 \sqrt{\frac{dU}{2(\ell-1)}}<M
 \le\ell\sqrt{\frac{dU}{2(\ell-1)}}
 \le\frac{\ell U}{2(\ell-1)}\le U .
$$
Apply [Montgomery–Vaughan, Theorem 2](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=3):
$\pi(t;M,1)\le 2t/(\varphi(M)\log(t/M))$
for $t>M$, as here. Since $\varphi(M)\ge2M/3$ and
$\log(t/M)\gg v$, the tail count is
$O(\sqrt{\ell/d}\,t/v^{1+1/8})$, uniformly.
Also,
$$
 \sum_{j>J}(2d\ell^{2j})^{-1}\ll \ell/U
    \ll \sqrt{\ell/d}/\sqrt U,
$$
where the second inequality uses $2(\ell-1)d\le U$.
The resulting two-sided prime estimate is
$$
 \pi_{d,\sigma}(t)=\frac{\delta_d}{2}\operatorname{Li}(t)
   +O\!\left(\sqrt{\ell/d}\frac{t}{(\log t)^{1+1/8}}
        +t\exp(-c_4(\log t)^{3/8})\right)
    \quad (t\ge T_d).
$$

## 3. A uniform reciprocal-prime estimate

Partial summation from $T_d$ to $y$ gives the corresponding
reciprocal sum with main term
$(\delta_d/2)(\log\log y-\log\log T_d)$. Both the error integral
and its boundary terms are $O(1/d)$. For the power-saving term
this uses
$\sqrt{\ell/d}(\log T_d)^{-1/8}\ll
\sqrt{\ell/d}/\sqrt{n_0}\ll 1/d$; the exponential term is smaller.
The missing main term up to $T_d$ is $O((1+\log d)/d)$
because $\ell\le d$, so $\log\log T_d=O(1+\log d)$.

The reciprocal sum of all primes $p\le T_d$ congruent to
$1\bmod d$ has this same bound. For $p\le d^2$, it is at most
$\sum_{1\le k\le d}1/(1+dk)\ll(1+\log d)/d$.
For $d^2<p\le T_d$, Brun–Titchmarsh gives
$\pi(t;d,1)\ll t/(d\log t)$ at $t\ge d^2$; partial summation
gives $O((1+\log d)/d)$. This also covers $3\le y<T_d$,
for which the claimed main term is of that size. We obtain
$$
 \sum_{\substack{p\le y\\p\in\mathcal P_{d,\sigma}}}\frac1p
   =\frac{\delta_d}{2}\log\log y+O((1+\log d)/d)
       \qquad (y\ge3),
$$
with an absolute constant.

## 4. Sieve and global consequence

If $n\in S_e$ and $d\nmid n$, then $n^e\not\equiv1\bmod p$
for every $p$ in $\mathcal P_d=\mathcal P_{d,+}\cup\mathcal P_{d,-}$.
Otherwise $\operatorname{ord}_p(2)\mid n$, a contradiction.
The number of disallowed residues $\nu_e(p)$ is $1$ for $e=1$,
and is $4$ or $2$ for $e=4$, according to the sign $+$ or $-$.
Since $p\ge7$ in these families, $\nu_e(p)<p$.
Use $g(p)=\nu_e(p)/p$ at selected primes, and $g(p)=0$ elsewhere.
The preceding reciprocal estimate and $\sum_p p^{-2}<\infty$ give
uniformly, with $\kappa_1=\delta_d,\ \kappa_4=3\delta_d$,
$$
 \prod_{p\le y}(1-g(p))^{-1}\asymp(\log y)^{\kappa_e}.
$$
Indeed the logarithm of the left side is
$\sum_{p\le y}g(p)+O(1)=\kappa_e\log\log y+O(1)$ with absolute
error, since $\nu_e(p)\le4,\ p\ge7$.

To see that the sieve constants are absolute too, put
$w(p)=g(p)/(1-g(p))$ and $G(z)=\sum_{m\le z}\mu^2(m)\prod_{p\mid m}w(p)$.
Normalize the Euler product for primes $p\le z^\epsilon$ into a
probability distribution on selected squarefree products $m$.
The inclusion probability for $p$ is $g(p)$; hence
$\mathbb E\log m\le4\sum_{p\le z^\epsilon}(\log p)/p
\ll \epsilon\log z$ by the elementary Chebyshev estimate.
An absolute $\epsilon>0$ small enough gives by Markov's inequality
at least half of the total product weight on $m\le z$.
Thus $G(z)\gg(\log z)^{\kappa_e}$ with an absolute constant
($\kappa_e\le 9/8$). Apply
[Montgomery–Vaughan, Corollary 1](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=2)
to the survivor set in $[1,N]$, $N=\lfloor X\rfloor$.
The number of unoccupied residues at each prime is at least $\nu_e(p)$;
monotonicity in these quantities permits using the given $\nu_e(p)$.
The corollary bounds the size by the reciprocal of a sieve sum,
which is at least $G(z)/(N+\tfrac32 z^2)$.
Choosing $z=N^{1/4}$ proves the claimed local bound with absolute
constants; the bounded initial values of $X$ can be absorbed into
the constants.

For the global bound, let $B=\sqrt{\log\log X}$ for sufficiently
large $X$, and use the estimate for all odd primes $d\le B$.
If all such primes divide $n$, their product divides $n$.
Chebyshev's lower estimate for the prime Chebyshev function shows
that this product is $\ge \exp(c_5 B)$, with an absolute $c_5>0$.
That case contributes at most $X\exp(-c_5B)$.
Otherwise at least one such $d$ does not divide $n$.
Since both exponents $\kappa_e$ are $\ge1/d$, the union bound
over all such $d$ gives at most
$O(BX\exp(-\log\log X/B))$. The factor $B$ is absorbed by
reducing the positive constant in the exponential. This proves the
global bound for both $S_1$ and $S_4$.
