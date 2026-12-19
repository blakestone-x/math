# The mean number of four-mark equations has logarithmic growth

December 19, 2026. Independently cold-audited. This establishes the order predicted in [Roberts's 2015 seminar abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) at every integer degree. There is no sharp unconditional upper coefficient for all generators. Use the angular function \(\ell\) of [3841](../sharp-conditional-generator-tail-3841/theorem.md) and arithmetic weights of [3843](../finite-degree-logarithmic-generator-lower-bound-3843/theorem.md). For each primitive sorted pair at degree \(b\), choose a shortest primitive vector up to sign in its determinant-\(b\) lattice (break ties by any deterministic rule). Complete its scaled vector to an oriented unimodular basis. Let \(B_b\) be the number of transverse-one lattice directions with both signs of the short vector appearing in each sign class of the lifted equation difference. These are actual minimal equations over any field by the two-point certificate. The count is independent of the shear representative by integer relabeling. Then
\[
\lim_{b\to\infty}\frac{\mathbb E B_b}{\log b}=\frac{12}{\pi^2}.
\]
The complementary count is bounded after the strict-split computation below.

## Angles and exact level counting

A candidate shortest vector is \(g v_0\), where \(v_0\) primitive ambient, \(g=\operatorname{ord}(p\cdot v_0\bmod b)\), and \(r=g\|v_0\|/\sqrt b\le c=(4/3)^{1/4}\) by shortest-vector reduction. Below \(r=1\) the direction is uniquely shortest and is selected, by the determinant bound. The strict split count at the selected direction differs by at most two from \(\ell/r^2\), including at singular signs where strict split is impossible (a zero in the four-vector cannot supply both signs to both groups). Axes do not contribute. To obtain an upper bound sum over all directions with \(r\le c\), so ties cause no problem.

Take \(A\ge B\ge1\) and \(v_0=(A,\pm B)\). This reduction is legitimate for estimates: if the second coordinate has larger absolute value, permute coordinates and use the reflection \((x,y)\mapsto(1-y,1-x)\), which preserves the sorted ensemble; change global sign as needed. This maps the lift by an endpoint/interior permutation and global sign, so the split length and order are preserved. There are boundedly many directions per normalized pair \(A,B\); final harmonic integrals will use the original full unoriented angle space, not reduced counts. Let \(D=A+C\), \(C=\pm B\), \(T=Ax+Cy\) and
\[
K=\ell(\theta;x,y)/\|v_0\|^2
\]
on the sorted triangle and zero elsewhere. Same sign (\(C=B\)) gives \(K=(y-x)/(T(D-T))\). This is \(\le1/(AB)\), because \(y-x\le y(1-x)\) for \(0<x<y<1\), and \(T\ge By,\ D-T\ge A(1-x)\). It is also \(\le1/(AT)\), using \(y-x\le1-x\). Opposite sign (\(C=-B\)): two balanced sign groups require \(T<0\) or \(T>D\). The latter is impossible because \(A(1-x)>B(1-y)\) under the sorted strict inequalities (also when \(A=B\)). Thus \(K=1/(AB)\) on \(T<0\) and zero otherwise, by the intersection of the two root intervals computed in 3841. Either expression is prescribed as zero on sign walls, as required by strict split.

Condition on \(g\) within the full primitive pair ensemble, and put \(n=b/g\). The exact levels are \(T=h/g\) with \(\gcd(h,g)=1\). Use \(p=a w_0+t Jv_0\) in integer coordinates, \(a=bT\), as in 3843. Along a line \(p_2\) progresses by \(A\), and primitivity is precisely the unit condition on \(t\bmod n\). An interval of \(y\)-length \(L\) on this line therefore has normalized conditional mass at most
\[
\frac{L}{A\varphi(g)}
 + C_0\frac{\tau(n)}{g\varphi(g)\varphi(n)} .
\]
Indeed the number of progressing indices in a real interval of length \(bL/A\) that are units modulo \(n\) is \((bL/A)\varphi(n)/n+O(\tau(n))\) by elementary divisor inclusion-exclusion. The number of admissible levels in a real \(T\)-interval of length \(L'\) is \(\varphi(g)L'+O(\tau(g))\). Throughout, \(\tau(g)/\varphi(g)\ll1\), e.g. elementary \(\tau(g)=g^{o(1)}\), \(\varphi(g)=g^{1-o(1)}\), with small \(g\) absorbed. The total contribution of the line-count errors to a conditional mean of \(K\) is bounded by
\[
  C b^{-1+o(1)}\frac{A+B}{AB}.
\]
For this bound use the uniform pointwise \(1/(AB)\), at most \(O((A+B)\varphi(g)+\tau(g))\) exact levels, and \(g\varphi(n)=b^{1-o(1)}\) uniformly across divisors \(g\). Summing that error for all \(A\le c\sqrt b/g\), \(1\le B\le A\), gives \(O(b^{-1/2+o(1)})\) uniformly \(g\) because \(\sum(A+B)/(AB)=O((1+\sqrt b/g)\log(2+b))\). The same bound holds on all directional subsets.

For \(C=B\), \(L\le\min(1,T/B)\), since the weights are nonnegative. The main conditional bound is
\[
 \frac1{A^2\varphi(g)}
   \sum_{\substack{0<T\le D\\T=h/g,\ \gcd(h,g)=1}}
           \frac{\min(1,T/B)}{T}
 \ \ll\ \frac{1+\log(A/B)}{A^2}.
\]
To check, the \(0<T\le B\) contribution after \(\varphi(g)\) normalization is \(O(1)\) by the interval count; each dyadic interval from \(B\) to \(D\) is also \(O(1)\), since \(B\ge1\). For \(C=-B\), the at most \(O(B\varphi(g)+\tau(g))\) levels of \(-B<T<0\) have \(L\le1\) and \(K=1/(AB)\), giving main conditional bound \(O(1/A^2)\). Both yield one uniform angular majorant.

## Removing angular, divisor and cusp cutoffs

For \(0<\eta<1\), sum the angular majorant over \(B\le\eta A\) at fixed \(A\), using
\[
\sum_{B\le\eta A}\left(1+\log(A/B)\right)
 \le \int_0^{\eta A}(1+\log(A/u))\,du
 =\eta A(2+\log(1/\eta)).
\]
The weighted expected equation contribution from these near-axis sectors is bounded by \(O(\eta(1+\log(1/\eta))\log b)+o(1)\), using that the \(W_b(g)\) sum to one. Normalizing back to the sorted primitive ensemble multiplies the sum by \(2+o(1)\), as in 3843; the test \(K\) vanishes outside the ordered triangle. Choosing \(\eta\downarrow0\) removes the sectors in the upper estimate. The same majorant also bounds the entire annulus \(1\le r\le c\) by \(O(1)+o(1)\): it restricts \(A\) to \(\sqrt b/(\sqrt2 g)\le A\le c\sqrt b/g\), and summing over \(B\le A\) gives \(O(1/A)\). For very small \(\sqrt b/g\) the annulus contains only a uniformly bounded set of directions or none. The bounded discrepancy between integer interval counts and their lengths is charged only once per curve, at its selected shortest direction.

We can discard \(g>b^\epsilon\) for any fixed \(0<\epsilon<1/2\). In fact for any \(0<\alpha<1\), \(\mathbb E_{W_b}g^\alpha=b^{o(1)}\), since each local prime factor has expectation \(1+O(p^{\alpha-1})\), by the local bound \(O(p^{-i})\) from 3843. The sum of \(p^{\alpha-1}\) over primes dividing \(b\) is \(o(\log b)\): split at fixed \(M\), and bound the number of larger primes by \(\log b/\log 2\) times the maximum \(M^{\alpha-1}\). Markov bounds the discarded mass by \(b^{-\alpha\epsilon+o(1)}\). The crude pointwise \(K\le1/(AB)\) makes its total contribution \(o(1)\) since the full harmonic sum is \(O(\log^2 b)\). Alternatively the uniform angular majorant already bounds each divisor by \(O(\log b)\).

## Matching coefficient

On an angular cutoff away from axes, \(\ell=\|v_0\|^2K\) is uniformly bounded. With weight test supported on the sorted triangle, extend by zero to the torus; the resulting function on angle × torus is bounded and continuous off finitely many smooth sign/triangle walls. These walls are product-measure null, so use continuous upper/lower majorants with arbitrarily close product integrals (regularity of the product measure and smoothing across a neighborhood of the walls). Include the fixed angular cutoff edges in the walls. Apply the uniform conditional Fourier estimate of 3843 to each continuous test, then the harmonic primitive-direction formula with \(R=\sqrt b/g\). A fixed finite set of removed primitive directions has bounded harmonic contribution on an angle cutoff. Divide by \(\log b\). The logarithmic radius average of retained divisors satisfies
\[
\frac1{\log b}\sum_{g\le b^\epsilon}W_b(g)\log(\sqrt b/g)\longrightarrow\tfrac12,
\]
by \(\mathbb E_{W_b}\log g=o(\log b)\) and retained mass tending to one. Fourier approximation and angular partial-summation errors vanish in the same order of limits as 3843. The sorting factor \(2+o(1)\) cancels this \(1/2\), leaving the product Lebesgue integral divided by \(\zeta(2)\). Removing the angular cutoff costs asymptotically at most the vanishing domination bound above. By the exact angular integration in 3841, the product integral is 2 for ordinary sorted-triangle area. This yields \(2/\zeta(2)=12/\pi^2\) as asserted.

## The full finite-degree mean has logarithmic order

With \(G_b\) the total number of minimal equations, let \(E_b=G_b-B_b\). We prove
\[
 0\le\mathbb E[E_b]=O(\log b),\qquad
 \boxed{\mathbb E[G_b]=\Theta(\log b)}
\]
along all integer degrees. On every fixed compact weight window with positive area and null boundary, one has the sharper conditional asymptotic
\[
 \lim_{b\to\infty}\frac{\mathbb E[G_b\mid (x,y)\in\mathcal W]}{\log b}
   =\frac{1}{\zeta(2)}\mathbb E_{\mathcal W}
     \log\frac{y(1-x)}{x(1-y)},
\]
where the expectation on the right is uniform on the window. The unconditional asymptotic coefficient of the **total** number is not determined.

### Primitive component-tree differences, including nongeneric fibers

In every bidegree choose one representative per connected component of the graph joining monomials whose supports meet. The vector space of binomial differences modulo those obtained by multiplication by a variable has dimension the number of components minus one, as in [3835](../fixed-degree-monomial-curve-betti-law-3835/README.md). Take the edges of any spanning tree on its components as a count of that dimension. Each difference has disjoint supports, so it determines its endpoints up to sign. If nonprimitive in the congruence lattice, a nontrivial integral intermediate point on the line segment of the two monomials shares a variable with both and connects the components, a contradiction. Thus all these difference directions are primitive, with no repeated signed pair across all bidegrees. Every two-point fiber counted in \(B_b\) necessarily contributes its edge. A primitive difference with a zero lift coordinate lies on one of four rank-one integer kernels restricted to three of the four distinct weights; there are at most four such differences up to sign.

Use the oriented normalized shortest basis \(v=r e,\ w=r^{-1}Je+\tau v\) of [3842](../sharp-unconditional-generator-tail-3842/theorem.md), and write a full-support edge difference \(u=m w+n v\) with \(m\ge0\), choosing \(n>0\) when \(m=0\). Put \(U=T(u)\), \(V=T(v)\) in the four-coordinate lift used there. At \(m=0\) there is at most one edge by primitivity. At \(m=1\), if not split, one sign group of \(U\) does not see both signs of \(V\). If every \(|U_i|>|V_i|\) and that tight group contains a nonzero entry of \(V\), choose a signed slide by \(V\) from the endpoint with that group tight. It keeps the other group strictly positive and adds at least one coordinate from the tight group. Thus its monomial joins both endpoint components even when some tight coordinates stay zero. Consequently one has \(|U_i|\le |V_i|\) for some \(i\) with \(V_i\ne0\), or the failed group is entirely zero in \(V\). The small-coordinate condition gives at most three \(n\)'s per coordinate, hence at most twelve.

All pairs of lifted coordinate forms are independent at strict weights, so at most one entry of \(V\) is zero. An all-zero tight group is therefore a singleton. The singleton cannot be an endpoint variable of \(U\): if only its coordinate had its sign, the weighted-sum and unweighted-sum constraints would place the extreme endpoint weight in a strictly interior weighted average of the other three weights. Thus this exception uses an axis short direction. By reflecting and exchanging the two interior marks it suffices to take \(v\) on the positive first axis. At \(m=1\) the second coordinate \(u_2>0\) and the singleton \(U_2>0\) entails \(u_1<0\), together with
\(u_1>-(1-y)u_2/(1-x)\) from \(U_0<0\). The admissible interval in \(n\) has length at most \(u_2/v_1=b/g^2\), with at most one unit of rounding error. In expectation this costs \(O(1)\) per axis, since the order conditioning with the factor \(b/g^2\) in 3843 is exactly the probability weight \(W_b(g)\), and sorting multiplies by at most a bounded factor. This does not assume this axis is the selected direction for every sample.

### Higher transverse differences

For \(m\ge2\) let \(a\in[1,m/2]\) be the smaller of the positive residues of a modular inverse of \(n\bmod m\) and its negative. It exists by primitivity. The real intermediate points \(U^+-aU/m\) and \(U^+-(m-a)U/m\) have each coordinate at least \(a|U_i|/m\). Round their longitudinal shifts to the nearest lattice points. The two errors after lifting are opposite, of size vector \(\pm V/m\), since their fractional parts are complementary units \(1/m,1-1/m\); for \(m=2\) choose the two nearest integers at the tie. Neither rounded point can be strictly positive, since it would join both components. Each rounding therefore fails at a coordinate, and the failure coordinates are distinct and have opposite \(V\)-signs. For the two distinct failing forms \(f_i,f_j\),
\[
 |f_i(u)|\le |V_i|/a,\qquad |f_j(u)|\le |V_j|/a .
\]
Either inequality alone restricts \(n\) to length at most two, since the slope in \(n\) is \(V_i\ne0\) or \(V_j\ne0\). Thus at most twelve candidate \(n\)'s per \(m\) suffice.

Let \(\delta=\min(x,y-x,1-y)\). The determinant of any two distinct lifted coordinate forms has absolute value at least \(\delta\), and all their coefficients have absolute value at most one. Invert the two failing forms to get \(\|u\|\ll r/(a\delta)\) with an absolute constant. As the component along \(Je\) is \(m/r\), we obtain \(m\ll r^2/(a\delta)\le C/\delta\). Bounded \(r\) follows from shortest-basis reduction. Finally there are at most \(3b\) sorted weight pairs with \(\min(p_1,p_2-p_1,b-p_2)=s\) for each integer \(s\ge1\), even before imposing primitivity. Dividing by the total \(\gg b^2\) gives \(\mathbb E\,\delta^{-1}=O(\log b)\). All the classes of nonsplit edges, including nongeneric ones, now give the asserted averaged upper bound.

### Compact windows and remaining boundary problem

On a fixed compact weight window the higher-transverse upper count is \(O(1)\) per sample. The other exceptional classes have bounded expectation as above, also after restriction to the window; its primitive frequency tends to twice its area, by unit grid counting with divisor inversion, or the joint fixed-degree equidistribution in 3835. Repeat the strict-split expectation argument with the window indicator, valid by the null boundary and the same angle estimates. The ratio of the weighted product integral to window area, using the angular formula of [3841](../sharp-conditional-generator-tail-3841/theorem.md), gives the stated conditional coefficient. What remains is whether the total \(E_b\) is \(o(\log b)\), or contributes another coefficient in the degenerate weight layers. Continuum shear averaging from 3842 cannot be substituted at finite degree: for exact order \(g=1\), the reduced shear for a fixed ambient direction and degree is deterministic.

## Reproduction and attribution

Run **node check-remainder.cjs**. An independent exact traversal of all tested fibers up to degree (2b), on 613 primitive curves through (b=17), examined 2,340 component-tree edges, including 902 with a zero coordinate and 17 full-support higher-transverse edges. It verifies the finite structural inequalities where encountered; no sampled axis singleton occurred. The argument above covers axes independently. The checker is not an asymptotic experiment. Independent reviews checked exact level counting, uniform angular domination, exceptional directions, the complementary rounding, and prime/composite weighting. This is an internal mathematical audit, not external peer review. The known deterministic fiber framework is credited in 3835 and to [Li, Patil and Roberts](https://doi.org/10.1080/00927872.2010.526678). No novelty priority claim.
