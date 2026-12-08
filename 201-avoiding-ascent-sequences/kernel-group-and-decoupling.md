# Kernel group and rational separation for 201-avoiding ascent sequences

This is an exact intermediate result, not a proof of the Guttmann–Kotěšovec recurrence. See the [counting tree and kernel](README.md) and the [conjecture in §3 of the paper](https://arxiv.org/html/2109.09928#S3).

Put (t=1-z) and work over `Q(z)`. The kernel is
```
K(x,y) = z²xy² + (1−tx)(t−zx)y − tx(1−tx).
```

## The on-curve group

Let X exchange the two x-roots of K at fixed y, and Y exchange the two y-roots at fixed x. The normalized projective curve is geometrically integral of genus one: the discriminant as a quadratic in y has degree four and is generically squarefree. At z=t=1/2 the kernel, up to a nonzero factor, is
```
xy² + (2−x)(1−x)y − x(2−x),
```
with discriminant `(2−x)(−x³+8x²−5x+2)`. Modulo 3 the derivative of the cubic is x+1 and the cubic is nonzero at x=2, so the specialized quartic is squarefree.

On a smooth genus-one curve a degree-two fiber swap is negation followed by a translation: the sum of the two points in each fiber is constant in the elliptic-curve group law, since the fibers are linearly equivalent degree-two divisors. A rational point gives an origin. Thus YX is a translation. Its exact order is seven, as shown by the following chain. Each labeled edge joins the two points in that fiber; the endpoints are fixed by the indicated swap.
```
(1/t,0) [Y fixed]
   X (0,0)
   Y (0,∞)
   X (∞,∞)
   Y (∞,−t/z)
   X (1,−t/z)
   Y (1,1) [X fixed]
```
These fibers follow by substitution in the bihomogenization of K, including the double fibers at the two endpoints. In particular YX sends (∞,∞) successively to (0,0), (1/t,0), (0,∞), (∞,−t/z), (1,1), (1,−t/z), and back to (∞,∞). Because a translation fixing one point is the identity, this orbit certifies order seven on the curve. It does not assert an identity of the two ambient-plane substitutions off the curve.

## Boundary separation

Write A(y)=F(1,y), B(x)=F(x,x) with F as in the counting-tree note. On the kernel curve the boundary equation simplifies to
```
(1−tx)B(x) + zxy = zy A(y) + (zy/t)(1−zy).
```
Indeed K=0 implies both `t(1−tx)(y−x)=zxy(1−tx−zy)` and `(t+zy)(1−tx−zy)=ty(1−x)/x`, by expansion. Therefore the boundary coefficient `(t+zy)(y−x)/(y(1−x))` is `zy/(1−tx)`.

There is a rational decomposition xy=f(x)+g(y) on the curve. Set
```
α = −t/z,  β = 1/z²,  γ = (t²+t−1)/(z²t),  δ = −1/(zt),
f(x) = αx² + βx + γ/(x−1) + δ/(x−1)².
```
For the two x-roots at fixed y let S be their sum, P their product, and U the product after subtracting 1 from both. Vieta gives
```
S = [t+(z+t²)y−z²y²]/[t(t+zy)],
P = y/(t+zy),
U = P−S+1 = z(y−1)/t.
```
The divided difference of f at the two roots is `αS+β−γ/U−δ(S−2)/U²=y`. To check this identity, use `S−2=(y−1)(−z²y+2t²−t)/[t(t+zy)]`. The potential simple pole at y=1 cancels by the choice of γ; the one at y=−t/z cancels because δ=αU(−t/z)². Since `S=−(z/t)y+1/(zt)+O(1/y)`, the remaining polynomial is y. Thus xy−f(x) has the same value at both x-roots and equals the rational function
```
g(y) = [yS−α(S²−2P)−βS−γ(S−2)/U−δ((S−2)²−2U)/U²]/2.
```
In consequence the boundary identity is separated:
```
(1−tx)B(x)+zf(x) = zyA(y)+(zy/t)(1−zy)−zg(y).
```
The rational identities are in the generic kernel function field. When F is a length-marked formal series, specific root substitutions still need admissibility checks. Extracting the univariate recurrence from this separation remains open here.
