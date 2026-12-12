# Beyond the logarithmic edge: a one-cycle phase transition

Use the definitions and weighted matching bound from
[the logarithmic edge theorem](../logarithmic-fixed-saturation-1171/theorem.md) for fixed
partitions of [A217605](https://oeis.org/A217605).
In particular \(D_{k,f}(n)\) counts involutions on \(k=f+2r\)
distinct positive integer labels of weight \(n\), with \(f\)
fixed labels and \(r\) transpositions. Each fixed label \(i\)
contributes \(i^2\), each transposition \((i,j)\) contributes \(2ij\).
Put \(D_f(n)=\sum_k D_{k,f}(n)\) and
\[
 U=(6n-f^3)^{1/3},\quad h=\log U,\quad q=U/h,\quad
 R=(U-f)/2,\quad C=\pi^2/12,\quad Q=\min(q,\sqrt{UR}).
\]
Assume \(R\to\infty\) and \(R/q\to0\).

**Theorem.** At every such sequence of integer weights,
\[
 \log D_f(n)=
 \begin{cases}
 2\sqrt{CUR}+o(Q), & R\le C U/h^2,\\
 Rh+C U/h+o(Q), & R\ge C U/h^2.
 \end{cases} \tag{1}
\]
For a uniform partition at fixed \(n,f\), the number of transpositions
satisfies, outside an event of probability \(\exp(-\Omega_\epsilon(Q))\),
\[
 \left|r-(R-C U/h^2)_+\right|<\epsilon Q^2/U
 \qquad (\epsilon>0\text{ fixed}).
\]
Thus when \(R\sim \zeta U/h^2\) with \(\zeta>0\), the limiting
fraction \(r/R\) in probability is \((1-C/\zeta)_+\).
A zero limiting fraction does not mean that no transpositions occur.

The local form uses \(\lambda_n=(R-r)U/Q^2\). For integers
\(1\le r\le R\) and \(\lambda_n\to\lambda\in(0,\infty)\),
\[
 \log D_{k,f}(n)=rh+2Q\sqrt{C\lambda}+o(Q). \tag{2}
\]
The exact-weight lower bound uses at least one transposition.
We do not assert (2) when \(r=0\), where all labels contribute squares,
or a result for bounded \(R\).

## Upper bound

Write \(m=f+r\), \(W_m=\sum_{i\le m} i^2\). As in the logarithmic
edge theorem, nonzero counts require \(r\le R\). Here
\[
 R=o(Q),\quad h=o(Q),\quad Q=o(U),\quad Q^2/U\to\infty.
\]
The estimate (4) of that theorem holds with its Riemann-sum scale
\(q\) replaced by \(Q\), keeping \(h=\log U\). Indeed its proof
takes \(t=a/(QU)\), \(a>0\) fixed, \(m\sim U\). The within-class
edge bounds divided by \(Q\) are
\(O((U/Q+1+Q/U)e^{-c_a U/Q})=o(1)\), and crossing edges ending
at or below \(m\) cost \(O(Q^2/U)=o(Q)\). The other row bound is
\(wQ e^{-3tim/2}/(2ai)\); the same decreasing integrable
envelope controls the Riemann sum on \(i/Q\). The fixed-label
sum at \((i-m)/Q\) again has the exponential tail bound.
Thus for fixed \(a,w>0\) the upper bound is
\[
 rh-r\log w+\frac{a(n-W_m)}{QU}+Q[C/a+P(a,w)]+o(Q),\qquad
 P(a,w)=\int_0^\infty\log(1+w e^{-2ax}/(2ax))\,dx .
\]
By the minimum formula there,
\[
 n-W_m=(R-r)U^2+O(U^2+UR^2)
       =\lambda_n Q^2U+o(Q^2U)
\]
uniformly: expand \((U^3-k^3)/6\) and use \(U-k=2(R-r)\).
For bounded \(\lambda_n\to\lambda\ge0\), let \(w\downarrow0\)
after taking the limsup. Dominated convergence gives \(P(a,w)\to0\),
and \(r=o(Q)\) absorbs the activity term. Optimizing
\(a\lambda+C/a\) over \(a>0\) gives
\[
 \limsup (\log D_{k,f}(n)-rh)/Q\le 2\sqrt{C\lambda}. \tag{3}
\]
This includes \(r=0\) and \(\lambda=0\) as upper bounds only.

## Exact-weight lower bound

Suppose \(r\ge1\), \(\lambda_n\to\lambda>0\) finite. Fix
\(0<\lambda'<\lambda\), take \(a=\sqrt{C/\lambda'}\), and set
\(v(z)=1/(1+e^{2az})\), \(b=\lfloor KQ\rfloor\) for a large fixed
\(K\). Initially fix exactly \(r+1,\ldots,m\). The removed labels
\(1,\ldots,r\) will be paired; their square sum is
\(O(R^3)=o(Q^2U)\).

