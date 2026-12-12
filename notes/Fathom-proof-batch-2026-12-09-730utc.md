# Real moments and logarithmic tails for the Layman shift count

Let \(T(n)\) count all positive shifts with an odd ordered solution
count, as in [batch 729](Fathom-proof-batch-2026-12-09-729utc.md).
Write \(m=n\) for odd \(n\), \(m=n/2\) otherwise, \(D(m)=\tau(m^2)\),
\(C=1+\sqrt2\), and
\[
 W(m)=\#\{d\mid m^2:m/C\le d\le m\},\qquad
 Y(n)=1+T(n)=\frac{D(m)+3}{2}-W(m).
\]

**Real moments.** For every fixed \(r\in\mathbb R\) put
\[
 k_r=3^r,\quad F_r(z)=\sum_{a\ge0}(2a+1)^r z^a,\qquad
 G_r=\prod_p(1-1/p)^{k_r}F_r(1/p).
\]
Then
\[
 \sum_{n\le X}Y(n)^r
 = \frac{2^{-r}G_r}{\Gamma(k_r)}
   \left(\frac12+\frac1{F_r(1/2)}\right)
   X(\log X)^{k_r-1}
   \left(1+O_r((\log\log X)^{-1/2})\right).
\]
This includes inverse moments without dropping any indices. For \(r>0\)
the same leading constant also holds for \(T(n)^r\), with the same
relative error. The sharper bounds for integer powers in batches 722
and 729 remain in force.

**Tail exponents.** Let \(L=\log\log X\), \(Z_X=\log Y(n)/L\), with
\(n\) uniform up to \(X\). If \(x>\log3\), then
\(\Pr(Z_X\ge x)=(\log X)^{-I(x)+o(1)}\); if \(0<x<\log3\), then
\(\Pr(Z_X\le x)=(\log X)^{-I(x)+o(1)}\), where
\[
 I(x)=\frac{x}{\log3}\log\left(\frac{x}{\log3}\right)
      -\frac{x}{\log3}+1.
\]
The lower-tail assertion is for fixed positive \(x\); it does not
assert the same exponent at the exact endpoint \(x=0\).

## A deterministic divisor-window bound

Let \(s\) be the number of distinct odd primes dividing \(m\).
Select a divisor of \(m^2\) uniformly by independent uniform prime
exponents. Condition on its exponent at 2. At each odd prime \(p\)
with \(v_p(m)=a\), partition the \(2a+1\) possible exponents into the
\(a\) consecutive pairs \(\{0,1\},\ldots,\{2a-2,2a-1\}\) and the
singleton \(\{2a\}\). First choose the cell independently at each
prime, proportionally to its size. Conditional on the cells, the
remaining choices are the uniform Boolean cube on \(J\) live pairs.

The window is an antichain in this cube: strict coordinatewise
increase multiplies the divisor by at least \(3>C\). A uniformly
random maximal chain meets at most one antichain element and visits
each \(j\)-set with probability \(1/\binom Jj\). Thus the fraction of
the cube in the window is at most
\(2^{-J}\binom J{\lfloor J/2\rfloor}\le\sqrt{2/(J+1)}\).
For the binomial inequality, at \(J=2h\) use the product
\(\prod_{i=1}^h(1-1/(2i))\le(h+1)^{-1/2}\), and at \(J=2h+1\)
the central fraction is at most the fraction at \(2h\).

