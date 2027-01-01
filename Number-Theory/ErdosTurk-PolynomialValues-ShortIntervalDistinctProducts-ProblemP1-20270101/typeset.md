# Equal products of distinct subsets of polynomial values require quadratically logarithmic intervals
## An answer to Erdős–Turk Problem P1 (1984) via small-coefficient vanishing orders

Blake Stone — January 1, 2027.

### Abstract

Erdős and Turk asked in 1984 for an enlargement of their distinct-subset-product interval for values of irreducible integer polynomials of degree greater than one. Their interval had length of order log n / log log n. We prove the property uniformly over every fixed nonconstant real polynomial on intervals of length of order (log n / log log n)^2, with an absolute sufficiently small leading constant (the starting threshold may depend on the polynomial). This matches the scale of their earlier result for ordinary integers, not its particular leading constant. The proof connects collisions of products to signed moment cancellation and the classical Borwein–Erdélyi–Kós bound on the multiplicity of a root of a small-coefficient polynomial at 1. An explicit logarithmic separation estimate and a bounded-multiplicity form are included. No abc or Diophantine approximation conjecture is used.

## 1. Problem and theorem

Let \(F\in\mathbb R[X]\) be a fixed nonconstant polynomial. For sufficiently large positive integers \(n\), its values on \([n,\infty)\) are nonzero and have a fixed sign. For an integer \(T\ge0\), consider products of the absolute values \(|F(n+j)|\), \(j\in\{0,\ldots,T\}\), and use product 1 for the empty subset.

**Theorem 1.** There is an absolute \(c>0\) such that, for every fixed nonconstant real polynomial \(F\) and every sufficiently large \(n\) (depending on \(F\)), all subsets of
\[
\{n,n+1,\ldots,n+\lfloor c(\log n/\log\log n)^2\rfloor\}
\]
have distinct products of the corresponding \(|F|\)-values. In particular they have distinct ordinary \(F\)-value products.

More generally, fix a positive integer \(B\). There is \(c_B>0\), depending only on \(B\), such that all the products
\[
\prod_{j=0}^{T}|F(n+j)|^{a_j},\qquad a_j\in\{0,\ldots,B\},
\quad
T\le c_B(\log n/\log\log n)^2,
\]
are pairwise distinct for all sufficiently large \(n\) (depending on \(F,B\)). A common choice \(c_B=c/(1+\log B)\) is possible for a sufficiently small absolute \(c\).

