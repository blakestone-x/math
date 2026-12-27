# Pinned distances in dense rectangles with varying generators

**Research draft.** The argument below adapts the reciprocal prime sum and one-sided sieve in [Price, §§23, 26–27](https://hexagonmath.org/2612.03581v1). It uses the explicit sieve estimates in [the companion note](sieve.md). It does not assume the global distinct-distance claim in that preprint. Novelty and external verification remain open.

## Statement

Fix $0<\delta\le1$. Let $m,n$ be any positive integers, $N=mn$, and

$$
R=\{x u+y w:0\le x<m,\ 0\le y<n,\ x,y\in\mathbb Z\},
$$

where $u,w$ are any real-linearly independent vectors in the complex plane. They may vary with $N$, with no restriction on angles or aspect ratio in the plane. For $A,B\subset R$ each of cardinality at least $\delta N$,

$$
\sum_{a\in A} |\{|a-b|: b\in B,\ b\ne a\}|
\gg_{\delta} N^2/\sqrt{\log N}.
$$

In particular, fixing $B$ and any prescribed exceptional fraction, all but that fraction of the rectangle see at least a constant times $N/\sqrt{\log N}$ distances into $B$, with a constant depending on the fraction. Otherwise use a positive-density set of bad pins for $A$. Only sufficiently large $N$ are intended.

## Reduction to quadratic arithmetic

Interchange the generators if necessary so that $n\le m$. After a similarity write $u=1$, $w=z$ with nonzero imaginary part. A squared length in the difference rectangle is

$$
x^2 + sxy + t y^2,\qquad s=2\operatorname{Re}z,\quad t=|z|^2.
$$

If every positive length has at most four displacement vectors, count pairs directly. Otherwise at least three different matrices $(x,y)^T(x,y)$ have the same positive value of this linear functional in their entries. These matrices are affinely independent. Any two nonproportional underlying vectors give a line of matrices whose determinant is $\lambda(1-\lambda)(xy'-yx')^2$, vanishing at only two parameters. Proportional vectors at equal positive length are equal up to sign. Moreover projection of the fixed-value plane to $(xy,y^2)$ is injective. Thus two independent difference equations determine $s,t$ with common positive denominator $q$ and numerators bounded, like $q$, by $O(N^4)$ by Cramer's rule.

### Short rectangles

If $n\le N^{1/3}$, the conclusion strengthens to $\gg_\delta N$ distinct positive distances into $B$ for **every** pin in $R$. Indeed, consider all pairs of equal-length displacements in the difference rectangle. Completing squares yields

$$
(2qx+qs y)^2-(2qx'+qs y')^2
=(4q^2t-(qs)^2)(y'^2-y^2).
$$

The first factor on the right is positive by linear independence. For fixed $y,y'$ with $y'^2\ne y^2$, the right side is a nonzero integer of size $O(N^{10})$. Factoring the left side gives at most $N^{o(1)}$ choices for the two signed factors and hence for $x,x'$. To recall the elementary divisor bound, for any $\epsilon>0$ and all sufficiently large primes $p$, one has $h+1\le 2^h\le p^{\epsilon h}$ for $h\ge0$, while for each of the finitely many smaller primes the same estimate holds with a constant depending on $p,\epsilon$. Multiply over the prime powers. For $y'^2=y^2$ there are at most four choices of $(x',y')$ per $(x,y)$. Thus the number of collision pairs, including the diagonal, is $O(N+n^2 N^{o(1)})=O(N)$. The displacements from any pin in $R$ to $B$ form a subset of the difference rectangle, so Cauchy–Schwarz gives the assertion.

For the rest of the proof we may therefore take $\alpha=1/3$ and $\min(m,n)\ge N^\alpha$.

### The fractional ideal

Since $z$ satisfies $z^2-sz+t=0$, $K=\mathbb Q(z)$ is imaginary quadratic, $qz$ is integral, and $D=|\operatorname{disc} K|\ll N^8$ by the discriminant of the polynomial of $qz$. In its full ring of integers $\mathcal O$ set

$$
\mathfrak a=\mathcal O+z\mathcal O,\quad
J(v)=(v)\mathfrak a^{-1},\quad v=x+yz\ne0.
$$

Here $J(v)$ is integral and its norm is at most $|qv|^2\ll N^{10}$ since $q\mathfrak a$ is integral. Equal lengths fix $J(v)\overline{J(v)}$. At inert and ramified primes all exponents are therefore fixed. At a split rational prime $p$ the two exponents have fixed sum.

Choose either prime $\mathfrak p$ above a split $p$. The test $\mathfrak p^k\mid J(v)$ means $v\in\mathfrak a\mathfrak p^k$, also our definition of the test at zero. It is the kernel of a surjective map from $\mathbb Z^2$ to a cyclic group of order $p^k$. Indeed $\mathfrak a/\mathfrak a\mathfrak p^k$ is free of rank one over $\mathcal O/\mathfrak p^k\cong\mathbb Z/p^k\mathbb Z$ and $1,z$ generate it. Tests over distinct rational primes are independent under uniform residues by the Chinese remainder theorem. This handles nonmaximal generator orders as well.

## Uniform split-prime estimate

For $X\ge Y\ge e$ with $\log Y\ge c\log D$, $c>0$ fixed, one has

$$
\sum_{Y<p\le X,\ p\ {\rm split}}\frac1p
\le \frac12\log\frac{\log X}{\log Y}+O_c(1).
$$

Here is the degree-two argument of Price, Lemma 23.1. The explicit formula in [Kadiri, §2.1.2](https://arxiv.org/abs/1106.1868) gives for real $1<s\le2$

$$
-\frac{\zeta_K'}{\zeta_K}(s)
\le \frac1{s-1}+\frac12\log D+O(1).
$$

Indeed the real parts of the zero terms are nonpositive with this sign, and the gamma terms are uniformly bounded in degree two. Integrate from $1+1/\log X$ to $1+1/\log Y$, retaining just the first powers at the two primes over each split $p$ in the interval. This bounds twice the sum weighted by $p^{-1/\log X}-p^{-1/\log Y}$ by $\log(\log X/\log Y)+O_c(1)$. Removing the weights costs $O(1)$ by $1-e^{-a}\le a$ and $\sum_{p\le t}(\log p)/p\ll\log t$ for $t\ge2$ (Chebyshev). For the second exponential sum over $Y^{2^j}<p\le Y^{2^{j+1}}$, where the reciprocal sum is bounded and the exponential is at most $e^{-2^j}$. No uniform zero-free region is required.

## Pair counting in the coefficient rectangle

Use the [companion sieve](sieve.md) with one test per selected split rational prime $p\le X=N^\theta$ and modulus $p^{a_p}$. Let $\Omega=\prod_p(1-p^{-a_p})$ over the tests. We use $a_p=1$ except possibly at primes below a fixed $H$, where we can take the least positive exponent with $p^{a_p}\ge H$. Write $L,U$ for its lower and upper polynomials. Take the denominator bound $N^{\alpha/20}$, by choosing $\theta$ sufficiently small. Raising the powers at bounded primes costs only a fixed factor in this bound, absorbed by first halving the exponent budget. The lower mean is at least $0.9\Omega$, all its nonconstant coefficients are at most $\varepsilon\Omega$ in magnitude, and all upper coefficients are $O(\Omega)$. Here one makes $\varepsilon$ small depending on $\delta$ by choosing $H$ large. Every modulus is required to be at least $H$.

For clarity, any collection of distinct frequencies in $(\mathbb R/\mathbb Z)^2$ with common coordinate denominators individually bounded by $Q=N^{\alpha/10}$ has at most $O(Q^3)$ elements. Any two differ by at least $Q^{-2}$ modulo one in some coordinate. The Gram matrix of their characters on the full rectangle has diagonal $N$ and off-diagonal entries $O(N Q^2/\min(m,n))$ by geometric sums. The absolute row sums are $O(N)$, so for any subset $S$ of its coefficient rectangle

$$
\sum_\xi\left|\sum_{x\in S} e^{2\pi i\xi\cdot x}\right|^2\ll N |S|.
$$

Consequently summing $L$ over paired differences from $A,B$ gives at least $0.9\Omega|A||B|-O(\varepsilon\Omega N\sqrt{|A||B|})$, hence at least $c_0\Omega N^2$ pairs passing all tests for some $c_0=c_0(\delta)>0$. We may remove the diagonal at a cost at most $N$.

For any split $p$ outside the test list and $p^k\le N^{\alpha/20}$, the number of passing pairs also satisfying $v\in\mathfrak a\mathfrak p^k$ is

$$
\ll \Omega N^2/p^k. \tag{1}
$$

Indeed multiply $U$ by that congruence indicator. Its $p^k$ character coefficients are $1/p^k$, and the supports of the two factors use disjoint rational primes. Their sums are unique, and the new frequency denominators are at most $Q$. Apply the same Gram estimate and Cauchy–Schwarz to all terms. Constants in (1) are independent of $D$ and of the lower prime cutoff.

## Bounded and growing discriminant

Choose $c>0$ sufficiently small depending on the preceding constants, ensuring $Y=D^c\le X$ and $Y^2\le N^{\alpha/20}$ for all sufficiently large $N$. We may decrease $c$ further below. For $D$ larger than a fixed threshold depending on $c,H,\delta$, take the tests at every split $Y<p\le X$, with $a_p=1$. The split-prime estimate gives $\Omega\gg_c\sqrt{\log Y/\log X}\gg_c1/\sqrt{\log N}$.

We retain many passing pairs for which the part of $J(v)$ over split $p\le Y$ has norm at most $D^{1/3}$. Set $h_p=\lceil\log Y/\log p\rceil$, so $p^{h_p}\le Y^2$. Discard any pair hitting either prime above such $p$ to order $h_p$ or higher. By (1) this costs $O(\Omega N^2 /\sqrt Y)$ in total, since $\sum_{p\le Y}p^{-h_p}\ll1/\sqrt Y$ by splitting at $\sqrt Y$. For the remainder, sum (1) for $1\le k<h_p$ with weight $\log p$ on both sides of each split prime. The total small-part log norm over those pairs is

$$
\ll \Omega N^2 \sum_{p\le Y}\frac{\log p}{p-1}
\ll \Omega N^2\log Y.
$$

Thus at most $O(c\Omega N^2)$ pairs have log norm exceeding $(\log D)/3$. Choosing $c$ sufficiently small, then the discriminant threshold sufficiently large, leaves $\gg_\delta\Omega N^2$ pairs.

For a fixed length, group survivors by allocations of the two prime exponents for each split $p>X$. There are $O_\theta(1)$ groups, since the sum of all these exponents is at most $11/\theta$ for large $N$ and $h+1\le2^h$. For $Y<p\le X$ the allocation is forced by the tests. For $v,v'$ in one group, the denominator ideal of $r=v'/v$ therefore divides the small split part of $J(v)$, so its norm $b$ is at most $D^{1/3}$. Its additive index is $b$, whence $br\in\mathcal O$. Every nonreal element of $\mathcal O$ has imaginary part of magnitude at least $\sqrt D/2$, by the integral basis of an imaginary quadratic field. Since $|br|=b<\sqrt D/2$ for large $D$, this forces $r=\pm1$.

For the finitely many smaller discriminants take all split $p\le X$ with the powers specified above. The same split-prime estimate with fixed lower cutoff gives $\Omega\gg1/\sqrt{\log N}$ uniformly over this finite range. At $p<H$ each selected exponent is less than $a_p$, leaving at most $\prod_{p<H}a_p$ extra allocations. Fixing all allocations fixes $J(v)$, and ratios of vectors with the same ideal are units, at most six in an imaginary quadratic field.

In both cases each positive length has only boundedly many surviving displacement vectors. Each such vector gives at most one endpoint per pin. Dividing the surviving pair count by that bound proves the statement.
