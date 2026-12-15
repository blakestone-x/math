# A first-moment dichotomy and exact reduction-order laws for Pascal rows

This application is separate from the integral [Theorem A](theorem.md). It uses that theorem's **maps**, not just their ranks. We work at fixed row length $n\ge3$ and let the reduction prime $p>n$ vary. In particular $p$ is not the fixed largest prime factor $P$ of $n$.

Write $n=P^v d$, $P\nmid d$, $r=\pi(n-1)$, and use $\delta,T,T_+,B_n,B_n^+$ as in Theorem A. For $d<P$ use the subgroup
$$
 H=\left\langle(i-d)/i\bmod P:1\le i<d\right\rangle \le\mathbb F_P^\times .
$$
We write $\overline B_{n,p}$ and $\overline B^+_{n,p}$ for the reductions of the two groups in $\mathbb F_p^\times$. All prime densities are natural densities relative to the primes, i.e. the limiting count up to $X$ divided by $\pi(X)$.

## 1. First-moment theorem

For integer $q\ge1$ put $W=p^q$ and $C_k=\binom{nW-1}k$. An ordinary even branch has class $0\le e<p-1$ even and first-moment value
$$
                   S_{q,e}(1)=\sum_{k=0}^{nW-1}\omega_p(C_k)^{e-1} C_k ,
$$
where $\omega_p$ is the Teichmüller lift. This is evaluation at the argument $1$ of the exponent interpolation, not the usual sum of the first powers on that row.

**Theorem B.** For fixed $n,p$ the following are equivalent:

* Some ordinary even class has $S_{q,e}(1)=0$ at some positive level.
* A single such class works simultaneously at every positive level.
* $|\overline B_{n,p}|$ is odd, i.e. every signed entry $(-1)^i\binom{n-1}i$ has odd order modulo $p$.

If the order is odd, one may take $e\equiv1+\operatorname{oddpart}(p-1)\bmod(p-1)$.

There is **no** such prime $p$ if $n$ is even, $d>P$, or $d<P$ and $|H|$ is even. In all other cases $n$ is odd, $d<P$ and $|H|$ is odd. Put
$$
 \rho=v_2(P-1),\qquad B=r+1-\delta,\qquad x=2^{-B}.
$$
The set of such primes has strictly positive density
$$
  \boxed{\quad
      \begin{cases}
         x+2x^3/(1-x),&\rho=1,\\
         (2x)^\rho/(1-x),&\rho\ge2 .
      \end{cases}
      \quad}                                                     \tag{1}
$$
The class may depend on $p$; this is not a fixed-class density. For example:

| $n$ | density | one witness $(p,e)$ |
|---:|---:|---:|
| 3 | $7/24$ | $(11,6)$ |
| 5 | $1/14$ | $(149,38)$ |
| 9 | $121/1920$ | $(83,42)$ |
| 15 | $0$ | none |
| 25 | $1/65408$ | $(1673453,418364)$ |
| 33 | $2^{-11}+2^{-32}/(1-2^{-11})$ | $(166979,83490)$ |
| 45 | $0$ | none |

### The first-moment identity

Write $h_i=\binom{n-1}i$ and $\lambda_i=\omega_p(h_i)^{e-1}$. Lucas gives $C_{iW+r}\equiv h_i(-1)^r\bmod p$ for $0\le r<W$. On block $i$ the summands are therefore $\lambda_i(-1)^rC_{iW+r}$. Telescoping the alternating partial sums by Pascal's identity and using that $W$ is odd yields
$$
            S_{q,e}(1)=\sum_{j=1}^{n-1}
                 (\lambda_{j-1}+\lambda_j)\binom{nW-2}{jW-1}.    \tag{2}
$$
Reflection pairs indices $j,n-j$ with identical terms. For $2\le j\le n/2$ the ratio of the binomial factor at $j-1$ to that at $j$ is
$$
 \prod_{h=0}^{W-1}\frac{jW-1-h}{(n-j)W+h}
 \le \exp(-2W^2/(nW-1))<\exp(-2).
