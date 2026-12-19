# A logarithmic lower bound for the actual four-mark mean

December 19, 2026 UTC. Independently cold-audited. Sample uniformly from \(0<p_1<p_2<b\) with \(\gcd(p_1,p_2,b)=1\), and let \(G_b\) be the number of minimal homogeneous equations of the projective curve parametrized by the degree-\(b\) monomials with marks \(0,p_1,p_2,b\). Then, along **all** integer degrees,
\[
 \liminf_{b\to\infty}\frac{\mathbb E[G_b]}{\log b}
 \ge \frac{2}{\zeta(2)}=\frac{12}{\pi^2}.
\]
Here and below logs are natural. [Roberts's 2015 abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) predicts logarithmic growth. This is a one-sided result at actual degrees, not an extrapolation of the limiting-law tail in [3842](../sharp-unconditional-generator-tail-3842/theorem.md). No matching upper bound, eventual equivalent, or unconditional two-parameter tail estimate is proved.

## Strict split-sign certificates at finite degree

For \(p=(p_1,p_2)\), let \(\Gamma_p=\{v\in\mathbb Z^2:p\cdot v=0\bmod b\}\), of index \(b\). For a primitive integer vector \(v_0\), taken up to sign, put \(g=\operatorname{ord}(p\cdot v_0\bmod b)\). Then \(v=g v_0\) is primitive in \(\Gamma_p\) and spans its intersection with that line. If \(\|v\|<\sqrt b\), there is no different such direction, since independent vectors of \(\Gamma_p\) have determinant of absolute value at least \(b\). Complete \(v/\sqrt b\) to an oriented unimodular basis of \(\Gamma_p/\sqrt b\), using the shortest-direction coordinates \(r=\|v\|/\sqrt b\), \(e=v/\|v\|\), \(re\), \(r^{-1}Je+\tau re\), where \(J\) is the positive quarter turn. Subtract an integer multiple of \(re\) to put \(\tau\) in the usual shear interval if desired.

For weights \(x=p_1/b,y=p_2/b\) the two-point split-sign argument in [3841](../sharp-conditional-generator-tail-3841/theorem.md) and [3842](../sharp-unconditional-generator-tail-3842/theorem.md) applies **exactly** to this basis. The four-coordinate lift takes \(\Gamma_p/\sqrt b\) into the scaled integral mesh, so its two orthant points are actual monomials of one bidegree. For each successful transverse-one lattice vector, the fiber has exactly two monomials with disjoint supports and their binomial is a minimal equation over any field. Two distinct successful differences up to sign cannot give the same two-point fiber. Let \(\ell(\theta;x,y)\) be the length of the split-sign interval of the shear coordinate of such vectors, as evaluated in 3841. In direction \(\theta\), testing all integer translates counts at least
\[
 \frac{\ell(\theta;x,y)b}{g^2\|v_0\|^2}-2
\]
equations. Set the tested length to zero when the signs are singular. There is at most one tested short direction per curve, so the total subtraction costs at most two, not two per candidate direction.

## Order conditioning under primitive sampling

First use all primitive pairs modulo \(b\), allowing either variable order. Their count is \(b^2P_b\) where \(P_b=\prod_{\lambda\mid b,\ \lambda\ \mathrm{prime}}(1-\lambda^{-2})\ge1/\zeta(2)\). Choose \(w_0\in\mathbb Z^2\) with \(v_0\cdot w_0=1\). Then \(p=a w_0+t Jv_0\bmod b\) is a unimodular coordinate system and \(a=p\cdot v_0\bmod b\). For exact order \(g\mid b\) put \(n=b/g\). Then \(a=nu\) with \(u\) a unit modulo \(g\), and primitivity is exactly \(\gcd(t,n)=1\); hence there are
\[
                         g\varphi(g)\varphi(n)
\]
primitive pairs with this order. Conditioned on the order, \(t\) is uniform among all \(g\) lifts of the units modulo \(n\), independently of \(u\).

Fix a nonzero integer frequency \(h\) for torus Fourier tests, and write \(k=h\cdot Jv_0\). When \(k\ne0\) the conditional expectation of the character at frequency \(h\) is zero unless \(g\mid k\), by summing over the lifts of \(t\). If \(g\mid k\), its absolute value is at most \(|c_n(k/g)|/\varphi(n)\), with \(c_n\) the Ramanujan sum. The elementary prime-power formula and multiplicativity give \(|c_n(j)|\le\gcd(n,j)\). Thus this absolute value is at most \(|k/g|/\varphi(n)\). For any fixed \(\epsilon\in(0,1/2)\), for \(g\le b^\epsilon\) and \(\|v_0\|<\sqrt b/g\), the latter bound is \(O_h(b^{-1/2+o(1)})\) uniformly, using \(\varphi(n)=n^{1-o(1)}\), \(n=b/g\ge b^{1-\epsilon}\). Frequencies with \(k=0\) remove just one primitive unoriented direction each.

Use any fixed continuous nonnegative test \(F(\theta,x,y)\) which is a minorant of \(\ell\) on the sorted triangle, vanishes off it, and is supported away from singular sign directions and the triangle boundary in the product space. By uniform approximation on the compact direction circle times the torus, using a finite number of torus characters with continuous direction coefficients, its conditional expectation is, up to \(o(1)\) uniform in the stated \(g,v_0\) range and after finitely many removed directions,
\[
                    f(\theta)=\int_{[0,1]^2}F(\theta,x,y)\,dx\,dy .
\]
More formally, for every uniform error tolerance the removed finite set depends only on the chosen approximating polynomial, not on \(b\). Take the limit for that polynomial, then let the tolerance decrease. This order of limits suffices for the harmonic sums below.

## Composite degrees and the harmonic sum

Including the equation count's factor \(b/g^2\) produces divisor weights
\[
 W_b(g)=\frac{\varphi(g)\varphi(b/g)}{g b P_b}.
\]
They sum to one for each \(b\). For a prime power \(\lambda^a\), the unnormalized factors are \(1-1/\lambda\) at exponent zero, \((1-1/\lambda)^2\lambda^{-i}\) for \(0<i<a\), and \((1-1/\lambda)\lambda^{-a}\) at the last exponent. They sum to \(1-\lambda^{-2}\). The normalized distribution of each local exponent has mean \(O(1/\lambda)\), uniformly in \(a\). It follows that
\[
 \mathbb E_{W_b}\log g
      = O\Bigl(\sum_{\lambda\mid b,\ \lambda\ \mathrm{prime}}\frac{\log\lambda}{\lambda}\Bigr)
      =o(\log b).
\]
For the latter estimate, first split at a fixed prime cutoff \(M\); the small-prime sum is bounded and the remaining sum is at most \((\log b)/M\). Markov's inequality shows \(W_b(g\le b^\epsilon)\to1\) for every fixed \(\epsilon>0\). This ensures the proof is uniform in the factorization of the degree.

For any continuous angular test \(f\) on the half-plane of unoriented primitive vectors, elementary planar sector counting followed by Möbius inversion and partial summation gives
\[
 \sum_{\substack{v_0\ \mathrm{primitive}/\pm\\ \|v_0\|<R}}
 \frac{f(\theta_{v_0})}{\|v_0\|^2}
   =\frac{\log R}{\zeta(2)}\int_0^\pi f(\theta)\,d\theta+o(\log R).
\]
Indeed the unweighted angular count has main term \(R^2\int f/(2\zeta(2))\); boundary errors on sectors are \(O(R\log R)\) after inversion, and step-function approximation extends the main term to continuous \(f\). Partial summation gives the displayed formula. A fixed finite set of directions costs \(O(1)\) in the harmonic sum.

Apply this with \(R=\sqrt b/g\ge b^{1/2-\epsilon}\), uniformly in the retained range: the relative error tends to zero uniformly as its minimum radius tends to infinity and \(\log R\le\log b\). Errors from Fourier approximation are bounded by the approximation tolerance times \(O(\log b)\). The expectation for the sorted pairs is obtained from the full primitive residues by multiplication by \(2+o(1)\), because the test vanishes off the sorted triangle and excluding zeros and ties costs only \(O(b)\) out of \(\gg b^2\) residues. The at-most-two subtraction is harmless. Thus the normalized lower limit is at least
\[
 \frac{2(1/2-\epsilon)}{\zeta(2)}
       \int_0^\pi\int_{[0,1]^2}F(\theta,x,y)\,dx\,dy\,d\theta .
\]
Let \(\epsilon\downarrow0\), then exhaust the nonnegative \(\ell\) by continuous compactly supported minorants on the regular open sign cells of the sorted triangle. Their complement consists of triangle boundaries and null sign walls, and \(\ell\) is continuous on each cell. By the analytic angular integral in 3841, the integral is \(2\) for ordinary Lebesgue area on the sorted triangle (it is \(4\) under ordered-uniform probability). This proves the lower coefficient.

## Reproduction and scope

Run **node check-finite-orders-and-fibers.cjs**. The exact replay checks 2,532 order counts and the weighted divisor identity for degrees 3 through 90. For 5,665 primitive sorted curves through degree 35 it identifies 5,179 short directions and independently enumerates all monomials of 8,073 tested bidegrees with split signs, finding exactly the asserted two points in each. A separate colder calculation also replayed 1,820 exact order counts. The finite tests are not evidence replacing the asymptotic proof. The primitive-direction, modular-order and Ramanujan arguments above address the lower bound only; the non-split contributions and the upper estimate are not controlled. No external peer review or priority claim.
