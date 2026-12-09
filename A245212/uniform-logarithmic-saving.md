# A245212: every logarithmic saving below one

Let $U(n)=n\tau(n)$, $H(n)=\sum_{d\mid n}d\tau(d)$, and $\sigma(n)=\sum_{d\mid n}d$, where $\tau(n)$ counts positive divisors. This strengthens the [earlier quantitative estimate](quantitative-simultaneous-witnesses.md) for [Krizek's second divisor-moment identity](https://oeis.org/A245212). It is independent of the exact fixed-exponent work. The [companion largest-prime theorem](largest-prime-decomposition.md) gives a stronger fixed-coefficient asymptotic; the point of this proof is that its constants are uniform in $B,C$.

**Theorem.** For each fixed $0<\eta<1$ and fixed integers $A,B,C$ with $A\ne0$,
$$
\#\{n\le X:\ A U(n)=B H(n)+C\sigma(n)\}
 \ll_{A,\eta} \frac{X}{(\log X)^\eta}.
$$
In particular this estimates all equalities for $(A,B,C)=(2,1,1)$, including the powers of two; it does not rule out individual counterexamples. The exponent range is nearly optimal over these fixed-coefficient identities in general, since for $B=2A$, $C=-2A$ every prime is an equality.

## 1. Fixed valuation witnesses and their joint weight

Choose a fixed finite set $Q$ of odd primes. For sufficiently large $X$, put
$$
L=\log\log X,\qquad y=(\log X)^2,\qquad
k=2\lceil 10L\rceil,\qquad z=X^{1/(10k)}.
$$
The primes $y<p\le z$ occur only to the first power for all but
$\sum_{p>y}\lfloor X/p^2\rfloor=O(X/y)$ integers $n\le X$. At such a prime divisor, the local factors are $H(p)=1+2p$ and $\sigma(p)=1+p$. These functions and $U$ are multiplicative.

For each $\ell\in Q$, on any equality we have
$$
\min(v_\ell(H(n)),v_\ell(\sigma(n)))\le v_\ell(U(n))+v_\ell(A);
$$
this follows from divisibility of the right-hand side, including when $B$ or $C$ is zero or divisible by $\ell$. Choose a function $F_\ell\in\{H,\sigma\}$ attaining this smaller valuation. There are only $2^{|Q|}$ choices in total. For each fixed choice define
$$
d_p=\#\{\ell\in Q:\ell\mid F_\ell(p)\},\qquad
S(n)=\sum_{y<p\le z,\;p\mid n}d_p,\qquad a_p=1-2^{-d_p}.
$$
Outside the prime-square exception, an equality with this choice satisfies
$$
S(n)\le \sum_{\ell\in Q}v_\ell(U(n))+\sum_{\ell\in Q}v_\ell(A).
$$
Thus it is enough to bound the weighted sum $\sum_{n\le X} f(n)2^{-S(n)}$, with $f(n)=2^{\sum_{\ell\in Q}v_\ell(U(n))}$. Each relevant equality contributes at least $2^{-\sum_{\ell\in Q}v_\ell(A)}$.

The hit condition for each $\ell$ is exactly one reduced residue class, $-2^{-1}$ or $-1$ modulo $\ell$ according to the chosen function. Under the uniform law on reduced classes modulo $M=\prod_{\ell\in Q}\ell$, these hits are independent by the Chinese remainder theorem. Their probabilities are $1/(\ell-1)$. In particular, the average of $a_p$ over these classes is
$$
 c_Q=1-\prod_{\ell\in Q}\left(1-\frac{1}{2(\ell-1)}\right).
$$
By [Mertens' theorem for fixed arithmetic progressions](https://people.math.carleton.ca/~williams/papers/pdf/057.pdf), since $M$ is fixed and $\log\log z-\log\log y=L-\log(10k)-\log(2L)$, this gives
$$
 \lambda=\sum_{y<p\le z}\frac{a_p}{p}
           =c_Q L+O_Q(\log L).
$$
The leading constant is the same for every choice of the $F_\ell$.

## 2. Uniform weighted sieve for the inner sum

For any real $Y\ge1$ use
$$
 2^{-S(m)}=\prod_{y<p\le z}(1-a_p1_{p\mid m}).
$$
Even Bonferroni, obtained by independently thinning each prime event with probability $a_p$, gives an upper bound by the degree-$k$ alternating expansion. Summing over $m\le Y$ and replacing $\lfloor Y/d\rfloor$ by $Y/d$ in each squarefree divisibility count costs at most $(k+1)z^k$: at each order $j$ all subset products are distinct integers at most $z^j$, and each weight is at most one. The even-truncated reciprocal sum is at most
$$
 \prod_p(1-a_p/p)+\frac{\lambda^{k+1}}{(k+1)!}
 \le e^{-\lambda}+\frac{\lambda^{k+1}}{(k+1)!}.
$$
Indeed the difference from the product is at most the next elementary symmetric sum, by consecutive Bonferroni inequalities. For fixed nonempty $Q$, eventually $\lambda\le L$ and $k\ge20L$, so the factorial term is at most $(e/20)^{k+1}=o(e^{-\lambda})$. Consequently, uniformly in $Y$,
$$
\sum_{m\le Y}2^{-S(m)}\ll Y e^{-\lambda}+(k+1)X^{1/10}.
$$

## 3. Majorize the multiplicative tilt

At a prime power $p^e$, $U(p^e)=p^e(e+1)$. If $p\notin Q$, then $f(p)=1$ and $f(p^e)\le e+1$, because $2^{\sum_{\ell\in Q}v_\ell(e+1)}\le\prod_{\ell\in Q}\ell^{v_\ell(e+1)}\le e+1$. At $p\in Q$, we have $f(p^e)\le2^e(e+1)$. Define a nonnegative multiplicative $w$ by $w(1)=1$, $w(p)=0$ for $p\notin Q$, and $w(p^e)=f(p^e)$ for every other prime power. Locally, and hence globally, $f(n)\le\sum_{d\mid n}w(d)$.

Take $\alpha=1/4$. Then
$$
\sum_d \frac{w(d)}{d^{1-\alpha}}
 =\prod_p\left(1+\sum_{e\ge1}\frac{w(p^e)}{p^{e(1-\alpha)}}\right)<\infty:
$$
away from the finite set $Q$ the factors are $1+O(p^{-3/2})$, and within $Q$ the geometric ratio $2/p^{3/4}$ is less than one since $p\ge3$.

Since $S(dm)\ge S(m)$, the tilted sum is at most $\sum_{d\le X}w(d)\sum_{m\le X/d}2^{-S(m)}$. For $d\le\sqrt X$ apply the uniform sieve bound. Its main term summed over $d$ is $O_Q(Xe^{-\lambda})$. Its total rounding error is $O_Q((k+1)X^{3/5})$ because $\sum_{d\le\sqrt X}w(d)\ll_Q\sqrt X$. For larger $d$ use the trivial inner bound $X/d$ and the weighted convergence above, giving $O_Q(X^{1-\alpha/2})$. Both errors are negligible. Thus for each fixed choice the weighted sum is $O_Q(Xe^{-\lambda})$.

Finally the reciprocal sum over odd primes diverges, so a finite $Q$ can be chosen in terms of $\eta$ such that $c_Q>\eta$. This strict margin absorbs $O_Q(\log L)$, and the prime-square exception contributes only $O(X/(\log X)^2)$. Summing over the finitely many choices proves the theorem.
