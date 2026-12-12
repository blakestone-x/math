# Fresh adversarial audit of the degree-five correction certificate

**Date:** 2026-12-12  
**Files audited:** `degree5-bound.md`, `certify_degree5.py`, and
`check_degree5.py`, against the normalization in
`transport-extensions/asymptotics/limit.md` and the preceding correction
construction.  This is an internal independent review, not external peer
review.

## Verdict

The claimed strict endpoint

\[
\boxed{c_*<-2.445}
\]

survives this audit.  I independently reconstructed the modal energy, central
normalization, inner and outer resistance limits, and the transfer to (c_*).
I found no reversed inequality, omitted positive tail, invalid monotonicity
claim, or counterexample to a cell bound.

A fresh execution of the exact rational certificate exited successfully:

```text
components -1.1121828178885527 0.16466666666666666 -0.09780366042367775 1.4249904159429378
certified upper diagnostic -2.44549275819726
```

The comparison with (-2.445) is an exact `Fraction` assertion, not a
floating-point test.  A separate fresh execution of the symbolic/high-precision
checker returned

```text
E      = -1.1121866361525263303995746576728727534487162712593
center =  0.16466666666666666666666666666666666666666666666667
A      = -0.098962945998652414104900943256870227413328055868916
I      =  1.424949664616377123999257608616309322101393666357
c      = -2.4457937219886369215048612321445930257723811460947
```

As stated by the author, the conclusion is conditional on the existing
functional-analytic existence/insertion argument.  This audit establishes the
explicit trial and certificate conditional on that reduction; it is not a new
formal verification of the reduction itself.

## 1. Exact modal-energy reconstruction

Set

\[
 P(z)=1+\frac{11}{4}z-16z^2+136z^3-321z^4+330z^5,
 \qquad h(z)=z^2(1-z)^2P(z),
\]

and

\[
 w_k(z)=2kh(z)e^{-kz}.
\]

The profile is smooth and clamped.  For every clamped (w), integration by
parts gives

