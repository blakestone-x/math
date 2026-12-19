# A capacity bound for four nearby crossings

**Computer-assisted inequality.** Let the four scaled logits in the order $H,A,B,C$ be
$$
0,\quad D_1,\quad t-D_2,\quad t,
\qquad D_i=u_i+s_i t,
$$
where $|s_1|+|s_2|\le1/4$ and $|u_1|,|u_2|\le1$. In the notation of the outer reduction, $t=y/L$, $(s_1,s_2)=(a,1-b)$ and $(u_1,u_2)=(u/L,w/L)$. The external leads have capacity one, the probes capacity $N\ge1$. We construct affine prices with external values $0,1-t$ such that six times the integral of maximum gain is at most $1+\max(2,N)$. The gain on one mode of a pair is the product of the logit difference and the price difference, with both differences taken in the same direction. The maximum allows arbitrary symmetric nonnegative edge weights respecting the four incident capacities.

The result covers the origin and the entire indicated box, including either sign of each slope or displacement. The proof uses exact integer subdivision of four real parameters and analytic estimates on whole boxes. The replay uses only Python's standard library.

## Prices and the capacity constraint

Let $\sigma_i$ be the sign of $u_i$, choosing either sign at zero. Put
$$
c_i=1-\sigma_i/2,\qquad E_i=c_i(D_i-|s_i|).
$$
Use prices $0,-E_1,1-t+E_2,1-t$ in the above terminal order. Write $\langle h\rangle=6\int_{\mathbb R}h(t)\,dt$ and $h_+=\max(0,h)$. The contact gains are $-D_i E_i$. Ignoring the contacts' occupancy, their combined positive-part integral in this normalization is
$$
C=c_1s_1^2+c_2s_2^2.
$$
Indeed each nonzero-slope term reduces by substitution to $6c_i|s_i|^{-1}\int_0^{|s_i|}z(|s_i|-z)\,dz$, and zero slopes contribute nothing.

The crossing gains on $HC,AC,HB,AB$ respectively are
$$
G=t(1-t),\qquad R_i=(t-D_i)(1-t+E_i),\qquad
W=(t-D_1-D_2)(1-t+E_1+E_2).
$$
After taking positive parts we can complete the two-by-two crossing array to its full row and column sums $1,N$. The two extreme arrays give the upper bound
$$
(N-1)W_++\max\{G_++W_+,(R_1)_++(R_2)_+\}.
$$
This step prevents separately counting four staggered bands that compete for the same external mode. Define $B_i=\langle(R_i)_+\rangle$, $B_{12}=\langle W_+\rangle$ and
$$
O=\langle\min\{G_++W_+,(R_1)_++(R_2)_+\}\rangle.
$$
It suffices to show
$$
B_{12}\le1,\qquad C+B_1+B_2+2B_{12}-O\le2. \tag{1}
$$
Indeed $\langle G_+\rangle=1$, the second inequality handles two modes, a single mode only restricts the feasible set, and each added mode costs at most $B_{12}$.

## Exact cap integrals

For either singleton or the two-element subset $J$ use sums over $i\in J$ and write
$$
d=1-\sum s_i,\quad h=1-\sum c_i s_i,\quad
f=1-\sum c_i|s_i|,\quad n=h-f,\quad
K=\frac{d\sum|u_i|+(\sum\sigma_i s_i)(\sum u_i)}2.
$$
Here $d,h,f$ are positive and $n\ge0$. For a singleton $K=|u_i|/2$. For the pair $K=(|u_1|+|u_2|)/2$ when the signs coincide, and otherwise
$$
K=((1-2s_2)|u_1|+(1-2s_1)|u_2|)/2.
$$
In particular $K\ge0$. Direct integration between the two roots, in either order, gives
$$
B_J=\frac{|df-K|^3}{(dh)^2}.\tag{2}
$$
This follows by expanding $(dt-\sum u_i)(f+\sum c_i u_i-ht)$ and using
$6\int[(dt-p)(z-ht)]_+\,dt=|dz-hp|^3/(dh)^2$.

## A lower bound for overlap

Put $m=\sum |u_i|$, $S=\sum |s_i|$, $X=m+S$ and
$$
\ell=\tfrac32 m+\sum k_i|s_i|,\qquad
k_i=\begin{cases}1+c_i&s_i\ge0,\\5c_i-1&s_i<0.\end{cases}
$$
The same symbols with a subscript $J$ restrict the sums to that subset. On $[0,1]$ the untruncated sums $G+W$ and $R_1+R_2$ have identical constant and linear terms
$$
2G+\sum_i(t E_i-(1-t)D_i),
$$
whose integral times six equals $2-\ell$. The absolute value of either quadratic remainder is at most
$$
\left(\sum_i|D_i|\right)\left(\sum_i|E_i|\right)
\le\tfrac32 (m+St)(m+S(1+t)).
$$
Its integral times six is at most $9(m^2+2mS+5S^2/6)$. Truncating each term below at zero can only increase either sum. Thus
$$
O\ge 2-\ell-9X^2.\tag{3}
$$

