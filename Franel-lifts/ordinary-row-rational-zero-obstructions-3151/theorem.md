# Rational zeros of individual Franel rows: a two-pair bound and an irrationality region

**Abstract.** Fix a prime $p\ge5$ and a multiplier $1\le a<p$. Across all positive levels and all even Teichmüller classes, at most two distinct level/exponent pairs can be rational zeros of the ordinary Franel rows outside $0,1$. We give exact tests at $0,1$. For $a>(p+1)/2$, each surviving pair admits at most one class, and when $p\equiv1\bmod4$ no nonzero rational zero occurs there. For any $p$, the region $p-a+e\le p/100$ also has no nonzero rational zeros. In particular both moving roots from [3139](https://github.com/blakestone-x/math/blob/d8b1a12b6bddce820807594660eb08e7f4ff2b9e/Franel-lifts/moving-anchor-cofinite-odd-prime-roots-3139/theorem.md) are irrational for every fixed offset at least two and fixed positive even class, at all positive levels and all sufficiently large primes.

## 1. Definitions and scope

Write $P=p^q$ with integer $q\ge1$, $A=aP$, $n=A-1$, $C_k=\binom nk$ and $h_i=\binom{a-1}i$. Lucas gives
$$
 C_{iP+r}\equiv h_i(-1)^r\pmod p \qquad (0\le i<a,\ 0\le r<P).
$$
These coefficients are units. Let $\omega$ denote the Teichmüller lift. Take an **even** integer $0\le e<p-1$, and put
$$
 H_{q,e}(z)=\sum_{k=0}^n\omega(C_k)^e
     \exp_p\!\left(z\log_p(C_k/\omega(C_k))\right),\qquad z\in\mathbb Z_p.
$$
The exponent need not lie in the defining integer class. At nonnegative integers $z\equiv e\bmod(p-1)$ this is the usual unsigned binomial power sum. We study **one row**, not its difference from another level.

**Theorem.** For each fixed $p,a$:

1. A rational zero must be a nonnegative integer. At every positive level,
   * $0$ is a zero iff $\sum_{i=0}^{a-1}\omega(h_i)^e=0$ as an exact cyclotomic equality. This is impossible for odd $a$.
   * $1$ is a zero iff $a$ is odd and $h_i^{e-1}=(-1)^i$ in $\mathbb F_p$ for all $0\le i<a$.
2. Let $\mathcal E$ consist of the distinct pairs $(q,m)$ with $q\ge1$ and $m\in(\mathbb Q\cap\mathbb Z_p)\setminus\{0,1\}$ for which **some** even class has $H_{q,e}(m)=0$. Then $|\mathcal E|\le2$. At most one pair has $q=1$ and at most one pair has $q\ge2$; the same $m$ never occurs at two levels. A pair requires odd $a\ge3$, odd integer $m\ge3$ and $P\ge200$. The proof supplies explicit necessary tests. No existence of such a pair is asserted.
3. If $a>(p+1)/2$, then $1$ is not a zero and each pair in $\mathcal E$ admits at most one even class. Such a pair requires
   $$
      p\equiv3\bmod4,\qquad m\equiv e+(p-1)/2\pmod{p-1}.
   $$
   For $b=p-a$ and $b+e\le p/100$, **no nonzero rational zero occurs**, regardless of $p\bmod4$.

The nonintegral rational exclusion invokes the [ordinary-rational-exponents theorem, part 1](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/ordinary-rational-exponents.md) for the uncorrected sums $S_q$. Its hypotheses here are exactly $p\ge5$, $1\le a<p$, even class, $q\ge1$, and a reduced denominator $>1$ prime to $p$. For even $a$ we use the [even-multiplier theorem](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/even-multiplier-integer-zero-exclusion/README.md), which excludes every nonzero integer at positive levels. The rest of the integer argument is given here.

## 2. Integer exponents and a forced sign vector

For integer $m$ the summands are algebraic numbers $\omega(C_k)^{e-m}C_k^m$. Work in a complex embedding. Negative $m$ are excluded since the endpoints contribute $2$ and all the other terms have combined modulus at most $(n-1)/n$. At zero Lucas gives $P\sum_i\omega(h_i)^e$. For odd $a$ the center term is a unit in the ring of algebraic integers, while all remaining terms pair to a multiple of $2$.

Now $a$ is odd, $n$ even. Write $b_k=2^{-n}C_k$, $x=b_{n/2}$, and $c=(a-1)/2$. For positive even $m$ every block of length $P$ has constant phase. The central block has strictly more than half the total mass already at $m=2$: after normalization, $C_k^2$ gives the hypergeometric law of the number of marked objects in a sample of $n$ out of $2n$ with $n$ marked, of mean $n/2$ and variance $n^2/[4(2n-1)]$. The outside probability is at most
$$
 \frac{n^2}{(2n-1)(P+1)^2}<\frac12
$$
by Chebyshev, since $2n^2/(2n-1)\le n+1<P^2$. Multiplying by $C_k^{m-2}$ only increases the central share. Thus no cancellation occurs.

For any positive $m\ge A/2$, the central entry alone dominates. Indeed
$$
 -\log(b_{n/2-r}/x)=2\sum_{s=1}^r\operatorname{atanh}((2s-1)/A)\ge 2r^2/A
 \quad(1\le r\le n/2).
$$
The relative off-center mass is at most $2\sum_{r\ge1}\exp(-r^2)\le 2\exp(-1)/(1-\exp(-3))<1$.

Suppose $m$ is positive odd. The phases within block $i$ are $\lambda_i(-1)^r$, where $\lambda_i=\omega(h_i)^{e-m}$ and $\lambda_{a-1-i}=\lambda_i$. For $1\le j\le c$ put
$$
 B_j=\sum_{r=0}^{P-1}(-1)^r b_{(j-1)P+r}^m,\qquad u_j=b_{jP-1}.
$$
These left outer blocks satisfy
$$
 u_j^m/2\le B_j\le u_j^m,\qquad
 \sum_{d<j}B_d\le u_j^m/(\exp(2m)-1).                         \tag{1}
$$
Indeed the binomial entries there increase and are convex: the consecutive second-difference sign at an interior index $k$ is the sign of $(n-2k)^2-(n+2)$, positive since $n-2k\ge P$ and $P^2>A+1$. Positive integral powers preserve this convexity. For the lower bound subtract the two endpoints from twice the odd alternating sum and pair successive increments; the upper bound follows from monotonicity. The $P$ backward ratios give $u_{j-1}/u_j\le(j/(a-j))^P<\exp(-2)$ for $j\ge2$, since $a-2j\ge1$ and $P>a$.

At a zero all the $\lambda_i$ are real signs. Normalize by $\lambda_c$. The central block is then rational; each outer block and its reflection contribute twice its phase times $B_j$. If $j$ is largest with nonreal normalized phase $\eta=\lambda_{j-1}/\lambda_c$, some conjugate has imaginary part of magnitude at least $1/2$: $\eta-\bar\eta$ is a nonzero algebraic integer of nonzero integer norm in the cyclotomic field, and conjugation commutes with its automorphisms. Under this embedding, (1) gives $\sum_{d<j}B_d<B_j/2$ even at $m=1$, impossible in the imaginary part. Thus every normalized phase is real, and $\lambda_0=1$ forces every original phase to be real too.

Let $\nu$ be the odd part of $p-1$. Then necessarily
$$
 h_i^{e-m}=s_i:=h_i^\nu\in\{1,-1\}\pmod p\quad(0\le i<a).       \tag{2}
$$
Indeed the order of $h_i$ divides $2(e-m)$, with $e-m$ odd; its $2$-part divides $2$, and its odd part divides both $e-m$ and $\nu$. Hence the real sign vector, when possible, is fixed by $a,p$, independently of $q,m,e$. From now on take $s_i$ as actual signs.

## 3. One alternating reference

Define
$$
 J=\sum_{k=0}^n(-1)^{k-n/2} b_k^m.
$$
For $m=1$ this is zero. For $m\ge2$ it is positive: the trigonometric polynomial $\cos^n(\theta/2)$ has Fourier coefficients $b_{n/2+r}$ at frequencies $r$. Its $m$-fold circle convolution with normalized Haar measure, evaluated at $\pi$, equals $J$ and has a positive integrand near equal angles $\pi/m$.

Compare $s_i/s_c$ to $\epsilon_i=(-1)^{i-c}$, the globally alternating pattern in blocks. The latter gives $(-1)^{(P-1)/2}J$. If there is no mismatch, $m=1$ gives zero and higher $m$ cannot. Otherwise the last left mismatch is at block $j-1$, where
$$
 j=\max\{1\le d\le c:s_{d-1}=s_d\},\qquad
 \ell=a-2j,\qquad t=\ell/a.
$$
Indeed starting at the center, the first failure of adjacent alternation is the first mismatch. At a zero,
$$
 (-1)^{(P-1)/2}J=4\sum_{d:\,1\le d\le j,\ s_{d-1}/s_c\ne\epsilon_{d-1}}
                         \epsilon_{d-1} B_d.
$$
The right side has the nonzero sign $\epsilon_{j-1}=(-1)^{(\ell+1)/2}$ by (1). This proves the stated $m=1$ test, including $a=1$ (no outer blocks); for $a=1$ no higher $m$ survives. For $m\ge3$, with $u=u_j$, we have
$$
 \frac{P-1}{2}\equiv\frac{\ell+1}{2}\pmod2,\qquad
                       1<J/u^m<4.02.                          \tag{3}
$$
The bounds follow from (1), using $\exp(6)>400$.

## 4. A uniform resonance window when $P\ge200$

Throughout this section $m\ge3$ is a remaining odd integer, $m<A/2$ (so $m\le n/2$), and $n\ge599$. Let
$$
 D(t)=\tfrac12[(1+t)\log(1+t)+(1-t)\log(1-t)],\quad
 G=\cos(\pi/(2m)),\quad W=A/m,
$$
$$
 \lambda(m)=m(-D(t)-\log G),\qquad F(m,P)=A\lambda(m)-\tfrac12\log W.
$$
We prove the necessary conditions
$$
             1.5<mt<\pi/2,\qquad 0.9<F(m,P)<1.8.              \tag{4}
$$

### Binomial and Fourier bounds

First
$$
 -\log(u/x)\ge AD(t)+t.
$$
Indeed the product formula in Section 2 has $r=(\ell P+1)/2$. The doubled sum of $\operatorname{atanh}$ at the odd numerators $1,3,\ldots,\ell P$ dominates $A\int_0^t\operatorname{atanh}(z)\,dz=AD(t)$ by right endpoints. Apply that argument to the increasing remainder $\operatorname{atanh}(z)-z$; the linear term exceeds its integral by $t+1/(2A)$. Also
$$
 \sqrt{2/(\pi A)}\le x\le\sqrt{2/(\pi n)}.
$$
For example the integrals of $\cos^k$ on $[0,\pi/2]$ for $k=n-1,n,n+1$ are $1/(nx),\pi x/2,1/(Ax)$, respectively.

Put $Z=(2/(\pi n))^{m/2}\sqrt{\pi n/(2m)}$. We need
$$
    2\alpha G^{mn}Z G^{m-1}\le J\le 2(1.001)G^{mn} Z,          \tag{5}
$$
where $\alpha=.38$; we may take $\alpha=.899$ if $m/n<1/125$.

Represent convolution angles in $[-\pi,\pi]$ and split by their real sum $r\pi$, $r$ odd. Each integral uses the first $m-1$ coordinates with density factor $(2\pi)^{1-m}$ and the last angle determined by the sum. Boundary-only slices contribute nothing. Write $\phi(\theta)=\log\cos(\theta/2)$ on the interior. Since $\phi''\le-1/4$, centering at $r\pi/m$ gives a global Gaussian upper bound with exponent $-n\sum y_i^2/8$ on the slice $\sum y_i=0$. The integral over the unrestricted slice in these coordinates equals $Z$: more generally replacing $8$ by $8g^2$ gives $Zg^{m-1}$ by the Gaussian sum density, or the determinant $m$ of $I+\mathbf 1\mathbf 1^\top$ in dimension $m-1$. Also
$$
 \phi(r\pi/m)\le\log G-\frac{\pi^2(r^2-1)}{8m^2}
$$
by integrating $\phi'(\theta)\le-\theta/4$ for positive angles and using symmetry. The sum over positive odd lifts relative to the first peak is at most $1+1/(\exp(\pi^2 n/m)-1)<1.001$, proving the upper bound.

For the lower bound use both lifts $\pm\pi$. At $\theta_0=\pi/m$, for $|y|\le1/3$ we have
$$
 \phi(\theta_0+y)\ge\log G+\phi'(\theta_0)y-y^2/(8G^2)
        -.30\left(\theta_0|y|^3/6+|y|^4/24\right).
$$
This is Taylor's integral remainder: $|\phi'''(s)|\le |s|/(8\cos^3(s/2))<.30|s|$ for $0<|s|\le1.4$, since $\cos(.7)>.75$. The linear terms cancel. In the normalized Gaussian slice with $g=G$, each marginal has variance $(4G^2/n)(1-1/m)\le4/n$ (project independent centered Gaussians onto the zero-sum subspace). Thus $\mathbb E|y|^3\le\sqrt{\mathbb E y^2\,\mathbb E y^4}<14n^{-3/2}$ and $\mathbb E y^4\le48/n^2$. The expected total penalty, including the factor $n$, is at most
$$
 .30\left(7\pi/(3\sqrt n)+2m/n\right).
$$
The probability lost outside the cube is at most $2m\exp(-n/72)$ by Gaussian tails. Subtract both bounds from $1$ using $\exp(-z)\ge1-z$ on the cube. Since $n\exp(-n/72)$ decreases for $n\ge599$ and $\exp(8)>2800$, the remaining fraction exceeds $.38$ for $m/n\le1/2$ and $.899$ for $m/n<1/125$. Reflection gives the second equal contribution. This proves (5).

### From the two bounds to (4)

If $\lambda(m)\le0$, (5) and the upper bounds on $u/x,x$ give
$$
 J/u^m\ge .76\sqrt{\pi n/(2m)}\,G^{-1}\exp(mt)>5,
$$
because $mt=\ell P/W\ge P/W$, $\sqrt W\exp(P/W)\ge\sqrt{2\exp(1)P}$ and $n/A\ge599/600$. This contradicts (3). Therefore $D(t)<-\log G$. Since $D(t)>-\log\cos t$ for $0<t<1$, we have $mt<\pi/2$. The comparison follows by integrating $\operatorname{atanh}t>\tan t$, whose derivative comparison follows from $\sin t<t$.

Now $W>2P/\pi>127$ and $n/m>125$. For the other side of the tip estimate, convexity of $\operatorname{atanh}$ gives the midpoint bound
$$
 -\log(u/x)\le A\int_0^{t+1/A}\operatorname{atanh}(z)\,dz
            \le AD(t)+\operatorname{atanh}(t)+1/A,
$$
since $t+1/A<.526$ and the derivative is less than $2$ there. Combining this with (5) and the two bounds on $x$ gives
$$
 .89\sqrt{2\pi}\exp(mt-F)< J/u^m
       <1.57\sqrt{2\pi}\exp(m\operatorname{atanh}(t)-F).       \tag{6}
$$
Indeed the lower factor is at least $.899\sqrt{n/A}/G$. The upper one is at most $1.001\,G^{-m}\exp(m/(2n)+m/A)$, less than $1.57$: $G^{-m}\le(2/\sqrt3)^3<1.54$ by concavity of $\log\cos$ and $m\ge3$.

We have $m\operatorname{atanh}(t)<3\operatorname{atanh}(\pi/6)<7/4$ by increase of $\operatorname{atanh}(t)/t$ and $\pi<22/7$. Thus (3),(6) first give $F<7/4+\log4<3.15$. If $mt\le1.5$, then $t\le1/2$ and
$$
 D(t)/t^2\le1/2+t^2/12+t^4/[30(1-t^2)]<.525
$$
by the power series. Hence
$$
 F>(1.23-.525\cdot1.5^2)W-\tfrac12\log W>3.15,
$$
using $-\log G\ge\pi^2/(8m^2)$, $W>127$ and increase of the last expression. This proves $mt>1.5$. The term just before the tip has ratio to the tip at most $(j/(a-j))^m\le\exp(-2mt)$ after taking powers. Pairing the earlier terms gives $B_j/u^m\ge1-\exp(-2mt)$. Thus $J/u^m>4(1-\exp(-3)-1/(\exp(6)-1))>3.78$. Substitution in (6) now yields
$$
  F>1.5+\log(.89\cdot2.5/4.02)>.9,\qquad
  F<7/4+\log(1.57\cdot2.51/3.78)<1.8.
$$
All constants are uniform in the level; in particular (4) has no asymptotic remainder depending on $q$.

## 5. Finite widths and the two-pair conclusion

For $P<200$, the supplied `verify.py` exhausts $p\ge5$ prime, $P=p^q$, odd $3\le a<p$, using only Sections 2–3 and **not** the Gaussian estimates. Of 2,058 triples, 1,078 meet the real-sign requirement $h_i^\nu=\pm1$ for all $i$, and 697 have a last equal pair and the parity in (3). The script takes **every** odd $3\le m<A/2$ on these, 1,859,332 tests in all, without imposing any additional restriction from $e$. It evaluates
$$
 \sum_{k=0}^n s_{\lfloor k/P\rfloor}(-1)^{k\bmod P} C_k^m
$$
successively modulo $31,37,41,43,47,53,59,61$ on surviving exponents. For each test prime $l$, Lucas enumerates precisely the indices whose digits lie under the digits of $n$ in base $l$; all others vanish modulo $l$. Group these indices by $C_k\bmod l$, add their signed multiplicities and reduce $m$ modulo $l-1$ on the nonzero residues. The respective survivor counts are $263062,39005,11038,581,43,22,1,0$. Nonzero modulo even one prime excludes an exact zero. This closes the finite range.

At larger widths fix $a,p$. There is at most one $t$ from (2) and the last equal pair. Extend $\lambda$ and $F$ to real $z\ge3$ in place of $m$. With $y=\pi/(2z)$,
$$
 \lambda'(z)=-D(t)-\log\cos y-y\tan y
 \le -t^2/2-\pi^2/(8z^2)
$$
by $D(t)\ge t^2/2$ and $\int_0^y\tan v\,dv\le y\tan y/2$ from convexity. In $3\le z<\pi/(2t)$ this implies $\lambda'(z)<-t^2$. Moreover
$$
 \partial_z F\le -At^2/2-\pi^2A/(8z^2)+1/(2z)<-1.
$$
Indeed the last two terms increase up to $\pi/(2t)$; at that endpoint the full right side equals $-P\ell^2/a+\ell/(\pi a)<-1$ since $P\ge a+2$. By (4) there is at most one integer per level.

For $q\ge2$, $P\ge200$ we have $a<\sqrt P$ and $W<P^2$. At every candidate
$$
 0<a^2\lambda(m)<\frac{a(1.8+\log P)}P
       \le\frac{1.8+\log P}{\sqrt P}<1,
$$
the final expression decreasing from $P=200$. Since $a^2\lambda'(z)<-\ell^2\le-1$, this leaves at most one integer over **all** those levels. Nor can the same integer occur at two different widths anywhere: for $P'=RP$ with $R\ge p\ge5$,
$$
 F(m,P')-F(m,P)=(R-1)\big(F(m,P)+\tfrac12\log W\big)-\tfrac12\log R>.9
$$
at the smaller candidate, using (4) and $W>127$. This excludes repetition even between $q=1$ and a higher level. All counts here concern necessary candidates, not evidence that any candidate is a zero.

## 6. The long-multiplier and moving-offset regions

Take $a>(p+1)/2$ odd. Any odd positive integer zero forces (2), including at $m=1$. Thus each of the $a-1$ adjacent ratios
$$
 h_i/h_{i-1}=(a-i)/i \quad (1\le i<a)
$$
in $\mathbb F_p^\times$ has $2(e-m)$th power one. They are distinct since $a\ne0\bmod p$. No proper subgroup contains more than $(p-1)/2$ elements, so $(p-1)\mid2(e-m)$. As $e-m$ is odd, $p\equiv3\bmod4$ and $e-m\equiv(p-1)/2\bmod(p-1)$. Hence at most one class occurs per pair. At $m=1$ the ratios would **all** have $(e-1)$st power $-1$ by the exact test; exponent $(p-1)/2$ gives $-1$ on only half the group. This is impossible.

Assume $b=p-a$ and $b+e\le p/100$. The even-multiplier case was settled already. Otherwise $b\ge2$, $p\ge200$, $a\ge.99p>(p+1)/2$. Any remaining candidate has
$$
 m=(k+1/2)(p-1)+e,\qquad k\ge0,
$$
since $e\le p/100$. Write $v=m/a\ge1/2$. By (4), $\ell$ can only be $1$ or $3$, and $k\ge2$ is impossible. For $k=0$ we have $v\le51/99<.516$; for $k=1$ we have $v\le151/99<1.53$. Thus:

* If $\ell=1$, then $mt<1.53$ and $W>127$.
* If $\ell=3$, necessarily $k=0$, so $mt<1.55$ and $W>386$.

In both cases $m\ge100$ and $t<\pi/(2m)<1/60$. The same series bound as in Section 4 now gives $D(t)/t^2<.501$. Hence
$$
 F>(1.23-.501(mt)^2)W-\tfrac12\log W>1.8
$$
in each of these two ranges, by the respective endpoint bounds and monotonicity in $W$. This contradicts (4) and finishes the theorem.

## 7. Consequence for the two moving roots

Use the rational constants $C,J,D$ of [3139, Theorem 1](https://github.com/blakestone-x/math/blob/d8b1a12b6bddce820807594660eb08e7f4ff2b9e/Franel-lifts/moving-anchor-cofinite-odd-prime-roots-3139/theorem.md) (the $J,D$ there are **not** our Fourier sum and entropy function). For $b\ge2$, even $e\ge2$, $p>be+1$, $b+e\le p/100$ and $p$ dividing none of their three reduced numerators, the two simple roots lie in the distinct **nonzero** residues $-1/b,eC/J\bmod p$. Both are irrational by Section 6, for every finite $q\ge1$. For fixed $b,e$ these hypotheses hold at every sufficiently large prime since all three constants are nonzero. At $b=1$ the second root in the generic regime is exactly $0$: $h_i\equiv(-1)^i(i+1)\bmod p$, and the sum of the $e$th powers of all Teichmüller units is zero for $0<e<p-1$. The nonzero root there is irrational in our region.

The two uniform ranges of 3139, Section 4 also carry over for $b\ge2$: for each fixed $\epsilon>0$ all sufficiently large primes work simultaneously for $be\le(1-\epsilon)\log p/\log\log p$, and a relative-density-one set of primes works simultaneously for $be\le\sqrt p/(\log p\log\log p)$. Indeed $b+e\le be$ in this range of parameters. In the 3139 height argument the extra integer $BC$ with $B=e(b!)^e\operatorname{lcm}(1,\ldots,be+1)$ is nonzero and $0<BC\le B$ by its integral estimate. Thus including its prime divisors adds at most the same $O(Y^2\log^2Y)$ logarithmic cost over pairs $be\le Y$, with the same single-pair bound $\log B\le be\log(be)+O(be)$.

These are assertions about irrationality, **not** transcendence. They do not apply to the limiting roots, level zero, roots of differences of rows, or odd classes. A surviving resonance test does not prove existence.

## 8. Reproduction and relation to prior work

Run `python3 -IB verify.py` with standard-library Python 3.9+ and compare to `replay.txt`. In addition to the exhaustive small-width test, the script checks rational margins in the proof using $3.14<\pi<22/7$, positive Taylor sums for exponentials and $\exp(v)\le1/(1-v)$ for $0\le v<1$. It compares the modular filter to 480 direct binomial tests. The analytic argument, not finite sampling, covers all $P\ge200$.

The single-row argument adapts the real-sign, alternating-reference and tilted Gaussian methods in [no common bisection](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/odd-exponent-transfer/no-common-bisection.md) and the [depth-two transfer window](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/odd-exponent-transfer/depth-two-one-exponent.md). The transfer results control equalities of two normalized moments; vanishing of a single row is a different condition. Here a fixed sign vector controls all levels, the single-row resonance width is uniform in the level, and the adjacent ratios enforce a half-period lattice on long rows. Exact antecedents and comparison texts are pinned in `antecedents.tsv`.

A targeted search on 2026-12-15 for Franel rational zeros, signed binomial powers and binomial bisection also found Ionascu, Martinsen and Stănică, [Bisecting binomial coefficients](https://arxiv.org/abs/1610.02063), Ionascu, [A variation on bisecting the binomial coefficients](https://arxiv.org/abs/1712.01243), and Castro, González and Medina, [Diophantine equations with binomial coefficients and perturbations of symmetric Boolean functions](https://arxiv.org/abs/1701.08409). These address first-power bisection or weighted first-power relations, not the above uniform higher-power statement. This is a limited prior-art check, not a priority claim or external review.
