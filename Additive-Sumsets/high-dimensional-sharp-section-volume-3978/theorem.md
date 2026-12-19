# Sharp high-dimensional volume asymptotics for distinct-sum bodies

December 19, 2026. Independently internally audited. This concerns the geometry of fixed-cardinality integer sumsets; the volume minimizer is not asserted to minimize a lattice critical determinant.

For \(d\ge2\) and \(v=(v_1,\ldots,v_d)\in[0,1]^d\), let \(K_v\subset\mathbb R^d\) be the unit ball of
\[
 N_v(x)=\tfrac12\big(\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|\big).
\]
If \(V_d\) is the minimum of \(\operatorname{vol}K_v\) over these weights (equivalently over their increasing orderings), then
\[
 V_d\sim\frac{2\,4^d}{\pi\,d\,d!}\qquad(d\to\infty).
\]
A sequence of these normalized shapes is asymptotically volume-minimizing (its volume divided by \(V_d\) tends to one) **if and only if** the empirical law of its weights converges to \(\tfrac12(\delta_0+\delta_1)\).

There is a finite-dimensional matrix lower bound. Define \(w_i=(1-v_i,v_i)^{\mathsf T}\) and \(G=\sum_i w_i w_i^{\mathsf T}\). Then
\[
 \operatorname{vol}K_v\ \ge\ \frac{4^d}{\pi\,d!\sqrt{\det(G+I_2)}}
                         \ \ge\ \frac{2\,4^d}{\pi(d+2)d!}.
\]
Consequently, if \(D_{d+2}(h)\) is the minimum diameter of \(d+2\) integers with distinct unordered \(h\)-term sums, then for every \(h\ge1\),
\[
 D_{d+2}(h)\ \ge\ \frac{2^{d+1}}{\pi(d+2)d!}(h+1)^d .
\]
This is a lower bound on the diameter, not a matching asymptotic for the diameter as \(d\) grows.

## Exact volume integral and Gaussian comparison

Homogeneity gives \(\int_{\mathbb R^d}e^{-N_v(x)}\,dx=d!\operatorname{vol}K_v\). Scale \(x=2X\) in this integral. With \(X_i\) independent standard Laplace variables (density \(e^{-|x|}/2\)), put \((U,V)^{\mathsf T}=\sum_i X_iw_i\). Then exactly
\[
 d!\operatorname{vol}K_v=4^d\,\mathbb E[e^{-|U|-|V|}].
\]
The Fourier inversion density of \(e^{-|x|}\) is \(\rho(t)=1/[\pi(1+t^2)]\) in the convention \(e^{itx}\), directly by the exponential integral on the half-lines. Independence and the Laplace characteristic function give
\[
 \mathbb E[e^{-|U|-|V|}]=
 \int_{\mathbb R^2}\rho(\xi_1)\rho(\xi_2)
             \prod_{i=1}^{d}\frac1{1+(w_i^{\mathsf T}\xi)^2}\,d\xi.
\]
Fubini follows from integrability of the spectral density and bounded characteristic functions. All factors are nonnegative. Applying \(1+z\le e^z\) to the denominators bounds the integral below by
\[
 \frac1{\pi^2}\int_{\mathbb R^2}e^{-\xi^{\mathsf T}(G+I_2)\xi}\,d\xi
 =\frac1{\pi\sqrt{\det(G+I_2)}}.
\]
Multiplying by the volume factor gives the first bound. Since \(\|w_i\|^2\le1\), the trace of \(G+I_2\) is at most \(d+2\), proving the second by arithmetic–geometric mean. The added identity allows rank-deficient \(G\).

## Matching volume and characterization of near-minimizing shapes

