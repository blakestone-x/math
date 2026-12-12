# Wilf fixed partitions at the logarithmic saturation edge

For [OEIS A217605](https://oeis.org/A217605), a fixed partition is an
involution on distinct positive integer labels: a label occurs as many
times as its image. Repeated positive multiplicities would shrink the
support under interchange, and with distinct multiplicities interchange
reverses the arrows. Let \(D_{k,f}(n)\) count such partitions at weight
\(n\) with \(k=f+2r\) labels, \(f\) of them one-cycles, and put
\(D_f(n)=\sum_k D_{k,f}(n)\).
[Wagner's Theorem 1](https://arxiv.org/pdf/1307.6391) concerns the
leading logarithmic equivalent without prescribing the one-cycles.

Put, with natural logs,
\[
 U=(6n-f^3)^{1/3},\quad h=\log U,\quad q=U/h,\quad R=(U-f)/2.
\]
Assume \(U\to\infty\), \(R/q\to\gamma\in(0,\infty)\).
For local counts take a nonnegative integer \(r\), and set
\(c_n=(U-k)h/(2R)\). All statements concern **exact integer weights**.

For \(a,w>0\) define
\[
 p_{a,w}(x)=\frac{w}{w+2ax e^{2ax}},\qquad
 P(a,w)=\int_0^\infty\log(1+w e^{-2ax}/(2ax))\,dx,\qquad
 C=2\int_0^\infty\log(1+e^{-2z})\,dz=\pi^2/12.
\]
The last evaluation follows by series expansion and the Basel sum.
Let \(w_a\) be the unique solution of \(\int_0^\infty p_{a,w_a}=\gamma\),
and write \(p_a=p_{a,w_a}\). Define
\[
 E(a)=2\int_0^\infty x p_a(x)\,dx+\gamma/a+C/a^2.
\]
**Theorem.** If \(c_n\to c\in(0,\infty)\), choose the unique \(a>0\)
with \(E(a)=\gamma^2+c\gamma\). Then
\[
 \log D_{k,f}(n)=rh+q\left[
   a(\gamma^2+c\gamma)-\gamma\log w_a+C/a+P(a,w_a)\right]+o(q).
 \tag{1}
\]
Without prescribing \(k\),
\[
 \log D_f(n)=Rh+q\left[\gamma^2-\gamma\log w_1+C+P(1,w_1)\right]+o(q).
 \tag{2}
\]
The support statistic concentrates with exponentially small tails
on scale \(q\) outside each fixed neighborhood of
\[
 c_*=(E(1)-\gamma^2)/\gamma>1+C/\gamma.
\]
At this edge both the flexible small labels in transpositions and
a layer of one-cycle displacements affect the order-\(q\) term.
The result does not include \(R/q\to0\).

## Parameters

For fixed \(a\) the integral of \(p_{a,w}\) increases continuously from
zero to infinity as \(w\) increases, by monotonicity and exponential
tails. This also gives continuity of \(w_a\) and \(E(a)\).
If \(b>a\), the odds ratio
\[
 \frac{p_b/(1-p_b)}{p_a/(1-p_a)}
 =\frac{aw_b}{bw_a}\exp(-2(b-a)x)
\]
is strictly decreasing. Equal integrals force a single crossing,
so the first moment decreases strictly. The first moment exceeds
\(\gamma^2/2\) by comparison with the indicator of \([0,\gamma]\).
As \(a\to\infty\), let \(z e^z=w_a\); the difference of \(p_a(x)\)
from the indicator of \([0,z/(2a)]\) is bounded in absolute value by
\(e^{-|2ax-z|}\). Thus \(z/(2a)=\gamma+O(1/a)\), and the first
moment tends to \(\gamma^2/2\). This proves that \(E\) decreases
from infinity to \(\gamma^2\), and proves the inequality for \(c_*\).

## A weighted upper bound

Write \(m=f+r\) and \(W_m=\sum_{i=1}^m i^2\). The minimum weight at
\(k,f\) is
\[
 W_m+r(r+1)(m+1/2)=B_k+A_f,\qquad
 B_k=k(k+1)(k+2)/6,\quad A_f=f(f^2-1)/6.
\]
Indeed compress to consecutive ranks, which cannot increase the weight.
For a rank involution \(\sigma\) the weight becomes
\(B_k+\frac12\sum_i(i+\sigma(i)-k-1)^2\). The \(f\) fixed terms
are minimized by the central block \(r+1,\ldots,r+f\), contributing
\(A_f\); pairing the outer ranks by reversal attains this bound.
Hence \(k\le U\), \(r\le R\), and \(m\sim U\) for possible counts.
For bounded \(c_n\to c\ge0\),
\[
 \frac{n-W_m}{q^2 U}\longrightarrow \gamma^2+c\gamma.
 \tag{3}
\]
In fact \(n-B_k-A_f=(U^3-k^3)/6+O(U^2)\) and
\(U-k=2c_nR/h\), while \(r/q\to\gamma\).

Fix any \(a,w>0\), and put \(t=ah/U^2=a/(qU)\). Give a fixed label
\(i\) weight \(F_i=e^{t(m^2-i^2)}\) and a transposition \(i<j\)
weight \((w/U)e^{tm^2-2tij}\). Sum products over all finite
involutions on arbitrary supports. For a prescribed set of disjoint
transpositions, each unused label can be fixed or absent. Factoring
out \(\prod_i(1+F_i)\) leaves matching weights
\[
 A_{ij}=\frac{(w/U)e^{tm^2-2tij}}{(1+F_i)(1+F_j)}.
\]
One may work first on finite intervals and pass to the limit by
monotonicity. The fixed-label factor has log
\[
 t(m^3-W_m)+\sum_{i\ge1}\log(1+e^{-t|i^2-m^2|})
 =t(m^3-W_m)+q C/a+o(q).
\]
This is a Riemann sum with \(z=(i-m)/q\), dominated by exponential
tails since \(|i^2-m^2|\ge m|i-m|\).

Call labels \(i\le m/2\) low, all others high. All low-low and
high-high weights together sum to \(o(q)\). For both indices at most
\(m\) in the same class, the weight is at most
\((w/U)e^{-t(m^2-(j-i)^2)}\le(w/U)e^{-3tm^2/4}\).
For \(m/2<i\le m<j\) it is bounded by
\((w/U)e^{-3tm^2/4-tm(j-m)}\), and for \(m<i<j\) by
\((w/U)e^{-tm^2-2tm(i+j-2m)}\).
Geometric summation proves the claim, since \(tm^2\sim ah\).

For a low \(i\) and \(m/2<j\le m\) the weight is bounded by
\((w/U)e^{-tm(i+m-j)}\), again by factoring \(m^2-(j-i)^2\).
These weights sum to \(O(q^2/U)=o(q)\). Finally for each low \(i\)
\[
 \sum_{j>m} A_{ij}\le
 \frac{w}{U}\frac{e^{ti^2-2tim}}{e^{2ti}-1}
 \le \frac{wq}{2ai}\,e^{-3tim/2}.
\]
The middle expression tends to \(w e^{-2ax}/(2ax)\) when
\(i/q\to x>0\). Drop disjointness for the negligible edges, paying
at most the exponential of their total weight. For the remaining
edges keep only the constraint of one choice per low label,
allowing a high label to be used repeatedly. The log of the matching
factor is therefore at most \(qP(a,w)+o(q)\), by the last row bounds
and Riemann summation. The logarithmic singularity at zero is
integrable: the upper envelope \(\log(1+C_1 e^{-C_2 x}/x)\) decreases
and is integrable, for suitable positive constants.

A desired involution has weight \((w/U)^r e^{t(m^3-n)}\) in this sum.
It follows uniformly for possible supports that
\[
 \log D_{k,f}(n)\le rh-r\log w+t(n-W_m)
                   +q[C/a+P(a,w)]+o(q). \tag{4}
\]
Taking the indicated parameters proves the local upper bound.

## Exact-weight lower construction

Use \(a,w=w_a\) from (1), \(p=p_a\) and
\(v(z)=1/(1+e^{2az})\) for \(z\ge0\). Let
\(H(u)=-u\log u-(1-u)\log(1-u)\), continuously extended at 0 and 1.
The ingredients will have three asymptotic costs relative to \(W_m\),
in units of \(q^2U\):
\[
 2\int xp(x)\,dx,\qquad 4\int z v(z)\,dz=C/a^2,\qquad
 \gamma/a.
\]
All unbounded integrals below run from zero to infinity. The middle
identity is integration by parts. Their sum is exactly (3). We leave
a fixed small fraction of the third cost unused for an exact filler.

**Small labels.** Start with all \(1,\ldots,m\) fixed. Remove \(r\)
labels for the small ends of transpositions, necessarily including
1 and 2, never 3. Use the remaining \(r-2\) choices in a fixed
interval \(\delta q\le i\le Kq\), with density close to \(p(i/q)\).
Writing \(I\) for these \(r-2\) labels, for any tolerance \(\eta>0\)
we can ensure
\[
 \begin{split}
 q^{-1}\log\#\{I\}&\ge \int H(p)-\eta,\\
 \left|q^{-1}\sum_{i\in I} i/q-\int xp\right|&<\eta,\qquad
 \left|q^{-1}\sum_{i\in I}\log(i/q)-\int p\log x\right|<\eta.
 \end{split} \tag{5}
\]
For clarity, truncate to \([\delta,K]\), restoring the missing mass
on a fixed interior interval where the density stays away from 0 and
1. The changes tend to zero by integrability as \(\delta\downarrow0\),
\(K\to\infty\). Partition the truncated interval into sufficiently
fine fixed subintervals and use the average occupancy on each.
Round counts to integers, correcting the \(o(q)\) discrepancy to
\(r-2\) in one interior subinterval with slack. Binomial coefficients
and Stirling give (5); bounded continuous test functions on this
interval control all choices within bins. The squares of removed
labels total \(O_K(q^3)=o(q^2U)\).

**One-cycle boundary.** For each \(1\le j\le b=\lfloor Kq\rfloor\),
allow a hole at \(m+1-j\) and a new fixed label at \(m+j\).
Choose the hole set and new set independently but with identical
counts in each small bin of \(j/q\), using density \(v(j/q)\).
The number fixed remains \(m-r=f\). The log number of these choices
divided by \(q\) is at least \(2\int H(v)-\eta\), and
the net change of square weight divided by \(q^2U\) differs from
\(4\int z v(z)\,dz\) by less than \(\eta\). This follows by the
same binomial calculation, subtracting \(m^2\) for each changed
square (counts balance); quadratic remainders cost \(O_K(q^3)\).
Increase \(K\) if needed; for large \(n\) the two regions are disjoint.

**Large labels.** Pair 2 with \(m+b+1\). For \(i\in I\) choose
nonnegative integers \(x_i\) with
\[
 \sum_{i\in I} i x_i\le S=(1-\epsilon)\gamma q^2U/(2a),
 \quad 0<\epsilon<1.
\]
The count is at least \(S^{r-2}/((r-2)!\prod_{i\in I}i)\), by rounding
the continuous simplex down coordinatewise. In increasing order of
\(i\) let \(y_i\) be the \((x_i+1)\)-st unused positive integer.
Pair \(i\) with \(m+b+1+y_i\). This reversible operation ensures
\(x_i<y_i\le x_i+r\). The total transposition cost, excluding the
reserved 1, divided by \(q^2U\) is at most
\[
 2\int xp+(1-\epsilon)\gamma/a+2\eta+o(1),
\]
using \(m+b+1\sim U\), (5) and \(O_K(q^3)\) collision overhead.
By Stirling the log count for these large labels is at least
\[
 rh+q\left[\gamma(1+\log((1-\epsilon)/(2a)))
       -\int p(x)\log x\,dx-\eta-o(1)\right]. \tag{6}
\]
Here the leading \((r-2)\log U\) can be replaced by \(rh\), since
\(h=o(q)\); one must not replace \(r\) by \(\gamma q\) in this term.

**Exact filler.** Take \(\eta\) small enough compared to
\(\epsilon\gamma/a\). If the fixed-label sum has the wrong parity
for \(n\), exchange labels 2 and 3 throughout, at cost \(O(U)\).
There is currently no label 1. The weight \(W\) now has the parity
of \(n\), and \(n-W\) is at least a positive multiple of \(q^2U\)
by (3). Every used label is \(O_{\delta,K}(qU)=o(q^2U)\) since
\(i\ge\delta q\) in the simplex. Pair 1 with \((n-W)/2\) to reach
exact weight \(n\), with the required support and one-cycle count.
The swap is recognizable by which of 2 and 3 is paired. Undoing it
and deleting the filler recovers all choices, including the independent
boundary sets and the unused-integer code.

Combining the counts and sending \(\eta\) then \(\epsilon\) to zero,
the lower coefficient beyond \(rh\), in units of \(q\), is at least
\[
 \int H(p)+2\int H(v)+\gamma(1-\log(2a))-\int p\log x.
\]
This equals the bracket in (1): use
\(H(p)=\log(1+w e^{-2ax}/(2ax))+p[2ax+\log(2ax)-\log w]\),
\(2\int H(v)=2C/a\), and the definition of \(E(a)\).
This completes the local proof.

## Summing the supports

For bounded \(c_n\to c\ge0\), use (4) with \(a=1,w=w_1\) and
\(rh=Rh-c_n R\) to obtain the upper constant of (2). At \(c=c_*\)
this is attained by (1), taking the nearest permitted support;
the mesh \(h/R\to0\). For any other finite limit \(c\), keep \(w_1\)
fixed and vary \(a\) in (4). The derivative of the upper coefficient
at 1 is \(\gamma^2+c\gamma-E(1)\), since
\(\partial_a P=-\int p_{a,w}(x)(2x+1/a)\,dx\) by differentiation
under the integral. Thus a nearby \(a\) gives a strict improvement,
also at \(c=0\). If \(c_n\to\infty\), use \(a=1/2,w=1\) in (4);
\(n-W_m\le (U-k)U^2/2+O(q^2U)\) by the minimum formula.
The bound becomes \(Rh-c_n R/2+O(q)\).
Taking subsequences of maximizing supports and using \(\log U=o(q)\)
now proves (2) and the exponential concentration.

Run `python3 check.py` for finite checks of the weighted factorization,
boundary choices and exact construction. These do not establish the
asymptotic estimates.
