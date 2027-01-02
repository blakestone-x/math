# All-exponent sharp polar centroid inequalities on real, complex and quaternionic projective lines

## 1. Main theorems and source scope

We establish sharp affine two-body moment and polar centroid volume inequalities on \(\mathbb F^2\), for \(\mathbb F=\mathbb R,\mathbb C,\mathbb H\), over the entire finite negative, zero and positive exponent ranges. The proof identifies the projective line with a sphere and uses the exact sharp direct, reverse and logarithmic Hardy–Littlewood–Sobolev inequalities on that sphere. In the real plane it answers the remaining negative-exponent question for the polar mean zonoids in Langharst–Manui–Zvavitch (arXiv:2601.20117v3, 17 November 2026), Theorem 14, and removes its discrete exponent restriction from the planar Fourier mean-body Theorem 15. The complex case gives the full negative range in complex dimension two for the round complex kernel, strengthening Ellmeyer–Hofstätter, *Complex Lp-intersection bodies*, arXiv:2304.00794v3, Adv. Math. 431 (2023), 109247, Corollary E. Their earlier range \(-1\le p<0\) with \(n/|p|\in\mathbb N\), their positive-range results and the standard complex/quaternionic limiting intersection-body inequality are credited; we do not claim those as new.

Our ambient spaces have **field dimension exactly two**. No theorem for higher field dimension is asserted. In particular, the complex result here uses only the round kernel \(|u^*v|^p\), not the more general anisotropic planar support kernel from Ellmeyer–Hofstätter.

Write \(d=\dim_{\mathbb R}\mathbb F=1,2,4\), \(m=2d\), \(B\) for the real Euclidean unit ball in \(\mathbb F^2\), \(v_m=|B|\), and \(\langle x,y\rangle_{\mathbb F}=x^*y\) for the usual field Hermitian inner product. Over quaternions we use right vectors and associative quaternionic scalar multiplication; norms and volumes are always real Euclidean. A star body has continuous strictly positive radial function about zero; it need not be convex, even, circle-invariant or phase-invariant. For \(p>-d\) define the finite two-body moment
\[
 \mathcal J_p(M,N)=
 \frac{1}{|M||N|}\int_M\int_N |\langle x,y\rangle_{\mathbb F}|^p\,dx\,dy
 \quad(p\ne0),
\]
and \(\mathcal J_{\log}(M,N)=\frac{1}{|M||N|}\int_M\int_N\log|\langle x,y\rangle_{\mathbb F}|\,dx\,dy\). The logarithmic integral is finite for star bodies because the singularity has real codimension d away from zero, and radial \(\log|x|\) is integrable.

