---
title: "A better two-pole stage for the six-filter cascade"
date: "19 December 2026"
geometry: margin=1in
fontsize: 11pt
---

**Proposed refinement.** In the reciprocal six-filter construction of
*rational-six.md*, splitting the two resonance locations within each
stage raises the certified limiting lower bound from $2.49912$ to
$2.60237$ times $K_*$. The budget remains at most twelve distinct poles
and twenty-four poles counted in the determinant. This is an ideal
near-Carnot coefficient, with power tending to zero, and a comparison
to a direct elastic one-mode channel. It makes no comparison to a
directional engine optimized under other constraints.

## Modified two-coordinate stage

Use the six crossings, state parameter $e$, signed target currents $q_l$,
ordering and full symmetric product $S=PP^{\mathsf T}$ of the companion
construction. Fix a common split $0\le a<1$ and put

$$
 c=\sqrt{(1-a^2)/2},\quad D(x)=x^2-1+i\sqrt{2(1-a)}\,x,\qquad
 U(x)=\frac1{D(x)}
 \begin{pmatrix}
 x^2-a+ic&c\\-c&x^2-a-ic
 \end{pmatrix}.
$$

At $a=0$ this is the original order-two stage. Its poles are
$\pm\sqrt{(1+a)/2}-i\sqrt{(1-a)/2}$. The two numerator rows are
orthogonal and both have squared norm
$|D(x)|^2=x^4-2ax^2+1=(x^2-a)^2+2c^2$ for real $x$. Thus $U$ is
unitary there, analytic and contractive above the real line, and tends
to the identity at infinity. Its determinant is $\overline D/D$ on the
real line. The same static mixers work because the constant skew-Hermitian
part of the numerator is a positive multiple of that in the original
stage. With matched reciprocal stages, transposed return paths and
terminal reflectors, $PP^{\mathsf T}$ remains symmetric and unitary.
In isolation $(UU^{\mathsf T})_{12}=-2ic^2/D^2$, with power

$$
 W_a(x)=\frac{(1-a^2)^2}{(x^4-2ax^2+1)^2}.
$$

## Exact effect on balanced power

Use $M_j=\int x^j W_a(x)\,dx$ for $j=0,2$,
$\sigma^2=M_2/M_0$, $b=\sqrt3\,\sigma$,
$h_l^0=\sqrt{|q_l|/(d_l w(X_l)M_0b)}$ and
$x=(z-z_l)/(t h_l)-\operatorname{sign}(q_l)b$ in each stage.
These updated shifts and widths are essential.

For clarity, the companion construction needs three properties of each
fixed stage. It tends to the identity at infinity, its off-diagonals
are $O((1+x^2)^{-1})$, and its isolated round-trip power is even with
finite second moment. All hold here. On the fixed interval of one
crossing the inactive off-diagonals are $O(t^2)$, and off-diagonals of
the full product on any other pair require at least one inactive mixing
step. Thus their integrated contributions to currents, first moments
and entropy are $O(t^4)$. After rescaling around the active crossing the
dominating function for the three leading moments is a constant times
$(1+x^2)/(1+x^4)$. The other factors converge to the identity.
The moment limits are therefore unchanged apart from $M_0,M_2$.
In particular the limiting $dz$-currents divided by $t^2$ at the
reference factors are still $q_l$, with first moments $z_l q_l$.
The four-variable probe Jacobian is still invertible, since the pairs
of crossings $HA,AC$ and $HB,BC$ remain distinct. Uniform convergence
on a small positive box and the same Brouwer argument give exact probe
balances for sufficiently small $t$ at fixed $e$. The resulting
fixed-state power coefficient lower bound is

$$
 K(v)\,\frac{(3/2)^3}{w(v)B^2}\,R(a),\qquad
 B=\sum_l \sqrt{d_l/w(X_l)}\,|q_l|^{3/2},\qquad
 R(a)=\frac{M_0}{2\sqrt3\,\sigma}.
$$

Sending $e$ to zero **after** the small-deficit limit and choosing the
maximizing bias therefore gives a lower bound $3R(a)K_*$ for the enlarged
family of cascades. The original finite-width simulations concern $a=0$.

## Optimizing the split

Let $D_0=x^4-2ax^2+1$. Inverting $x$ identifies the integrals of
$1/D_0$ and $x^2/D_0$. On the positive half-line put $u=x-1/x$
to obtain

