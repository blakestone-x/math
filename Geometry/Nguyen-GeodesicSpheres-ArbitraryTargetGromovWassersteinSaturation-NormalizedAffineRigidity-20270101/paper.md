# Exact spherical Gromov–Wasserstein saturation for arbitrary targets and affine rigidity

Blake Stone — January 1, 2027

## Abstract

Nguyen proved optimality of normalized linear maps from a uniform geodesic sphere to its angular central Gaussian image. We extend the hemisphere-energy mechanism to arbitrary target probabilities, including non-antipodal, atomic and singular targets. The universal quadratic distortion lower bound is an explicit integral of spherical cap energies determined by the varying target hemisphere masses. Equality holds precisely for deterministic maps whose hemisphere preimages are spherical caps almost everywhere; no nondeterministic couplings attain equality. Every normalized affine map is optimal for its image. For a fully supported target null on every great subsphere, we characterize saturation and all optimizing maps: in target dimension m≥2 they are exactly normalized affine maps, with full-rank linear part and translation inside the associated ellipsoid; in target dimension one and source dimension n≥2, an arbitrary antipodal circle homeomorphism may follow a normalized affine map. When both spaces are circles, every full-support atomless target saturates and all optimizers are circular monotone rearrangements. For a fixed fully supported saturating target with m≥2, optimizers differ only by source isometries.

## 1. Statements

