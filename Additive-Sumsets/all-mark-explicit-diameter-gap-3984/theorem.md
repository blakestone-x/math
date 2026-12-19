# An explicit gap in the distinct-sum diameter bound for every fixed mark count

Let \(D_k(h)\) be the smallest diameter of a set of \(k\) integers whose unordered \(h\)-term sums with repetitions are all distinct. Put \(d=k-2\), \(a=\lfloor d/2\rfloor\), \(b=\lceil d/2\rceil\), and
\[
 D_0=\frac{\binom{2a}{a}\binom{2b}{b}}{2^d d!}.
\]
For every \(d\ge4\), the leading diameter constant \(C_{d+2}\) is at least \(D_0(1+\varepsilon_d)\) for the explicit rational \(\varepsilon_d>0\) given below. This turns the qualitative strict inequality of [3982](../all-dimensional-exact-section-volume-3982/theorem.md) into a uniform quantitative result over all shapes. It does not identify the optimal lattice, shape, or constant. In \(d=4\), [3983](../six-mark-explicit-diameter-gap-3983/theorem.md) gives a stronger specialized bound.

We use the established congruence-lattice reduction to \(C_{d+2}=\inf_{v\in[0,1]^d}\Delta(v)\), where \(\Delta(v)\) is the critical determinant of \(K_v=\{N_v\le1\}\) and \(N_v(x)=\tfrac12(\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|)\). Alternatively the lower bound follows directly by applying the following determinant inequality to each admissible congruence lattice after scaling by \(1/(h+1)\), without needing the limit's existence.

## Endpoint packing bound

A balanced endpoint gauge is the sum of the two simplex-difference gauges, of dimensions \(a,b\). In dimension \(j\) that gauge is the maximum of the functions \(\pm\mathbf1_S\cdot x\) over nonempty subsets \(S\). For a positive normal \(\mathbf1_S\) choose the vector with value \(1/|S|\) on \(S\) and \(-1/(2(j-|S|))\) on its complement (with no negative entries if \(S\) is full); negate for a negative normal. The chosen normal takes value 1 and each other normal takes value at most \(1-1/(2j)\): a competing positive subset either omits a positive entry or includes a negative one, and a negative normal has value at most \(1/2\). Take half such a vector in each block. The resulting point \(f_q\) lies on its product-indexed normal \(q\) at value 1, and all other normals have value at most \(1-\beta\), where \(\beta=1/(4b)\).

There are \(2(2^a-1)(2^b-1)>2^d-1\) opposite facet pairs: the difference is already 3 at \(a=b=2\) and strictly increases in either variable. For one normal from each opposite pair, test the gauge ball of radius \(r=\beta/11\) centered at \((1/2+\beta/10)f_q\). Set \(s=\beta/10\). If it meets a packing translate \(\lambda+K_v/2\), then \(\lambda\ne0\) since \(s>r\). Its own facet value is at most \(1+s+r\); other facet values are at most \(1-\beta/2+(1-\beta)s+r<1\). Thus the chosen facet is the unique one at which the packing vector takes a value at least 1. No chosen vector is zero modulo \(2\Lambda\) since its half has norm below 1. Two different test balls cannot be met by vectors of the same parity: subtracting the vectors and dividing by two would give a nonzero vector of norm below 1, since the two chosen normals are not opposite and \((2-\beta)s+2r<\beta/2\). This is impossible for an admissible lattice. One test ball is therefore completely uncovered. Its image in the torus is injective since \(2r<1\), so its volume adds \(r^dV_*\) to the packed volume \(V_*/2^d\), where \(V_*\) is the exact minimum section volume.

