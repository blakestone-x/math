# A stronger global bound from a union of prime-order sieves

**Research supplement.** This improves the global bound in the [uniform endpoint manuscript](uniform-endpoint.md). It does not alter the local $9/8$ result, and
does not establish Hasler's classification.

Let $S_e=\{n>1:n^e-1\mid 2^n-1\}$, for $e=1,4$.
There is an absolute $c>0$ with
$$
 \#(S_e\cap[1,X])
 \ll X\exp\!\left(-c\frac{\log\log X}{\log\log\log X}\right)
 \qquad(e=1,4)
$$
for all sufficiently large $X$, unconditionally. It suffices to
prove this for $S_1$, since $S_4\subseteq S_1$.
Write all logarithms as natural logarithms.

## 1. Uniform singleton and pair estimates

For any odd prime $\ell$, let
$$
 \mathcal Q_\ell=\{p\text{ prime}:p\equiv1\bmod\ell,\
                   2^{(p-1)/\ell}\not\equiv1\bmod p\}.
$$
Every $p\in\mathcal Q_\ell$ has $\ell\mid\operatorname{ord}_p(2)$.
If $m$ is a product of one or two distinct odd primes, set
$\mathcal Q(m)=\bigcap_{\ell\mid m}\mathcal Q_\ell$. Uniformly for
such $m$ and $y\ge3$,
$$
 \sum_{\substack{p\le y\\p\in\mathcal Q(m)}}\frac1p
   =\frac{\log\log y}{m}+O\!\left(\frac{1+\log m}{m}\right). \tag{1}
$$

Here is a proof of (1), including the uniformity needed later.
Let $K=\mathbb Q(\zeta_m)$ and
$E=K(2^{1/\ell}:\ell\mid m)$. As $2$ is unramified in $K$,
$T^\ell-2$ is Eisenstein at every prime above $2$, and
$K(2^{1/\ell})/K$ has degree $\ell$ and is cyclic since
$K$ contains the $\ell$-th roots of unity. For two distinct
primes the degrees are coprime and the cyclic extensions are linearly
disjoint over $K$ (their intersection has degree dividing both).
Thus $E/\mathbb Q$ is Galois with degree $n=m\varphi(m)$, and
$\operatorname{Gal}(E/K)$ is the direct product of these cyclic
groups. The relative Frobenius condition is nonidentity in every
factor, by the same residue-field calculation as for the local
prime-order tower. In particular the corresponding subset of the
Galois group is conjugacy-invariant: the kernels for the factor
projections are normal, since each factor field is Galois over
$\mathbb Q$. Its $\prod_{\ell\mid m}(\ell-1)=\varphi(m)$
elements give proportion $1/m$.

The degree and polynomial discriminant bounds from the endpoint
proof yield $\Delta_E^{1/n}\le m\prod_{\ell\mid m}(2\ell)\le9n$;
here the cyclotomic root discriminant is at most $m$, the radical
extensions are adjoined successively with the stated degrees, and
the relative discriminant divides the corresponding polynomial
discriminant $\pm\ell^\ell 2^{\ell-1}$. All ramified primes divide
$2m$ and none qualifies for $\mathcal Q(m)$.
For $t\ge T=\exp(C n^4)$, with $C$ large and absolute, the
[Lagarias–Odlyzko Theorem 1.3](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=5)
range $10n(\log\Delta_E)^2\le\log t$ holds.
By their Theorem 1.4, quoting Stark in the case $E/\mathbb Q$
normal, any exceptional zero from Theorem 1.3 has
$1-\beta\gg\Delta_E^{-1/n}\gg1/n$.
Indeed the exceptional range puts $\beta$ at least
$1-1/(4\log\Delta_E)$, so that the second alternative in
Theorem 1.4 must exceed $\beta$.
The one-class errors are therefore
$O(t\exp(-c_1(\log t)^{3/8}))$, since $n\le(\log t)^{1/4}$.
Summing the errors over at most $n$ classes only changes $c_1$.
The prime count is consequently $\operatorname{Li}(t)/m$ plus this
uniform error. Partial summation from $T$ yields an error $O(1/m)$
at the reciprocal-sum level; for example the error integral is
$O((\log T)^{-1})$ by exponential decay and $n\ge m$.
The missing main term up to $T$ is $O((1+\log m)/m)$ since
$n\le m^2$.

