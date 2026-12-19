---
title: 'The exact logarithmic mean for four-mark monomial curves'
subtitle: 'Companion to Limiting Betti Numbers of Random Projective Monomial Curves'
date: 'Internal review draft | 19 December 2026'
geometry: 'margin=26mm'
fontsize: 11pt
documentclass: article
colorlinks: true
urlcolor: blue
---

**Abstract.** At each integer degree \(b\), sample distinct interior marks \(0<p<q<b\) with \(\gcd(p,q,b)=1\), and let \(G_b\) count the minimal defining equations of the resulting projective monomial curve. We prove \(\mathbb E G_b\sim (12/\pi^2)\log b\), answering the logarithmic growth prediction made by Leslie Roberts in 2015 and giving the leading constant. The argument counts a strict sign subclass using primitive lattice directions and arithmetic order conditioning. It bounds the entire complement by counting integral companion vectors. All estimates cover composite as well as prime degrees. This paper complements the [previous Betti-law review draft](https://github.com/blakestone-x/math/blob/052062301b6fd934dc27daae7108d47e85b72724/Additive-Sumsets/fixed-degree-monomial-curve-betti-law-3835/review.pdf); the finite-degree mean is not obtained by taking moments in that weak limit.

# Exact mean and scope

Over any coefficient field, map the four polynomial variables to \(U^b,U^{b-p}V^p,U^{b-q}V^q,V^b\). Write \(G_b\) for the number of generators of a minimal homogeneous basis of the kernel. Throughout, logarithms are natural.

**Theorem.** As \(b\) tends to infinity through all integers,
\[
                         \mathbb E G_b\sim\frac{12}{\pi^2}\log b .
\]
An explicit strict-sign subclass \(B_b\) has this same asymptotic, and \(\mathbb E(G_b-B_b)=O(1+\log\tau(b)+\log\log(b+2))\), where \(\tau\) is the divisor-counting function. The latter estimate is an error on the complementary count only, not a remainder estimate for the whole equivalent.

[Roberts's 2015 seminar abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) proposed logarithmic growth. The [2021 Li--Roberts notes](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf) report further experiments; their other atom and median questions are not evaluated here. The earlier review draft proved the full fixed-mark Betti distribution exists, that the four-mark Cohen--Macaulay fraction tends to \(3/\pi^2\), and that the mean diverges. The companion [limiting-law tail proof](https://github.com/blakestone-x/math/blob/ab57275c75e89658b02400f51881cbe0fe12e90d/Additive-Sumsets/sharp-unconditional-generator-tail-3842/theorem.md) gives a separate tail asymptotic with the same \(12/\pi^2\). The expectation proved here requires control of rare arithmetic samples and cannot be deduced from those limiting-law statements.

# Fibers, primitive directions, and angular length

Write \(x=p/b,y=q/b\), \(0<x<y<1\), and let \(\Gamma=\{(X,Y):pX+qY=0\bmod b\}\) in \(\mathbb Z^2\), of determinant \(b\). The lift \(T\) is
\[
 T(X,Y)=\bigl(-(1-x)X-(1-y)Y,\ X,\ Y,\ -xX-yY\bigr).
\]
It takes \(\Gamma\) into the integer difference lattice of all monomials in each fiber of the bidegree \((\sum_i a_i,\sum_i p_i a_i)\), with \(p_i\) the four marks. In each fiber join monomials with intersecting supports. The binomial differences modulo those divisible by variables have dimension the number of components minus one: all differences have one common image in the semigroup ring, and the within-component differences are exactly the span of differences divisible by a variable. A spanning tree between representatives of distinct components therefore counts these generators. Each such difference has disjoint supports, fixes the two representative monomials up to simultaneous global sign, and is primitive in the difference lattice. Indeed, an integral intermediate point strictly between distinct endpoints would have the union of their supports and connect the components. This is also the first Betti formulation of the known squarefree divisor complex and of the constructive work of [Li, Patil and Roberts](https://doi.org/10.1080/00927872.2010.526678).

Take a shortest primitive direction up to sign, with a fixed tie choice, and complete it to a reduced oriented basis of the normalized lattice \(\Gamma/\sqrt b\). In that basis \(v=r e,w=r^{-1}Je+\tau v\), where \(e\) is a unit vector, \(J\) is the positive quarter turn and \(|\tau|\le1/2\). Since \(\|w\|\ge r\), \(r\le(4/3)^{1/4}\). Let \(V=T(v)\) and \(U=T(w+nv)\) for \(n\in\mathbb Z\). Count \(w+nv\) in \(B_b\) exactly when each positive and negative sign group of \(U\) contains both signs of \(V\). This forces all coordinates of \(U,V\) to be nonzero. The fiber of \(U^+\) then has only \(U^+,U^-\): a point in it has the form \(U^++iU+jV\), \(i,j\in\mathbb Z\); \(i\ge1\) or \(i\le-2\) cannot satisfy the two coordinates of opposite \(V\)-sign in one group, and \(i=0,-1\) similarly force \(j=0\). Scaling back gives actual arithmetic monomials. These distinct differences are each a generator and do not count any fiber twice.

Write \(f_i(e)=T(e)_i\) and let \(\ell(\theta;x,y)\) be the length of the real \(t\)-interval for which the signs of \(T(Je+te)\) split both sign groups of \(T(e)\), with \(\theta=\arg e\bmod\pi\). The permissible \(t\) lie between pairs of coordinate roots, hence in one interval or none. Put \(\ell=0\) at singular sign angles. Since \(t=(n+\tau)r^2\), the count differs from \(\ell/r^2\) by at most two.

Here are the angular identities used below. In projective directions over \([0,\pi)\), the only two sign sectors with two of each sign are \(I=(0,\pi/2)\) and
\[
 J_0=(\pi-\arctan((1-x)/(1-y)),\,\pi-\arctan(x/y)).
\]
Their sign groups are respectively \(\{1,2\},\{0,3\}\) and \(\{0,2\},\{1,3\}\). The split condition pairs the two different sectors. For fixed \(\theta\), the direction \(\phi\) of \(Je+te\) has \(|dt|=\csc^2(\phi-\theta)\,d\phi\). Integrating over \(I\times J_0\) gives the integral of \(-\tan\phi-\cot\phi\) on \(J_0\), namely \(\log(y(1-x)/(x(1-y)))\). The transpose doubles it:
\[
 \int_0^\pi\ell(\theta;x,y)\,d\theta =
 2\log\frac{y(1-x)}{x(1-y)}.
\]
Its integral over the ordered triangle under ordinary Lebesgue area is \(2\): the triangle has area \(1/2\), and each of \(\log(y/x)\) and \(\log((1-x)/(1-y))\) has mean 1 for ordered-uniform weights.

For a primitive direction \(v_0=(A,C)\), \(A\ge |C|\ge1\), write \(D=A+C,\ T_0=Ax+Cy\). If \(C>0\) the allowable interval is between the two endpoint roots \(-f_0(Je)/f_0(e)\), \(-f_3(Je)/f_3(e)\) inside the interval of the two interior roots, by convex weighted averaging. Subtracting the roots gives \(\ell/\|v_0\|^2=(y-x)/(T_0(D-T_0))\). If \(C<0\), the sign sector is balanced exactly when \(T_0<0\) (the alternative \(T_0>D\) is ruled out by \(A\ge |C|\) and \(x<y\)). The intersection of the root intervals is then precisely the interval between the two interior roots, giving \(\ell/\|v_0\|^2=1/(A|C|)\). These identities also follow by taking the two sector boundary slopes in the projective-angle integral.

# Arithmetic weighting of the split class

For a primitive integer direction \(v_0\) put \(g=\operatorname{ord}(p v_{0,1}+q v_{0,2}\bmod b)\); the primitive vector along this line is \(g v_0\). If \(r=g\|v_0\|/\sqrt b<1\) the direction is uniquely shortest, by the determinant bound for two independent lattice vectors. Work first with all primitive pairs modulo \(b\). Their count is \(b^2P_b\), with \(P_b=\prod_{\lambda\mid b}(1-\lambda^{-2})\) over primes. Excluding ties and zeros and sorting divides the count by two up to \(O(b)\). In unimodular coordinates \(p_{\rm vec}=a w_0+t Jv_0\bmod b\), with \(v_0\cdot w_0=1\), exact order \(g\) means \(a=(b/g)u\) for a unit \(u\bmod g\). Primitivity is precisely that \(t\) be a unit modulo \(n=b/g\), with \(g\) lifts. The number of pairs is \(g\varphi(g)\varphi(n)\). After multiplying by \(b/g^2\) from \(r^{-2}\), the divisor weights are
\[
                 W_b(g)=\frac{\varphi(g)\varphi(b/g)}{g b P_b}.
\]
They sum to one. For a prime power \(\lambda^d\) the unnormalized weights are \(1-1/\lambda\) at exponent zero, \((1-1/\lambda)^2\lambda^{-i}\) for \(0<i<d\), and \((1-1/\lambda)\lambda^{-d}\) at \(i=d\); their sum is \(1-\lambda^{-2}\). These also give \(\mathbb E_W\log g=o(\log b)\) by summing \(O(\log\lambda/\lambda)\) over the prime divisors (split below and above a fixed cutoff). For fixed \(0<\alpha<1\), \(\mathbb E_W g^\alpha=b^{o(1)}\), since each local factor is \(1+O(\lambda^{\alpha-1})\) and the sum of these errors is \(o(\log b)\).

For a fixed Fourier frequency \(h\ne0\) on the weights, write \(d_h=h\cdot Jv_0\). Unless \(g\mid d_h\), the conditional character average is zero. When \(d_h\ne0\) and divisible by \(g\), its absolute average is at most \(|c_n(d_h/g)|/\varphi(n)\le |d_h/g|/\varphi(n)\), by the elementary Ramanujan sum bound. For \(g\le b^\epsilon\), \(\|v_0\|<\sqrt b/g\), and fixed \(\epsilon<1/2\), this is \(O_h(b^{-1/2+o(1)})\), uniformly. For each such \(h\), \(d_h=0\) removes just one unoriented primitive direction. Finite Fourier approximation therefore averages any continuous test in angle and weights uniformly, outside a finite set of directions. Approximation errors are sent to zero after the arithmetic limit.

For continuous angular \(f\), the primitive-direction harmonic sum on the unoriented half-plane is
\[
 \sum_{\|v_0\|<R}\frac{f(\theta_{v_0})}{\|v_0\|^2}
  =\frac{\log R}{\zeta(2)}\int_0^\pi f(\theta)\,d\theta+o(\log R).
\]
Count vectors by planar sectors and Möbius inversion, approximate \(f\) by step functions, and apply partial summation to the sector count, whose main term is \(R^2\int f/(2\zeta(2))\). Finitely many omitted directions cost \(O(1)\). These are the only arithmetic input needed for the main term, once nearly axial directions are uniformly dominated.

It remains to justify averaging across angles close to axes. Reflecting the weights by \((x,y)\mapsto(1-y,1-x)\) while exchanging the direction coordinates (and reversing the direction if needed) preserves the lift up to permutations and preserves the mod-\(b\) order. For upper bounds use \(A\ge B=|C|\ge1\). Axes have no strict split. Put \(K=\ell/\|v_0\|^2\) on the sorted triangle and zero elsewhere. The angular formulas imply \(K\le1/(AB)\): when \(C=B>0\), use \(T_0\ge By\), \(D-T_0\ge A(1-x)\), \(y-x\le y(1-x)\). They also give \(K\le1/(AT_0)\) in the same-sign case, and \(K=1/(AB)\) on \(-B<T_0<0\) in the opposite-sign case.

Condition on \(g\) within the full primitive pair ensemble, and put \(n=b/g\). The exact levels are \(T_0=h/g\) with \(\gcd(h,g)=1\). Use \(p_{\rm vec}=a w_0+t Jv_0\) in integer coordinates, \(a=bT_0\), as above. Along a line \(q\) progresses by \(A\), and primitivity is precisely the unit condition on \(t\bmod n\). An interval of \(y\)-length \(L\) on this line therefore has normalized conditional mass at most
\[
\frac{L}{A\varphi(g)}
 + C_0\frac{\tau(n)}{g\varphi(g)\varphi(n)} .
\]
Indeed the number of progressing indices in a real interval of length \(bL/A\) that are units modulo \(n\) is \((bL/A)\varphi(n)/n+O(\tau(n))\) by elementary divisor inclusion-exclusion. The number of admissible levels in a real \(T\)-interval of length \(L'\) is \(\varphi(g)L'+O(\tau(g))\). Throughout, \(\tau(g)/\varphi(g)\ll1\), e.g. elementary \(\tau(g)=g^{o(1)}\), \(\varphi(g)=g^{1-o(1)}\), with small \(g\) absorbed. The total contribution of the line-count errors to a conditional mean of \(K\) is bounded by
\[
  C b^{-1+o(1)}\frac{A+B}{AB}.
\]
For this bound use the uniform pointwise \(1/(AB)\), at most \(O((A+B)\varphi(g)+\tau(g))\) exact levels, and \(g\varphi(n)=b^{1-o(1)}\) uniformly across divisors \(g\). Summing that error for all \(A\le c\sqrt b/g\), \(1\le B\le A\), gives \(O(b^{-1/2+o(1)})\) uniformly \(g\) because \(\sum(A+B)/(AB)=O((1+\sqrt b/g)\log(2+b))\). The same bound holds on all directional subsets.

For \(C=B\), \(L\le\min(1,T_0/B)\), since the weights are nonnegative. The main conditional bound is
\[
 \frac1{A^2\varphi(g)}
   \sum_{\substack{0<T_0\le D\\T_0=h/g,\ \gcd(h,g)=1}}
           \frac{\min(1,T_0/B)}{T_0}
 \ \ll\ \frac{1+\log(A/B)}{A^2}.
\]
To check, the \(0<T_0\le B\) contribution after \(\varphi(g)\) normalization is \(O(1)\) by the interval count; each dyadic interval from \(B\) to \(D\) is also \(O(1)\), since \(B\ge1\). For \(C=-B\), the at most \(O(B\varphi(g)+\tau(g))\) levels of \(-B<T_0<0\) have \(L\le1\) and \(K=1/(AB)\), giving main conditional bound \(O(1/A^2)\). Both yield one uniform angular majorant.

## Removing angular, divisor and cusp cutoffs

For \(0<\eta<1\), sum the angular majorant over \(B\le\eta A\) at fixed \(A\), using
\[
\sum_{B\le\eta A}\left(1+\log(A/B)\right)
 \le \int_0^{\eta A}(1+\log(A/u))\,du
 =\eta A(2+\log(1/\eta)).
\]
The weighted expected equation contribution from these near-axis sectors is bounded by \(O(\eta(1+\log(1/\eta))\log b)+o(1)\), using that the \(W_b(g)\) sum to one. Normalizing back to the sorted primitive ensemble multiplies the sum by \(2+o(1)\), as in the preceding arithmetic weighting argument; the test \(K\) vanishes outside the ordered triangle. Choosing \(\eta\downarrow0\) removes the sectors in the upper estimate. The same majorant also bounds the entire annulus \(1\le r\le c\) by \(O(1)+o(1)\): it restricts \(A\) to \(\sqrt b/(\sqrt2 g)\le A\le c\sqrt b/g\), and summing over \(B\le A\) gives \(O(1/A)\). For very small \(\sqrt b/g\) the annulus contains only a uniformly bounded set of directions or none. The bounded discrepancy between integer interval counts and their lengths is charged only once per curve, at its selected shortest direction.

We can discard \(g>b^\epsilon\) for any fixed \(0<\epsilon<1/2\). In fact for any \(0<\alpha<1\), \(\mathbb E_{W_b}g^\alpha=b^{o(1)}\), since each local prime factor has expectation \(1+O(p^{\alpha-1})\), by the local bound \(O(p^{-i})\) from the preceding arithmetic weighting argument. The sum of \(p^{\alpha-1}\) over primes dividing \(b\) is \(o(\log b)\): split at fixed \(M\), and bound the number of larger primes by \(\log b/\log 2\) times the maximum \(M^{\alpha-1}\). Markov bounds the discarded mass by \(b^{-\alpha\epsilon+o(1)}\). The crude pointwise \(K\le1/(AB)\) makes its total contribution \(o(1)\) since the full harmonic sum is \(O(\log^2 b)\). Alternatively the uniform angular majorant already bounds each divisor by \(O(\log b)\).

## Matching coefficient

On an angular cutoff away from axes, \(\ell=\|v_0\|^2K\) is uniformly bounded. With weight test supported on the sorted triangle, extend by zero to the torus; the resulting function on angle × torus is bounded and continuous off finitely many smooth sign/triangle walls. These walls are product-measure null, so use continuous upper/lower majorants with arbitrarily close product integrals (regularity of the product measure and smoothing across a neighborhood of the walls). Include the fixed angular cutoff edges in the walls. Apply the uniform conditional Fourier estimate of the preceding arithmetic weighting argument to each continuous test, then the harmonic primitive-direction formula with \(R=\sqrt b/g\). A fixed finite set of removed primitive directions has bounded harmonic contribution on an angle cutoff. Divide by \(\log b\). The logarithmic radius average of retained divisors satisfies
\[
\frac1{\log b}\sum_{g\le b^\epsilon}W_b(g)\log(\sqrt b/g)\longrightarrow\tfrac12,
\]
by \(\mathbb E_{W_b}\log g=o(\log b)\) and retained mass tending to one. Fourier approximation and angular partial-summation errors vanish in the same order of limits as the preceding arithmetic weighting argument. The sorting factor \(2+o(1)\) cancels this \(1/2\), leaving the product Lebesgue integral divided by \(\zeta(2)\). Removing the angular cutoff costs asymptotically at most the vanishing domination bound above. By the exact angular integration in the angular calculation above, the product integral is 2 for ordinary sorted-triangle area. This yields \(2/\zeta(2)=12/\pi^2\) as asserted.


# Bounding the nonsplit class

## Exceptional and higher-transverse classes, including nongeneric fibers

In every bidegree choose one representative per connected component of the graph joining monomials whose supports meet. The vector space of binomial differences modulo those obtained by multiplication by a variable has dimension the number of components minus one, as in the Betti-law review draft. Take the edges of any spanning tree on its components as a count of that dimension. Each difference has disjoint supports, so it determines its endpoints up to sign. If nonprimitive in the congruence lattice, a nontrivial integral intermediate point on the line segment of the two monomials shares a variable with both and connects the components, a contradiction. Thus all these difference directions are primitive, with no repeated signed pair across all bidegrees. Every two-point fiber counted in \(B_b\) necessarily contributes its edge. A primitive difference with a zero lift coordinate lies on one of four rank-one integer kernels restricted to three of the four distinct weights; there are at most four such differences up to sign.

Use the oriented normalized shortest basis \(v=r e,\ w=r^{-1}Je+\tau v\) of the reduced-basis coordinates above, and write a full-support edge difference \(u=m w+n v\) with \(m\ge0\), choosing \(n>0\) when \(m=0\). Put \(U=T(u)\), \(V=T(v)\) in the four-coordinate lift used there. At \(m=0\) there is at most one edge by primitivity. At \(m=1\), if not split, one sign group of \(U\) does not see both signs of \(V\). If every \(|U_i|>|V_i|\) and that tight group contains a nonzero entry of \(V\), choose a signed slide by \(V\) from the endpoint with that group tight. It keeps the other group strictly positive and adds at least one coordinate from the tight group. Thus its monomial joins both endpoint components even when some tight coordinates stay zero. Consequently one has \(|U_i|\le |V_i|\) for some \(i\) with \(V_i\ne0\), or the failed group is entirely zero in \(V\). The small-coordinate condition gives at most three \(n\)'s per coordinate, hence at most twelve.

All pairs of lifted coordinate forms are independent at strict weights, so at most one entry of \(V\) is zero. An all-zero tight group is therefore a singleton. The singleton cannot be an endpoint variable of \(U\): if only its coordinate had its sign, the weighted-sum and unweighted-sum constraints would place the extreme endpoint weight in a strictly interior weighted average of the other three weights. Thus this exception uses an axis short direction. By reflecting and exchanging the two interior marks it suffices to take \(v\) on the positive first axis. At \(m=1\) the second coordinate \(u_2>0\) and the singleton \(U_2>0\) entails \(u_1<0\), together with
\(u_1>-(1-y)u_2/(1-x)\) from \(U_0<0\). The admissible interval in \(n\) has length at most \(u_2/v_1=b/g^2\), with at most one unit of rounding error. In expectation this costs \(O(1)\) per axis, since the order conditioning with the factor \(b/g^2\) in the arithmetic weighting above is exactly the probability weight \(W_b(g)\), and sorting multiplies by at most a bounded factor. This does not assume this axis is the selected direction for every sample.

## Two complementary rounding shifts

For \(m\ge2\) let \(a\in[1,m/2]\) be the smaller of the positive residues of a modular inverse of \(n\bmod m\) and its negative. It exists by primitivity. The real intermediate points \(U^+-aU/m\) and \(U^+-(m-a)U/m\) have each coordinate at least \(a|U_i|/m\). Round their longitudinal shifts to the nearest lattice points. The two errors after lifting are opposite, of size vector \(\pm V/m\), since their fractional parts are complementary units \(1/m,1-1/m\); for \(m=2\) choose the two nearest integers at the tie. Neither rounded point can be strictly positive, since it would join both components. Each rounding therefore fails at a coordinate, and the failure coordinates are distinct and have opposite \(V\)-signs. For the two distinct failing forms \(f_i,f_j\),
\[
 |f_i(u)|\le |V_i|/a,\qquad |f_j(u)|\le |V_j|/a .
\]
Either inequality alone restricts \(n\) to length at most two, since the slope in \(n\) is \(V_i\ne0\) or \(V_j\ne0\). Thus at most twelve candidate \(n\)'s per \(m\) suffice.

Let \(\delta=\min(x,y-x,1-y)\). The determinant of any two distinct lifted coordinate forms has absolute value at least \(\delta\), and all their coefficients have absolute value at most one. Invert the two failing forms to get \(\|u\|\ll r/(a\delta)\) with an absolute constant. As the component along \(Je\) is \(m/r\), we obtain \(m\ll r^2/(a\delta)\le C/\delta\). Bounded \(r\) follows from shortest-basis reduction. Finally there are at most \(3b\) sorted weight pairs with \(\min(p_1,p_2-p_1,b-p_2)=s\) for each integer \(s\ge1\), even before imposing primitivity. Dividing by the total \(\gg b^2\) gives \(\mathbb E\,\delta^{-1}=O(\log b)\). All the classes of nonsplit edges, including nongeneric ones, now give the asserted averaged upper bound.


# Sharp control by integer companion vectors

## The companion vector from two failed rounding coordinates

Let \(\Gamma=\{(X,Y)\in\mathbb Z^2:pX+qY=0\bmod b\}\). It has determinant \(b\); its integral lift has coordinates
\[
 F_1=X,\quad F_2=Y,\quad F_3=-(pX+qY)/b,\quad F_0=-X-Y-F_3 .
\]
Choose a reduced oriented basis \(v,w\) of \(\Gamma\) with \(v\) shortest. In unscaled units \(\|v\|\ll\sqrt b\) and the transverse length of \(w\) is \(b/\|v\|\). For this section all constants are absolute. We now work in unscaled integer coordinates.

The strict-split calculation gives \(\mathbb E[B_b]\sim (12/\pi^2)\log b\) for the specified transverse-one subclass. It uses component-tree edges for the complementary count, including nongeneric fibers: each edge corresponds to a primitive difference up to sign; at most four of these differences have a zero lift coordinate. Transverse zero and nonsplit transverse one together have bounded expectation, including the axis exceptions. For a remaining full-support primitive edge take \(u=mw+nv\) with \(m\ge2\) by orientation. The complementary modular-inverse rounding in the preceding section supplies distinct forms \(F_i,F_j\) and \(1\le a\le m/2\) so that \(an\equiv\pm1\bmod m\) and
\[
 |F_i(u)|\le |F_i(v)|/a,\qquad |F_j(u)|\le |F_j(v)|/a .
\]
For each fixed \(m\) and curve there are at most twelve candidate \(n\)'s: some failed form has \(F_i(v)\ne0\), and dropping \(a\ge1\) leaves one of four intervals in \(n\) of length at most two.

Take the sign \(\sigma\in\{1,-1\}\) of the congruence, and define a lattice witness
\[
 z=(a u-\sigma v)/m=a w+\bigl((a n-\sigma)/m\bigr)v\in\Gamma,\qquad z\ne0.
\]
The transverse coefficient \(a\ge1\) proves nonzeroness, including the tie for \(m=2\) where either signed congruence can be used. In both failed coordinates
\[
          |F_i(z)|\le 2|F_i(v)|/m\ll\sqrt b/m .
\]
The same holds for \(j\). This is a necessary witness condition; we count all such witnesses as an upper bound.

## Five integer charts

The pair \((1,2)\) has determinant one. Applied to \(u\), the two small-coordinate bounds then give \(m\ll1\) by comparing its transverse length \(mb/\|v\|\) to its norm. Include that pair with the low-\(m\) cases. For the other pairs use the following coordinates for \(z=(X,Y)\):

| Pair | \(A\) | \(B\) | \(s\) | \(t\) |
|:---|:---|:---|:---|:---|
| \(2,3\) | \(X\) | \(Y\) | \(p\) | \(q\) |
| \(1,3\) | \(Y\) | \(X\) | \(q\) | \(p\) |
| \(2,0\) | \(X\) | \(Y\) | \(b-p\) | \(b-q\) |
| \(1,0\) | \(Y\) | \(X\) | \(b-q\) | \(b-p\) |
| \(0,3\) | \(Y\) | \(X+Y\) | \(q-p\) | \(p\) |

The last row uses \(F_0+F_3=-X-Y\); all coordinate changes are unimodular, and each parameter map is injective on sorted pairs. In each chart \(1\le s\le b,\ |t|\le b\), the necessary conditions are
\[
 |B|\ll\sqrt b/m,\qquad |sA+tB|\ll b^{3/2}/m,\qquad
 sA+tB=0\bmod b,\qquad (A,B)\ne(0,0).
\]
In the original plane the actual failing pair has absolute determinant \(s/b\). Inverting those two rows for \(u\) gives \(\|u\|\ll b\sqrt b/(a s)\); comparison to the transverse length \(mb/\|v\|\) yields \(s\ll b/(a m)\le Cb/m\). Also absorbing \(|tB|\) in the bound on the linear form gives \(|A|\ll b^{3/2}/(ms)\).

## Witness bound in the high-transverse range

Use \(U=C\sqrt b/m,\ L_s=Cb^{3/2}/(m s)\) and \(S=\min(b,Cb/m)\), with \(C\) large enough for all five charts. If \(0<|B|\le U\), put \(d=\gcd(B,b)\). For given \(s,A,B\) the congruence has no solutions \(t\) unless \(d\mid sA\); then the solutions are one class modulo \(b/d\), with at most \(3d\) in \([-b,b]\). The number of \(A\) in the range satisfying that divisibility is at most \(1+2L_s\gcd(s,d)/d\). Now
\[
 \sum_{s\le b}\frac{\gcd(s,d)}s\le(1+\log b)\tau(b),
 \qquad
 \sum_{1\le B\le U}\gcd(B,b)\le U\tau(b).
\]
Here \(\tau\) is the divisor-counting function. Both follow from \(\gcd(c,d)=\sum_{h\mid\gcd(c,d)}\varphi(h)\); in the first sum each \(h\) contributes at most \(\varphi(h)(1+\log b)/h\), and in the second at most \(U\varphi(h)/h\). Negative \(B\) doubles the bound. Thus the total nonzero-\(B\) witness count is
\[
 O\bigl(Ub^{3/2}\tau(b)(1+\log b)/m+SU\tau(b)\bigr).
\]

When \(B=0\), one must have \(A\ne0\). The least allowed absolute \(A\) under \(b\mid sA\) is \(b/\gcd(s,b)\). Therefore necessarily \(s/\gcd(s,b)\le U\). There are at most \(U\tau(b)\) such \(s\), by first choosing \(\gcd(s,b)\) and then the positive quotient. **Count parameter pairs** rather than all witnesses here: for each \(s\) there are \(O(b)\) possible \(t\). This is \(O(b U\tau(b))\).

Each chart can overcount any curve; this is safe. Division by the total \(\gg b^2\) primitive sorted pairs bounds the probability of an eligible witness at fixed \(m\), once \(m\) exceeds an absolute constant, by
\[
 O\left(\frac{\tau(b)(1+\log b)}{m^2}
         +\frac{\tau(b)}{\sqrt b\,m}\right).
\]
Because \(s\ge1\), only \(m\le Cb\) occur. The uniform twelve-label bound gives an expected count at \(m>M\) of
\[
 O\left(\frac{\tau(b)(1+\log b)}M+
           \frac{\tau(b)(1+\log b)}{\sqrt b}\right).
\]

## Low transverse range and conclusion

Let \(\delta=\min(p,q-p,b-q)/b\). From the two failed rows or the preceding argument, \(m\ll1/\delta\), uniformly. The deterministic count of candidates for \(2\le m\le M\) is at most \(O(\min(M,1/\delta))\). At any smallest unnormalized gap \(s\) there are at most \(3b\) sorted pairs before imposing primitivity, so the expectation is \(O(1+\log M)\) by splitting the harmonic bound at \(s\) of order \(b/M\).

Take \(M=\lceil\tau(b)(1+\log b)^2\rceil\) for all sufficiently large \(b\); the elementary \(\tau(b)=b^{o(1)}\) makes \(M<b\) eventually. The high-range contribution is bounded. Including the other exceptional classes from the preceding section gives
\[
   \mathbb E[G_b-B_b]
       =O\bigl(1+\log\tau(b)+\log\log(b+2)\bigr)=o(\log b).
\]
Adding the exact strict-split coefficient proves the full equivalent, uniformly along the single sequence of all integer degrees. No new result about the median, the individual atom probabilities above three, or growing-threshold finite-degree tails is claimed.

\newpage

# Reproduction and interpretation

The argument has two independent internal cold audits. The arithmetic checker accompanying the proof tests 61,070 chart identities, 115,440 nonzero-B congruence counts, 740 zero-B families, and the lift bound for 17 higher-transverse differences in small test curves. These are regressions, not the asymptotic argument. No proof has been externally refereed or formally verified in Lean.

The constant applies to the actual fixed-degree mean, without smoothing over degree. This does not assert a uniform estimate for the probability of a generator threshold growing with degree, a median, or an effective rate for the full equivalent. A separate [fixed-degree Betti-law draft](https://github.com/blakestone-x/math/blob/052062301b6fd934dc27daae7108d47e85b72724/Additive-Sumsets/fixed-degree-monomial-curve-betti-law-3835/review.pdf) covers the full limiting distribution across fixed numbers of marks.

# References

1. Leslie G. Roberts, *The number of generators of the ideal of a projective monomial curve in 3-space*, [Queen's Algebraic Geometry seminar, 23 March 2015](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf).
2. Ping Li and Leslie G. Roberts, *Ideal generators of projective monomial curves in P3*, [2021 PatilFest notes, Sections 1 and 3](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf).
3. Ping Li, D. P. Patil and Leslie G. Roberts, *Bases and ideal generators for projective monomial curves*, [Communications in Algebra 40 (2012), 173--191](https://doi.org/10.1080/00927872.2010.526678).