This is the specialization of the classical parity/facet obstruction to these test balls; for related stability results compare [Groemer (1990), *On convex bodies that permit packings of high density*](https://doi.org/10.1007/BF02187796). No novelty claim is made for the facet-parity principle itself.

## Transport to every shape

Use the exact shadow-system volume theorem of [3982](../all-dimensional-exact-section-volume-3982/theorem.md), which applies [Meyer and Reisner](https://arxiv.org/abs/math/0606305). Set \(D_0=V_*/2^d\), where \(V_*\) is the exact minimum volume and \(F_*=1/V_*\). Suppose the balanced endpoint critical determinant is at least \(D_0(1+\rho)\), \(\rho=(2r)^d\) from the parity-hole argument (\(0<\rho<1\)). This holds for all \(d\ge4\) with both balanced components of dimension at least two. The arguments below give explicit, generally very small rational all-shape gaps without a semialgebraic sweep.

For raw weights \(v\), use independent Bernoulli roundings \(B_i\) of means \(v_i\), let \(p\) be the probability the number of ones is unbalanced, and let \(\gamma=1-F_2/F_*\), where \(F_2\) is the next-largest binary reciprocal volume. The shadow-system chord bound gives
\[
 \operatorname{vol}K_v\ge V_*/(1-\gamma p)\ge V_*(1+\gamma p).
\]
The central-binomial ratios give \(\gamma=1/[a(2a+1)]\) if \(d=2a\), and \(\gamma=2/[m(2m+3)]\) if \(d=2m+1\): compare balanced and next-unbalanced group sizes. If \(v,w\) are any two shapes and \(\|v-w\|_1\le t\), the completion gauge satisfies \(N_v\le(1+t)N_w\), since every raw coefficient \(|x_i|\le N_w(x)\). Hence \(\Delta(v)\ge\Delta(w)/(1+t)^d\) and \(\operatorname{vol}K_v\ge \operatorname{vol}K_w/(1+t)^d\). We use \((1+t)^{-d}\ge1-dt\).

## Even dimensions

For nearest binary rounding \(b_i\), let \(e_i=\min(v_i,1-v_i)\). Conditioning on all bits except \(i\) shows \(p\ge e_i\), as only one of the two choices could attain exactly \(a\) ones. Thus \(w=\sum_i e_i\le dp\). If \(b\) is unbalanced, then \(p\ge\mathbb P(B=b)\ge1-w\), so \(p\ge1/(d+1)\).

Take \(p_0=\rho/(4d^2)\). If \(p\ge p_0\), Minkowski and the volume gap give \(\Delta(v)\ge D_0(1+\gamma p_0)\). Otherwise \(b\) is balanced and
\[
 \Delta(v)\ge D_0(1+\rho)/(1+w)^d
 \ge D_0(1+\rho)(1-\rho/4)\ge D_0(1+\rho/2).
\]
This gives the explicit uniform relative gain \(\gamma\rho/(4d^2)\).

## Odd dimensions

Here \(d=2m+1\ge5\). Let \(\eta=1-F(v_{\mathrm{mid}})/F_*>0\), where \(v_{\mathrm{mid}}\) consists of \(m\) ones, \(m\) zeros and one \(1/2\). Strictness is the already proved odd equality exclusion. The midpoint volume is an exact rational, computable at one fixed shape; an explicit expression is below. The two endpoint chords in the canonical one-fractional-coordinate line give \(F(v^\circ)\le F_*(1-2\eta\min(t,1-t))\).

Set \(\delta=\rho/(8d)\), \(u=\delta\eta/(4d)\), \(p_0=\min\{1/(16d^2),(u/d)^2\}\). For \(p\ge p_0\) use the first volume bound as before. Otherwise pick \(i\) of largest rounding error \(e_i\). Conditional on all bits except \(i,j\), the valid pair counts are at most two consecutive values, so at least one extreme pair count is invalid and has probability at least \(e_i e_j\). Thus all \(e_j\) with \(j\ne i\) are at most \(\sqrt p\), and their sum \(u'\le d\sqrt p\le u\). If the nearest-bit count of all other positions is not \(m\), then at least one of the choices for bit \(i\) is invalid after fixing those other bits; that conditioning has probability at least \(1-u\). Hence \(p\ge(1-u)e_i\), yielding \(e_i\le2p\). Total rounding error is at most \(u+2p\le2\delta\), and the nearest binary vector is balanced because an unbalanced one has mass at least \(1-2\delta>p\).

If the nearest-bit count of other positions is \(m\) and \(e_i\le\delta\), nearest binary rounding is balanced and has error at most \(2\delta\) as well. In both near-binary cases,
\[
 \Delta(v)\ge D_0(1+\rho)(1-2d\delta)\ge D_0(1+\rho/2).
\]
In the remaining case, round all positions except \(i\), getting \(v^\circ\) on the canonical odd line and \(e_i>\delta\). Its chord bound yields \(V(v^\circ)\ge V_*(1+2\eta\delta)\). Now \(d u=\delta\eta/4\), and comparing gauges gives
\[
 V(v)\ge V_*(1+2\eta\delta)(1-\eta\delta/4)
       \ge V_*(1+\eta\delta).
\]
All inequalities thus imply a uniform odd relative gain of at least \(\min\{\gamma p_0,\rho/2,\eta\delta\}>0\).

### Exact midpoint constant

Write \(X\) standard Laplace. The convolution of \(m+1\) such variables is a difference of independent Gamma\((m+1,1)\) variables. If \(g_m(x)=\mathbb E e^{-|x+X_1+\cdots+X_m|}\), then for \(x\ge0\), \(g_m(x)=e^{-x}P_m(x)\) with
\[
 P_m(x)=\sum_{j=0}^m \binom mj\frac{(m+j)!}{(m!)^2\,2^{m+j}}x^{m-j}.
\]
This follows by expanding the Gamma density integral
\[
 g_m(x)=\frac{2e^{-x}}{(m!)^2}\int_0^\infty (x+y)^m y^m e^{-2y}\,dy .
\]
The exact volume identity from the raw exponential representation gives along the odd line
\[
 I(t)=\frac{d!}{4^d}\operatorname{vol}K_{v^\circ}
 =\int_0^\infty e^{-2y}P_m(ty)P_m((1-t)y)\,dy .
\]
Thus \(I(0),I(1/2)\) are explicit finite sums using \(\int_0^\infty e^{-2y}y^k\,dy=k!/2^{k+1}\), and \(\eta=1-I(0)/I(1/2)\). The positivity can alternatively be verified without the rigidity proposition: \(g_m\) is log-concave by convolution log-concavity ([Prékopa](https://acta.bibl.u-szeged.hu/14411/1/math_034_335-343.pdf)), so \(\log P_m\) is concave on the positive half-line. It is strictly concave for \(m\ge1\), since affine agreement on a nontrivial interval would make the nonconstant polynomial agree analytically with an exponential, impossible. Continuity extends the endpoint chord, whose strict inequality for any interior combination gives \(P_m(ty)P_m((1-t)y)>P_m(0)P_m(y)\) for \(y>0\) and \(0<t<1\).

## Reproduction and scope

The proof uses the exact rational coefficients of the midpoint polynomial; the displayed factorial identities suffice to reproduce every odd constant. Independent audit replay for m=1 through 12 reproduced the balanced volumes and strictly positive gaps, with eta=11/171 for m=2 and eta=621/11821 for m=3. These finite computations check the normalization, not the all-dimensional proof. The method gives small uniform lower bounds, not asymptotically sharp estimates as the number of marks increases, and not a result on random sumset moments.