Here \(J\) is a sum of independent Bernoulli variables with probabilities
\(q_p=2a/(2a+1)\ge2/3\). Consequently
\[
 \mathbb E(1+J)^{-1}
 =\int_0^1\prod_{p\mid m,\,p>2}(1-q_p+q_p t)\,dt
 \le \frac{3}{2(s+1)}.
\]
Averaging the conditional cube bound by Cauchy–Schwarz proves
\[
 \boxed{\quad W(m)/D(m)\le\sqrt{3/(1+s)}.\quad}
\]
Also \(D(m)/6\le Y(n)\le D(m)\): when \(s\ge1\), one odd-prime
chain gives \(W\le D/3\), and when \(m=2^a\) the window has just
\(m,m/2\) for \(a\ge1\), or only 1 for \(a=0\). Since \(W\ge1\),
the deterministic bound and the mean-value theorem for \(u^r\) on
\([1/3,2]\) give, for every real \(r\),
\[
 \left|Y(n)^r-(D(m)/2)^r\right|
 \ll_r D(m)^r/\sqrt{1+s}.
\]
The same estimate holds for \(T(n)^r\) for \(r>0\): for \(D\ge12\),
use \(T=Y-1\ge D/12\), so the scaled arguments stay in \([1/6,2]\).
When \(D<12\), the possible \(D\) and \(s\) are bounded, and enlarge
the implicit constant.

## Weighted transfer

Use [de la Bretèche–Tenenbaum, Theorem 2.1](https://tenenb.perso.math.cnrs.fr/PPP/On-SD.pdf)
on the nonnegative multiplicative functions \(D(m)^r\) and its
odd-supported restriction. Their odd-prime values are \(k_r\), so
condition (i) follows from the prime number theorem with any fixed
logarithmic saving. The omission of 2 is harmless. Condition (ii)
holds for every \(\sigma\in(1/2,1)\) because the prime-power values
are bounded by a fixed polynomial in the exponent, uniformly in \(p\).
The leading constants are \(G_r/\Gamma(k_r)\) and that constant
divided by \(F_r(1/2)\), respectively, with relative \(O_r(1/\log X)\)
by, for example, taking \(A=2\) in that theorem. The Euler product
is positive and absolutely convergent since local factors are
\(1+O_r(p^{-2})\).

For the error, apply the same theorem also to \(D(m)^r 2^{-s}\):
its local value at an odd prime is \(k_r/2\), and the same
verification gives \(\sum_{m\le X}D(m)^r 2^{-s}\ll_r
X(\log X)^{k_r/2-1}\). With \(b=k_r/(4\log 2)\),
\[
 \sum_{\substack{m\le X\\s\le b L}}D(m)^r
 \le 2^{bL}\sum_{m\le X}D(m)^r 2^{-s}
 \ll_r X(\log X)^{k_r-1-k_r/4}.
\]
On the complement the deterministic window error loses a
factor \(O_r(L^{-1/2})\). The unrestricted bound for this error
also bounds the odd-only error. Splitting the indices \(n\) into
odd \(m\le X\) and unrestricted \(m\le X/2\) proves the result.

## Elementary exponential tilting

With \(M_X(r)=\mathbb E e^{r L Z_X}\), the real moment formula gives
\(\lim L^{-1}\log M_X(r)=\psi(r)=3^r-1\). Chernoff bounds at
\(r=\log(x/\log3)/\log3\) give the asserted upper exponents:
\(r>0\) for the upper tail and \(r<0\) for the lower.
For the lower bound, fix \(y>0\) in the interior of the relevant tail
and choose \(r\) with \(\psi'(r)=y\). Under the tilted probability
\(d\Pr_r=e^{rLZ_X}\,d\Pr/M_X(r)\), the variable \(Z_X\) tends in
probability to \(y\): for fixed \(\epsilon>0\) the normalized
logarithmic upper bounds for deviations \(Z_X-y\ge\epsilon\) and
\(Z_X-y\le-\epsilon\) are respectively
\(\psi(r+t)-\psi(r)-t(y+\epsilon)\) and
\(\psi(r-t)-\psi(r)+t(y-\epsilon)\), both negative at small \(t>0\).
Changing measure back on \(|Z_X-y|<\epsilon\) bounds the
normalized log probability below by
\(\psi(r)-ry-|r|\epsilon+o(1)\).
Let \(\epsilon\) decrease to zero and \(y\) tend to \(x\) within the
tail. This establishes the exponent, not a sharp tail prefactor.

The [exact replay](../verify/layman-real-moments-730.js) checks
100,000 integer windows, 24 large prime-support fixtures,
1,952 literal Boolean cells, and 161 central-binomial bounds.
The theorem uses the proof above, not finite extrapolation or a
claim of priority.
