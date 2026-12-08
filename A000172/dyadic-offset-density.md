# Simultaneous irreducibility at two consecutive dyadic offsets

Let $f_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom{n}{j}^2\binom{2n-2j}{n}X^j$, as in [Sun's conjecture in OEIS A000172](https://oeis.org/A000172/internal).

**Theorem.** The set of integer exponents $t$ for which both $f_{2^t+2}$ and $f_{2^t+3}$ are irreducible over $\mathbb Q$ has lower natural density at least
\[
\frac{7042038597551}{15251194969974}=0.46173684169\ldots.
\]
This is a simultaneous result about an infinite set of exponents, not a claim about either complete dyadic family. The proof uses an exact 19,683-residue computation, small enough to replay in standard Python. The asymptotic tail is bounded analytically.

## 1. Only a linear factor can remain

Write $N=2^t$, $m=N/2$. The 2-adic Newton polygon of $f_N$ has a single edge from $(0,1)$ to $(m,2)$. The constant valuation is one; the leading coefficient is $\binom N{N/2}^2$, of valuation two, and every other nonconstant coefficient is divisible by four since $\binom Nj$ is even for $0<j<N$. All these assertions follow from binary Lucas or from the factorial valuation formula.

For completeness, here is an explicit version of the [dyadic offset argument](dyadic.tex) with no prime-gap hypothesis. For $A=z+z^{-1}$ put $P=A^2+A(w+Xw^{-1})$. Expanding first in the variable $w$ gives $f_n=\mathrm{CT}_{z,w}P^n$. In the Laurent ring Frobenius gives $P^8\equiv P(X^8,z^8,w^8)\bmod 2$. Raising to $2^{t-3}$ gives congruence modulo $2^{t-2}$: squaring polynomials congruent modulo $2^k$, $k\ge1$, gains one digit. For $c\in\{2,3\}$, all $z,w$ exponents of $P^c$ have magnitude $<8$. Thus only its constant Laurent term can contribute against the dilation, and
\[
f_{N+c}\equiv f_Nf_c\pmod{2^{t-2}}.
\]
Here $f_2=6+4X$ and $f_3=20+18X$. Both endpoints of the product polygon have height at most 4, and the degree is $m+1$ on both sides. For $t\ge7$ the whole lower polygon is unchanged under the congruence. The Newton polygon product rule now forces an irreducible factor of degree at least $m$: the product polygon contains a slope $1/m$, distinct from the slope of $f_c$, and every factor edge of that slope has integral endpoints and horizontal length divisible by $m$. (The product rule follows by adding the leftmost and rightmost indices minimizing valuation minus a fixed slope times the index.) It suffices to exclude rational roots.

## 2. A ternary root exclusion test

Write $n=2d+\epsilon$ for $\epsilon=0,1$, and $a_j=[X^j]f_n$. Modulo 3 the polynomial is a nonzero monomial: factor
\[
a_j=\binom n{2j}\binom{2j}j\binom{2(n-j)}{n-j}.
\]
With ternary digits $d_i$ of $n$ and $u_i$ of $j$, the last two binomials require no carries in doubling their arguments, and the first requires $2u_i\le d_i$. There is no borrow in $n-j$, and Lucas then requires exactly $u_i=0$ for $d_i=0,1$ and $u_i=1$ for $d_i=2$. Hence no rational root can have 3-adic valuation 0.

Put $v=v_3$, $L_\epsilon(k)=v(a_0)-v(a_k)$ and $R_\epsilon(k)=v(a_d)-v(a_{d-k})$ for $1\le k\le d$. If $L_\epsilon(k)<k$ and $R_\epsilon(k)<k$ throughout, no nonzero rational root has positive or negative 3-adic valuation either: in the positive case the constant term is the unique lowest-valuation summand; in the negative case the top term is. Zero itself is not a root.

The exact endpoint formulas are
\[
\begin{aligned}
L_\epsilon(k)
 &= \sum_{i=0}^{2k-1}\big(v(2n-i)-v(n-i)\big)-2v\binom nk,\\
R_\epsilon(k)
 &= v((2k+\epsilon)!)+
 \sum_{i=1}^k\big( v(d+i+\epsilon)-2v(d-i+1)-v(2d+2i-1+2\epsilon)\big).
\end{aligned}
\]
For the first, use the ratio $\binom{2n-2k}n/\binom{2n}n$. For the second, divide the two squared binomial factors, obtaining the falling product $d(d-1)\cdots(d-k+1)$ over $(d+1+\epsilon)\cdots(d+k+\epsilon)$. If $\epsilon=0$ the remaining binomial factor is $\binom{2d+2k}{2k}$, whose even numerator terms cancel one copy of the rising denominator in valuation. If $\epsilon=1$ the remaining ratio is $\binom{2d+2+2k}{2d+1}/(2d+2)$; the same cancellation uses the even numerator terms $2(d+2),\ldots,2(d+k+1)$ after canceling $2d+2$.

For our two indices use $d=2^{t-1}+1$. For every even $t$ we have $3\mid d$. This implies, for either parity of $n$, that the ratio of remaining binomial factors before the cancellation just described has nonnegative valuation, since $2d+2$ is a 3-adic unit.

## 3. Exact short test on exponent residue classes

Use modulus $M=3^{10}=59049$. For each residue $d\equiv0\bmod3$, check the displayed formulas for both values of $\epsilon$ and $1\le k\le30$. Incrementally expand $v\binom nk$ using its numerator and denominator, and expand the factorial using its two new factors at each step. If any argument is zero modulo $M$, mark the residue unresolved unless already rejected. All remaining valuations are fixed by the residue. The checker finds 18,177 accepted residues, 48 unresolved residues, and 1,458 rejected residues. The classification uses the first failure or ambiguity encountered; only the accepted count is used.

The order of $2$ modulo $3^h$ equals $2\cdot3^{h-1}$: the order modulo 3 is two, and $v_3(4^j-1)=1+v_3(j)$ by expanding the cube repeatedly and checking exponents prime to 3. Thus even $t$ in one period modulo $2\cdot3^9$ attain the $19,683$ residues $d\equiv0\bmod3$ exactly once each. The short test therefore accepts a set of exponents of density $18177/(2\cdot3^9)$.

## 4. The unbounded endpoint tail

For two intervals of the same length, the difference of their counts of multiples of $3^h$ is at most 1. Applying this at each $h$ to the left formula gives
\[
 L_\epsilon(k)\le\max_{0\le i<2k} v(2n-i).
\]
Applying the same fact to the falling and rising intervals in the squared binomial ratio, and discarding the remaining ratio of nonnegative valuation, gives
\[
 R_\epsilon(k)\le2\max_{1\le i\le k}v(d+i+\epsilon).
\]
A left failure at $k$ implies $2^{t+1}\equiv i-4-2\epsilon\bmod3^k$ for some $0\le i<2k$. A right failure implies $2^{t+1}\equiv -4(1+i+\epsilon)\bmod3^{\lceil k/2\rceil}$ for some $1\le i\le k$. Each admissible residue on the right hand side fixes at most one exponent class modulo the order of 2.

One must control the **unbounded** union, not just sum the densities of fixed-index failures. For exponents $t\le T$, set $K=\lceil(\log(T+2))^2\rceil$. For $31\le k<K$ the union bound by single exponent classes gives at most
\[
T\sum_{k\ge31}\left(\frac{2k}{3^{k-1}}+
             \frac{k}{3^{\lceil k/2\rceil-1}}\right)+O(K^2).
\]
For $k\ge K$, a failing index is at most $O(T)$, because $k\le v(a_0)$ or $v(a_d)$, respectively. Indeed $a_0=\binom{2n}n$ and $a_d=(2d+2)^\epsilon\binom nd^2$, with the prefactor a 3-adic unit for the even exponents in question. The valuation of a binomial counts carries and is $O(\log(n+2))$. Consequently every such exponent satisfies $2^{t+1}\equiv b_t\bmod3^H$ with $0<|b_t|\le C T$, where $H=\lfloor K/2\rfloor$ and $C$ is absolute. Divide the interval of exponents into blocks of length $H$. For two exceptional exponents $t<t'$ in a block the multiple $b_{t'}-2^{t'-t}b_t$ of $3^H$ has absolute value less than $3^H$ for large $T$, since $CT(1+2^H)<3^H$. Thus it is zero. The span of exceptional exponents in a block is at most $\log_2(CT)$, as their nonzero representative magnitudes grow by the intervening powers of two. All blocks combined contain $O((T/H+1)\log T)=o(T)$ exceptional exponents.

The finite thresholds and the $o(T)$ term thus give an upper density for tail failures of at most the displayed sum. Its two exact sums are $3(31+1/2)/3^{30}$ and $3(4\cdot16+1)/(2\cdot3^{15})$, respectively. Subtracting them from the accepted short-test density gives the stated fraction.

## Replay

Run <code>python3 A000172/verify_dyadic_offsets.py</code> from the repository root. It additionally checks both endpoint formulas on exact binomial coefficients, independent of the modular count. The digitwise product and the dyadic congruence in general bases are recorded in [digits.tex](digits.tex) and [dyadic.tex](dyadic.tex); the endpoint exclusion and density estimate here are separate.
