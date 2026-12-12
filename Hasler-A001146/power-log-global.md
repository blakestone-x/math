# Global power-log bounds for Hasler's divisor test

**Research draft.** This gives global upper bounds for two
divisibility sets. It does not prove that the mixed even cases of
Hasler's conjecture are impossible.

Let $S_e=\{n>1:n^e-1\mid 2^n-1\}$, for $e=1,4$.
These are the [broader OEIS test A087965](https://oeis.org/A087965)
and the integers in the
[exact Hasler converse](https://lefttosolve.com/p/OeisA1146.conjecture),
respectively. The following bounds are unconditional:
$$
 \#(S_1\cap[1,X])\ll_\eta \frac{X}{(\log X)^\eta}
   \quad(0<\eta<1/4),\qquad
 \#(S_4\cap[1,X])\ll_\eta \frac{X}{(\log X)^\eta}
   \quad(0<\eta<3/4).
$$
The inequalities on the exponents are strict. This sharpens the global bound from the [union-sieve supplement](global-union-sieve.md), without changing the [9/8 result off multiples of three](uniform-endpoint.md). No novelty or priority
claim is made for these bounds.

## 1. Uniform Frobenius estimates for a bounded number of order tests

For an odd prime $\ell$, let
$$
 \mathcal Q_\ell=\{p\text{ prime}:p\equiv1\bmod\ell,\
          2^{(p-1)/\ell}\not\equiv1\bmod p\}.
$$
For $p\in\mathcal Q_\ell$, $\ell\mid\operatorname{ord}_p(2)$.
Fix $R\ge2$. For a squarefree odd product $m>1$ of at most
$R$ primes, put $\mathcal Q(m)=\bigcap_{\ell\mid m}\mathcal Q_\ell$.
For both classes $\sigma=1,3\bmod4$, and all $y\ge3$,
$$
 \sum_{\substack{p\le y,\ p\in\mathcal Q(m)\\p\equiv \sigma\bmod4}}\frac1p
   =\frac{\log\log y}{2m}+O_R\!\left(\frac{1+\log m}{m}\right). \tag{1}
$$

For proof, let $K=\mathbb Q(\zeta_m)$,
$F=K(2^{1/\ell}:\ell\mid m)$ and $E=F(i)$.
At every prime of $K$ above $2$, $T^\ell-2$ is Eisenstein
because $2$ is unramified in $K$. Thus $K(2^{1/\ell})/K$ is
cyclic of degree $\ell$. These cyclic extensions are linearly
disjoint as a family since the degrees are distinct primes:
when adjoining another factor, its degree is coprime to the
degree of the preceding compositum. Therefore
$\operatorname{Gal}(F/K)=\prod_{\ell\mid m} C_\ell$.
The fields $F$ and $K(2^{1/\ell})$ are all Galois over $\mathbb Q$.
The ramification index at $2$ in $F/\mathbb Q$ is odd (it divides
$[F:K]=m$ since $2$ was unramified in $K$), so $F$ meets
$\mathbb Q(i)$ trivially. Thus $E/\mathbb Q$ is Galois
with degree $n=2m\varphi(m)$ and product group for this latter
compositum.

The desired Frobenius set is nonidentity in each of the cyclic
factors of $\operatorname{Gal}(F/K)$, together with one prescribed
action on $i$. It is conjugacy-invariant, since each kernel for
a cyclic factor is normal in $\operatorname{Gal}(F/\mathbb Q)$.
If $p\equiv1\bmod m$, the ratio on $2^{1/\ell}$ reduces to
$2^{(p-1)/\ell}$ modulo a prime over $p$; reduction preserves
the $\ell$-th roots of unity. This verifies that the relevant
primes are exactly those on the left of (1). No ramified prime
can qualify, since ramification is only at primes dividing $2m$.
The subset has $\prod_{\ell\mid m}(\ell-1)=\varphi(m)$ elements
and hence proportion $1/(2m)$.

For clarity the uniform analytic details are as follows.
The cyclotomic field $\mathbb Q(\zeta_{4m})$ has root
discriminant at most $4m$, and adjoining the radicals successively
of degree $\ell$ multiplies the root-discriminant bound by at most
$2\ell$ each time, by the relative polynomial discriminant
$\pm\ell^\ell 2^{\ell-1}$. Thus $\Delta_E^{1/n}\ll_R n$.
For $t\ge T=\exp(C_R n^4)$, with $C_R$ sufficiently large,
$n\le(\log t)^{1/4}$ and
$10n(\log\Delta_E)^2\le\log t$.
In this range
[Lagarias–Odlyzko Theorem 1.3](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=5)
applies. Their Theorem 1.4 quoting Stark, in the case $E/\mathbb Q$
normal, bounds any exceptional zero of Theorem 1.3 by
$1-\beta\gg\Delta_E^{-1/n}\gg_R1/n$. More explicitly, the
exceptional zero is $\beta\ge1-1/(4\log\Delta_E)$; the first
alternative in the maximum of Theorem 1.4 is precisely
$1-1/(4\log\Delta_E)$, so its second alternative must exceed
$\beta$. Thus the exceptional term is absorbed by the exponential
Chebotarev error $O_R(t\exp(-c_R(\log t)^{3/8}))$.
Even summing over up to $n$ conjugacy classes keeps this form of
error, with a smaller $c_R>0$. Consequently the prime count for
$t\ge T$ is $\operatorname{Li}(t)/(2m)$ plus this uniform error.

Partial summation from $T$ gives $O_R(1/m)$ for the integral
and boundary errors, by exponential decay and $n\ge m$.
The missing main term below $T$ is $O_R((1+\log m)/m)$
since $n\le2m^2$. The actual reciprocal sum below $T$ has the
same bound: all these primes are $1\bmod m$; up to $m^2$ sum
over the entire progression, and above $m^2$ apply
[Montgomery–Vaughan Theorem 2](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=3)
to get $\pi(t;m,1)\ll_R t/(m\log t)$ using
$\varphi(m)\gg_R m$, then use partial summation. This also
covers $y<T$ and proves (1) in full.

## 2. The residue obstruction for a union of order tests

If $n\in S_e$ and $\ell\nmid n$, then $n^e\not\equiv1\bmod p$
for every $p\in\mathcal Q_\ell$: otherwise
$p\mid 2^n-1$ would give
$\ell\mid\operatorname{ord}_p(2)\mid n$.
Thus for any set $A$ of primes not dividing $n$, the union
$\bigcup_{\ell\in A}\mathcal Q_\ell$ supplies forbidden classes.
The number $\nu_e(p)$ of these classes at a selected prime is
$1$ for $e=1$ and $4$ or $2$ for $e=4$, according to
$p\equiv1$ or $3\bmod4$. Let $b_1=1$ and $b_4=3$.
For a squarefree product $m$ of at most $R$ primes, (1) gives
$$
 \sum_{\substack{p\le y\\p\in\mathcal Q(m)}}\frac{\nu_e(p)}p
 = \frac{b_e\log\log y}{m}
   +O_R\!\left(\frac{1+\log m}{m}\right). \tag{2}
$$

Put $L=\log\log X$, write
$\mathcal B=\{\ell\text{ prime}:L\le\ell\le L^2\}$,
and fix a positive real constant $h$.
Let $K_0=\lfloor h L/\log L\rfloor$. Suppose $A$ is obtained
from $\mathcal B$ by deleting at most $K_0$ primes.
By the prime reciprocal Mertens theorem,
$\sum_{\ell\in\mathcal B}1/\ell=\log 2+o(1)$; the deletion
cost is at most $K_0/L=o(1)$.
In particular $s_A=\sum_{\ell\in A}1/\ell=\log 2+o(1)$,
uniformly for such $A$.

Take $R$ even. Weighted Bonferroni (the first $R$
inclusion-exclusion terms, with nonnegative weights $\nu_e(p)/p$)
and (2) bound the reciprocal weight of the union below by
$$
 b_e\log\log y\sum_{j=1}^R(-1)^{j+1}E_j(A)-O_R(\log L), \tag{3}
$$
where $E_j(A)$ is the $j$-th elementary symmetric sum of
the numbers $1/\ell$, $\ell\in A$.
The stated error holds since each $\log m\le2R\log L$
and $\sum_{j=1}^R E_j(A)\le\sum_{j=1}^R s_A^j/j!\ll_R1$.
The repeated-index terms when expanding $s_A^j$ have total
$O_R(\sum_{\ell\in A}1/\ell^2)=O_R(1/L)$ because $s_A$
is bounded. Hence $E_j(A)=s_A^j/j!+O_R(1/L)$ for $j\ge2$;
there is equality at $j=1$.
The main coefficient in (3) approaches
$b_e\sum_{j=1}^R(-1)^{j+1}(\log 2)^j/j!$,
which approaches $b_e(1-e^{-\log 2})=b_e/2$ as even $R$
increases. No growing tower of intersections is needed:
$R$ will be fixed depending on the desired exponent.

## 3. Count the possible divisor masks

Fix a requested $0<\eta<b_e/4$, choose
$h=b_e/4$, and choose $h+\eta<\gamma<b_e/2$.
Take $R$ even and sufficiently large in (3) that its
limiting main coefficient exceeds $\gamma$.
For a set $A$ as above, put $g(p)=\nu_e(p)/p$ for
$p\in\bigcup_{\ell\in A}\mathcal Q_\ell$, zero otherwise.
For any $y$ with $\log\log y=L+O(1)$, (3) then gives
$\sum_{p\le y}g(p)\ge\gamma L$ for all sufficiently large $X$,
uniformly over $A$. The error is $O_R(\log L)=o(L)$ in (3),
including the early Brun–Titchmarsh contributions in (1);
both congruence signs were accounted for separately in (2).

For the corresponding upper-bound sieve set
$w(p)=g(p)/(1-g(p))$ and
$G(z)=\sum_{m\le z}\mu^2(m)\prod_{p\mid m}w(p)$.
Here $g(p)<1$ since selected $p\ge7$.
Let $N=\lfloor X\rfloor$, $z=N^{1/4}$.
An absolute small $\epsilon_0>0$ gives
$$
 G(z)\ge \tfrac12\prod_{p\le z^{\epsilon_0}}(1-g(p))^{-1}.
$$
Indeed, normalize the product as a distribution on squarefree
products $m$; a prime is included with probability $g(p)$.
The expectation of $\log m$ is
$\sum_{p\le z^{\epsilon_0}}g(p)\log p
 \le4\sum_{p\le z^{\epsilon_0}}(\log p)/p\ll\epsilon_0\log z$,
so Markov's inequality puts at least half the weight at $m\le z$.
Since $-\log(1-g)\ge g$, this gives $G(z)\gg \exp(\gamma L)$.
By
[Montgomery–Vaughan Corollary 1](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=2),
the survivor count in $[1,N]$ is at most
$(N+\tfrac32 z^2)/G(z)\ll X\exp(-\gamma L)$.
The corollary allows using the prescribed forbidden classes by
monotonicity in the number of unoccupied residues at each prime.
This bound is uniform over the choice of $A$.

Now split the integers $n\le X$ into two cases.

* If at least $K_0$ primes from $\mathcal B$ divide $n$,
  then $n$ is a multiple of the product of some $K_0$ of them.
  The total count is at most
  $$
    X\sum_{\substack{B\subseteq\mathcal B\\|B|=K_0}}
                       \prod_{\ell\in B}\ell^{-1}
     \le X\frac{(\sum_{\ell\in\mathcal B}1/\ell)^{K_0}}{K_0!}
     = X\exp(-(h+o(1))L).
  $$
  In detail, Stirling gives $\log K_0!=K_0\log K_0+O(K_0)$, and
  $\log K_0=\log L-\log\log L+O_h(1)$. Thus
  $\log K_0!=hL+O_h(L\log\log L/\log L)$, while the logarithm
  of the numerator is $O(K_0)$.
* Otherwise let $A$ consist of the band primes **not** dividing
  $n$, so fewer than $K_0$ primes are deleted from $\mathcal B$.
  The prime number theorem gives $K_0<k/2$ eventually, where
  $k=\#\mathcal B\le L^2$. Hence the number of distinct deletion
  masks is at most
  $$
    \sum_{j\le K_0}\binom{k}{j}
       \le (K_0+1)\binom{k}{K_0}
       \le (K_0+1)(\mathrm e k/K_0)^{K_0}.
  $$
  In particular its logarithm is at most
  $hL+O_h(L\log\log L/\log L)$, since
  $\log(\mathrm e k/K_0)\le\log L+\log\log L+O_h(1)$.
  For each mask, the union sieve bounds the corresponding members
  of $S_e$ by $O(X\exp(-\gamma L))$.
  Summing over masks gives $O(X\exp(-(\gamma-h+o(1))L))$.

Both $h$ and $\gamma-h$ exceed $\eta$.
Thus the total is $O_\eta(X\exp(-\eta L))
 = O_\eta(X/(\log X)^\eta)$, as claimed.
