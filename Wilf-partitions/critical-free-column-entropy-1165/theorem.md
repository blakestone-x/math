# Critical saturation for Wilf fixed partitions: a free-column entropy law

A fixed partition of [A217605](https://oeis.org/A217605) is an involution
on a finite set of distinct positive labels: a label occurs as many times
as its image. Indeed coincident positive multiplicities would shrink the
support under interchange of sizes and multiplicities; for distinct
multiplicities the interchange reverses the arrows. Let \(D_{k,f}(n)\)
count those of weight \(n\), support size \(k\) and exactly \(f\) one-cycles.
Let \(D_f(n)=\sum_k D_{k,f}(n)\). [Wagner's leading theorem](https://arxiv.org/pdf/1307.6391)
concerns the total without a prescribed number of one-cycles.

All logs are natural. Put
\[
 U=(6n-f^3)^{1/3},\quad h=\log U,\quad T=U-f,\quad R=T/2.
\]
Assume \(U\to\infty\) and \(T\sqrt h/U\to\rho\in(0,\infty)\).
For local counts impose \(k-f=2r\ge0\) even, and write
\(c_n=(U-k)h/T\).

**Theorem.** For every sequence with \(c_n\to c\in(0,\infty)\),
\[
 \log D_{k,f}(n)= R\left[\log R+\Psi(4c/\rho^2)-c\right]+o(R).
 \tag{1}
\]
At fixed \(f\) but without specifying \(k\),
\[
 \log D_f(n)=R\left[\log R+\sup_{c>0}
       \{\Psi(4c/\rho^2)-c\}\right]+o(R). \tag{2}
\]
These are pointwise in integer \(n\), not counts up to a threshold.
The correction is a variational constant, not a closed-form evaluation.

Here the admissible functions \(F(x,y)\) are nonnegative rectangular
step functions on \([0,1]\times[0,\infty)\) with bounded support, row
integral 1, and column integral \(g(y)=\int_0^1 F(x,y)\,dx\le1\).
Use \(0\log0=0\). Put
\[
 E(F)=2\iint xyF(x,y)\,dx\,dy-\tfrac13,\qquad
 H(F)=-1-\iint F\log F-\int (1-g)\log(1-g),
\]
\[
 \Psi(b)=\sup_{E(F)\le b}H(F)\quad (b>0).
\]
Allowing unfilled columns is essential. Section 5 quantifies why
packing all the large labels into a contiguous interval loses entropy.

## 1. A counting lemma for injections

For an ordered list of distinct positive integers \(y_1,\ldots,y_r\)
define the excess
\[
 Q_r(y)=2\sum_{i=1}^r i\,y_i-r(r+1)(r+2)/3.
\]
Its minimum, attained by \(y_i=r+1-i\), is zero. For fixed \(b>0\),
\[
 \log\#\{y: Q_r(y)\le br^3\}
     =r\log r+r\Psi(b)+o(r). \tag{3}
\]
In the lower bound one may require \(\max y_i\le Ar\) with a finite
\(A\) depending on how closely one wants to approach the supremum.

First, \(E\ge0\): for random variables with joint density \(F\),
\(\Pr(X>x,Y>y)\ge(1-x-y)_+\) on the unit square, so
\(\mathbb E[XY]\ge1/6\). Pairing each of \(m\) equal row intervals
uniformly with the reversed column interval in the unit square gives
\(E=1/(6m^2)\). Thus the feasible sets are nonempty.
Relative entropy against the row density \(a x e^{-axy}\), \(a>0\),
gives \(-\iint F\log F\le1-\log a+a\iint xyF\); the vacancy term
is at most \(\int g=1\). Hence \(\Psi(b)\) is finite and
\(O(1+\log(1+b))\) from above, using \(a=1/(1+b)\).
Concavity of entropy, with common refinements of grids, implies concavity
of \(\Psi\), hence continuity on \((0,\infty)\). Taking strict energy
inequality gives the same supremum by mixing with a lower-energy density.

For the lower bound, take a fixed admissible step function with
\(E(F)<b\). Refine its finite grid on \([0,1]\times[0,A]\) to a fine
mesh. Round the row and column intervals to integer blocks on the
\(1/r\) grid, with lengths in counts \(n_i,m_j\). Prescribe
\(n_{ij}\) entries between blocks, initially the floors of \(r\)
times the cell masses. Each row or column sum exceeds its capacity by
at most a bounded rounding error; decrease offending positive entries
until feasible. Only \(O(1)\) rows (individual indices) are now unassigned;
give these a deterministic choice of distinct columns immediately beyond
\(Ar\), fixing in advance which indices in each block are left out.
For active row counts \(a_i=\sum_j n_{ij}\), occupied column counts
\(b_j=\sum_i n_{ij}\), the number of allocations is
\[
 \frac{\prod_i a_i!\prod_j m_j!}
      {\prod_{ij} n_{ij}!\prod_j(m_j-b_j)!}. \tag{4}
\]
Choose the row targets and then inject into each column block. By
Stirling its logarithm is \(r\log r+rH(F)+o(r)\). The energy error
after division by \(r^3\) is bounded by the oscillation of \(2xy\)
within cells plus \(o(1)\); choose the mesh so all allocations qualify.

For the upper bound take large fixed integer \(A\) and remove those
indices with \(y_i>Ar\). Their number \(w\) is at most \(C_b r/\sqrt A\),
since the sum of their indices is at least \(w(w+1)/2\).
The choice of the removed set costs \(\exp(O_b(r\log A/\sqrt A)+o(r))\).
For a fixed such set \(S\), dropping distinctness, the number of tail
choices under the available moment budget is at most
\[
 e^{O_b(r/\sqrt A)}
 \prod_{i\in S}\sum_{j\ge1}e^{-ij/(r^2\sqrt A)}
 \le e^{O_b(r/\sqrt A)}(r^2\sqrt A)^w/w!
 \le r^w e^{O_b(r\log A/\sqrt A)}.
\]
For the rest use (4) on a fixed fine grid, again rounded to lattice
intervals. There are polynomially many tables. Let \(F_0\) be the
histogram with cell masses \(n_{ij}/r\) on actual rounded blocks,
row integral \(u\le1\) and column integral \(g_0\le1\). Stirling gives
\[
 (r-w)\log r+r\left[-(1-w/r)+\int u\log u
 -\iint F_0\log F_0-\int(1-g_0)\log(1-g_0)\right]+o(r).
\]
The moment \(2\iint xyF_0\) is at most \(b+1/3\) plus the mesh error
and \(o(1)\). Put \(\alpha=w/r\) and complete the rows by adding
\[
 F_1(x,y)=(1-u(x))\frac{(1-g_0(y))\mathbf1_{[0,2]}(y)}
                             {\int_0^2(1-g_0(v))\,dv}.
\]
The denominator is at least 1, so \(F_1\le1\) and the completed columns
have mass at most 1. The extra moment costs at most \(4\alpha\).
The bracket in the last count is at most
\(H(F_0+F_1)+O(\alpha\log(e/\alpha))\).
Indeed \(\int u\log u\le0\), \(-\iint F_1\log F_1\ge0\), and merging
the two mass components costs at most the binary entropy of \(\alpha\)
by Jensen. On \([0,2]\) the change in the vacancy term costs
\(O(\alpha\log(e/\alpha))\) by the modulus of \(-z\log z\)
on \([0,1]\) and Jensen. Take \(r\to\infty\), refine the mesh, then
send \(A\to\infty\), using continuity of \(\Psi\). This proves (3).

We also use \(\Psi(b)\to-\infty\) as \(b\downarrow0\).
To see this, replace the \(y_i\)'s by their ranks \(\pi(i)\).
Their rank excess is exactly \(\sum_i(i+\pi(i)-r-1)^2\).
The gap increments above the sorted minimal labels \(1,\ldots,r\) add
at least \(\sum_{j=1}^r j(j+1)g_j\), where \(g_j\) is the increment
affecting the last \(j\) labels. Apply exponential weights at
\(t=1/(br^2)\): the gap product has log \(O(t^{-1/2})\) by Gaussian
integration after expanding the logarithm; the rank sum is at most
\((1+\sqrt{\pi/t})^r\) by ignoring column restrictions. Including
\(e^{tbr^3}\) and using (3) gives
\(\Psi(b)\le1+\tfrac12\log(\pi b)+O(\sqrt b)\).

## 2. Removing the noncentral fixed ranks

Write the actual sorted labels \(a_i=i+d_i\) with nonnegative
nondecreasing \(d_i\), and \(\sigma\) for the rank involution.
Set \(B_k=k(k+1)(k+2)/6\), \(A_f=f(f^2-1)/6\). The exact identity is
\[
 n=B_k+\frac12\sum_i(i+\sigma(i)-k-1)^2
       +2\sum_i d_i\sigma(i)+\sum_i d_i d_{\sigma(i)}. \tag{5}
\]
Let the fixed ranks be \(r+j+z_j\) for \(1\le j\le f\).
The integers \(z_j\) are nondecreasing, and the fixed part of the
half-square term is \(A_f+E_0\), where
\[
 E_0=2\sum_j z_j^2+2\sum_{i<j}(z_j-z_i)
     =2\sum_j z_j^2+2\sum_{j<f}j(f-j)(z_{j+1}-z_j).
\]
In particular \(k\le U\). For (1), \(r\sim R\), \(f/r\to\infty\),
and the entire excess budget satisfies
\[
 n-B_k-A_f=(4c/\rho^2+o(1))r^3. \tag{6}
\]
This follows from \(U-k=c_n T/h\), \(T\sqrt h/U\to\rho\);
the \(O(U^2)\) correction is \(o(r^3)\).

There are only \(e^{o(r)}\) choices of the fixed ranks within that budget.
Indeed \(z_1\) has at most \(k+1\) choices; for the increments use
weights \(t=\lambda/r^2\) for any fixed \(\lambda>0\).
The log product is at most
\[
 2\sum_{j\ge1}-\log(1-e^{-tfj})=O(1/(tf))=o(r),
\]
by expansion and \(e^v-1\ge v\), using symmetry about \(f/2\).
The budget costs \(O(\lambda r)\) in the logarithm; send \(\lambda\downarrow0\).

List the first \(r\) nonfixed ranks as \(l_i=i+u_i\), and the last
\(r\) as \(h_j=r+f+j-v_j\), with \(u_i,v_j\ge0\). We have
\[
 \sum_i\min(u_i,r)+\sum_j\min(v_j,r)
 =\sum_{t=1}^r(-z_t)_++\sum_{t=1}^r(z_{f+1-t})_+ =o(r^2). \tag{7}
\]
For the first equality, count how many lower nonfixed ranks have at
least \(t\) fixed predecessors: precisely \((-z_t)_+\), since the
\(t\)-th fixed rank has \(r+z_t\) nonfixed predecessors. Reflect for
the other half. For the estimate, with \(\bar z\) the mean,
\[
 |\bar z|=O(\sqrt{r^3/f}),\quad
 \sum_j|z_j-\bar z|\le (2/f)\sum_{i<j}(z_j-z_i)=O(r^3/f).
\]
Both bounds use \(E_0=O(r^3)\), giving (7).

Write \(p\) for the number of lower labels paired within their half;
there are also \(p\) such upper labels. By (7), only \(o(r)\) lower
labels can have \(u_i>f/4\). A lower-lower pair avoiding these exceptions
has absolute rank offset at least \(f/2\), so there are at most
\(O(r^3/f^2)=o(r)\) of them. Thus \(p=o(r)\), uniformly.

Keep all cross pairs and biject the leftover lower labels to the leftover
upper labels artificially, obtaining a permutation \(\pi\) of \([r]\).
For fixed leftover sets the two internal matchings can be encoded
injectively by such an artificial bijection, since
\(((p-1)!!)^2\le p!\) for even \(p\), with the empty case interpreted
as 1. The sets themselves cost \(e^{o(r)}\) possibilities. For real
cross pairs the ideal offset \(i+\pi(i)-r-1\) differs from the actual
offset by \(-u_i+v_{\pi(i)}\). The increase in its square is at most
\(2r(\min(u_i,r)+\min(v_{\pi(i)},r))\), since the ideal magnitude
is at most \(r\). The artificial pairs add at most \(pr^2\). Consequently
\[
 \sum_i(i+\pi(i)-r-1)^2
 \le\tfrac12\sum_{a:\sigma(a)\ne a}(a+\sigma(a)-k-1)^2+o(r^3). \tag{8}
\]

## 3. The high-label gaps survive

Write \(g_j=d_j-d_{j-1}\) with \(d_0=0\). Retain the increments at
the upper nonfixed ranks \(h_j\) and put \(b_j=\sum_{m\le j}g_{h_m}\).
From (5), \(2\sum_i d_i\sigma(i)\) covers
\(2\sum_i i b_{\pi(i)}\): indeed \(d_{h_j}\ge b_j\), and
\(\sigma(h_{\pi(i)})\ge i\) for real as well as artificial pairs
(the latter upper endpoint is actually paired within the upper half).
Thus \(y_i=\pi(i)+b_{\pi(i)}\) is an injection with
\[
 Q_r(y)\le n-B_k-A_f+o(r^3). \tag{9}
\]
The injection recovers \(\pi\) by ranking and all retained increments
by successive differences.

The discarded increments have only \(e^{o(r)}\) choices. Their coefficients
in the nonnegative term \(2\sum_i d_i\sigma(i)\) are
\(w_j=2\sum_{i\ge j}\sigma(i)\). As before take \(t=\lambda/r^2\).
For \(j<f/2\) we have \(w_j\gg f^2\) by counting the remaining ranks,
so their log product costs \(O(f e^{-c' t f^2})=o(r)\).
For discarded \(j\ge f/2\) with \(\sigma(j)\ge f/2\), the \(m\)-th
such index in decreasing order has \(w_j\ge mf\), costing
\(O(1/(tf))=o(r)\) in total. The only other discarded indices are
among the \(p\) lower labels actually paired within their own half:
a discarded nonfixed rank belongs to the lower half, and if cross-paired
then \(\sigma(j)>j\ge f/2\), so it is not exceptional. No absolute lower
bound on each upper rank is needed.
The \(m\)-th of these exceptions in decreasing order has
\(w_j\ge m(m+1)\) by distinctness, so for \(p>0\) their log product
is bounded by
\[
 \sum_{m=1}^p\log(1+r^2/(\lambda m^2))
 =O_\lambda(p(1+\log(r/p)))=o(r).
\]
The budget factor again costs \(O(\lambda r)\); let \(\lambda\downarrow0\).
The choices may be counted after recovering the rank involution
from the injection and the side information above. This proves the
upper bound in (1) by (3), (6), (9), continuity, and
\(r\log r=R\log R-cR+o(R)\).

## 4. Exact weight lower bound and summing support sizes

Put \(b=4c/\rho^2\). Take the bounded-column lower construction of
(3) for \(r-1\) rows and any fixed \(0<b'<b\). For each resulting
injection \(y\), pair label \(i+1\) with \(r+f+y_i\), \(1\le i<r\).
Fix \(r+1,\ldots,r+f\) and temporarily fix 1. Against the consecutive
baseline (rank reversal on the two outside intervals, central labels
fixed) of weight \(B_k+A_f\), we removed the pair \((1,k)\)
and changed the paired cost by
\[
 2\sum_{i=1}^{r-1}(i+1)(y_i-(r-i))=Q_{r-1}(y)+O(r^2).
\]
This uses bounded columns. The temporary 1 adds 1. If the sum of the
central fixed labels has wrong parity for \(n\), exchange \(r\) and
\(r+1\) in the assignment, at cost \(O(k+r)\); \(f\) and \(r\)
both tend to infinity. The weight \(W\) now has parity \(n+1\).
By (6) the slack \(n-W\) exceeds a positive multiple of \(r^3\) for
large \(n\), so \(v=(n-W+1)/2\) is integral and exceeds every used
label. Replace the temporary fixed label 1 by \((1,v)\) to obtain
weight exactly \(n\), with \(k\) labels and \(f\) one-cycles.
This is injective by undoing the filler and deterministic exchange.
Send \(b'\uparrow b\) to conclude (1).

For (2), any fixed \(c>0\) is approximated by the nearest permitted
support size, since \(h/T\to0\). No endpoint can dominate. For
\(c_n\to0\), the upper argument (7)–(9) remains valid with budget
\(o(r^3)\); take arbitrarily small fixed \(b>0\) in (3) and use
\(\Psi(0+)=-\infty\). For \(c_n\to\infty\), take \(t=ah/U^2\)
for fixed \(0<a<1\). The fixed-rank choices after extracting \(A_f\)
have log product \(O(\log U+1/(tf))\) as in Section 2. All support
increments together cost \(O(t^{-1/2})=O(R)\) in log, since
\(w_j\ge(k+1-j)(k+2-j)\). There are at most \((2r)^r\) matchings,
interpreted as 1 for \(r=0\), and the exponential budget costs at most
\(t(U^3-k^3)/6\le a c_n R\). Thus
\[
 \log D_{k,f}(n)\le R\log R-
 (\log R/h-a)c_nR+O(R).
\]
As \(\log R/h\to1\), this excludes the far endpoint. Compact
subsequences of maximizing support sizes and \(\log U=o(R)\) prove (2).

## 5. Why one cannot just pack the large labels

The supremum in (2) is equally
\(\sup_F\{H(F)-\rho^2 E(F)/4\}\), by monotonicity and continuity.
The corresponding packed unit-square model restricts to \(g=1\) on
\([0,1]\), zero elsewhere. Even its optimal value is **strictly smaller**:
dilate the column coordinate of any such density by \(1+\epsilon\),
dividing its mass density by the same factor. The entropy gain is
\((1+\epsilon)\log(1+\epsilon)-\epsilon\log\epsilon\), while the energy
increase is at most \(2\epsilon\). The gain in the objective is uniformly
positive for sufficiently small fixed \(\epsilon>0\).
Thus support gaps really can change the critical exponential rate.
No claim here covers the thinner regime \(T\sqrt h/U\to0\).

## Independent finite checks

Run `python3 check.py` to verify finite instances of the rank compression,
side-information injection, free-column allocation count and exact weight
reconstruction. The finite checks are optional and not used to infer the
asymptotic results.