$$
Indeed the negative logarithm of each fraction is twice $\operatorname{atanh}$ of the difference divided by the sum of its denominator and numerator; the differences are at least $2h+1$ and the sums equal $nW-1$.

If any coefficient in (2) is nonzero, take the last such $j\le n/2$. In some complex embedding that coefficient has modulus at least one by its nonzero algebraic integer norm. The earlier terms, including reflections, together have modulus at most $4/(\exp(2)-1)<1$ times its binomial factor; the last term, possibly paired, dominates. Thus all coefficients must vanish at a zero. Equivalently $\lambda_i=(-1)^i$, or $[(-1)^i h_i]^{e-1}=1\bmod p$ for all $i$. The equivalence uses oddness of $e-1$, also valid for $e=0$. This proves the first three equivalences and the proposed class. The same test follows from the ordinary-row analysis in [batch 3151](https://github.com/blakestone-x/math/blob/10c496de008e866597c71f913f9282198384c1c3/Franel-lifts/ordinary-row-rational-zero-obstructions-3151/theorem.md); the argument here is independent.

If $n$ is even, the row includes the signed entry $-1$. If $d>P$, Theorem A gives $-1\in B_n$. If $d<P$ and $|H|$ is even, cyclicity puts $-1$ in $H$, again giving $-1\in B_n$. In each case the obstruction is absolute, not merely density zero.

## 2. The Frobenius count

Here is the field argument used both for (1) and for the more general marginal laws below. Fix a prime $\ell$ and write $s=v_\ell(p-1)$, excluding the single prime $p=\ell$. For $s\ge1$ the set of primes in that stratum has density $\ell^{-s}$, by cyclotomic splitting or the prime number theorem in arithmetic progressions.

Fix $1\le j\le s$, $L=\ell^j$, $K=\mathbb Q(\mu_{\ell^{s+1}})$, and
$$
             E=K(u_t:t<n\ {\rm prime}),\qquad u_t=t^{1/L}>0.
$$
This is finite Galois over $\mathbb Q$, since it contains all $L$th roots of unity and all the roots of each $X^L-t$. For $p$ unramified in $E$, Frobenius $\tau$ at a chosen prime above $p$ acts on $K$ by $p$th powering on roots of unity of order dividing $\ell^{s+1}$. In our stratum it fixes $\mu_L$. Set $\xi_t=\tau(u_t)/u_t\in\mu_L$. At that prime
$$
                     \xi_t\equiv t^{(p-1)/L}.
$$
Since $p>n$ and $p\ne\ell$, these are unit calculations, and reduction is injective on $\mu_L$.

**The coordinate choices.** In each fiber over a permissible automorphism of $K$ the $\xi_t$ range over all of $\mu_L^r$, except for the single constraint when $\ell=2$, $s\ge2$:
$$
             \xi_2^{L/2}=\tau(\sqrt2)/\sqrt2
                      =\begin{cases}-1,&s=2,\\+1,&s\ge3.\end{cases}     \tag{3}
$$
In particular the number of choices in this case is $L^r/2$, not $L^r$.

To see this, the coordinate map for $\operatorname{Gal}(E/K)$ embeds it in $\mu_L^r$. Its annihilator consists of vectors $0\le a_t<L$ for which $\prod_t u_t^{a_t}\in K$: this follows by taking fixed elements. At each $t\ne\ell$ the base field is unramified, so valuations force $a_t=0$. If $\ell<n$, the only remaining question is whether $\ell^{a_\ell/L}\in K$. For a nonzero exponent with reduced denominator $D$, this would put $\ell^{1/D}$ in $K$ by Bézout. This cannot happen for $D>2$: $X^D-\ell$ is Eisenstein and the real field generated by its positive root is not normal, while every subfield of the abelian field $K$ is normal over $\mathbb Q$. Denominator two is possible only at $\ell=2$ and $s\ge2$, since $\sqrt2\notin\mathbb Q(i)$ and $\sqrt2=\zeta_8+\zeta_8^{-1}$. Thus the annihilator has size one or two as claimed. For a subgroup of $\mu_L^r$, its size times its annihilator size is $L^r$, by summing the characters over that subgroup. Each Frobenius fiber is a translate of this image, and the action on $\sqrt2$ gives (3) because $p\equiv5\bmod8$ at $s=2$ and $p\equiv1\bmod8$ for $s\ge3$.

The event of killing a specified subgroup of $U_n$ by the power $(p-1)/L$ is a test on these coordinates, with $-1$ sent to $(-1)^{(p-1)/L}$. Conjugation of $\tau$ raises all the $\xi_t$ to the same power prime to $L$: the factors arising from a different choice of radical cancel because $\tau$ fixes $\mu_L$. The prescribed sign is fixed. Thus the event is a union of conjugacy classes, not a demand for a particular representative. By the natural-density Chebotarev theorem the conditional proportion is the fraction of the allowable vectors passing the test. Each restriction to $K$ in this stratum gives the same count. Infinite sums over $s$ are justified by bounding the omitted $s\ge S$ by the primes $p\equiv1\bmod \ell^S$, of density $1/\varphi(\ell^S)\to0$.

### Evaluating the signed odd-order event

Assume the remaining case of Theorem B: $n$ odd, $d<P$, $|H|$ odd. Put $\ell=2$, $j=s$. The power $(p-1)/2^s$ kills exactly the odd-order subgroup, and sends $-1$ to $-1$. Before (3), the allowable maps killing $B_n$ are the homomorphisms
$$
                 \mathbb Z^\delta\oplus C_T\longrightarrow\mu_{2^s}
$$
sending the unique element of order two in $C_T$ to $-1$. Here $C_T=\mathbb F_P^\times/H$, and $v_2(T)=\rho$. There are none when $s<\rho$; when $s\ge\rho$ there are $2^{s\delta+\rho-1}$ choices. Indeed the cyclic generator must map to an element of exact order $2^\rho$.

At $s=\rho\ge2$, the induced character on $\mathbb F_P^\times$ raised to the power $2^{s-1}$ is the quadratic character. Its value at $2$ is negative for $\rho=2$ and positive for $\rho\ge3$ by the supplementary law for $2$, matching (3). There is no free-coordinate contribution at $2$ since $P$ is odd. For $s>\rho$ the same power gives $+1$ at $2$, so the only further forbidden case is $s=2,\rho=1$. At $s=1$ there is no constraint (3).

Multiplying by the stratum densities $2^{-s}$, the $s=1$ contribution for $\rho=1$ is $x$. For every admissible $s\ge2$ it is $2^\rho x^s$. Summing from $s=3$ if $\rho=1$, and from $s=\rho$ if $\rho\ge2$, gives (1). This proves Theorem B.

## 3. The other reduction-order laws

**Theorem C.** Let $\ell$ be any fixed prime and $k\ge0$ an integer. For the positive group define $D^+_\ell(k)$ as the relative density of primes $p>n$ for which $v_\ell(|\overline B^+_{n,p}|)\le k$. Write $u=v_\ell(T_+)$ and
$$
 b_j=\ell^{-j(r-\delta)+\min(j,u)}\qquad(j\ge1).
$$
For odd $\ell$ the answer is
$$
 D^+_\ell(k)=1-\frac{\ell^{-k}}{\ell-1}
               +\ell^{-k}\sum_{j\ge1}\ell^{-j} b_j .            \tag{4}
$$
For $\ell=2$ use $c_j\in\{0,1\}$. Set $c_j=1$ if $P=2$, or if $P$ is odd, $j\le u$ and $2$ is a nonsquare modulo $P$; set $c_j=0$ otherwise. Then
$$
 D^+_2(k)=1-2^{-k}+2^{-k}\sum_{j\ge1}2^{-j} b_j\,a_{k+j,j},
 \qquad
 a_{s,j}=
 \begin{cases}
  1&s=1,\\
  c_j&s=2,\\
  2-c_j&s\ge3 .
 \end{cases}                                                     \tag{5}
$$
The same answers hold for $\overline B_{n,p}$ except at $(\ell,k)=(2,0)$, where Theorem B applies. Each displayed sum is rational: beyond $j>\max(u,2)$ the summands have constant successive ratio $\ell^{-(r-\delta+1)}$. These are marginal laws; no independence among different $\ell$ is asserted.

**Proof.** If $s\le k$ the condition is automatic. Since the positive strata $s\ge1$ have densities $\ell^{-s}$, their tail $s>k$ has density $\ell^{-k}/(\ell-1)$. If $s>k$, put $j=s-k$. The test is that every generator of the reduction be killed by exponent $(p-1)/\ell^j$. This is equivalent to a homomorphism from $U_n^+$ into $\mu_L$ killing $B_n^+$. Signs have no effect unless $\ell=2$ and $k=0$, since otherwise the exponent is even for odd $p$.

Ignoring the exceptional constraint (3), among $L^r$ assignments to the prime generators, Theorem A allows
$$
                 L^\delta\gcd(T_+,L)=L^r b_j.
$$
This proves (4). For $\ell=2$ and $s\ge2$, the denominator is halved; the numerator must also be restricted using (3). On the allowed homomorphisms, evaluation at $2$ raised to $L/2$ gives a homomorphism to $\{\pm1\}$. It takes both signs precisely when $c_j=1$. Indeed $P=2$ makes $2$ the free generator because then $n>2$ is a power of two. Otherwise $2$ has no free component. In the cyclic quotient of order $T_+$ there exists a character taking $2$ to an element of exact order $2^j$ iff $2^j\mid T_+$ and its class has odd discrete logarithm relative to a generator. When $T_+$ is even, the latter criterion is exactly that $2$ be a nonsquare modulo $P$, since the kernel in $\mathbb F_P^\times$ is then a subgroup of the squares. In the trivial quotient the condition fails. Thus when $c_j=1$ half the allowed assignments satisfy (3); otherwise they all give the positive sign and pass iff $s\ge3$. This is exactly (5). $\square$

## 4. Precedent, implementation and limits

Existence of natural densities for divisibility of the reduction order of a finitely generated subgroup of $\mathbb Q^\times$ is established more generally by Francesco Pappalardi, [Divisibility of reduction in groups of rational numbers](https://papparnta.github.io/pappa/papers/math_comp_2015.pdf), *Mathematics of Computation* 84 (2015), 385–407, Theorem 1. His Theorem 2 treats positive groups; the signed row need not be positive. The point here is to identify the exact row quotient and express the resulting laws directly in terms of the row length and a single finite subgroup. The field calculation above includes the special role of $2$; no general density theorem is claimed as new.

For standard background see J. S. Milne, [Algebraic Number Theory](https://www.jmilne.org/math/CourseNotes/ANT.pdf), Chapter 6 (cyclotomic ramification), Chapter 8 (Frobenius, Definition 8.30 and Theorem 8.31 on natural density). The finite radical calculation was given explicitly to make all independence assumptions testable. The [ordinary-row theorem](https://github.com/blakestone-x/math/blob/10c496de008e866597c71f913f9282198384c1c3/Franel-lifts/ordinary-row-rational-zero-obstructions-3151/theorem.md) is pinned in `antecedents.tsv` for comparison; (2) gives an independent proof of its first-moment test. The targeted literature search was performed on 2026-12-15. No priority or peer-review claim is made.

Run `node verify.cjs` and compare with `replay.txt`. Besides the two Smith checks per length, the checker directly enumerates character assignments for $\ell=2,3,5$, $1\le j\le s\le4$, lengths $3,\ldots,12,15,25,33,45,51$, when $\ell^{jr}\le70000$. It evaluates the literal signed and unsigned exponent vectors and compares 558 conditional counts over 1,012,008 admissible coordinate tuples. It verifies the listed example primes by trial division and every required binomial congruence by exact modular powers. No witness is claimed least. The finite checks neither approximate nor prove the density limit.