Make holes at selected \(m+1-j\) and add fixed labels at selected
\(m+j\), for \(2\le j\le b\). Choose their two index sets
independently with equal cardinality in each fine bin of \(j/Q\),
using the average density \(v\) there and rounding down counts.
This preserves \(f\) and keeps \(m\) fixed and \(m+1\) absent.
For any prescribed tolerance \(\eta>0\), large \(K\) and then fine
fixed bins give at least
\[
 \exp\{Q[2\int_0^\infty H(v(z))\,dz-\eta]\}
 =\exp\{Q[2C/a-\eta]\}
\]
choices at additional square cost at most
\[
 Q^2U[4\int_0^\infty z v(z)\,dz+\eta]=Q^2U[\lambda'+\eta].
\]
Here \(H(v)=-v\log v-(1-v)\log(1-v)\). Indeed Stirling applies
to the two independent products of binomial coefficients. Subtract
\(m^2\) from each changed square; equality of counts cancels these
terms, leaving the linear moments plus \(O_K(Q^3+UQ)=o(Q^2U)\).
The integrals follow by integration by parts and the definition of
\(C\) in the preceding theorem.

Pair labels \(2,\ldots,r\) injectively into the
\(\lfloor U\rfloor\) consecutive integers immediately beyond
\(m+b\). The log of the falling factorial count is
\((r-1)h+O((r+r^2)/U)=rh+o(Q)\).
The weight costs \(O(UR^2)=o(Q^2U)\).
If necessary change the fixed label \(m\) to \(m+1\) to match the
parity of \(n\), at cost \(2m+1\). For
\(\eta<(\lambda-\lambda')/2\) the weight \(W\) so far leaves
a positive multiple of \(Q^2U\) unused. Pair 1 with \((n-W)/2\),
an integer larger than every other label. This is reversible: delete
the pair at 1, check whether \(m+1\) is fixed and undo that swap,
then read all boundary and pairing choices. Sending \(\eta\downarrow0\)
and \(\lambda'\uparrow\lambda\) proves (2).

## Optimization and concentration

Put \(b_0=Qh/U\le1\) and \(L=RU/Q^2\ge1\).
Then \(rh=Rh-Q b_0\lambda_n\). The continuous upper objective
beyond \(Rh\), divided by \(Q\), is
\[
 2\sqrt{C\lambda}-b_0\lambda,\qquad 0\le\lambda\le L.
\]
Its unique maximizer is
\(\lambda_* =\min(L,C/b_0^2)\), equivalent to
\(R-r=\min(R,C U/h^2)\). Since \(0<C<1\), one has
\(C\le\lambda_*\le1\): either \(b_0=1\) or \(L=1\).
The grid spacing \(U/Q^2\to0\) permits approximation even with
\(r\ge1\), so the local lower bound attains the limiting maximum
along subsequences. If \(\lambda_n\to\infty\) then \(b_0=1\)
eventually and the unoptimized upper bound with \(a=1/2,w=1\)
is \(Rh-Q\lambda_n/2+O(Q)\).
For bounded \(\lambda_n\), take subsequences with \(\lambda_n\),
\(b_0\), and \(L\) converging (allow \(L=\infty\)). The same
unique maximum holds in the limit, also for \(b_0\to0\) where
\(L=1\). Thus (3) gives a strict uniform gap for
\(|\lambda_n-\lambda_*|\ge\epsilon\). There are only
\(O(U)\) possible supports and \(\log U=o(Q)\).
Evaluating the maximum proves (1) and the asserted concentration.

Run `python3 check.py` for small exact constructions and optimization checks.
