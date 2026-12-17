# Independent check: sharp planar no-carry probability for measurable lattice tiles

**Date:** December 17, 2026. **Verdict:** PASS for both continuous theorems and attainment.  
**Text audited:** *The sharp planar no-carry probability for arbitrary measurable lattice tiles*, SHA-256  
`d7aa880e6ec47f1dfcc22c8fa7baaf38baf8d85ae6ea1b5f925885b1a76aca92`.

This is an internal mathematical audit. It is not external peer review, formal verification, a claim of priority, or a sharp upper bound for arbitrary finite digit systems.

## Half-period reduction and Fourier test

Normalize the lattice to \(\mathbb Z^2\) by a nonsingular linear map. In the quotient modulo \(2\mathbb Z^2\) the fundamental set and its four integer-shift classes cover exactly once almost everywhere. This follows by summing the translates from the original tiling, grouped by parity. The quotient map is injective on the original set outside the null overlaps with its nonzero even translates. Cutting into countably many boxes suffices for measurable images and the same argument for unbounded sets. Rescaling that quotient to the unit torus gives uniform pushforward to a set of area \(1/4\); an actual sum in the original set is still a success in the quotient, not conversely.

The three signs have mean zero, norm one in \(L^2\), and disjoint nonzero frequency parity classes. Their Fourier coefficients on their own classes are \(4\widehat p\). Cubing through convolution gives \(P(S)=(1+\sum T(a_\chi))/4\); hence some \(T\ge4/9\) at or above the proposed threshold. Parseval ensures absolute convergence of this cubic sum and attainment of the largest modulus.

I checked the two-frequency estimate allowing arbitrary complex phases of the coefficients. Doubling the Haar variable is measure preserving. The sum-to-product frequencies \(k+l,k-l\) are nonzero and cannot be opposites or equal. Independent frequencies give \(8/\pi^2\), while collinear frequencies give the average of a product of two phase-shifted absolute sines, times two. After common divisors are removed, the matching harmonics are multiples of the two coprime frequencies in reverse order. Replacing their phase cosines by one bounds the series by that for frequencies \(1,2\) with zero phases, where all these cosines really are one. The average of \(|\sin t\sin 2t|\) is \(4/(3\pi)\). Thus \(c=17/20\) suffices even in the collinear case.

With the two conjugate coefficients removed, the remaining squared mass is \(1-2r^2\). The upper cubic is \(4r^3-2cr^2-r+c\), convex on \([c/2,53/100]\); its two endpoint values are \(0.425\) and \(0.437978\), both below \(4/9\). As \(r\ge4/9\), this forces \(r>53/100\).

## Nonprimitive fibers

The gcd \(n\) is odd because the frequency lies in a nontrivial parity class. A unimodular coordinate change preserves the full half-period subgroup. Disintegration over \(t=nx_1\) has exactly the \(n\) sheets of uniform weight \(1/n\). Disjointness from the vertical half-shift bounds section lengths by \(1/2\) almost everywhere. Summing the four translated section lengths and averaging over sheets gives \(A(t)+A(t+1/2)=1/2\); the sheet permutation in the second term uses oddness. The sheet sum for two inputs indeed includes \(\lfloor t+s\rfloor\), which can be incorporated by a permutation of the target sheets.