## The origin

Suppose $X\le1/128$. For a subset $J$ put $p=dh$, $z=dn+K$. Then $p\ge.98$ and $0\le z\le3.1 X_J$ by $n\le3 S_J$, $K\le (1/2+S_J)m_J$. In particular $z<p$ and
$$
B_J\le p-3z+3z^2/p\le1-\ell_J+41X_J^2 .
$$
For the last step the linear part of $p-3z$ is $-\ell_J$. The remaining quadratic terms are bounded above by $1.5 S_J^2+9 S_J^2+3 S_J m_J$, from the product in $p$, the correction $-3(d-1)n$, and $-3(K-m_J/2)$ respectively. Also $3z^2/p\le3(3.1)^2 X_J^2/.98$.

Since $\ell\ge1.5X$ this gives $B_{12}\le1$. By (3), $C\le1.5 X^2$ and $X_1^2+X_2^2\le X^2$, the second left side of (1) is at most $2-2\ell+133.5X^2\le2$.

## Exact box cover

The accompanying [checker](verify_compact.py) covers all 16 sign choices, including zero on either side. It uses symmetry between the two indices to assume $|u_1|\ge|u_2|$. It subdivides closed boxes for $(|u_1|,|u_2|,|s_1|,|s_2|)$ by bisecting one coordinate at a time. Endpoint coordinates are integers divided by $2^{16}$. An unresolved box or an unavailable split raises an error. No numerical solver, floating-point arithmetic or sample-based bound is used.

For each box outside the analytic origin case, the checker encloses $d,h,n,f,K$ using the displayed formulas. The positive-order part of (2) is
$$
dh\,[1-n/h-K/(dh)]_+^3.
$$
This is increasing in $d,h$ and decreasing in $n,K$, so the checker uses their corresponding endpoints. The reversed-order part uses $[K_{\max}-d_{\min} f_{\min}]_+^3/(d_{\min} h_{\min})^2$. The larger bound is rounded up in units of $1/(2\cdot 2^{32})$.

It checks (1) using first $O\ge0$, then (3), and finally a chord bound. The chord bound uses 16 equal panels of $[0,1]$. At each endpoint $t$ and for each edge, the code takes the lower bound on its first factor using the largest signed displacement and slope. For the second factor it uses the smallest signed displacement and the largest absolute slope, since $s_i t-|s_i|$ decreases with $|s_i|$ at a fixed sign on this interval. If both factors have nonnegative lower bounds at both endpoints of a panel, the edge polynomial is concave there (quadratic coefficient $-dh$), so interpolating its two lower products bounds its positive part below. Otherwise the checker uses the zero function on that panel for this edge. The minimum of the resulting two affine sums is concave, so its endpoint chord bounds the overlap below. Integration and downward rounding finish the test. These panels provide inequalities on continuous intervals.

Run from this directory with Python 3.11 or newer.

```sh
python3 verify_compact.py
```

The checked leaf counts are

```text
PASS 36801 leaves across 16 orthants
caps 1473
chords 18939
linear 15640
origin 291
outside 458
```

## Return to the Fermi currents

In the outer notation take $t=y/L$ and a subsequence with $v\to v_0\in(0,\infty)$, bounded scaled displacements, and limiting slopes in this box. The affine prices $p_i$ above obey
$$
\sum_{ij}\int (p_j-p_i)j_{ij}=I-D/L\ge I/3
$$
by both probe balances, where $D=Q-U I$ is the total unscaled dissipation. A crossing contribution with positive gain is supported on a common bounded interval of $t$, since the two root slopes stay bounded away from zero and the intercepts stay bounded. There the mean value theorem replaces the Fermi derivative by $g(v_0)+o(1)$ uniformly. Each contact whose slope stays away from zero has bounded support too. For a contact with slope tending to zero the support can escape, but $g\le1/4$ and the normalized integral $c_i s_i^2$ tends to zero. Thus no uniform compactness of contact supports is needed. The capacities can be applied pointwise since the positive contributions have nonnegative signs. If the limiting parameters lie on a box boundary, pass to a further subsequence fixing the signs and use continuity of the bounded crossing integrals and the contact formula.

With $c=1/T_C-1/T_H$, this gives $I\le(cL^2/2)(g(v_0)(1+\max(2,N))+o(1))$. Multiplying by $V$ and using $L=(3/2)T_H v\delta/(1-\delta)$ yields the stated coefficient $(1+\max(2,N))K_*$ as an upper bound on this regime. This computation does not cover separated physical offsets or escaping biases, which need the outer estimates.