$$
 F(a)=\int_{\mathbb R}\frac{dx}{D_0}
     =\int_{\mathbb R}\frac{du}{u^2+2(1-a)}
     =\frac{\pi}{\sqrt{2(1-a)}} .
$$

Differentiation gives $\int x^2/D_0^2=F'(a)/2$ and inversion gives
$\int x^4/D_0^2=\int x^2/D_0^2$. Consequently

$$
 M_2=\frac{(1-a^2)^2 F(a)}{4(1-a)},\qquad M_0=(3-2a)M_2,\qquad
 R(a)=\frac{\pi}{8\sqrt6}(1+a)^2\sqrt{1-a}\,(3-2a)^{3/2}.
$$

The logarithmic derivative of $R$ has sign $3-21a+16a^2$.
The unique maximum on $[0,1)$ is at $a=(21-\sqrt{249})/32$,
where $3R(a)=2.60237447\ldots$. Even the rational setting $a=1/6$
gives $3R(1/6)=49\pi\sqrt{30}/324=2.60232521\ldots$.
The calculation optimizes only the displayed one-parameter family.

## A rational witness at fixed states

Take $T_H=2,T_C=1,v=3.244,e=10^{-8},a=1/6$.
In edge order $HC,HA,HB,AC,BC,AB$ the six terms in $B\sqrt{w(v)}$
are bounded above by

$$
 (353554,\ 20,\ 77,\ 353554,\ 353554,\ 7)/10^6.
$$

These follow by squaring rational numbers with the bound
$\sqrt{w(v)/w(X_l)}\le(1-|X_l-v|/2)^{-1}$. The optimum of $K$
lies in $[3.243,3.244]$ and $|(\log K)'|<10^{-3}$ there. The stated
derivative is $3/v-\tanh(v/2)$, strictly decreasing. Bounding the endpoint
exponentials by Taylor sums and geometric tails verifies the claims and
gives $K(3.244)/K_*>1-10^{-6}$. With $\pi>3.14159$ and
$\sqrt{30}>5.47722$, the coefficient divided by $K_*$ exceeds

$$
 (1-10^{-6})\frac{(3/2)^3}{1.060766^2}
       \frac{49(3.14159)(5.47722)}{972}>2.6017 .
$$

The exact arithmetic in *check-split.py* checks these strict bounds.
This example requires crossings only about $10^{-16}$ apart in $z$,
and filter widths eventually much smaller. It is a mathematical witness
with extreme resolution requirements. No useful finite operating power,
fabrication tolerance or observed device performance follows.

## Finite-width replay

For a less extreme separation, *replay-split.py* uses
$T_H=2,T_C=1,V=3,e=0.01,a=1/6$ with $k_B=h=1$. It forms the
symmetric product from the innermost pair out. It solves the four probe
balances using 18-point Gauss panels, then repeats them with 32 points.
Panels extend geometrically from all crossings through $|z|=100$.
The test checks both scalar moments against direct quadrature, full
four-port unitarity and reciprocity, hot excess heat against total
entropy, and residuals for both probes. These are binary64 diagnostics.

| $t$ | Power | Hot heat | Relative Carnot deficit | $P/(K_*\delta^2)$ |
|---:|---:|---:|---:|---:|
| $10^{-6}$ | $8.98082\,10^{-12}$ | $1.79617\,10^{-11}$ | $1.22729\,10^{-6}$ | 2.14827 |
| $10^{-7}$ | $8.99827\,10^{-14}$ | $1.79965\,10^{-13}$ | $1.22629\,10^{-7}$ | 2.15595 |
| $10^{-8}$ | $8.99983\,10^{-16}$ | $1.79997\,10^{-15}$ | $1.22631\,10^{-8}$ | 2.15624 |

The fixed-state prediction here is $2.15626$. At $t=10^{-8}$,
the unsplit stage at the same probe states gives $2.07076$ in the
companion replay. This compares normalized coefficients at slightly
different actual deficits. The close match to the limit is numerical
evidence. The existence argument uses Brouwer independently.

Reproduce with Python 3.11 or newer with assertions enabled. The first
command is standard-library only. The second needs NumPy and SciPy.

~~~sh
python3 check-split.py
OPENBLAS_NUM_THREADS=1 python3 replay-split.py
pandoc split.md -o split.pdf
~~~