I checked [Christ–Iliopoulou, Theorem 1.1](https://arxiv.org/pdf/1808.08368v2#page=2) for arbitrary measurable sets with normalized Haar measure. It applies on the connected circle, both vertically and later horizontally. In the first use, centered intervals of lengths at most \(1/2\) add without wrap except on null endpoints. The intervening disconnected sheet group is **not** a use of a connected-group theorem.

For that step I checked [Satomi, Definition 1.1 and Theorem 1.2](https://arxiv.org/pdf/2204.00742v8#page=1). On \((\mathbb Z/n\mathbb Z)\times\mathbb R\) with uniform finite factor and Lebesgue real factor, the group is unimodular and every open subgroup contains the connected identity component of infinite measure. The support bound is automatic, the two indicator convolutions are bounded and integrable, and the hinge functions \((u-\lambda)_+\) for \(\lambda\ge0\) are convex, vanish at zero and give finite integrals. The rearranged indicators are real intervals of the **averaged** lengths. At the interval-convolution threshold \(\lambda\) at \(|D|/2\), the bound by \(\lambda|D|\) plus the excess integral is exactly the integral over the centered target. This includes zero lengths, flat tops and thresholds zero.

The second circle rearrangement operates on horizontal superlevel sets. Scaling both coordinates by two changes the four-dimensional integration factor by sixteen, exactly matching the original probability normalization. Symmetry of the value law under \(a\mapsto 1/2-a\) gives the reflection identity for the decreasing quantiles almost everywhere, including distributions with atoms. Centered superlevel arcs maximize the cosine integral after the phase is chosen to realize the Fourier modulus. This gives (4) with the factors \(2/\pi\) and \(4\) as printed.

## Wrap and deficit

The unwrapped part has six sectors obtained by choosing the odd sign among the two inputs and the negative sum, and choosing that sign. Taking the two like-signed magnitudes as coordinates has unit Jacobian. The two wrap triangles use the substitutions \(1-x,1-y\) for same-sign input magnitudes, giving output magnitude \(x+y\). These account for the entire period-two square.

For \(A=g(x),B=g(y),C=g(1-x-y)\), the polynomial part of \(4\psi(1-A,1-B,C)\) is
\[
 4C-(A^2+B^2+C^2)+2(AB-BC-CA).
\]
With cyclic averaging and the wrap term, the mixed terms cancel, leaving \(2\sum A(1-A)\) in the integrand for \(J\). Since every pair sums to at most one, the no-wrap corrections each occur twice under cyclic averaging and once more in the wrap piece. Only the largest value can have positive excess over the other two, giving coefficient \(3/2\).

Expanding the full square introduces \(+4g(u)g(v)\) relative to three negative cross terms with coefficient \(-2\). The three possible largest-coordinate sectors yield \(12\int_R g(x)g(y)\). Reflecting the complementary triangle in the unit square gives
\[
 \tfrac14=2\int_\Delta g(x)g(y)+\tfrac12-2\int_0^1(1-t)g(t)\,dt.
\]
Folding the two weighted one-variable integrals gives (7), including the constant \(9/16\). The replacement of the positive-part square by the full square is an upper bound.

The tangent at \(\pi/6\) yields a lower bound on the cosine integral for each upper level interval starting by \(1/3\). Its excess over \((1-3s)/\sqrt3\) is at least \(1/\pi-\sqrt3/6>0\); later levels contribute zero to \(v\). Thus \(v\le(\sqrt3/2)(2/\pi-r)<1/10\).

The square and two wings of \(R\) give \(2v^2+2\int g((1-t/3)/2)U(t)\,dt\) after multiplication by eighteen. On the first interval the polynomial integral becomes \(-\int U-\frac12\int u^2\), and on the second it becomes \(1/48-\frac14\int D^2\). The constant is now \(9/16+1/48=7/12\). Completing the square in \(D\) costs at most \(4U^2\le4vtU\), since the initial averages of a nondecreasing \(u\) are at most its full average. For \(v>0\), the coefficient \((1-4v)/(2v)\) exceeds three. With \(\int h=1\) the lower bound becomes \(3-9/10+\frac12\int(h-3t^2)^2>2\), establishing the claimed strictness. For \(v=0\), \(U=0\) and the remaining term is nonpositive, zero only when \(D=0\) almost everywhere.

## Independent planar attainment calculation

The stated hexagon tiles because the two complementary row lengths at a fixed horizontal residue have vertical centers separated by \(1/2\) modulo one. I also computed its probability directly without the deficit inequality. Use six unwrapped sign sectors and put \(X=3x,Y=3y\) in the positive sector \(X,Y\ge0,\ X+Y\le2\). The prefactor is \(6/9\).

* On \(X+Y\le1\) all lengths are one, giving \(3/8\) after integration.
* On \(X,Y\le1,\ X+Y\ge1\) the third length is \(c=2-X-Y\), giving \(\int_0^1 c(c-c^2/4)\,dc=13/48\).
* On \(X\ge1\), put \(u=2-X\); the three lengths are \(u,1,u-Y\). The integral is
\[
 \int_0^1\int_0^u\left(u(u-Y)-\tfrac14(2u-Y-1)_+^2\right)dY\,du
 =\tfrac18-\tfrac1{96}=\tfrac{11}{96}.
\]
The reflected wing gives the same value.

Thus the planar probability is \((6/9)(3/8+13/48+2\cdot11/96)=7/12\). The half-period reduction and torus upper bound imply attainment there as well. This checks sharpness but does not classify every possible pre-rearrangement extremizer or settle the separate asymptotic discrete upper-bound question.