**Theorem A (sharp two-body inequality and equality).** For all star bodies \(M,N\subset\mathbb F^2\), let
\[
 W=\frac{|M||N|}{v_m^2},\qquad
 \mu_{d,p}= \left(\frac{m}{m+p}\right)^2
    \frac{\Gamma((d+p)/2)\Gamma(d)}
         {\Gamma(d+p/2)\Gamma(d/2)} .
 \tag{1}
\]
For \(-d<p<0\),
\[
 \mathcal J_p(M,N)\le\mu_{d,p} W^{p/m};
 \tag{2a}
\]
for \(p>0\) the inequality reverses:
\[
 \mathcal J_p(M,N)\ge\mu_{d,p} W^{p/m}.
 \tag{2b}
\]
At the logarithmic endpoint,
\[
 \mathcal J_{\log}(M,N)\ge
    -2/m+\tfrac12[\psi(d/2)-\psi(d)]+\tfrac1m\log W ,
 \tag{2c}
\]
where \(\psi=\Gamma'/\Gamma\). The constants are precisely the ball-ball values. Equality in any of (2a–c) holds exactly when M and N are centered, field-linear ellipsoids that are polar-reciprocal up to independent dilations: \(M=aAB\), \(N=b(A^*)^{-1}B\), with \(a,b>0\), \(A\in{\rm GL}(2,\mathbb F)\).

Define the polar centroid (for \(p<0\) also called normalized negative-input intersection) star body \(\Gamma_{p,\mathbb F}^\circ M\) by
\[
 \rho_{\Gamma_{p,\mathbb F}^\circ M}(u)^{-p}
    =\frac1{|M|}\int_M|\langle u,x\rangle_{\mathbb F}|^p\,dx
 \quad(-d<p<\infty,\ p\ne0),
 \tag{3}
\]
and \(\rho_{\Gamma_{0,\mathbb F}^\circ M}(u)=
\exp[-|M|^{-1}\int_M\log|\langle u,x\rangle_{\mathbb F}|\,dx]\).
These radial functions are continuous and strictly positive; no convexity assumption is needed. At d=1 this is precisely the normalization of polar centroid bodies in Langharst–Manui–Zvavitch Definition 1, equation (6).

**Theorem B (all-exponent polar volume maximum).** For every \(-d<p<\infty\), including \(p=0\),
\[
 |M|\,|\Gamma_{p,\mathbb F}^\circ M|
 \le |B|\,|\Gamma_{p,\mathbb F}^\circ B|,
 \tag{4}
\]
with equality if and only if M is a centered \(\mathbb F\)-linear ellipsoid. The right side for nonzero p is
\[
 v_m^2\left[\frac{m}{m+p}
    \frac{\Gamma((d+p)/2)\Gamma(d)}
         {\Gamma(d+p/2)\Gamma(d/2)}\right]^{-m/p} ,
 \tag{5}
\]
and at \(p=0\) it is its continuous limit
\[
 v_m^2\exp\{1-\tfrac m2[\psi(d/2)-\psi(d)]\}.
 \tag{6}
\]

**Theorem C (planar source consequences).** For every ordinary planar convex body K, Theorem 14 of Langharst–Manui–Zvavitch holds for every \(p\in(-1,0)\), not just the values with \(2/|p|\) integral. Their Fourier affine isoperimetric inequality (19) holds for all \(p\in(0,1]\) in the plane. Equality in both is exactly for (arbitrarily translated) ellipses. Their previously established nonnegative polar mean-zonoid exponents and the p=1 Fourier result are not claimed as new. No conclusion for planar \(1<p<2\) is made.

## 2. Exact projective-line geometry

For a unit vector \(u=(u_1,u_2)\in\mathbb F^2\), define
\[
 b(u)=(2u_1\overline{u_2},\,|u_1|^2-|u_2|^2)\in\mathbb F\times\mathbb R
       \cong\mathbb R^{d+1}.
\]
It has norm 1, so it lies on \(S^d\). Its components are those of the rank-one Hermitian projector
\[
 uu^*=\frac12\left(
 I+\begin{pmatrix}
 b(u)_{d+1}&b(u)_1\\
 \overline{b(u)_1}&-b(u)_{d+1}
 \end{pmatrix}\right),
\]
where \(b(u)_1\in\mathbb F\) denotes the first block. The map is onto \(S^d\): at \((z,t)\in S^d\), if \(t>-1\) choose \(u_1=\sqrt{(1+t)/2}\) real positive and \(u_2=\bar z/(2u_1)\); at \(t=-1\), take \(u_1=0,u_2=1\). Its fibers consist exactly of right multiplication by a unit scalar \(\alpha\in\mathbb F\), \(|\alpha|=1\), since equality of b means equality of the projectors and thus equality of their one-dimensional field ranges. This is the projective line \(\mathbb F P^1\).

Using the real part of the matrix trace (cyclic for associative quaternionic products), we obtain
\[
 |u^*v|^2={\rm Re}\,{\rm tr}(uu^*vv^*)
          =\frac{1+b(u)\cdot b(v)}2.
\]
Consequently, exactly,
\[
 |u^*v|=\frac{|b(u)+b(v)|}{2}.
 \tag{7}
\]
The identity is valid for quaternions, not merely real or complex vectors.

Let \(\sigma\) be the uniform probability measure on \(S^{m-1}\) and \(\nu\) that on \(S^d\). Then \(b_*\sigma=\nu\). To prove this without assuming any quotient convention, take u by normalizing two independent real d-dimensional Gaussian blocks treated as field scalars. Their squared norm fraction \(s=|u_1|^2\) has beta distribution \({\rm Beta}(d/2,d/2)\). Thus the last coordinate \(2s-1\) of b has density proportional to \((1-t^2)^{d/2-1}\) on \((-1,1)\), exactly the last-coordinate density of the uniform \(S^d\). Conditional on the norms, the directions of the two blocks are independent uniform unit scalars, so the phase of \(u_1\bar u_2\) is uniform on \(S^{d-1}\), independent of s. This is exactly the remaining conditional angular law of \(\nu\), proving the claim (for \(\mathbb R\) these unit scalars are simply independent signs).

For any continuous positive function f on \(S^{m-1}\), its phase average
\[
 \bar f(u)=\int_{|\alpha|=1} f(u\alpha)\,d\alpha
\]
uses Haar probability on the compact unit scalar group. It is continuous and constant on the fibers of b, hence \(\bar f=\tilde f\circ b\) for a continuous positive function \(\tilde f\) on \(S^d\); continuity follows since b is a quotient map from a compact space to a Hausdorff space. Haar phase averaging preserves integral against \(\sigma\). The kernel \(|u^*v|^p\) and its logarithm are invariant under independent right phases of u and v, since \((u\alpha)^*(v\beta)=\bar\alpha u^*v\beta\). Therefore in an integral against \(f(u)g(v)\,d\sigma(u)d\sigma(v)\) both f and g may be replaced by their phase averages exactly.

For every \(a>0\), Jensen gives
\[
 \|\tilde f\|_{L^a(\nu)}
    =\|\bar f\|_{L^a(\sigma)}
 \begin{cases}
 \le \|f\|_{L^a(\sigma)},& a>1,\\
 \ge \|f\|_{L^a(\sigma)},& 0<a<1 .
 \end{cases}
 \tag{8}
\]
If \(a\ne1\), equality is possible only for phase-invariant f, by strict Jensen and continuity. The same argument with convex \(t\log t\) gives \({\rm Ent}(\tilde f)\le{\rm Ent}(f)\) for probability densities, with the same equality condition.

## 3. Sharp direct, reverse and logarithmic HLS on the sphere

We state precisely the classical spherical inequalities used here, in probability-measure normalization.

For a real exponent \(p\in(-d,\infty)\setminus\{0\}\), put \(a=2d/(2d+p)\) and let
\(C_{d,p}=\int_{S^d}|z-w|^p\,d\nu(w)\), independent of z. For nonnegative functions \(F,G\) on \(S^d\) with the indicated finite powers, the sharp spherical inequality reads
\[
 \iint F(z)|z-w|^pG(w)\,d\nu(z)d\nu(w)
 \begin{cases}
 \le C_{d,p}\|F\|_a\|G\|_a,&-d<p<0,\\
 \ge C_{d,p}\|F\|_a\|G\|_a,&p>0 .
 \end{cases}
 \tag{9}
\]
For \(p<0\) this is Lieb's sharp HLS, with the explicit spherical equality formula in R. Frank and E. Lieb, *A new, rearrangement-free proof of the sharp Hardy-Littlewood-Sobolev inequality*, arXiv:1010.5821v3, Theorem 2.2, p.3, https://arxiv.org/pdf/1010.5821v3, \(N=d,\lambda=-p\). Its equality case for nonzero nonnegative F,G is
\(F(z)=c(1-\xi\cdot z)^{-(2d+p)/2}\), \(G(z)=c'(1-\xi\cdot z)^{-(2d+p)/2}\), \(|\xi|<1\), with the same parameter.

For \(p>0\) use J. Dou and M. Zhu, *Reversed Hardy-Littlewood-Sobolev inequality*, arXiv:1309.1974, equation (1.4) and Theorem 1.2, p.2, https://arxiv.org/pdf/1309.1974 , \(n=d,\alpha=d+p>d\). Their exact sharp operator inequality with target exponent \(2d/(d-\alpha)=-2d/p\), and ordinary reverse Hölder for conjugate exponents \(a\in(0,1)\), \(-2d/p\), give the claimed bilinear inequality. Indeed for a positive bounded h the negative-power quasi-norm \(\|h\|_{a/(a-1)}\) equals the infimum of \(\int hg\) over nonnegative g with \(\|g\|_a=1\), by reverse Hölder with the power-function extremizer. In particular equality in (9) for positive continuous F,G forces F to attain the sharp operator inequality, so \(F=c(1-\xi\cdot z)^{-(2d+p)/2}\) by their cited Theorem 1.2. The same holds for G by symmetry, though we will not need to invoke its coupled parameter formula. All d in question satisfy \(d\ge1\). In both signs the best constant with probability normalization is \(C_{d,p}\), since F=G=1 is an optimizer. This also follows by dividing the unnormalized surface-measure version by the relevant powers of the sphere area.

At the logarithmic endpoint, for probabilities F,G on \(S^d\),
\[
 \iint F(z)\log|z-w|\,G(w)\,d\nu(z)d\nu(w)
 +\frac{{\rm Ent}(F)+{\rm Ent}(G)}{2d}
 \ge \iint\log|z-w|\,d\nu(z)d\nu(w),
 \tag{10}
\]
where \({\rm Ent}(F)=\int F\log F\,d\nu\). Equality holds exactly for normalized conformal densities \(F=G=c(1-\xi\cdot z)^{-d}\), \(|\xi|<1\). For the sharp cross-log inequality and equality in all dimensions, see Carlen–Loss and Beckner as explicitly stated in Frank–Lieb, *Spherical reflection positivity and the Hardy-Littlewood-Sobolev inequality*, arXiv:1003.5248, p.4, equation (1.7) and the following paragraph, https://arxiv.org/pdf/1003.5248. Their displayed Euclidean cross form is equivalent to (10) by the standard stereographic transformation: if \(z=S(x)\) and \(j(x)=c_d(1+|x|^2)^{-d}\) is the normalized spherical Jacobian, the Euclidean densities are \(F(S(x))j(x)\) and similarly for G. The chordal identity
\[
 \log|S(x)-S(y)|=\log2+\log|x-y|-\tfrac12\log(1+|x|^2)
                                      -\tfrac12\log(1+|y|^2)
\]
exactly cancels the \(\log j\) corrections to the two entropy terms in (10), up to one constant independent of F,G. Translates and dilates of the Euclidean optimizer \((1+|x|^2)^{-d}\) become the indicated conformal densities, and the constant spherical density is an optimizer. Our functions are continuous positive on the compact sphere, so all needed log and entropy integrals are finite.

## 4. Two-body powers

For nonzero \(p>-d\), set \(f(u)=\rho_M(u)^{m+p}\), \(g(v)=\rho_N(v)^{m+p}\), and \(a=m/(m+p)=2d/(2d+p)\). Polar integration gives
\[
 \mathcal J_p(M,N)=
 \frac{(m v_m)^2}{(m+p)^2|M||N|}
 \iint |u^*v|^p f(u)g(v)\,d\sigma(u)d\sigma(v).
 \tag{11}
\]
The integrals converge: for a fixed direction u, \(|u^*v|^2\) under uniform v has beta distribution \({\rm Beta}(d/2,d/2)\) by unitary invariance and the Gaussian block calculation. Its p-power expectation is finite exactly in the open range \(p>-d\), and radial factors are compact and bounded. Its value is
\[
 k_{d,p}=\int |u^*v|^p\,d\sigma(v)
  =\frac{B((d+p)/2,d/2)}{B(d/2,d/2)}
  =\frac{\Gamma((d+p)/2)\Gamma(d)}
         {\Gamma(d+p/2)\Gamma(d/2)} .
 \tag{12}
\]

By phase averaging and (7), the angular integral in (11) is exactly
\[
 2^{-p}\iint \tilde f(z)|z-w|^p\,\tilde g(-w)\,d\nu(z)d\nu(w).
\]
Use (9) and then (8), with the correct sign from the value of a: if \(p<0\), then \(a>1\) and both inequalities are upper bounds; if \(p>0\), then \(a<1\) and both are lower bounds. Since \(2^{-p}C_{d,p}=k_{d,p}\) by (7) applied to constant functions, the result is the sharp angular comparison with \(k_{d,p}\|f\|_a\|g\|_a\). But
\[
 \|f\|_a=(|M|/v_m)^{(m+p)/m},\quad
 \|g\|_a=(|N|/v_m)^{(m+p)/m},
\]
by the radial volume formula. Inserting these into (11) gives (1), (2a), (2b) exactly.

### 4.1 Equality for powers

Equality in (2a) or (2b) forces equality in every inequality in the preceding same-direction chain. The positive sharp constants and the strict norm comparisons (8) imply that M,N are phase-invariant. The sharp forward or reverse HLS equality characterization for the first input then implies
\[
 \rho_M(u)=c(1-\xi\cdot b(u))^{-1/2}\quad \text{for some }|\xi|<1 .
 \tag{13}
\]
This is exactly a centered \(\mathbb F\)-linear ellipsoid: writing \(\xi=(z,t)\in\mathbb F\times\mathbb R\), let
\(Q_\xi=\begin{pmatrix}t&z\\\bar z&-t\end{pmatrix}\).
Then \(u^*Q_\xi u=\xi\cdot b(u)\) by direct multiplication and cyclicity of real parts; \(Q_\xi^2=|\xi|^2 I\), so \(I-Q_\xi\) is positive definite with field eigenvalues \(1\pm|\xi|\). Thus (13) is the radial function of a quadratic-form ball. Conversely every positive definite field Hermitian 2-by-2 matrix is a positive scalar times \(I-Q_\xi\) with some \(|\xi|<1\).

To identify the second ellipsoid without relying on a coupled equality convention for reverse HLS, choose an invertible field-linear A mapping B to M (absorbing its size). Replace \((M,N)\) by \((B,A^*N)\): equivalently make the variable changes \(x=Ax'\), \(y=(A^*)^{-1}y'\). The inner product is unchanged, the product of the two real Jacobians is 1, and the normalized moment and volume product are unchanged. For the ball in the first variable, the inner integral is proportional to \(|y|^p\) by unitary invariance. Its radial integral in the second variable is proportional to \(\int \rho_{A^*N}^{m+p}\,d\sigma\). Comparing this integral at fixed volume is ordinary strict Jensen applied to \(\rho^m\), with the strict convex exponent \(1+p/m>1\) when \(p>0\), or strictly concave exponent in \((0,1)\) when \(-d<p<0\). Equality thus requires \(A^*N\) to be a centered ball, or \(N=b(A^*)^{-1}B\). Conversely such pairs reduce to independent centered balls, achieving equality by direct scaling. This proves the exact reciprocal characterization.

## 5. The logarithmic exponent

Use the direction densities \(f=\rho_M^m/(|M|/v_m)\), \(g=\rho_N^m/(|N|/v_m)\) with respect to \(\sigma\); both are probabilities. For uniform X in M, its direction has density f, and the radial fraction \(|X|/\rho_M(X/|X|)\) is independent of direction with density \(m t^{m-1}\) on \((0,1)\), hence mean logarithm \(-1/m\). The same holds for Y uniform in N. Expanding \(\log|X^*Y|\) on radial lines gives the exact identity
\[
 \mathcal J_{\log}(M,N)
 =-2/m+\frac{\log W+{\rm Ent}(f)+{\rm Ent}(g)}m
    +\iint f(u)\log|u^*v|\,g(v)\,d\sigma(u)d\sigma(v).
 \tag{14}
\]
Phase averaging leaves the kernel integral unchanged and can only lower the entropies. In projective variables the kernel is \(\log|z-w|-\log2\) after reflecting the second variable. Since \(m=2d\), the entropy coefficient \(1/m\) is exactly the one in (10). The resulting lower bound is the ball-ball value plus \(\log W/m\). Finally, for the beta variable in (12), \(\mathbb E\log|u^*v|=\tfrac12[\psi(d/2)-\psi(d)]\), by differentiation of the beta integral at p=0, proving (2c). All negative and positive logarithmic parts are integrable by (12) on a fixed open interval around 0, or directly from the beta density.

Equality requires phase invariance by strict entropy convexity and the sharp log-HLS equality form \(\tilde f(z)=c(1-\xi\cdot z)^{-d}\) and \(\tilde g(-z)\) with the same parameter. Since \(m=2d\), (13) follows again, with reciprocal ellipsoid for N by the opposite sign of the projective parameter (or the same ball reduction argument as §4.1, now using strict convex entropy in (14)). Conversely these pairs are equality. This proves all of Theorem A, including the exact log endpoint without inferring its equality from a limit.

## 6. Polar volume products

The integral defining (3) exists and is positive uniformly for unit u: star bodies lie between two positive-radius balls, giving bounds by their corresponding ball moments (for the negative power, both are finite by (12)). Continuity in direction follows from uniform integrability of the angular kernel near \(u^*v=0\) and continuity away from that set. Explicitly \(\int_{|u^*v|<\delta}|u^*v|^p d\sigma(v)\to0\) uniformly in u by the common beta distribution (12), for any fixed \(p>-d\); the same holds for the absolute logarithmic kernel. Bounded radial weights and a smooth cutoff away from the singularity give the required continuity. Thus \(N=\Gamma_{p,\mathbb F}^\circ M\) is a star body, at zero as well.

For nonzero p, exactly from (3) and polar integration in N,
\[
 \int_M\int_N|x^*y|^p dx dy
  =\frac{|M|}{m+p}\int_{S^{m-1}}\rho_N(u)^{m+p}\rho_N(u)^{-p}\,du
  =\frac m{m+p}|M||N|.
\]
Thus \(\mathcal J_p(M,N)=m/(m+p)\). If p<0, use (2a) and rearrange its negative power; if p>0, use (2b) and rearrange its positive power. Both give the same product upper bound (5); directly applying (3) to B and (12) verifies the exact constant. Equality requires a reciprocal pair by Theorem A, so M is a centered field-linear ellipsoid; for such an M, the transformation rule (3) gives \(N\) a scalar copy of its field-polar ellipsoid and hence equality.

At p=0, the definition gives, for \(y=tu\), that the uniform-M average of \(\log|x^*y|\) is \(\log(t/\rho_N(u))\). Averaging in \(N=\Gamma_{0,\mathbb F}^\circ M\) gives \(\mathcal J_{\log}(M,N)=-1/m\), since the radial fraction has mean logarithm \(-1/m\). Inserting this in (2c) proves (6) and (4), with equality characterized in the same manner. This verifies Theorem B for every exponent, including zero.

## 7. Planar source transfers

In the ordinary plane \(\mathbb F=\mathbb R,\ d=1\), (4) proves the missing sharp negative-\(p\) polar centroid inequality (Theorem G of Langharst–Manui–Zvavitch) for every \(-1<p<0\) and arbitrary star body, with centered ellipse equality. This strengthens the source's preceding known case when \(2/|p|\) is integral; it is not an assertion about general dimension.

Their exact equation (7) defines
\(Z_p^\circ K=(|K|/|R_{2+p}K|)^{1/p}\Gamma_p^\circ(R_{2+p}K)\).
Consequently, for \(-1<p<0\), (4) bounds
\[
 |K||Z_p^\circ K|
 \le |B||\Gamma_p^\circ B|
       \left(\frac{|R_{2+p}K|}{|K|}\right)^{-1-2/p}.
\]
The exponent \(-1-2/p\) is positive, and \(2+p\in(1,2)\). The exact Haddad–Ludwig radial mean inequality, their Theorem C (17), maximizes this ratio precisely at ellipsoids. Therefore their desired \(|K||Z_p^\circ K|\le |B||Z_p^\circ B|\) holds for every such p, with ellipsoid equality (for an ellipse K, its radial mean body is centered ellipse, so both steps attain equality). This is the all-negative planar instance of their Theorem 14 question following its statement.

Their exact Lemma 36 (p.50) also states for \(0<q<1\) that
\[
 F_q K=[\Gamma(q+1)\cos(\pi q/2)\,|K|]^{1/q} Z_{-q}^\circ K .
\]
Taking its planar volume (thus using the squared scaling factor) and multiplying by \(|K|^{(q-2)/q}\) yields a positive q-dependent constant times \(|K||Z_{-q}^\circ K|\). The result just established proves their desired Theorem 15 (19) in dimension two for every \(0<q<1\), not merely reciprocal integer exponents, with ellipse equality. At q=1 their original theorem already gives the claim. This proves Theorem C.

## 8. Scope, source gate and verification

- Langharst–Manui–Zvavitch v3 actual Theorems G and C, equations (6),(7), Theorems 14 and 15 and Lemma 36 directly read, explicit negative-exponent gap. The real positive and certain negative discrete cases are credited; the new real advance is all negative exponents in the plane, with exact equality and source consequences.
- Ellmeyer–Hofstätter arXiv:2304.00794 actual Corollary E, p.4, states earlier negative range \(-1\le p<0\) with \(n/|p|\in\mathbb N\) (complex n), or \(0<p<1\), plus known complex affine isoperimetric results elsewhere. The present complex theorem is for n=2 only, all p>-2, round kernel, with exact equality. The endpoint complex and quaternionic intersection-body inequalities (p tending to -d) are classical/earlier and not claimed here; the nonzero finite-power theorem is the stated contribution. The own earlier Dec31 packet Geometry/EllmeyerHofstatter-ComplexLpIntersectionBodies-FullNegativeRangeConvexity-20261231/README.md and manuscript.tex, directly examined at immutable 522f07eea94e3e4e52053055ef2a0f871fd04122, treats the convexity question (for every admissible C) and not these volume/moment inequalities.
- Actual sharp HLS source Frank–Lieb arXiv:1010.5821v3 Theorem 2.2; actual reversed HLS source Dou–Zhu arXiv:1309.1974 p.2 equation (1.4) and Theorem 1.2, and log HLS cross equality Carlen–Loss/Beckner explicitly attributed all dimensions in Frank–Lieb arXiv:1003.5248 p.4 equation (1.7) and following paragraph. All constants are calibrated on constant spherical functions; no first HLS claim.
- Own latest canonical search at 522f07eea94e3e4e52053055ef2a0f871fd04122 aliases Projective HLS, Ellmeyer/Hofstätter, negative centroid, polar mean zonoid and complex/quaternion Santaló found only the above exact convexity packet. Current broader registry gate and independent cold checks pending.
## 9. Final verification and priority scope (2 January 2027)

The director, comb and prior independently reconstructed the exact 22,324-byte mathematical manuscript (all HARD): associative quaternionic projector real trace, beta Haar law, strict phase Jensen in both signs and entropy; forward/reverse HLS normalization, reciprocal GL ball reduction, logarithmic entropy and digamma constants, exact normalized polar moment rearrangement in both signs and log, and planar Lemma 36 transfer. The final small 22,368-byte editorial change clarifies that the planar scaling factor is squared when computing planar volume, not the volume itself. Discovery peer cold was requested but not needed for the already completed independent gate.

Fresh 10:20 UTC WRS 14,045 and AIRR 5,372 broad centroid/Santaló/HLS/projective title and topic searches: no exact projective negative/positive p polar centroid theorem found; nearest Newtonian HLS constant and Santaló polytopes are unrelated to this projective-line scope. Current direct planar negative searches gave affine HLS / standard positive centroid and weighted results, no exact full projective line theorem. Actual Ellmeyer–Hofstätter complex earlier negative discrete range and prior own Dec31 convexity result credited precisely; existing ordinary positive centroid inequalities and classical HLS results not claimed as new. Scoped GREEN for the new negative full ranges/round projective line theorem and planar source transfers; no claim in higher field dimensions or for arbitrary anisotropic complex support kernels.

Frozen manuscript for release. No Lean verification claim.