\[
 E_k(w)=\int_0^1(k^{-2}w''{}^2+2w'{}^2+k^2w^2)\,dz
       =\int_0^1(w''/k-kw)^2\,dz.
\]

Moreover,

\[
 w_k''/k-kw_k=2e^{-kz}(h''-2kh').
\]

There are two members in the reflected pair, so one sixteenth of the pair's
energy is

\[
 d_k=\frac{2E_k(w_k)}{16}
 =\frac12\int_0^1e^{-2kz}(h''-2kh')^2\,dz.
\]

I expanded this expression independently and integrated each monomial using

\[
 \int_0^1z^m e^{-2kz}\,dz
 =\frac{m!}{(2k)^{m+1}}
 \left(1-e^{-2k}\sum_{q=0}^m\frac{(2k)^q}{q!}\right).
\]

The nonexponential coefficients recovered were exactly

\[
\begin{array}{c|rrrrrrrr}
j&1&2&3&4&5&6&7&8\\ \hline
a_j&1&9/4&-3855/32&17169/8&54513/8&-12438495/8&
938256525/16&-11661236685/8
\end{array}
\]

and

\[
\begin{array}{c|rrrrrrr}
j&9&10&11&12&13&14&15\\ \hline
a_j&53461495395/2&-369848472525&3840753048300&
-29144301313050&152885090565900&-496093855257000&
750967762545000.
\end{array}
\]

The independently recovered exponential coefficients were

\[
\begin{array}{c|rrrr}
j&1&2&3&4\\ \hline
b_j&-281961/16&-6437313/16&-233326845/32&-841773573/8
\end{array}
\]

\[
\begin{array}{c|rrrr}
j&5&6&7&8\\ \hline
b_j&-2497301307/2&-24864443325/2&-1676607535305/16&
-5984798410395/8
\end{array}
\]

\[
\begin{array}{c|rrrr}
j&9&10&11&12\\ \hline
b_j&-8987720922495/2&-22398675593175&-90509032908000&
-285728519364750
\end{array}
\]

\[
\begin{array}{c|rrr}
j&13&14&15\\ \hline
b_j&-662632905141900&-1005841669833000&-750967762545000.
\end{array}
\]

Thus every (b_j) is strictly negative, exactly as required by the
certificate.  There is no unrepresented Laurent term.

For the central profile (w_c=2\sqrt6,z^2(1-z)^2) at radius five,

\[
 E_5(z^2(1-z)^2)=\frac{247}{2250}
\]

and hence

\[
 \frac{E_5(w_c)}{16}
 =\frac{24}{16}\frac{247}{2250}
 =\frac{247}{1500}
 =\frac{6\cdot247}{250\cdot36}.
\]

This matches the `center` fraction in the program.  No factor of two is
missing: (d_k) already represents a reflected pair, whereas the central
profile is a single symmetric profile.

## 2. Polynomial positivity and endpoint monotonicity

The derivative used by the code is

\[
 P'(z)=\frac{11}{4}-32z+408z^2-1284z^3+1650z^4.
\]

I independently recomputed its Bernstein coefficients after the affine
substitution (z=(i+t)/8) on each of the eight cells.  The smallest coefficient
on the respective cells is

\[
\frac74,\ \frac{6185}{2048},\ \frac{849}{128},\
\frac{26713}{2048},\ \frac{251}{8},\ \frac{164697}{2048},\
\frac{24145}{128},\ \frac{807209}{2048}.
\]

Every number is positive; the global Bernstein margin is (7/4).  The
power-to-Bernstein conversion in `certify_degree5.py`,

\[
 b_j=\sum_{q=0}^j c_q\frac{\binom jq}{\binom4q},
\]

is the correct conversion for a quartic in ascending powers.  Therefore
(P'>0) on ([0,1]), and (P(z)\ge P(0)=1).  The endpoint choices
`poly(l)` and `poly(1-r)` used in the variance lower bounds have the correct
direction.

## 3. Resistance identity and limiting asymptotics

On the lower half of the slab, direct squaring and summation give

\[
 \frac{q_n(r)}r=V_n(r)
 =4r^3(1-r)^4\left[
 P(r)^2S_{5,n}(r)+P(1-r)^2S_{5,n}(1-r)+6\right],
\]

where (S_{5,n}(r)=\sum_{k=5}^n k^2e^{-2kr}).  The central coefficient is
six because ((2\sqrt6)^2=24=4\cdot6).  Passing to the infinite sum gives the
displayed (V), using

\[
 S_5(r)=\frac{x^5((5-4x)^2+x)}{(1-x)^3},\qquad x=e^{-2r}.
\]

For (e^{-T}=\lambda/n), (lambda=9/16), the half-resistance is exactly

\[
 \int_0^{1/2}\frac1{V_n(r)+\lambda/(nr)}\frac{dr}{r}.
\]

At (r=t/n), the same-wall sum tends to

\[
 4t^3\int_0^1x^2e^{-2tx}\,dx
 =1-(1+2t+2t^2)e^{-2t}=1-G(t).
\]

Since (P(0)=1), the envelope introduces no inner multiplicative constant.
The finitely omitted (k<5) terms, the reflected-wall sum, and the central
profile vanish at this scale.  The inner integrand is therefore

\[
 \frac1{\lambda+t(1-G(t))}.
\]

For fixed positive distance from the wall, the polynomial factors are bounded
and the geometric tail of (S_{5,n}) has the same exponential control as in
the companion proof.  Thus the standard split gives, on one half,

\[
 \log n-\log2+A_0+I_{9/16}+o(1).
\]

The degree-five coefficients do not alter the inner matching or create an
unaccounted boundary term.

## 4. Normalization and transfer to the correction constant

Let (E_{\rm s}=\lim_{n\to\infty}(\sum_{k=5}^nd_k-\log n)) and
(E_{\rm c}=E_5(w_c)/16).  Because each (d_k) is (1/16) of a reflected
pair's energy,

\[
 E/8=2\log n+2(E_{\rm s}+E_{\rm c})+o(1).
\]

The two half-slabs give

\[
 R_T=2\log n-2\log2+2A_0+2I_{9/16}+o(1).
\]

Since (T=\log(n/\lambda)),

\[
 P(T)-4T
 =2\left(E_{\rm s}+E_{\rm c}+A_0+I_{9/16}-\log2
 +2\log\lambda\right)+o(1).
\]

Substituting (lambda=9/16) and
(c_*=\lim(P(T)-4T)/8-3\log2) gives exactly

\[
 c_*\le
 \frac{E_0+A_0+I_{9/16}-\log2-2\log(16/9)}4-3\log2,
\]

where (E_0=E_{\rm s}+E_{\rm c}).  All pair, wall, and (C/8) factors are
consistent with the code.

## 5. Directed energy enclosure

The program's exponential table is outward rounded.  The degree-eight Taylor
sum is a lower bound for (e^{1/N}), and the added
(2/(8!N^9)) is a conservative upper remainder.  Repeated integer floor and
ceiling multiplication preserves the lower and upper enclosures up to (e^2).

For (5\le k\le50), the program multiplies the negative exponential
coefficient by a lower bound for (e^{-2k}).  A negative number times a lower
positive bound is an upper bound on the negative correction.  For (k>50),
the correction is dropped, again an upper bound.

The main Laurent coefficients with positive sign beyond the harmonic term are
exactly those at

\[
 j=2,4,5,7,9,11,13,15.
\]

The `positive` dictionary contains all and only these indices.  For each,

\[
 \sum_{k>N}k^{-j}\le\int_N^\infty x^{-j}\,dx
 =\frac1{(j-1)N^{j-1}}.
\]

Every omitted main coefficient is negative.  Finally,
(H_N-\log N>\gamma), so the finite harmonic part is itself an upper bound on
its limiting value.  `ceil_grid` is the exact ceiling on the (10^{-30}) grid,
including for negative arguments.  No favorable cancellation is needed.

One documentation sentence says the Taylor remainder is “less than twice the
first omitted term.”  The implemented addition is actually eighteen times the
ninth Taylor term, not twice it.  This is a harmless wording error: it makes the
upper enclosure looser, and it remains far above the true positive remainder.

## 6. Directed outer-resistance enclosure

The certificate uses

\[
 F_5(t):=4t^3S_5(t)
 =\left(\frac{t}{\sinh t}\right)^3e^{-7t}
 \frac{(5-4e^{-2t})^2+e^{-2t}}2.
\]

On a cell ([a,b]):

* (t/\sinh t) decreases, and the upper enclosure of (sinh b) yields a
  lower enclosure of this ratio.
* (e^{-7t}) decreases, so the right endpoint is the minimum.
* (B(x)=((5-4x)^2+x)/2=(25-39x+16x^2)/2) decreases on
  (0<x\le1).  Since (x=e^{-2t}), its cell minimum is represented by the
  left endpoint; using an upper enclosure of (x) lowers (B) further.

Thus `Fm_lower` is genuinely below (F_5) throughout the cell.

For the same-wall term, separate minima of ((1-r)^4), (P(r)^2), and
(F_5(r)) give a valid product lower bound.  The reflected term is exactly

\[
 r^3(1-r)P(1-r)^2F_5(1-r),
\]

and the reversed cell indices in the program are correct.  The central term
uses separate lower factors (r^3) and ((1-r)^4), also safe.

On the first cell, dropping every term except the same-wall term and using
(P\ge1), (B\ge1), and (sinh r/r\le e^{r^2}) gives

\[
 V(r)\ge(1-r)^4e^{-3r^2-7r}.
\]

For (N=131072) and (0\le r\le1/N), this implies
(V^{-1}-1\le14r).  One explicit verification is to use

\[
 -4\log(1-r)+3r^2+7r\le ar,qquad
 a=\frac{4N}{N-1}+\frac3N+7<11.000054,
\]

then (e^{ar}\le(1-ar)^{-1}\le1+14r).  The last coefficient inequality has
more than (2.99) of slack.

For later cells, (c=V_{\rm lower}^{-1}-1) is a pointwise upper bound on the
numerator.  When (c\ge0), division by the left endpoint gives an upper
integral; when (c<0), division by the right endpoint does.  The code applies
this sign rule correctly and rounds the resulting contribution upward.

## 7. Directed inner-resistance enclosure

Let

\[
 D(t)=\frac9{16}+t(1-G(t)),\qquad
 G(t)=(1+2t+2t^2)e^{-2t}.
\]

Since (G'(t)=-4t^2e^{-2t}),

\[
 D'(t)=1-G(t)+4t^3e^{-2t}>0\quad(t>0).
\]

Therefore (1/D(t)) decreases and its left Riemann sum on ([0,8]) is an
upper bound.  The table gives an upper bound for (G), hence a lower bound for
(D) and an upper bound for the reciprocal.  The exact assertion `den>0`
also holds for every rounded cell.

For (t\ge8),

\[
 \frac1{9/16+t(1-G)}-\frac1{9/16+t}
 =\frac{tG}{(9/16+t(1-G))(9/16+t)}\le G,
\]

because (tG(t)<9/16) there.  Indeed (tG(t)) decreases from (t=8) onward
and its value at eight is already far below (9/16).  Furthermore,

\[
 \int_8^\infty G(t)\,dt=\frac{163}{2}e^{-16}<82e^{-16}
\]

and

\[
 -\log(137/128)<-18/265.
\]

The latter follows already from a short positive atanh partial sum, with more
than (2.61\times10^{-5}) margin.  The exponential table makes the implemented
(82e^{-16}) an upper enclosure.  Every logarithm in the final expression has
a negative coefficient, so use of the lower atanh bounds has the correct upper
direction.

## 8. Weakest remaining links

1. The exact degree-five certificate is sound and the (-2.445) statement has
   approximately (4.93\times10^{-4}) certified numerical slack.
2. The high-precision value is about (3.01\times10^{-4}) more negative than
   the rational enclosure, consistent with conservative cell bounds rather
   than a discrepancy.
3. The important remaining mathematical dependency is the existing proof that
   the finite correction exists and is identified by the (P(T)-4T) limit.
   The degree-five computation neither strengthens nor independently verifies
   that theorem.
4. The executable assertions certify the arithmetic endpoint, but a
   publication-quality presentation should keep the short analytic proofs of
   polynomial monotonicity, the first-cell constant, and the (I_{9/16}) tail
   beside the code.
5. This is an internally reviewed improved upper bound, not an externally
   refereed theorem and not a determination of the constant.

