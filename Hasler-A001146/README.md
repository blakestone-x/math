# A prime-order sieve for Hasler's A001146 conjecture

**Research draft. Partial result, not a solution or a novelty claim.**

Hasler conjectured that for integers $n>1$, the divisibility
$n^4-1\mid 2^n-1$ implies $n=2^{2^j}$ for some $j\ge2$.
The [original OEIS entry](https://oeis.org/A001146) and the [exact
Left to Solve statement](https://lefttosolve.com/p/OeisA1146.conjecture)
give this converse. [Sela Fried's note](https://oeis.org/A000215/a000215_1.pdf)
proves the forward implication and explicitly leaves the converse open.
Left to Solve already lists finite prime-order restrictions for the
mixed even case; those local tests are not claimed here as new.

Write
$$
 S_1=\{n>1:n-1\mid 2^n-1\},\qquad
 S_4=\{n>1:n^4-1\mid 2^n-1\}.
$$
The broader set $S_1$ is recorded as [OEIS A087965](https://oeis.org/A087965).

**Results.** Both sets have natural density zero. For every fixed odd
prime power $d=\ell^a$ and nonnegative integer $J$, let
$$
 D_{d,J}=\sum_{j=0}^{J}\ell^{-(a+2j)}.
$$
Then
$$
 \#\{n\le X:n\in S_1,\ d\nmid n\}\ll_{d,J}
       \frac{X}{(\log X)^{D_{d,J}}},\qquad
 \#\{n\le X:n\in S_4,\ d\nmid n\}\ll_{d,J}
       \frac{X}{(\log X)^{3D_{d,J}}}.
$$
In particular, off the multiples of $3$, full solutions have counting
function $O(X/(\log X)^{10/9})$ by taking $J=1$, and the same
holds with $10/9$ replaced by any fixed exponent strictly below $9/8$
by choosing $J$ larger. In any fixed progression $a_0\bmod b$,
the bounds hold with $X/b$ in place of $X$ in the numerator
and the constants allowed to depend on $b$.
These estimates do not rule out non-Fermat solutions, even infinitely
many of them.

## 1. Disjoint Frobenius families in both classes modulo four

Let $d=\ell^a$, where $\ell$ is odd and prime and $a\ge1$.
For $j\ge0$, put $r_j=\ell^{j+1}$, $K_j=\mathbb Q(\zeta_{\ell^{a+j}})$
and $L_j=K_j(\alpha_j)$, where $\alpha_j=2^{1/r_j}$.
The prime $2$ is unramified in $K_j/\mathbb Q$, so the normalized
valuation of $2$ at every prime over $2$ is $1$. Thus $T^{r_j}-2$
is Eisenstein in each corresponding completion, which gives
$[L_j:K_j]=r_j$ and total ramification at each such prime.
As $a+j\ge j+1$, $K_j$ contains the $r_j$-th roots of unity.
It follows that $L_j/\mathbb Q$ is a compositum of splitting fields
and $H_j=\operatorname{Gal}(L_j/K_j)$ is cyclic of order $r_j$.
The normal subgroup $H_j$ has $\ell-1$ elements of exact order
$\ell$, and this subset $C_j$ is conjugacy-invariant.

The intersection $L_j\cap\mathbb Q(i)$ is $\mathbb Q$. Otherwise
$\mathbb Q(i)$ would be in $L_j$; the ramification index $2$ of
$2$ in $\mathbb Q(i)$ would have to divide its odd index $r_j$
in $L_j/\mathbb Q$. The Galois group of $L_j(i)/\mathbb Q$ is
therefore the direct product of the two Galois groups.
For each sign, consider the unramified primes whose Frobenius lies in
$C_j\times\{+\}$ or $C_j\times\{-\}$, with $+$ the identity on
$\mathbb Q(i)$. The families $\mathcal P_{j,+}$ and
$\mathcal P_{j,-}$ are respectively congruent to $1$ and $3\bmod4$,
and each has prime density
$$
 \frac{\ell-1}{2r_j\,\varphi(\ell^{a+j})}
   =\frac1{2\ell^{a+2j}}.
$$

Such a prime $p$ splits completely in $K_j$, so
$p\equiv1\bmod \ell^{a+j}$. For a prime above $p$ in $L_j$,
the Frobenius ratio on $\alpha_j$ reduces to
$$
 \frac{\mathrm{Frob}_p(\alpha_j)}{\alpha_j}
   \equiv \alpha_j^{p-1}
   =2^{(p-1)/r_j}.
$$
The ratio is an $r_j$-th root of unity; reduction is injective on
these roots since $p\nmid r_j$. Therefore the ratio's order equals
the order of the displayed power of $2$ modulo $p$. If $2=g^t$
for a generator $g$ of $\mathbb F_p^\times$, that order is
$r_j/\gcd(r_j,t)$; it is exactly $\ell$ iff $\ell^j\mid t$ and
$\ell^{j+1}\nmid t$. Equivalently, $2$ is an $\ell^j$-th
power but not an $\ell^{j+1}$-th power modulo $p$.
This also proves the converse characterizing the families among
unramified primes congruent to $1\bmod\ell^{a+j}$.
The classes for different $j$ are disjoint, and for all of them
$$
 v_\ell(\operatorname{ord}_p(2))=v_\ell(p-1)-j\ge a .
$$
The companion script selects the primes by checking whether
$2^{(p-1)/r_j}$ has exact order $\ell$ modulo $p$.

Fix $J$ and put $\mathcal P_\pm=\bigcup_{j=0}^J\mathcal P_{j,\pm}$,
$\mathcal P=\mathcal P_+\cup\mathcal P_-$. We use the fixed-field
unconditional [Lagarias–Odlyzko effective Chebotarev theorem](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=5)
for each of the finitely many conjugacy-invariant unions. A fixed-field
exceptional term $O(\operatorname{Li}(y^\beta))$, if present, is
absorbed in $O(y\exp(-c\sqrt{\log y}))$ since $\beta<1$ is fixed.
Partial summation yields
$$
 \sum_{\substack{p\le y\\p\in\mathcal P_\pm}}\frac1p
   =\tfrac12 D_{d,J}\log\log y+O_{d,J}(1).
$$
Prescribed divisibility of multiplicative orders is classical;
see [Moree's primary paper](https://arxiv.org/abs/math/0407421)
for Wiertelak's more general density theorem. The contribution here
is the sieve application to these two sets of integers, with four
roots at the $+$ primes and two at the $-$ primes for the full
condition. A targeted source search did not locate these exact counting
statements; that is not a priority determination.

## 2. Local obstruction and exact finite bound

Assume $n\in S_4$ and $d\nmid n$. If $p\in\mathcal P$ divided
$n^4-1$, then $p\mid 2^n-1$ and $d\mid\operatorname{ord}_p(2)\mid n$,
a contradiction. Cyclicity of $\mathbb F_p^\times$ gives exactly
$\nu_4(p)=\gcd(4,p-1)$ forbidden residue classes. For $S_1$ the
same argument forbids just $n\equiv1\bmod p$, so $\nu_1(p)=1$.

For any finite $P\subseteq\mathcal P$, set
$$
 B=d\prod_{p\in P}p,\qquad
 R_j=(d-1)\prod_{p\in P}(p-\nu_j(p)),\quad j\in\{1,4\}.
$$
The moduli in the product are pairwise coprime and coprime to $d$.
The Chinese remainder theorem gives **exactly $R_j$ permitted residue
classes modulo $B$** for the finite system. For any integer $N\ge1$,
$$
 \#\{n\le N:n\in S_j,\ d\nmid n\}
    \le R_j\lfloor N/B\rfloor+\min(R_j,N\bmod B).
$$
On a final incomplete block, the bound is the smaller of the number of
permissible classes and the size of the block; not all the permissible
classes need occur first. There is no squarefreeness assumption.
For instance, $d=3,p=13$ gives $2^4\not\equiv1\bmod13$, and
$n\equiv\pm1,\pm5\bmod13$ is impossible when $3\nmid n$ for the
full condition.

## 3. A quantitative upper-bound sieve

For completeness use the following direct square-weight argument.
Fix $j\in\{1,4\}$, let $\nu(p)=\nu_j(p)$, and put
$g(p)=\nu(p)/p$, $w(p)=g(p)/(1-g(p))$ on $\mathcal P$.
Both are positive and $g(p)<1$: $p\equiv1\bmod d$ gives $p\ge7$.
Extend $g,w,\nu$ multiplicatively to squarefree products of
selected primes, with the value $1$ at $1$. All sieve sums below
run over those products, including $1$.
By the two reciprocal-prime estimates and $\sum_p p^{-2}<\infty$,
$$
 \prod_{\substack{p\le y\\p\in\mathcal P}}(1-g(p))^{-1}
   \asymp_{d,J}(\log y)^{\kappa_j},\qquad
 \kappa_1=D_{d,J},\quad \kappa_4=3D_{d,J}.
$$

Let $I_m(n)$ be $1$ when $n$ hits a forbidden class at every
$p\mid m$, and $0$ otherwise; $I_1=1$. Then $I_u I_v=I_{[u,v]}$.
The CRT gives $\sum_{n\le N}I_m(n)=N g(m)+O(\nu(m))$, with error
of absolute value at most $\nu(m)$. Given weights $\lambda_t$
supported on $t\le z$ with $\lambda_1=1$, the square
$(\sum_t\lambda_t I_t(n))^2$ is $1$ on survivors and nonnegative
everywhere. Expansion bounds their count by
$$
 N\sum_{u,v}\lambda_u\lambda_v g([u,v])
 +O\!\left(\sum_{u,v\le z}|\lambda_u\lambda_v|\nu([u,v])\right).
$$
For $y_m=\sum_{m\mid t}\lambda_tg(t)$, the main quadratic form is
$\sum_m y_m^2/w(m)$, by the identity
$$
 g([u,v])=g(u)g(v)\sum_{m\mid(u,v)}1/w(m).
$$
Set $G(z)=\sum_{m\le z}w(m)$ and prescribe
$y_m=\mu(m)w(m)/G(z)$ for $m\le z$, and zero otherwise.
Finite Möbius inversion gives
$$
 \lambda_t
  =\frac{\mu(t)}{G(z)}
   \prod_{p\mid t}(1+w(p))
   \sum_{\substack{k\le z/t,\ (k,t)=1}}w(k).
$$
In particular $\lambda_1=1$, and $|\lambda_t|\le1$: all products
$ks$ with $k\le z/t$, $(k,t)=1$, and $s\mid t$ are distinct
and $\le z$, so their total weight is at most $G(z)$.
The quadratic form is $1/G(z)$; the error is $O(z^4)$,
since $\nu([u,v])\le\nu(u)\nu(v)\le uv$.

Finally $G(z)\gg_{d,J}(\log z)^{\kappa_j}$. To see this, let
$y=z^\epsilon$ and normalize the Euler product for primes $p\le y$
into a probability measure on subsets with weight $w(m)$, with
$m$ the product of the chosen primes. Prime $p$ has inclusion
probability $g(p)$, so the expected $\log m$ is at most
$4\sum_{p\le y}(\log p)/p\ll\log y$, by the elementary Chebyshev
estimate and partial summation. With an absolute $\epsilon>0$
small enough, Markov's inequality puts at least half the product
weight at $m\le z$. The Euler-product lower bound gives the assertion.

Choosing $z=N^{1/8}$ yields $O_{d,J}(N/(\log N)^{\kappa_j})$
survivors. This even counts integers avoiding the selected roots
regardless of whether $d\mid n$; the sieve applies to $S_j$ under
the hypothesis $d\nmid n$. In a fixed progression $a\bmod b$,
drop the finitely many primes dividing $b$ and apply the bound
to the progression parameter. The number of forbidden classes at
each remaining prime is unchanged because multiplication by $b$
is invertible there.

For either set $S_j$, choose $J=0$; members divisible by $d$
contribute at most $X/d$, and the rest contribute $o_d(X)$.
Taking the upper density and then fixed $d=3^a$ tending to infinity
gives density zero.
No uniformity in $d$ is used.

**Replay of finite illustration:** run python3 verify_finite_sieve.py
from this directory. This script checks finite arithmetic only, not
the analytic theorem.