For the early reciprocal sum use $\mathcal Q(m)\subseteq\{p:p\equiv
1\bmod m\}$. Up to $m^2$ summing over all such integers gives
$O((1+\log m)/m)$. From $m^2$ to $T$,
[Montgomery–Vaughan Theorem 2](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=3)
gives $\pi(t;m,1)\ll t/(m\log t)$, since $\varphi(m)\ge4m/9$;
partial summation gives $O((1+\log m)/m)$ again.
This proves (1) uniformly, including $y<T$.

## 2. The union sieve

For large $D$, write $\mathcal B=\{\ell\text{ prime}:D/2<\ell\le D\}$
and $k=\#\mathcal B$. By the prime number theorem
$k\asymp D/\log D$, with absolute constants.
Given any subset $A\subseteq\mathcal B$ of size $|A|\ge k/2$,
let $\mathcal Q_A=\bigcup_{\ell\in A}\mathcal Q_\ell$.
The first two inclusion-exclusion terms give, using (1),
$$
 \sum_{\substack{p\le y\\p\in\mathcal Q_A}}\frac1p
 \ge\left(\sum_{\ell\in A}\frac1\ell
            -\sum_{\ell<q,\ \ell,q\in A}\frac1{\ell q}\right)
              \log\log y-O(1)
 \gg \frac{\log\log y}{\log D}-O(1).
$$
The first sum in parentheses is $\gg1/\log D$; the pair sum is
$O(1/(\log D)^2)$. The cumulative absolute error from (1) is
$O(k\log D/D+k^2\log D/D^2)=O(1)$, uniformly in $A,D,y$.

If $n\in S_1$ and no $\ell\in A$ divides $n$, it avoids
$1\bmod p$ at every $p\in\mathcal Q_A$.
Indeed hitting this class would imply
$p\mid n-1\mid 2^n-1$, and hence
$\ell\mid\operatorname{ord}_p(2)\mid n$ for some $\ell\in A$.
Use the upper-bound sieve with forbidden fraction $g(p)=1/p$
for $p\in\mathcal Q_A$, zero elsewhere. The union estimate yields
$\prod_{p\le y}(1-g(p))^{-1}\gg(\log y)^{c_2/\log D}$,
uniformly, for an absolute $c_2>0$.
The same sieve argument as in the endpoint manuscript applies:
with $w(p)=g(p)/(1-g(p))$, the squarefree sum
$G(z)=\sum_{m\le z}\mu^2(m)\prod_{p\mid m}w(p)$
contains at least half the product weight over $p\le z^\epsilon$
for an absolute small $\epsilon$, by Markov's inequality and
$\sum_{p\le y}(\log p)/p\ll\log y$.
Thus $G(z)\gg(\log z)^{c_2/\log D}$ with uniform constant.
Montgomery–Vaughan Corollary 1 with $z=\lfloor X\rfloor^{1/4}$
gives the bound $O(X\exp(-c_2\log\log X/\log D))$
for this fixed $A$, uniformly over its selection.

## 3. Count all integers, without a fixed divisibility restriction

If $n$ is divisible by at least half the primes in $\mathcal B$,
it is divisible by the product of some $\lceil k/2\rceil$ of them.
For each choice there are at most $X/(D/2)^{\lceil k/2\rceil}$
possible $n$; the at most $2^k$ choices give
$O(X\exp(-c_3D))$, with $c_3>0$ absolute.

Otherwise $n$ fails to be divisible by at least half the primes,
and some eligible set $A$ in the union sieve is missing. Taking
the union over at most $2^k$ possible sets gives
$$
 O\!\left(X\exp\!\left(O(D/\log D)
              -c_2\log\log X/\log D\right)\right).
$$
Both contributions are of the claimed size on choosing
$D=\log\log X/\log\log\log X$. In fact
$\log D\asymp\log\log\log X$, and the positive $O(D/\log D)$
term in the latter exponent is lower order than its negative term.
This completes the bound.
