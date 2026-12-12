# Wilf fixed partitions with a prescribed number of one-cycles

Let \(D_{k,f}(n)\) count [A217605](https://oeis.org/A217605) partitions
of \(n\) whose support has \(k\) labels and whose part-size-to-multiplicity
involution has exactly \(f\) fixed labels. Write \(D_f(n)=\sum_k D_{k,f}(n)\).
A fixed **partition** need not have any fixed **labels**. An involution
has \(k-f\) even; if \(f=0\), then \(n\) must be even. Impose these
necessary parity conditions throughout, with the condition on \(k\)
only when prescribing \(k\).

Define, with natural logs,
\[
 U=(6n-f^3)^{1/3},\qquad T=U-f,\qquad h=\log U,\qquad
 G=h-\tfrac12\log h+\tfrac12\log\pi-1,
 \qquad I(c)=c-\tfrac12-\tfrac12\log(2c).
\]

**Theorem.** Take any sequence of nonnegative integers \(f=f(n)\) such that
\(U\to\infty\) and \(T\sqrt h/U\to\infty\). Then
\[
 \log D_f(n)=\tfrac12 T G +o(T).
\]
If also \(c_n=(U-k)h/T\to c\in(0,\infty)\), then
\[
 \log D_{k,f}(n)=\tfrac12 T\bigl(G-I(c)\bigr)+o(T).
\]
In a uniform partition counted by \(D_f(n)\), the statistic \(c_n\)
concentrates at \(1/2\), with tails exponentially small in \(T\)
outside each fixed neighborhood. These are pointwise results at exact
integer weights.

The range includes every fixed density \(f/(6n)^{1/3}\to\alpha\)
with \(0\le\alpha<2^{-1/3}\). It also permits approaching the upper
density subject to the displayed divergence condition. The theorem
does not address \(T=O(U/\sqrt h)\). In particular, for
\(K=(6n)^{1/3}\) and \(f\sim\theta K/\log K\) with \(\theta>0\),
\[
 \log D_f(n)=\frac K2(\log K-\tfrac12\log\log K+
                        \tfrac12\log\pi-1-\theta)+o(K).
\]

[Wagner, Theorem 1](https://arxiv.org/pdf/1307.6391) establishes the
half-leading logarithmic equivalent for the total count of fixed partitions.
The refinement here concerns prescribing one-cycles, including positive
densities. The proof repeats the needed estimates independently.

## 1. Upper bound with the fixed-label energy removed

Write the sorted labels as \(u_i=i+e_i\), with nonnegative nondecreasing
\(e_i\), and the involution on ranks as \(\sigma\). By expansion and
rearrangement,
\[
 n=\sum u_i u_{\sigma(i)}
 \ge B_k+\frac12\sum_i(i+\sigma(i)-k-1)^2
       +2\sum_i (k+1-i)e_i,\quad B_k=k(k+1)(k+2)/6.
\]
The square identity for consecutive labels is exact. Write the sorted
fixed ranks as \(i_j=(k-f)/2+j+z_j\) for \(1\le j\le f\).
The integers \(z_j\) are nondecreasing and their fixed contribution satisfies
\[
 \frac12\sum_{j=1}^f(2i_j-k-1)^2
 \ge A_f+2\sum_j z_j^2, \qquad A_f=\frac{f(f^2-1)}6.
\]
Indeed \(\sum_j(2j-f-1)z_j\ge0\) by monotonicity and centering.
Since \(n\ge B_k+A_f\), we have \(k\le U\) and \(f\le U\).

Fix \(a>0\), put \(t=ah/U^2\), and use negative-exponential weights.
The gap increments of \(e\) cost \(r(r+1)\) for \(r=k+1-i\).
The negative and positive \(z_j\)'s each form a multiset of nonzero
absolute values; their multiplicities determine the number of zeros
since \(f\) is fixed. Thus after extracting \(e^{-tA_f}\), both the
gaps and the fixed-rank choices together cost a factor bounded by
\[
 \prod_{r\ge1}(1-e^{-tr(r+1)})^{-1}(1-e^{-2tr^2})^{-2}
 =\exp(O(t^{-1/2}))=\exp(o(T)).
\]
For the log bound expand \(-\log(1-y)\) and use
\(\sum_{r\ge1}e^{-tmr^2}\le C(tm)^{-1/2}\).

On the remaining \(k-f\) ranks every transposition \((i,j)\)
contributes weight \(V_{ij}=\exp[-t(i+j-k-1)^2]\). The square of the
weighted perfect-matching sum equals the sum of permutation products
of \(V\) over permutations with only even cycles: the union of two
ordered matchings contributes two alternating colorings per long even
cycle, corresponding to two orientations, and a doubled edge gives
one two-cycle. Hence the matching sum is at most the square root of the
permanent on those ranks.

Here the permanent of a positive matrix of order \(m\), entries at most
1 and row sums at most \(R=1+\sqrt{\pi/t}\), is at most
\(\exp[m(\log R-1+o(1))]\). The row bound follows by Gaussian integration.
For the permanent estimate, use the [random-order entropy argument](https://doi.org/10.1006/jcta.1996.2727):
give a permutation probability proportional to its product. The log
permanent equals its entropy plus expected log product. Reveal rows in
independent uniform priority order. The conditional contribution of each
row is at most the log of the sum of available weights, by Jensen and the
entropy chain rule. Given the permutation and current priority \(v\), the
assigned column is available and each other column has probability
\(1-v\) of remaining available. Jensen and integration bound the row
contribution by \(\int_0^1\log(1+(1-v)R)\,dv=\log R-1+o(1)\).

Combining the bounds, uniformly in \(f\le k\le U\),
\[
 2\log D_{k,f}(n)\le g_a(k)+o(T),\qquad
 g_a(k)=(k-f)(G-\tfrac12\log a)+\frac{ah}{3U^2}(U^3-k^3). \tag{1}
\]
Here \(n-B_k-A_f\le(U^3-k^3)/6\), and the row errors cost \(o(T)\)
because \(k-f\le T\). Zero counts are assigned log \(-\infty\).

For \(a=1\), setting \(z=U-k\) gives
\[
 g_1(k)-TG=z(h-G)-hz^2(1-z/(3U))/U
 \le O(U(\log h)^2/h)=o(T).
\]
For \(c_n\to c\), \((g_a(k)-TG)/T\to(a-1)c-\tfrac12\log a\);
choose \(a=1/(2c)\) to obtain \(-I(c)\).

## 2. Matching across a central block

Fix \(0<b<c\). Let \(M=T\sqrt h/U\to\infty\) and set
\[
 J=\lfloor\log M\rfloor,\quad
 q=\left\lceil\frac{MJ}{2\sqrt b}\right\rceil,\quad
 L=\left\lfloor\frac{k-f-2}{2q}\right\rfloor,\quad
 s=2qL,\quad d=k-1-f-s.
\]
Then \(1\le d\le2q\) is odd, \(s\sim T\), \(LJ\sim U\sqrt{b/h}\),
\(qh=o(T)\), and \(q^2h=o(T)\). Within \([k-1]\), reserve labels
\(1,\ldots,d\). The rest, in order, form a left half of \(qL\) labels,
a central block of \(f\) fixed labels, and a right half of \(qL\) labels.
We pair each left label with a right label. Crucially, the intervening
central block adds \(f\) to **every** such pair sum, so it disappears
from the centered offsets, even at positive density.

Split each half into \(q\) consecutive bins of size \(L\), numbered from
the outer end toward the middle on both sides. Use probabilities \(w_z\)
proportional to \(e^{-z^2/(2J^2)}\) for \(|z|\le J^2\), zero elsewhere.
For \(i\ne j\) prescribe \(N_{ij}=\lfloor Lw_{j-i}\rfloor\)
matches from left bin \(i\) to right bin \(j\); take
\(N_{ii}=L-\sum_{j\ne i}N_{ij}\). The symmetric table has all row and
column sums \(L\). Each row satisfies
\(\sum_j N_{ij}(i-j)^2/L\le(1+o(1))J^2\).
The mean row entropy in nats is
\(\log J+\tfrac12\log(2\pi e)+o(1)\).
Indeed Gaussian Riemann sums give normalizer \((1+o(1))J\sqrt{2\pi}\)
and variance \((1+o(1))J^2\), hence the entropy by the log mass formula.
Removed mass goes to zero displacement. Interior row rounding changes
total absolute mass by \(O(J^2/L)\) and entropy by \(O(J^2\log L/L)\)
using the derivative of \(-x\log x\), since
\(L\min_{|z|\le J^2} w_z\to\infty\).
The at most \(2J^2\) boundary rows change the average by at most
\(O(J^2\log(2J^2+1)/q)=o(1)\), since \(J=\lfloor\log M\rfloor\).

The number of matchings is exactly \((L!)^{2q}/\prod_{ij}N_{ij}!\):
allocate the left labels among target bins and biject the incoming
labels to the right labels in each bin. By Stirling, with total error
\(O(q^2\log(L+1))=o(T)\), the log count equals
\[
 \frac{s}{2}\bigl(\log(LJ)+\tfrac12\log(2\pi e)-1\bigr)+o(T)
 =\frac T2\bigl(G+\tfrac12\log(2b)+\tfrac12-c\bigr)+o(T), \tag{2}
\]
using \(s=T-c_nT/h+O(q)\).

## 3. Exact parity and weight

If the central block's sum is not congruent to \(n\) modulo 2, exchange
its last label with the first label of the right half, carrying all
assignments along. The two labels differ by one. A required exchange
is possible because \(f=0\) is allowed only for even \(n\). Temporarily
fix label 1 and pair \(2,\ldots,d\) consecutively. The present
involution on \([k-1]\) has weight \(W\) congruent to \(n+1\) modulo 2.

For a pair between bins \(i,j\), before the possible exchange, its sum
differs from \(k+d\) by at most \(L|i-j|+L\). The exchange changes one
pair sum by at most 1. Hence relative to the full reversal sum \(k\),
the paired halves have root mean square offset at most
\((1+o(1))LJ\), since \(d=o(LJ)\). The fixed block contributed
\(A_f+fd^2/2\) to the half sum of squared offsets before the exchange,
and the exchange changes this by \(O(f+d+1)\).
The reserved labels contribute \(O(d U^2)\). All extra errors are
\(o(TU^2/h)\) since \(qh=o(T)\). The exact rank-square identity on
\([k-1]\) now gives
\[
 W\le B_{k-1}+A_f+\tfrac12(1+o(1))s(LJ)^2+o(TU^2/h)
 \le n-(c-b+o(1))TU^2/(2h).
\]
Here \(U^3-k^3=(3c+o(1))TU^2/h\), with \(O(U^2)\) lower-order terms
negligible. Thus \(v=(n-W+1)/2\) is integral and exceeds \(k\) eventually.
Replace the temporary fixed label 1 by \((1,v)\). This adds exactly
\(2v-1=n-W\), gives \(k\) labels and exactly \(f\) one-cycles, and is
injective because the prescribed exchange can be undone and the
original matching recovered.

Let \(b\uparrow c\) after taking the lower limit in (2), proving the
local result. For the total choose \(k\) nearest \(U-T/(2h)\) with
the required parity, and use \(\log U=o(T)\) to sum the upper bounds.
For concentration take \(0<\epsilon<1/2\), \(c_\pm=1/2\pm\epsilon\),
and put \(a=1/(2c_\pm)\) on the respective tails. The derivative
\(g_a'(k)=G-\tfrac12\log a-ah(k/U)^2\) is negative throughout
\(c_n\le c_-\) and positive throughout \(c_n\ge c_+\) for the respective
choices. Thus (1) costs at least \(TI(c_\pm)/2+o(T)\) in log count
relative to the total. Both rates are positive.

Run `python3 check.py` for finite checks of the centered fixed-rank
inequality, the bipartite table count, and the parity exchange and
filler including the zero-fixed-label case.