The original source is P. Erdős and J. Turk, *Products of integers in short intervals*, Acta Arithmetica **44** (1984), 147–174, DOI [10.4064/aa-44-2-147-174](https://doi.org/10.4064/aa-44-2-147-174), [author-archive scan](https://users.renyi.hu/~p_erdos/1984-17.pdf), §7.1, printed pp.169–170. Their assertion (2A) gives multiplicative independence of the values of a fixed irreducible integer polynomial in an interval of length \(c_F\log n/\log\log n\); (3A) gives distinct products of its distinct subsets on that same interval. Their **Problem P1** on p.170 explicitly asks for (3A) on larger intervals than those in (2A) when the degree of \(F\) exceeds 1. Theorem 1 gives such an enlargement by a factor of order \(\log n/\log\log n\), and covers arbitrary real polynomials, so the irreducibility hypothesis is not needed for this distinct-subset result. Their Theorem 5.1(1), printed p.160, already has the quadratically logarithmic scale in the special case \(F(X)=X\). We credit that scale and do not claim a first theorem for ordinary integers.

The bounded multiplicity statement is not multiplicative independence with arbitrary unbounded integer exponents and does not claim the full strengthening of (2A).

## 2. The classical vanishing-order input

For each integer \(T\ge1\), let \(P(z)=\sum_{j=0}^T c_jz^j\ne0\) be a polynomial with integer coefficients satisfying \(|c_j|\le B\), and assume \(c_0\ne0\). Define \(m=\operatorname{ord}_{z=1}P\), allowing \(m=0\).

By the classical Borwein–Erdélyi–Kós estimate there is an absolute constant \(C_*>0\) such that
\[
m\le C_*\sqrt{T(1+\log B)}.
\tag{1}
\]
Precisely, P. Borwein, T. Erdélyi and G. Kós, *Littlewood-type problems on [0,1]*, Proceedings of the London Mathematical Society **79** (1999), 22–46, establish the bound \(\kappa_\infty(T,L)\le C_*\sqrt{T(1-\log L)}\) for \(0<L\le1\) where \(|c_0|\ge L\max_{j\ge1}|c_j|\). It is explicitly recalled by the same authors in the introduction, pp.1–2 of the [author's PDF](https://people.tamu.edu/~terdelyi/papers-online/zeros12_rev.pdf), *The multiplicity of the zero at 1 of polynomials with constrained coefficients*, Acta Arith. **159** (2013), 387–395, DOI [10.4064/aa159-4-7](https://doi.org/10.4064/aa159-4-7). The latter's Theorem 2.1 also directly covers \(L=1\). Here \(|c_0|\ge1\) and \(\max_{j\ge1}|c_j|\le B\), so take \(L=1/B\). The bound (1) is a cited theorem, not a new result on polynomial zeros.

Put
\[
S_r=\sum_{j=0}^{T}c_j j^r,\qquad r=0,1,\ldots,
\]
with \(0^0=1\). The operator \(z\,d/dz\) acting \(r\) times on \(P\) and evaluated at 1 gives \(S_r\). Equivalently, expansion \(j^r=\sum_{k=0}^r {r\brace k}j(j-1)\cdots(j-k+1)\) is a triangular change of basis with diagonal 1. It follows that \(S_0=\cdots=S_{m-1}=0\), and \(S_m\) is a nonzero integer, hence \(|S_m|\ge1\). In fact \(S_m=P^{(m)}(1)\) is an integer multiple of \(m!\), but only the weaker bound is needed.

If \(c_0=0\), delete leading zero coefficients and translate the indexing to the first nonzero coefficient before applying (1). This does not increase \(T\), and preserves the multiplicity at 1.

## 3. Uniform logarithmic Taylor expansion

Write \(F(x)=a\prod_{\nu=1}^d(x-\alpha_\nu)\) with \(d\ge1\), \(a\ne0\), roots counted with multiplicities, and let \(R=\max(1,\max_\nu|\alpha_\nu|)\). For \(x>2R\), \(0\le j\le T<x-R\), the absolutely convergent Taylor formula is
\[
\log|F(x+j)|=\log|F(x)|
+\sum_{r=1}^{\infty} b_r(x)j^r,
\qquad
b_r(x)=\frac{(-1)^{r-1}}r
\operatorname{Re}\sum_{\nu=1}^d(x-\alpha_\nu)^{-r}.
\tag{2}
\]
Indeed each factor changes by \(1+j/(x-\alpha_\nu)\), whose logarithm is given by its ordinary local series; take real parts and sum. This does not require real roots. Multiple roots and reducible polynomials cause no difficulty. The immediate upper bound
\[
|b_r(x)|\le \frac{d}{r(x-R)^r}
\tag{3}
\]
holds for all \(r\ge1\).

For \(r\le K\), as long as \(K R/x\to0\), a lower bound of the correct order holds uniformly:
\[
\left|\operatorname{Re}\sum_{\nu=1}^d(x-\alpha_\nu)^{-r}\right|
\ge \frac d2 x^{-r}
\qquad(1\le r\le K).
\tag{4}
\]
To see this, put \(u=\alpha_\nu/x\). The analytic logarithm on \(|u|\le1/2\) obeys \(|\log(1-u)|\le2|u|\); therefore
\[
\left|(1-u)^{-r}-1\right|
\le e^{2r|u|}-1,
\]
by integrating the exponential along the segment from 0 to \(-r\log(1-u)\). The right side is at most \(1/2\) once \(2KR/x\) is sufficiently small. Every real part is then at least \(1/2\), proving (4). In particular \(|b_m(x)|\ge d/(2m x^m)\) when \(1\le m\le K\).

## 4. Exclusion of collisions

Suppose two vectors of exponents \(a_j,a'_j\in\{0,\ldots,B\}\) give equal products of absolute values. Set \(c_j=a_j-a'_j\); then \(c_j\in\{-B,\ldots,B\}\). If the vectors differ, these coefficients are not all zero. Delete any initial and terminal zeros and translate the indices so that \(c_0\ne0\); the new starting point \(x\) satisfies \(n\le x\le n+T\). Write \(h\le T\) for the remaining width. The equality becomes
\[
0=\sum_{j=0}^h c_j\log|F(x+j)|.
\tag{5}
\]
If \(h=0\), this is impossible for \(x\) large, since \(|F(x)|>1\) and \(c_0\ne0\). Thus suppose \(h\ge1\).

The multiplicity bound (1) gives \(m\le C_*\sqrt{h(1+\log B)}\le K\), where
\[
K=\max(1,\lceil C_*\sqrt{T(1+\log B)}\rceil).
\]
If \(m=0\), substitute (2) into (5). Since \(\log|F(x)|=d\log x+O_F(1)>0\) and \(|S_0|\ge1\), the constant term has modulus at least \(d\log x/2\) for sufficiently large \(x\). By (3) and \(|S_r|\le B(h+1)h^r\), the absolute value of all terms of positive degree is at most
\[
dB(h+1)\frac{h/(x-R)}{1-h/(x-R)}.
\]
For fixed \(B\) and \(T=O((\log n)^2)\) this tends to zero. This contradicts (5).

If \(m\ge1\), the constant term and all terms of degree below \(m\) vanish, as \(S_r=0\) for such \(r\). The first remaining term has modulus at least \(d/(2m x^m)\) by (4). The absolute value of the entire later tail, using (3), is bounded by
\[
\begin{aligned}
\sum_{r=m+1}^{\infty}|b_r(x)S_r|
&\le \frac{dB(h+1)}{m+1}
\frac{(h/(x-R))^{m+1}}{1-h/(x-R)}.
\end{aligned}
\tag{6}
\]
Its ratio to the lower bound on the first term is at most
\[
 2B(h+1)\frac{h^{m+1}}{x}
 \left(\frac{x}{x-R}\right)^{m+1}
 (1-h/(x-R))^{-1}
 \le \frac{16B(2T)^{K+2}}{n},
\tag{7}
\]
for all sufficiently large \(n\) in the proposed regime, uniformly in the selected indices and coefficients. The last step uses \(K R/n=o(1)\), \(T/n=o(1)\), \(h\le T\), \(m\le K\), and \(x\ge n\); the harmless constant 16 absorbs the two factors tending uniformly to 1.

Set \(T\le c(\log n/\log\log n)^2/(1+\log B)\), with \(B\) fixed and \(c>0\) sufficiently small, independent of \(F,B\). Then \(K\le C_*\sqrt c\,\log n/\log\log n+2\). For \(T\ge1\), \(\log(2T)\le(2+o(1))\log\log n\), so
\[
(K+2)\log(2T)\le (2C_*\sqrt c+o(1))\log n.
\]
Choose \(c\) with \(2C_*\sqrt c<1/2\). The right side of (7) tends uniformly to zero, and is at most \(1/2\) for sufficiently large \(n\) depending on \(F,B\). The leading term cannot be canceled by the tail, contradicting (5). This proves Theorem 1.

The argument gives more than injectivity. In the case \(m\ge1\), once (7) is at most \(1/2\),
\[
\left|\sum_{j=0}^h c_j\log |F(x+j)|\right|
\ge \frac d{4m x^m}
\ge \frac d{4K(n+T)^K}.
\tag{8}
\]
For \(m=0\) or \(h=0\) the expression has modulus growing like at least a fixed positive multiple of \(\log n\), and thus also exceeds the last, much smaller, bound for all sufficiently large \(n\). Hence (8), with the last expression, is a uniform lower separation between the logarithms of every two distinct bounded-exponent products in the stated interval. This is not an optimal separation: it is the direct Taylor certificate. The proof works without any arithmetic restriction on the roots of \(F\).

## 5. Attribution and scope

- Erdős–Turk's actual Problem P1 asks for a longer interval in the polynomial case; it is literally answered by Theorem 1, not merely restated for \(F=X\). The older \((\log n/\log\log n)^2\) scale for \(F=X\) and their shorter polynomial multiplicative-independence result are prior.
- The vanishing-order bound is the established theorem of Borwein–Erdélyi–Kós, explicitly credited. The new connection is that the same small-coefficient signed polynomial controls the first nonzero term of the logarithmic expansion for *every* fixed nonconstant real polynomial, with uniform dominance even for growing signed support and vanishing order.
- The theorem concerns distinct subset products and bounded multiplicities, not arbitrary multiplicative dependence, perfect-power-valued products, asymptotically optimal interval length, or the source's other problems P2–P5.
- Primary source and priority checks: actual 1984 PDF §7.1 p.170 and Theorem 5.1(1) directly inspected; actual 2013 author PDF pp.1–2 gives the precise historical vanishing-order theorem. Targeted historical/current searches for the Erdős–Turk P1 polynomial values distinct products and the exact Taylor/root-multiplicity connection found the original source and adjacent Diophantine equal-value literature, but no matching solution. The raw WRS catalog (14,045 records) and live AIRR catalog (5,123 records) had no exact DOI, Erdős–Turk title/author or polynomial-value short-interval distinct-product semantic hit. Own live GitHub exact DOI/name searches returned zero (broader title words returned unrelated work). Two independent cold proof reconstructions and a final exact-scope primary/current check found no gap or matching solution.