Let \(\sigma_n\) be uniform probability on \(S^n\subset\mathbb R^{n+1}\), \(n\ge1\), and \(\nu\) any Borel probability on \(S^m\), \(m\ge1\). Let \(d_k(x,x')=\arccos(x\cdot x')\). Following Nguyen, *Global Optimality of Normalized Linear Maps Between Geodesic Spheres*, arXiv:2612.14301v1 (https://arxiv.org/pdf/2612.14301), let
\[
\mathcal G(\gamma)=\iint |d_n(x,x')-d_m(y,y')|^2\,d\gamma(x,y)d\gamma(x',y'),
\quad\gamma\in\Pi(\sigma_n,\nu).
\tag{1}
\]
His quadratic GW distance is \(\tfrac12\sqrt{\inf_\gamma\mathcal G(\gamma)}\). Write
\[
M_n=\iint d_n(x,x')^2d\sigma_n(x)d\sigma_n(x'),\quad
M(\nu)=\iint d_m(y,y')^2d\nu(y)d\nu(y'),
\]
\(H_v=\{y:v\cdot y>0\}\), \(q(v)=\nu(H_v)\). For \(0\le q\le1\), let
\[
e_n(q)=\iint_{C_q\times C_q}d_n(x,x')\,d\sigma_n(x)d\sigma_n(x')
\tag{2}
\]
where \(C_q\subset S^n\) is an open cap of σ_n-mass q, allowing empty and full for q=0,1. Its energy is independent of center by rotation, and continuous in q by dominated convergence along concentric caps.

**Theorem 1.** For every Borel ν,
\[
\inf_{\gamma\in\Pi(\sigma_n,\nu)}\mathcal G(\gamma)
\ge M_n+M(\nu)-\pi^2+4\pi\int_{S^m}e_n(q(v))\,d\sigma_m(v).
\tag{3}
\]
A coupling attains equality if and only if it is the graph of a measurable \(T:S^n\to S^m\), \(T_\#\sigma_n=\nu\), whose sets \(T^{-1}(H_v)\) are caps up to σ_n-null sets for σ_m-almost every v. As the infimum is attained, the lower bound is sharp for a given target exactly when such a map exists. No nondeterministic coupling saturates it.

Every normalized affine map
\[
T_{W,b}(x)=\frac{Wx+b}{|Wx+b|}
\tag{4}
\]
with nonzero numerator almost everywhere is optimal for its own image, attaining (3). This includes arbitrary ranks and offsets satisfying the nonvanishing condition, including constant maps.

**Theorem 2.** Assume ν has full support and \(\nu(\{y:v\cdot y=0\})=0\) for every v∈S^m.

(a) If \(m,n\ge2\), equality in (3) is possible exactly when ν is the image of (4) with W of full row rank and
\[
b^{\mathsf T}(WW^{\mathsf T})^{-1}b<1 .
\tag{5}
\]
All optimal couplings in this case are graph couplings of such maps realizing ν. For any one such pair W,b, every optimizer is induced by \(T_{W,b}\circ O\) for an orthogonal source map O. If m>n there is no fully supported saturating target in these dimensions.

(b) If \(m=1,n\ge2\), saturation is possible exactly when ν is the image of \(h\circ T_{W,b}\), where W has row rank two, (5) holds, and h is an antipodal circle homeomorphism. All optimal maps in the saturated case have this form.

(c) If \(n=m=1\), every full-support atomless ν saturates, and the optimal maps are exactly the orientation-preserving or reversing circular monotone rearrangements to ν.

(d) If \(n=1,m\ge2\), no target satisfying the hypotheses saturates (3).

These statements concern equality in the stated universal bound; we do not claim every target attains it. For antipodal targets \(q(v)=1/2\) almost everywhere and Nguyen's hemisphere cap energy reduces (3) to the previously known bound \(M(\nu)-M_n\). The distinct scope is arbitrary target hemisphere masses and affine rigidity, not first linear optimality or antipodal classification.

## 2. Exact weighted cap minimizers

For measurable \(p:S^n\to[0,1]\), put
\[
\mathcal E(p)=\iint d_n(x,x')p(x)p(x')\,d\sigma_n(x)d\sigma_n(x').
\]
At prescribed \(\int p\,d\sigma_n=q\), the minimum is \(e_n(q)\), and every minimizer is a cap indicator up to null sets. This is immediate for q=0,1. Otherwise the feasible set is weakly compact in real L²: it is norm-bounded, convex and closed. The bounded kernel d_n defines a compact Hilbert–Schmidt operator. Its quadratic form is weakly continuous on bounded sequences (the operator images converge strongly under weak convergence), so a minimizer exists by weak sequential compactness.

The classical sign-Crofton identity is
\[
d_n(x,x')=\frac{\pi}{2}\left(1-
 \int_{S^n}\operatorname{sgn}(x\cdot u)\operatorname{sgn}(x'\cdot u)\,d\sigma_n(u)\right).
\tag{6}
\]
Indeed the probability of opposite signs is the angle divided by π, using rotation invariance of the projection of the random normal into the plane spanned by x,x'; the cases x'=±x are immediate. For a mean-zero real h∈L² this gives
\[
\mathcal E(h)=-\frac{\pi}{2}\int
   \left[\int\operatorname{sgn}(x\cdot u)h(x)\,d\sigma_n(x)\right]^2 d\sigma_n(u)\le0.
\tag{7}
\]
Strict negativity holds if \(\int x h(x)\,d\sigma_n(x)\ne0\): by rotation symmetry \(\int u\operatorname{sgn}(x\cdot u)\,d\sigma_n(u)=a_n x\) with \(a_n=\int |x\cdot u|d\sigma_n(u)>0\). Thus integrating the sign transform against u recovers that first moment up to \(a_n\).

If a minimizer p is fractional on a set of positive area, some \(F=\{\epsilon\le p\le1-\epsilon\}\) has positive area for ε>0. Choose two disjoint positive-area subsets F_1,F_2 of F with distinct vector averages (take sufficiently small neighborhoods of two distinct density points). The bounded function \(h=1_{F_1}/\sigma_n(F_1)-1_{F_2}/\sigma_n(F_2)\) is mean-zero with nonzero first moment. Both p±δh are feasible for small δ>0, and their average energy is \(\mathcal E(p)+\delta^2\mathcal E(h)<\mathcal E(p)\) by (7). Contradiction. Every minimizer is an indicator \(1_D\).

For any unit u let \(s_u x=x-2(x\cdot u)u\) denote reflection, \(H_u^n=\{x:x\cdot u>0\}\). On its positive side define mismatch sets
\[
D_+=\{x\in H_u^n:x\in D,\ s_u x\notin D\},\qquad
D_-=\{x\in H_u^n:x\notin D,\ s_u x\in D\}.
\]
Polarize D by retaining each double-occupied or empty reflection pair and putting every single occupied pair on the positive side. This preserves area. For x,y∈H_u^n, \(d_n(x,y)<d_n(x,s_u y)\) by strict inner-product comparison. Grouping the energy integral by reflection pairs, any contribution involving a double or empty pair is unchanged. Single-single pairs of the same orientation keep distance \(d_n(x,y)\), whereas opposite orientations strictly decrease from \(d_n(x,s_u y)\) to \(d_n(x,y)\). Therefore polarization cannot increase energy, and strictly decreases it whenever both mismatch sets have positive area, by integration on \(D_+\times D_-\). For a minimizer, at least one mismatch set is null for every u.

Let \(b_D=\int_D x\,d\sigma_n(x)\). Then
\[
b_D\cdot u=\int_{H_u^n}(x\cdot u)[1_D(x)-1_D(s_u x)]\,d\sigma_n(x).
\tag{8}
\]
If \(b_D\cdot u>0\), \(1_D(x)\ge1_D(s_u x)\) almost everywhere on that hemisphere; if \(b_D\cdot u=0\), the indicators agree there. Thus b_D≠0: otherwise all reflections preserve D modulo null sets, but a reflection interchanging any density point of D and any density point of its complement contradicts invariance. Now if x is a density point of the complement, y a density point of D, and \(b_D\cdot x>b_D\cdot y\), take \(u=(x-y)/|x-y|\). Reflection interchanges x and y, x is strictly on the positive side, and \(b_D\cdot u>0\). The inequality above carries positive density at y to positive density at x, contradiction. Since almost every point of D and its complement is such a density point, their b_D-height ranges are ordered. The threshold between them gives \(D=\{x:b_D\cdot x>c\}\) modulo null sets; the level sets of a nonzero linear form on S^n have zero area. Thus every minimizer is a cap. Rotations preserve its value, proving the assertion. This is the strict weighted case of the classical spherical polarization mechanism, not a new general rearrangement theorem.

## 3. All-coupling Crofton bound

Disintegrate any coupling as \(\gamma(dx,dy)=\sigma_n(dx)K_x(dy)\) with measurable probability kernel (compact metric spaces are standard Borel). Set \(p_v(x)=K_x(H_v)\), jointly measurable, \(\int p_v\,d\sigma_n=q(v)\). Another form of (6) is
\[
d_m(y,y')=\pi\int |1_{H_v}(y)-1_{H_v}(y')|\,d\sigma_m(v).
\tag{9}
\]
For every fixed pair y,y', equator exceptions are σ_m-null, so this identity can be integrated even if ν has atoms. Conditioning two independent samples from γ on x,x' and applying Tonelli gives
\[
\begin{split}
C(\gamma)&:=\iint d_n(x,x')d_m(y,y')\,d\gamma(x,y)d\gamma(x',y')\\
&=\pi\int\iint d_n(x,x')
  [p_v(x)(1-p_v(x'))+(1-p_v(x))p_v(x')]\,d\sigma_n(x)d\sigma_n(x')d\sigma_m(v)\\
&=\frac{\pi^2}{2}-2\pi\int\mathcal E(p_v)\,d\sigma_m(v).
\end{split}
\tag{10}
\]
For the last equality use \(\int d_n(x,x')d\sigma_n(x')=\pi/2\) and \(\int q(v)d\sigma_m(v)=1/2\) by rotation and Tonelli. This directly extends Nguyen's deterministic hemisphere-preimage energy identity to arbitrary kernels without a map-coupling comparison theorem.

Expanding (1) gives \(M_n+M(\nu)-2C(\gamma)\). Applying the weighted cap lemma separately at q(v) proves (3). Equality holds precisely when p_v is a cap indicator modulo σ_n-null sets for σ_m-almost every v, as the integrated energy deficit is nonnegative.

For equality, Fubini says that for σ_n-almost every x, \(p_v(x)\in\{0,1\}\) for σ_m-almost every v. If Y,Y' are independent with law K_x, (9) gives \(\mathbb E d_m(Y,Y')=2\pi\int p_v(x)(1-p_v(x))d\sigma_m(v)=0\). Thus K_x is Dirac (otherwise disjoint neighborhoods of two support points at positive distance have positive probability and give positive mean distance). The measurable kernel gives a measurable map T modulo source null sets; the embedding \(y\mapsto\delta_y\) into probability measures is continuous with continuous inverse on its compact image. This proves the necessary graph and inverse-cap characterization, and its sufficiency is immediate from (10). The infimum over couplings is attained by compactness of fixed-marginal couplings and continuity of (1), using weak continuity of their product measures on the compact space. 

For (4) its hemisphere preimages are
\[
\{x\in S^n:(W^{\mathsf T}v)\cdot x+v\cdot b>0\}.
\tag{11}
\]
These are caps, possibly empty/full modulo null sets, also when the scalar affine form is constant. Thus (4) attains (3) for its image. Any affine numerator not identically zero on S^n has null zero set, since at least one of its scalar coordinates is a nontrivial affine form and its zero level is null. This proves Theorem 1.

## 4. Continuity and the intersection principle for inverse caps

Assume from now on the hypotheses of Theorem 2 and a saturating T. For every v, \(0<q(v)<1\) by full support, and q is continuous by dominated convergence away from the ν-null great subsphere \(v\cdot y=0\). Likewise \(1_{T^{-1}H_{v_j}}\to1_{T^{-1}H_v}\) in L¹(σ_n) for v_j→v. Approach any v through the dense good directions of Theorem 1. Write their caps as \(\{x:a_j\cdot x>c_j\}\), a_j∈S^n and c_j∈(−1,1). A subsequence converges in the compact parameter space \(S^n\times[-1,1]\). Since its cap masses tend to \(q(v)\in(0,1)\), the limit threshold is interior; indicators then converge in L¹ by the nullity of its boundary level set. It represents the inverse cap of H_v.

Nontrivial caps have unique normalized parameters modulo null sets: if two distinct open caps differ only at boundaries, every disagreement of one boundary with the other's interior or exterior creates an open region of disagreement arbitrarily nearby. Thus equality almost everywhere forces equality of the caps and their boundaries, whose affine spans determine their hyperplanes and whose positive sides fix orientation. (For n=1 each boundary has two distinct points, also determining its line.) The same subsequence argument gives continuity of the unique parameters for all v. We can write
\[
f_v(x)=a(v)\cdot x-c(v),\quad a(v)\in S^n,\quad |c(v)|<1
\tag{12}
\]
continuously in v, with \(f_{-v}=-f_v\), because the two target hemispheres are complements modulo their equator. For each v, \(\operatorname{sgn} f_v(x)=\operatorname{sgn}(v\cdot T(x))\) for almost every x; both zero levels are null. For every finite collection of v these sign agreements hold simultaneously almost everywhere.

For independent target normals \(v_1,\ldots,v_k\), every one of their \(2^k\) sign regions is nonempty open on \(S^m\): the linear forms are surjective as a vector map before normalizing y. Each region has positive ν-mass by full support. Therefore all corresponding strict sign patterns for \(f_{v_i}\) are nonempty (indeed positive area) on the source. This also proves the affine functions \(f_{v_i}\) are linearly independent, since a nontrivial linear relation excludes the sign pattern aligning all its nonzero coefficients.

When n≥2 we have the following stronger geometric fact. For independent v,w the affine intersection \(f_v=f_w=0\) meets the interior of the unit ball and its spherical slice spans that affine codimension-two plane; every point in its spherical slice is approached by all four strict sign regions.

Indeed write \(f_v=a\cdot x-c,\ f_w=a'\cdot x-c'\). The vectors a,a' must be independent, since with proportional vectors two thresholds on one scalar cannot realize four strict sign patterns. The matrix B with rows a,a' maps the unit ball onto a nondegenerate elliptical disk in \(\mathbb R^2\). Since n≥2, ker B has positive dimension and the image of the unit sphere is the entire disk: for any point in the disk take its minimum-norm preimage and add a kernel vector to attain norm one. Its threshold point \((c,c')\) lies in the interior of the disk. Otherwise a supporting/separating line at that point provides h≠0 with \(h\cdot(z-(c,c'))\le0\) on the disk, excluding the strict quadrant whose signs align the nonzero components of h, against the four sign patterns. Hence the minimum-norm preimage \(x_0\perp\ker B\) of \((c,c')\) has \(|x_0|<1\). The spherical slice is \(x_0+\sqrt{1-|x_0|^2}(S^n\cap\ker B)\), so it spans the entire affine intersection, including n=2 when the slice consists of two distinct points. At any point of that slice x has a nonzero kernel component. Therefore \(B|_{S^n}\) has rank-two differential there: for a given prescribed Bz add a suitable kernel vector to z to make \(z\cdot x=0\). The submersion theorem gives all four sign regions arbitrarily close to x. This argument establishes transversality rather than assuming it from four arbitrary sign sets.

For independent v,w and normal z proportional by a positive factor to \(\alpha v+\beta w\) with α,β>0, target positive-positive signs imply z-positive, and negative-negative imply z-negative. The source corresponding inclusions hold modulo null sets by (12), thus continuity of affine forms on the sphere gives \(f_z\ge0\) throughout the positive-positive region and \(f_z\le0\) throughout the negative-negative one (a strict violation is open of positive measure). By transverse approach at each point in the spherical intersection, \(f_z=0\) there. Since that slice spans the affine codimension-two intersection, f_z vanishes on it and hence is in the linear span of f_v,f_w as affine functions. Opposite signs of coefficients are treated by replacing v or w with their opposites; zero coefficients are trivial. In projective notation,
\[
[f_z]\in\mathbb P(\operatorname{span}\{f_v,f_w\})\quad
\text{whenever }[z]\in\mathbb P(\operatorname{span}\{v,w\}).
\tag{13}
\]

## 5. Projective rigidity and affine uniqueness for m≥2

Let \(\mathcal A\) be the vector space of affine functions on \(\mathbb R^{n+1}\), dimension n+2. The map \(\mathfrak f:\mathbb{RP}^m\to\mathbb P(\mathcal A)\), \([v]\mapsto[f_v]\), is continuous and injective: proportional affine forms imply equal or complementary positive caps, hence equal or complementary target hemispheres modulo ν; full support and the distinct open sign regions exclude this unless \([v]=[w]\). By (13) it maps each projective line into a projective line. The restriction is a continuous injection from a topological circle \(\mathbb{RP}^1\) to a circle and hence maps onto the latter: a proper compact connected subset is contained in a circle with one point removed, hence is homeomorphic to a compact interval or a point, not a circle.

Take a target basis \(v_0,\ldots,v_m\); the image affine forms are independent by the sign-pattern argument and span a space V of dimension m+1. By induction on the number of nonzero basis coefficients using (13), every image lies in \(\mathbb P(V)\). Conversely every point of \(\mathbb P(V)\) arises as an image by the same induction using projective line surjectivity: separate off one basis component and use the line between that component and the previous combination. Thus \(\mathfrak f:\mathbb{RP}^m\to\mathbb P(V)\) is a bijective line-preserving map. For m≥2 the classical fundamental theorem of projective geometry makes it induced by a semilinear isomorphism, which over R is linear (a real field automorphism preserves positive squares and hence order, so fixes every real number by rational approximation). See also Artstein-Avidan–Slomka, *The Fundamental Theorems of Affine and Projective Geometry Revisited*, arXiv:1604.01762, for related stronger line-preservation results.

The resulting real-linear map from v to affine forms has the form \(x\mapsto v\cdot(Wx+b)\). Each f_v is a nonzero scalar multiple of this form. The multiplier varies continuously and never vanishes (use a Euclidean coefficient-space inner product ratio to express it). Since S^m is connected its sign is constant; change W,b by −1 if necessary to make it positive. All inverse cap signs therefore agree with those of \(v\cdot(Wx+b)\). For a countable dense family of v, take simultaneous almost-everywhere sign agreement. The affine numerator is nonzero there (one of its nontrivial scalar forms has a null zero level). Equality of signs for a dense family of hemisphere normals forces equality of unit directions, since distinct unit directions have opposite signs on a nonempty open set of normals. Thus \(T=T_{W,b}\) almost everywhere.

To have a full-support image W must have full row rank: if \(W^{\mathsf T}v=0\) for some unit v, the sign of \(v\cdot(Wx+b)\) is constant, precluding full support. For full row rank put \(\Sigma=WW^{\mathsf T}>0\). Full support requires both strict signs of \(v\cdot(Wx+b)\) for every v, equivalently \(|v\cdot b|<|W^{\mathsf T}v|\) for every unit v. The squared supremal ratio equals \(b^{\mathsf T}\Sigma^{-1}b\) by Cauchy–Schwarz in the Σ-inner product, with equality in direction \(\Sigma^{-1}b\) when b≠0. Since the supremum is attained on the sphere, this is exactly (5). Conversely full row rank and (5) put zero in the interior of the shifted ellipsoid \(b+W(B^{n+1})\). Every ray meets its boundary away from zero, and every boundary point has a norm-one preimage (its minimum-norm preimage of the translated linear image has norm one). Thus any nonempty open target set of directions has a nonempty open source preimage where the numerator is nonzero, hence positive σ_n-mass. The output is null on every great subsphere because each \(W^{\mathsf T}v\ne0\) defines a null affine level on S^n. This proves the necessity and sufficiency of the parameter conditions. In particular full row rank requires m≤n.

We finally show uniqueness up to orthogonal source maps for any fixed fully supported saturating ν in m≥2. The hemisphere masses of (4) are
\[
q(v)=\Pr\{X\cdot a_0>-v\cdot b/\sqrt{v^{\mathsf T}\Sigma v}\},
\tag{14}
\]
where X∼σ_n and a_0 any fixed unit source vector, by rotational symmetry. Its scalar distribution is continuous and strictly increasing on (−1,1), and all ratios in (14) belong to that interval by (5). So ν determines the signed ratio \(v\cdot b/\sqrt{v^{\mathsf T}\Sigma v}\) for every v. If b≠0 the zero and sign sets determine the oriented ray of b; another pair has \(b'=c b\) for c>0. On the dense set v·b≠0, ratio equality gives \(v^{\mathsf T}\Sigma'v=c^2v^{\mathsf T}\Sigma v\), hence everywhere by continuity. Thus \(\Sigma'=c^2\Sigma\). If b=0 all ratios vanish, forcing b'=0 as well. Now ν is the classical angular central Gaussian distribution with density proportional to \((\det\Sigma)^{-1/2}(y^{\mathsf T}\Sigma^{-1}y)^{-(m+1)/2}\), as in Nguyen Eq. (1.7). Equality of its smooth positive densities forces the quadratic forms proportional, hence again \(\Sigma'=c^2\Sigma\) for some c>0. The centered uniqueness direction is already covered by the prior antipodal work.

In either case \(W'=cWO\) for some orthogonal source map O: after scaling their row Gram matrices coincide, so the corresponding isometry between row spans extends to an ambient orthogonal map. With \(b'=cb\), the positive scale cancels in normalization, giving \(T_{W',b'}=T_{W,b}\circ O\). Conversely precomposing by such O preserves source distances and measure, so yields another optimum. Theorem 2(a) is proved.

## 6. Projective-line exception: m=1, n≥2

The arguments up to (13) apply equally to m=1 as long as n≥2, but the fundamental projective theorem does not constrain a projective line. Choose independent target normals \(v_0,v_1\) and let \(L(x)=(f_{v_0}(x),f_{v_1}(x))=Wx+b\in\mathbb R^2\). By (13) and independence of those two affine forms, for every target normal v there is a unique nonzero coefficient vector w(v) with
\[
f_v(x)=w(v)\cdot L(x).
\tag{15}
\]
It is continuous in v and odd, by the continuous cap family and fixed basis. Normalize \(g(v)=w(v)/|w(v)|\). This is a continuous antipodal injection of the circle to itself (positive proportionality of forms forces equality of projective v, and opposite v give opposite coefficients), hence a circle homeomorphism.

For y∈S¹, \(g^{-1}(H_y^1)\) is an open semicircle: g is a homeomorphism, its inverse sends the two antipodal endpoints to antipodal endpoints, and the connected open arc between them is a semicircle. Let h(y) be its center. Then
\[
\operatorname{sgn}(v\cdot h(y))=\operatorname{sgn}(g(v)\cdot y)
\quad(v,y\in S^1).
\tag{16}
\]
The map h is an antipodal circle homeomorphism. Explicitly if J is rotation by π/2, then \(h(y)=-J g^{-1}(Jy)\) when g preserves orientation and \(h(y)=J g^{-1}(Jy)\) when g reverses it, by selecting the proper semicircle center from its ordered endpoint. This proves continuity, bijectivity and antipodality. By (15)–(16) and simultaneous sign agreement on dense normals, \(T=h\circ T_{W,b}\) almost everywhere, where L(x)≠0 almost everywhere by its nontrivial affine forms. Full support of T and the homeomorphism property force full support of \(T_{W,b}\), so the same row-rank and origin conditions as in Section 5 hold, now with two rows.

Conversely an antipodal circle homeomorphism pulls semicircles to semicircles, so \(h\circ T_{W,b}\) has cap preimages, attains (3), and has full-support atomless image when the rank and interior conditions hold. This proves the complete representation in Theorem 2(b), consistent with but broader than the prior antipodal circle case.

## 7. Circle-to-circle and impossible low source dimension

First n=m=1 with full-support atomless target. A circle homeomorphism T pushing uniform arclength to ν always exists: cut at arbitrary points and use the ordinary strictly increasing continuous inverse cumulative mass function in circular arclength coordinates. Any circle homeomorphism pulls open semicircles to open arcs, which are precisely nontrivial spherical caps on S¹. Thus it saturates (3).

Conversely a saturating T has arc preimages for every hemisphere by Section 4. Any target open arc of length at most π is an intersection of two open semicircles (one suffices at equality). The union of those semicircles misses an open arc of positive ν-mass (the original intersection has positive length), so their two source inverse arcs have union missing positive σ₁-area. Cut outside their union and boundaries; they become intervals and their positive-measure intersection is an interval. Thus the given target arc has source preimage an arc modulo null sets. Any larger proper target arc is the complement of a shorter one modulo null endpoints, with the same conclusion.

Fix a target cut point. Let \(A_t\) be its positively oriented open arc from the cut to angular parameter t for \(0<t<2\pi\). Their masses \(q_t\) increase continuously and strictly from 0 to 1. The source preimages are arcs \(I_t\) modulo null sets, with masses q_t, nested up to endpoints. Their unique open representatives have actual inclusion up to boundaries because a nonempty open region of disagreement would have positive measure. Moreover \(I_t\setminus I_s\) for s<t is also a single arc up to null sets, as it corresponds to the target arc (s,t) modulo atomless endpoints.

For any compact parameter interval \(0<\alpha\le t\le\beta<2\pi\) of positive length, cut outside \(\overline I_\beta\); the corresponding lifted ordinary intervals have left endpoints nonincreasing and right endpoints nondecreasing. If both endpoints changed strictly between some s<t, the difference would comprise two intervals of positive length separated by I_s and by the positive-length exterior of I_t around the source circle. It could not agree modulo null sets with a single arc. Thus for every pair s<t at least one endpoint agrees, and both endpoint functions cannot vary on the whole parameter range (combine the earliest and latest parameters of two putative variations). One endpoint is fixed throughout that range. Since lengths increase strictly, the other endpoint genuinely varies on every nondegenerate subrange; hence the fixed-endpoint choices agree on overlapping compact parameter ranges (left/right are ordered consistently by circle orientation). An exhausting chain of ranges therefore gives a single globally fixed source endpoint and a fixed growth orientation.

Using rational t for simultaneous almost-everywhere agreement, those nested arcs of lengths \(2\pi q_t\) determine T as precisely the corresponding circular monotone inverse cumulative map, orientation preserving or reversing. The strict continuous mass function makes it a circle homeomorphism. This proves Theorem 2(c).

Finally if n=1 and m≥2, three independent target normals would require all eight strict sign patterns of their inverse caps by full support and Section 4. Each nontrivial affine form on S¹ has exactly two boundary points, so the three forms have at most six distinct boundary points, dividing the circle into at most six open arcs on which the sign triple is constant. At most six strict sign patterns are possible, contradiction. Thus saturation cannot occur, proving (d).

## 8. Scope and antecedents

Nguyen arXiv:2612.14301v1 proves normalized linear optimality and exact distortion for angular central Gaussian targets including uniform spheres, as the answer to Arya et al.'s original geodesic-sphere question. No priority is claimed for that value or optimality. The prior December 28 repository paper *Geodesic Spheres — Gromov–Wasserstein Equality Rigidity*, including All-Antipodal-Measures-Atomic-Singular.md at immutable commit 53cc09eae3eacccb5898358688cd6bcc04ce011b, treats exact saturation for arbitrary antipodal targets and centered structural classifications:
https://github.com/blakestone-x/math/tree/53cc09eae3eacccb5898358688cd6bcc04ce011b/Geometry/Nguyen-GeodesicSpheres-GromovWasserstein-Equality-Rigidity-20261228 .
The present work extends that setting beyond antipodality and identifies normalized affine rigidity under the full-support and great-subsphere-null assumptions.

The Crofton/Stolarsky identity is classical (Bilyk–Dai–Matzke, credited by Nguyen). Polarization and spherical rearrangement are classical; Section 2 gives strict equality for the particular geodesic energy and fractional preimages. The projective step applies the classical fundamental theorem after proving affine-hyperplane line preservation from four sign patterns. No priority is claimed for that projective theorem, classical linear angular density or general spherical geometry.

For arbitrary targets including atoms, Theorem 1 is an exact necessary and sufficient cap-preimage saturation condition, not an explicit parameterization of every saturating atomic law. Theorem 2's complete representation requires exactly the stated full-support and null-great-subsphere hypotheses. We do not assert that every target attains (3) nor classify nonsaturating optimal couplings.