With binary weights take the two groups of sizes \(a=\lfloor d/2\rfloor\), \(b=\lceil d/2\rceil\). The gauge is a sum of two independent gauges \((\|z\|_1+|\sum z_i|)/2\). In dimension \(j\), the latter unit ball has volume \(\binom{2j}{j}/j!\): on an orthant with \(p\) positive and \(j-p\) negative coordinates the two absolute sums are separately bounded by one, giving volume \(1/(p!(j-p)!)\). Summing over orthants is Vandermonde's identity. Applying the same homogeneous exponential integral to the sum of the two gauges gives
\[
 \operatorname{vol}K_\mathrm{bal}=
 \frac{\binom{2a}{a}\binom{2b}{b}}{d!}
 \sim\frac{2\,4^d}{\pi\,d\,d!}
\]
by Stirling's formula. This matches the lower bound asymptotically.

For necessity, if \(\operatorname{vol}K_v/V_d\to1\), the matrix bound gives \(\sqrt{\det(G+I_2)}/d\to1/2\), using its trace bound. With \(\bar v=d^{-1}\sum_i v_i\), one has exactly
\[
 \det(G)/d^2
 =\operatorname{Var}(v_i)
 =\bar v(1-\bar v)-d^{-1}\sum_i v_i(1-v_i).
\]
The difference between \(\det(G+I_2)\) and \(\det G\) is \(O(d)\). Thus \(\bar v\to1/2\) and the nonnegative interior-weight term tends to zero, which forces the empirical law to converge to the equal endpoint mixture. For exact volume minimizers, the balanced comparison has relative error \(O(1/d)\); it then follows that \(\det G\ge d^2/4-O(d)\), \(|\bar v-1/2|=O(d^{-1/2})\) and \(\sum_i v_i(1-v_i)=O(1)\). In particular any fixed closed subinterval of \((0,1)\) contains only boundedly many weights at a minimizer.

Conversely, for the equal endpoint empirical limit we have \(G/d\to I_2/2\). In the Fourier integral set \(\xi=z/\sqrt d\). The product tends to \(e^{-\|z\|^2/2}\) by the logarithmic expansion and uniform boundedness of the \(w_i\). To dominate the tails, every unit direction \(e\) has average \(d^{-1}\sum_i(w_i\cdot e)^2\) bounded below by a fixed positive constant for large \(d\), while each square is at most one. A positive fraction, say \(c>0\), then have square at least \(c\), uniformly in \(e\). The rescaled product is at most \((1+c\|z\|^2/d)^{-cd}\). For \(d\ge M\) this is bounded by the same expression at \(M\), since \((1+a/d)^d\) increases in \(d\). Fix \(M\) so that \(cM>1\). With \(\rho\) bounded, dominated convergence gives
\[
 d\,\mathbb E[e^{-|U|-|V|}]
       \ \longrightarrow\ \pi^{-2}\int_{\mathbb R^2}e^{-\|z\|^2/2}\,dz
       =2/\pi .
\]
This proves the converse.

## Passing to integer distinct sums

For normalized internal marks \(v_i=p_i/b\) between the actual endpoints \(0,b\), the finite-dimensional bound applies directly, without moving the weights to a compressed endpoint.

Projection to the \(d\) middle multiplicities gives the congruence lattice of covolume \(b/g\), \(g=\gcd(p_1,\ldots,p_d,b)\), as in the [critical-determinant limit theorem](../critical-size-regularity-and-diameter-3813/theorem.md). If the original \(h\)-term sums are distinct, division by \(h+1\) gives a \(K_v\)-admissible lattice. Minkowski's convex-body bound then gives \(b/[g(h+1)^d]\ge\operatorname{vol}K_v/2^d\); \(g\ge1\) establishes the claimed inequality. No upper bound for general lattice packing efficiency follows from the volume comparison.

The exact six-mark (\(d=4\)) volume theorem is [3975](../six-mark-volume-gap-and-diameter-bounds-3975/theorem.md). Related approaches using lattice packings for finite-group Sidon sets are in [Kovačević–Tan](https://arxiv.org/abs/1610.01341); the finite-group objective is different from this integer diameter problem. A targeted search found no matching high-dimensional projected section-volume theorem. Independent internal audits checked the exact Fourier coefficient, determinant and dominated-convergence constants. No external refereeing or priority claim.
