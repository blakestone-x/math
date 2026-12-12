# Lower-order terms and support profile for fixed points of Wilf's involution

Let \(D(n)\) count the fixed partitions in [A217605](https://oeis.org/A217605).
The operation exchanges the two entries in each pair (part size, multiplicity),
then combines coincident sizes. If two positive multiplicities agree the
support shrinks, so fixed partitions have distinct positive multiplicities.
Their size-to-multiplicity map is a permutation of their support, and the
exchange replaces this permutation by its inverse. Thus the fixed partitions
are precisely the **involutive** support permutations. Merely having equal
sets of part sizes and multiplicities is insufficient.

Use \(D_k(n)\) for support size \(k\), and \(D_{k,f}(n)\) for exactly
\(f\) self-mapped labels, i.e. \(f\) one-cycles of this permutation.
The distinction between a fixed partition and a fixed label matters.
Write, with natural logarithms,
\[
 K=(6n)^{1/3},\quad h=\log K,\quad
 F(K)=K(h-\tfrac12\log h+\tfrac12\log\pi-1),\qquad
 I(c)=c-\tfrac12-\tfrac12\log(2c).
\]

**Theorem.** We have
\[
 \log D(n)=\tfrac12 F(K)+o(K).
\]
For any integer sequence \(k\) with \(c_n=(K-k)h/K\to c\in(0,\infty)\),
\[
 \log D_k(n)=\tfrac12\bigl(F(K)-K I(c)\bigr)+o(K).
\]
The same estimate holds for \(D_{k,f}(n)\) for every nonnegative
\(f=o(K/h)\) satisfying \(k-f\) even and, if \(f=0\), \(n\) even.
These parity requirements are necessary because every transposition
contributes twice a product. The support statistic \(c_n\) for a uniform
fixed partition concentrates at \(1/2\), with exponentially small tails
in \(K\) outside any fixed neighborhood.

[Stephan Wagner, Theorem 1](https://arxiv.org/pdf/1307.6391) proves the
half-leading logarithmic law for this sequence, building on
[Fill, Janson and Ward](https://arxiv.org/pdf/1203.2670) for all Wilf
partitions. The refinements here concern the next two terms, the local
support profile and the prescribed one-cycle count. These estimates are
for logarithms; no multiplicative equivalent for \(D(n)\) itself is claimed.

## Upper bound: an even-cycle permanent

Let the sorted labels be \(u_i=i+d_i\), \(1\le i\le k\), with
nonnegative nondecreasing \(d_i\), and let \(\sigma\) be an involution
on their ranks. By expanding the rank product, applying rearrangement
to the cross terms and dropping products of nonnegative gaps,
\[
 n=\sum_i u_i u_{\sigma(i)}
 \ge B_k+\frac12\sum_i(i+\sigma(i)-k-1)^2+2\sum_i(k+1-i)d_i,
 \qquad B_k=k(k+1)(k+2)/6.
\]
In particular \(k\le K\). For \(t=ah/K^2\) with any fixed \(a>0\),
the sum of the negative-exponential weights for the final gap term has
logarithm at most
\[
 \log\prod_{r\ge1}(1-e^{-tr(r+1)})^{-1}
 \le\sum_{m\ge1}m^{-1}\sum_{r\ge1}e^{-tmr^2}=O(t^{-1/2})=o(K).
\]
This follows by using increments of \(d_i\) and comparing to a Gaussian
integral. Let \(U_{ij}=\exp[-t(i+j-k-1)^2/2]\). It remains to bound
\(\sum_{\sigma^2=1}\prod_i U_{i,\sigma(i)}\) after extracting
\(\exp(t(n-B_k)+o(K))\).

Fix the set \(S\) of one-cycles and put \(A=[k]\setminus S\).
Each transposition contributes \(V_{ij}=U_{ij}^2\).
For perfect matchings on \(A\) let \(Z_A\) sum the products of \(V\)
over their edges, taking zero for odd cardinality. Then
\[
 Z_A^2
 =\sum_{\pi\text{ on }A:\text{ all cycles even}}\prod_{i\in A}V_{i,\pi(i)}
 \le \operatorname{per}(V_{A,A}).
\]
Indeed the union of two ordered matchings is a disjoint collection of
even cycles. A doubled edge has one assignment and gives a two-cycle;
every longer cycle has two alternating colorings and two orientations,
with equal product by symmetry. The identity includes the empty set.

For completeness, a positive matrix of order \(m\) with entries at most
1 and row sums at most \(R\) has permanent at most \(e^{m g(R)}\), where
\[
 g(R)=\int_0^1\log(1+(1-u)R)\,du=\log R-1+o(1)\quad (R\to\infty).
\]
Use the [random-order entropy method of Radhakrishnan](https://doi.org/10.1006/jcta.1996.2727).
Choose a permutation with probability proportional to its product of
entries. The log permanent is its entropy plus expected log product.
Reveal rows in order of independent uniform priorities. For any revealed
history the entropy chain rule and Jensen's inequality bound the current
contribution by the log of the sum of entries in available columns.
Given the permutation and the current priority \(u\), the assigned column
is available and each other column is available with probability \(1-u\).
Another Jensen bound and integration prove the estimate.

Apply this with \(R=1+\sqrt{\pi/t}\), a bound on the row sums of \(V\).
Summing over \(S\), the weighted involution count is at most
\[
 e^{k g(R)/2}\prod_i(1+U_{ii}e^{-g(R)/2})
 =e^{k g(R)/2+o(K)},
\]
since \(\sum_i U_{ii}=O(1+t^{-1/2})\). Thus uniformly in \(k\le K\),
\[
 \log D_k(n)\le\tfrac12 f_a(k)+o(K),\qquad
 f_a(k)=k(h-\tfrac12\log h+\tfrac12\log(\pi/a)-1)
              +\frac{ah}{3K^2}(K^3-k^3). \tag{1}
\]
For \(a=1\), setting \(u=1-k/K\) gives
\((f_1(k)-F(K))/K=u(\tfrac12\log h-\tfrac12\log\pi+1)-hu^2(1-u/3)\),
bounded above by \(O((\log h)^2/h)=o(1)\).
For \(c_n\to c\), the corresponding normalized difference with general
\(a\) tends to \((a-1)c-\tfrac12\log a\), minimized at \(a=1/(2c)\)
with value \(-I(c)\). These give the total and local upper bounds.

## Lower bound: symmetric transitions and exact parity

Fix \(0<b<c\). Put
\[
 J=\lfloor\log h\rfloor,\quad q=\lceil J\sqrt{h/b}\rceil,\quad
 L=2\left\lfloor\frac{k-f-3}{2q}\right\rfloor,\quad
 s=qL,\quad d=k-1-s.
\]
Then \(f+2\le d<f+2+2q\), \(d=o(K/h)\), \(s\sim K\), and
\(LJ\sim K\sqrt{b/h}\). Split the labels \(d+1,\ldots,k-1\) into
\(q\) consecutive bins of size \(L\). They will all be matched in pairs.

Use the discrete Gaussian probabilities \(w_z\) proportional to
\(e^{-z^2/(2J^2)}\) on \(|z|\le J^2\), zero elsewhere.
For \(i\ne j\) set \(M_{ij}=2\lfloor Lw_{j-i}/2\rfloor\), and set
\(M_{ii}=L-\sum_{j\ne i}M_{ij}\). The matrix \(M\) is symmetric and
unchanged by reversing both indices, including the diagonal by its
definition. Hence \(N_{ij}=M_{i,q+1-j}\) is symmetric and has every
entry even, with row sums \(L\). Prescribe \(N_{ij}\) labels from bin
\(i\) to be paired to labels in bin \(j\), so \(N_{ii}/2\) pairs lie
inside bin \(i\).

The mean row entropy of \(N/L\) is
\(\log J+\tfrac12\log(2\pi e)+o(1)\), and the mean squared bin offset
\(\sum_j N_{ij}(i+j-q-1)^2/L\) is at most \((1+o(1))J^2\) in every row.
Indeed Gaussian Riemann sums give normalizer \((1+o(1))J\sqrt{2\pi}\)
and variance \((1+o(1))J^2\), hence the entropy by the log mass formula.
Discarded or rounded mass moves to zero offset. Interior row changes have
total absolute size \(O(J^2/L)\) and entropy cost \(O(J^2\log L/L)\),
since \(L\min_{|z|\le J^2}w_z\to\infty\) and the derivative of
\(-x\log x\) on the affected positive masses is \(O(1+\log L)\).
At most \(2J^2\) boundary rows affect the average by
\(O(J^2\log(2J^2+1)/q)=o(1)\).

The number of such matchings is exactly
\[
 \frac{(L!)^q}{\prod_{i<j}N_{ij}!\,
                    \prod_i 2^{N_{ii}/2}(N_{ii}/2)!}.
\]
Indeed allocate each bin's labels among target bins, take bijections
between opposite allocations, and pair the internal labels arbitrarily.
By Stirling the log count, with error \(O(q^2\log(L+1))=o(K)\), is
\[
 \frac{s}{2}\bigl(\log(LJ)+\tfrac12\log(2\pi e)-1\bigr)+o(K)
 =\frac12\bigl[F(K)+K(\tfrac12\log(2b)+\tfrac12-c)\bigr]+o(K),
\]
using \((k-s)h=o(K)\).

To complete a matching, first fix label 1 temporarily. Among
\(2,\ldots,d\) choose exactly \(f\) fixed labels whose sum has parity
\(n\). If \(f>0\), use \(2,\ldots,f+1\), replacing the last by \(f+2\)
if necessary. If \(f=0\), the hypothesis gives the required even sum.
Pair all remaining labels there in increasing order, possible since
\(d-1-f=k-2-s-f\) is even. This is an involution on \([k-1]\);
its weight \(U=\sum_i i\sigma(i)\) has parity \(n+1\), as fixed
labels contribute squares and transpositions contribute even numbers.

The core offsets from reversal about \(2d+s+1\) have root mean square
at most \((1+o(1))LJ\): an arrow between bins \(i,j\) has absolute
offset at most \(L|i+j-q-1|+L\), so apply the bin variance bound.
The reversal sum on \([k-1]\) differs by \(d=o(LJ)\).
The other \(d\) labels contribute \(O(dK^2)=o(K^3/h)\) to the sum
of squared offsets. Using the exact square identity on consecutive
labels yields
\[
 U\le B_{k-1}+\tfrac12(1+o(1))s(LJ)^2+o(K^3/h)
 \le n-(c-b+o(1))K^3/(2h).
\]
Consequently \(v=(n-U+1)/2\) is an integer greater than \(k\) for
large \(n\). Replace the temporary fixed label 1 by the transposition
\((1,v)\). This changes the weight by \(2v-1=n-U\) and leaves exactly
\(k\) labels with precisely \(f\) one-cycles. The core matching can be
recovered by restriction, so nothing is lost in the count.

Taking \(b\uparrow c\) after the lower limit proves the local claims
(use \(f=1\) for odd \(k\), and \(f=0\) or 2 according to the parity
of \(n\) for even \(k\)). Taking \(k\) nearest \(K-K/(2h)\) proves
the total claim. For concentration, fix \(0<\epsilon<1/2\), take
\(c_\pm=1/2\pm\epsilon\), and in (1) use \(a=1/(2c_\pm)\) on the
corresponding tail. For \(c_n\le c_-\), \(f_a\) decreases with \(k\)
throughout that tail; for \(c_n\ge c_+\), it increases, by differentiation.
The boundary exponents therefore lose \(KI(c_\pm)/2+o(K)\) compared
to the log total. Summing over at most \(K\) support sizes proves
exponential concentration.

Run `python3 check.py` to test the fixed-point prefix, the even-cycle
identity, the symmetric table formula and exact prescribed parity.
