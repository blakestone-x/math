# Pair obstruction, independent constructions and genericity

I derived the examples below before examining the proposed proof. The last sections test and strengthen the proposed generic statement. Complex scalars and complex linear isometric subquotients are essential. In particular, the product of the two off-diagonal evaluations remembers a phase invisible in a real modulus defect.

## A necessary pair condition

Let an isometric subquotient Y of complex C(K) be separable, with K compact Hausdorff scattered. There is a countable compact metrizable K' for which Y already has such a model. Write a contractive metric surjection Q:E→Y on a closed subspace. Take countably many lifts in the open unit ball with images dense in the open unit ball of Y. The restriction to their closed span is still a metric surjection. Indeed lift successive residuals with geometrically decreasing norms, using the dense images and a first allowance arbitrarily close to the norm of the vector. More explicitly, for 0<r<1 lift y with norm at most ‖y‖/(1−r) and error at most r‖y‖ by density. The series for the full lift has norm at most ‖y‖/(1−r)², and r is arbitrary. Now use joint evaluation by these countably many lifts. The compact metrizable image K' is scattered, hence countable, and this subspace factors isometrically through C(K'). For completeness, under a continuous surjection of compact Hausdorff spaces each derivative of the image lies in the image of the corresponding derivative. At successors a point with all preimages isolated in the preceding derivative has a finite fiber there, and the complement of that fiber has compact image missing the point. At limits use nested compact fibers. This proves the assertion on scatteredness.

For each norming pair (x,b), ‖x‖=‖b‖=b(x)=1, choose an extension of bQ of norm one to C(K'), i.e. a complex measure μ_b of total variation one. For each unit x choose lifts tending to norm one and take a pointwise convergent subsequence on K', obtaining h_x with |h_x|≤1 and ∫h_x dμ_b=b(x) for all b by dominated convergence. Thus for each atom a of μ_b,
\[
               h_x(a)=\overline{\mu_b(a)}/|\mu_b(a)|
                        \qquad(b(x)=1).
\]
Color the norming pairs by one such a and an integer n≥1 with |μ_b(a)|≥1/n. This needs no measurability. Two contacts (x_i,b_i) of the same color satisfy, with q_{ij}=b_i(x_j) and d_{ij}=1−|q_{ij}|,
\[
 \left|1-q_{01}q_{10}\right|^2
                     \le 4n(d_{01}+d_{10}).\tag{1}
\]
Indeed the complex random variable Z on |μ_{b_i}| given by h_{x_j} times the density of μ_{b_i} has modulus ≤1 and mean q_{ij}. Its variance is at most 1−|q_{ij}|²≤2d_{ij}. At the common atom its value is h_{x_j}(a)/h_{x_i}(a). Hence |Z(a)−q_{ij}|≤√(2n d_{ij}). These two atomic values are reciprocal, proving (1) by the triangle inequality and Cauchy–Schwarz. The measure argument can alternatively be done with any countable family of coordinates representing the rows. The only graph condition used is a simultaneous countable cover of the whole contact space by subsets satisfying (1). By continuity each color can be replaced by its closure with the same bound.

The necessary condition also holds for the dual of every finite-dimensional Y with such a model. Indeed the contact spaces of Y and Y* are homeomorphic by swapping x and b using the bidual identification. Both sides of (1) are invariant under this swap. This assertion requires no representation theorem for Y*.

## Smooth examples in dimensions five, four and three

Here is a common construction. Let x_t be a smooth complex curve of vectors with b_t a smooth family of complex linear functionals on a small closed real interval, such that b_t(x_s)=q(s−t), q(0)=1. Assume q is even,
\[
 |q(h)|^2=1-a h^6+O(h^8),\qquad
 q(h)=1+i b h^2+O(h^4),\qquad a>0,\ b\in\mathbb R\setminus\{0\}.
\]
On a sufficiently short nontrivial interval one has 1−|q(h)|⁶≥c|h|⁶ and ‖x_s−q(h)x_t‖₂≤C|h|. Set
\[
 N(y)=\sup_t \left(|b_t(y)|^6+
                 c_0\|y-b_t(y)x_t\|_2^6\right)^{1/6}
\]
with 0<c_0 C⁶<c. Each indicated quantity N_t is an equivalent norm by injectivity of the pair of maps. They are uniformly equivalent by compactness and have a common Clarkson bound by the scalar and Hilbert inequalities
\[
 N_t((x+y)/2)^6 + N_t((x-y)/2)^6
                           \le (N_t(x)^6+N_t(y)^6)/2.
\]
For a Hilbert space this follows by the parallelogram identity and convexity of the cube. Thus for N(x),N(y)≤1 and N(x−y)≥ε each midpoint sixth power is at most 1−(κ ε/2)⁶, where N_t≥κ N for all t. This gives modulus at least κ⁶ ε⁶/384. It implies the requested power-eight bound on [0,2]. The contact conditions hold exactly for all t, since N(x_t)=1 and b_t has dual norm one. Inequality (1) is impossible for close distinct same-color t,s as its left side is comparable to |s−t|⁴ and the right side at most Cn|s−t|⁶. An uncountable compact interval cannot be a union of countably many uniformly separated sets. In these examples the parametrization of the contacts is analytic. No smoothness of the sup norm is claimed.

* Dimension five. Take x_s=(1,s,s²,s³,s⁴) and b_t given by the coefficient vector of \(1+i(s-t)^2-(1/2+i)(s-t)^4\). Then \(|q(h)|^2=1-2h^6+5h^8/4\).
* Dimension four. Put \(m=2/\sqrt3\), \(x_s=(\cos s,\sin s,\cos(2s),\sin(2s))\) and \(q(h)=((4-im)\cos h+(im-1)\cos(2h))/3\). Angle subtraction gives b_t. With \(u=1-\cos h\) this is \(1-im u+2(im-1)u^2/3\). Its squared modulus is \(1-16u^3/9+28u^4/27\).
* Dimension three. Put \(B=-1+3i,\ \lambda^2=B\), and
\[
 x_s=(1,\cosh(\lambda s),\sinh(\lambda s)),\quad
 b_t=\left(1-i/B,(i/B)\cosh(\lambda t),-(i/B)\sinh(\lambda t)\right).
\]
Then \(q(h)=1+i(\cosh(\lambda h)-1)/B\), so
\[
 q(h)=1+i h^2/2+(-3-i)h^4/24+(6-8i)h^6/720+O(h^8).
\]
The second-order coefficient is imaginary, the modulus-squared fourth-order coefficient is \(1/4-6/24=0\), and the sixth is \(12/720-1/24=-1/40\). This is an interval of contacts in dimension three.

## Cantor alternative and the limiting power

After learning independently that a two-dimensional Cantor construction was possible, I obtained the following version. An arbitrary power p>2 can be used. Start at (e₁,e₁*) in the complex plane with Euclidean reference norm. At a node of depth j let (x,b) be its contact. Fix any unit vector u in ker b, and let v be the dual coordinate with v(x)=0, v(u)=1. As long as the contacts stay in a fixed small neighborhood of the initial pair, these bases and their inverses are uniformly bounded. Choose 0<α<(p−2)/2 and small d_j tending rapidly to zero. With
\[
                 q=(1-d_j^p)e^{i d_j^{1+\alpha}}
\]
use the two children
\[
         (x,b+(q-1)v/d_j),\qquad
         (x+d_j u,q b+(1-q)v/d_j).
\]
Their self-readings are one and both cross-readings are q. Every child is within C d_j^α of its parent if additionally α<1, which can always be imposed. Choose d₁ small, then d_{j+1} so small that d_{j+1}^α≤d_j^{p+1}/2 and d_{j+1}^α≤d_j^α/2. The sum ensures the prescribed small neighborhood throughout. Along infinite branches the contacts converge uniformly with tail after each split of order O(d_j^{p+1}). Consequently any pair first splitting at j has cross-readings q+O(d_j^{p+1}), with modulus defects comparable to d_j^p. The difference of the vectors is O(d_j), so the residuals in the common construction above are also O(d_j). Use p in place of 6 and the Hilbert p-Clarkson bound to obtain a norm with modulus ≥c ε^p. The left side of (1) is comparable to d_j^{2+2α}, excluding any countable such cover. This fits exactly the limiting power two, where the already established positive finite-dimensional quadratic curvature theorem applies.

The two-dimensional bad examples are dense in all equivalent norms, even with modulus ≥c_N ε^p for fixed p>2 and norm-dependent c_N. In fact start the construction at any contact (x,b) of a prescribed norm M and make the branches arbitrarily close to (x,b). Take the coefficient of the Euclidean residual in the p-power norm small so this supremum is bounded above by (1+η)M. To also dominate (1−η)M, take the maximum with (1−η/2)M₀ where M₀ is an arbitrarily close uniformly p-rotund approximation of M, e.g. \((M^p+\delta\|\cdot\|_2^p)^{1/p}\). The latter scaled term stays below one on every constructed unit contact by sufficient closeness. Its midpoint p-power has a fixed Euclidean gap proportional to δ times the p-power distance. Uniform equivalence then gives the desired modulus for the maximum. This works in any finite complex dimension at least two by using v on the span of x,u and extending with bounded norm, or extending the contact construction from a chosen plane using fixed coordinates.

## Test of the proposed generic argument

Write d(M,N)=sup_{y≠0}|log(M(y)/N(y))| for equivalent norms on X. This is a complete metric by taking the uniform limit of logarithms relative to any reference norm and passing to the limit in the triangle inequality. For every fixed plane Y the proposed argument works in this metric.

Use a countable base of relative projective patches in Y. For each such patch and integer k require two directions in it with
\[
 |1-b_0(x_1)b_1(x_0)|^2
     > k\big(2-|b_0(x_1)|-|b_1(x_0)|\big)                     \tag{2}
\]
for their normalized representatives and **every** pair of supporting functionals on the restricted plane at these representatives. This condition is open by compactness of the restricted dual balls. For fixed witnessing directions, new norming functionals converge along subsequences to norming functionals for the limiting norm. One should require uniqueness only to construct the witnesses, not as part of the open condition.

To prove density choose x,b with b(x)=‖x‖=‖b‖=1 and [x] in the patch, u a unit vector in ker b and v the linear form dual to u in the basis x,u. Then ‖v‖≤2 by v(y)u=y−b(y)x. Write q=(1−t³)exp(iη t), x₀=x, x₁=x+tu, b₀=b+(q−1)v/t, b₁=q b+(1−q)v/t. The two cross-readings are q, the self-readings one. For 0<t≪η≪1 the modified norm
\[
            \max\{|b_0|,|b_1|,(1-\eta)N\}
\]
is within a factor 1+O(η) of the old one since |1−q|≤t³+ηt. At x_i the other two terms are strictly below one. Thus the supports are unique, and the ratio of the two sides of (2) without k tends to infinity like 2η²/t. The perturbation extends to X by
\[
 \inf_{y\in Y}\{M(y)+(1+\delta)N(x-y)\},\qquad
               (1-\delta)N\le M\le(1+\delta)N\quad\text{on }Y .
\]
This infimum is a norm by the triangle inequality and homogeneity, has the same bounds on X, and equals M on Y by the upper bound and the triangle inequality of M.

Finally if the restricted plane has a model, choose any norming pair at every unit vector. The countable coloring by (1) and Baire on the unit sphere give an open patch with one color dense. Its closure still has (1) by compactness of the dual ball. The projected patch is open, and (2) is unchanged under independent phase changes at the two contacts, so choose (2) inside it with k≥4n. The property for every pair of supports contradicts (1), including if the chosen coloring was discontinuous. This proves the stated residual assertion even for nonseparable X, via the separable scattered reduction for Y.

## Stronger simultaneous version

Let X be any complex Banach space, \(\mathcal E\) any sigma-compact family of two-dimensional complex subspaces in the norm gap topology on the Grassmannian, and \(\mathcal F\) such a family in the dual. There is a residual set of equivalent norms N on X such that simultaneously

1. no \(E\in\mathcal E\) with its restricted norm is an isometric subquotient of any C(K) with K scattered,
2. no \(X/F_\perp,\ F\in\mathcal F\), with its quotient norm is such a subquotient.

In particular for finite-dimensional X, a generic norm has **no subspace and no quotient of dimension at least two** isometric to a subquotient of any scattered C(K). This last assertion uses transitivity of the subquotient property. Take the full Grassmannians, both compact. This does not assert exclusion of every two-step subquotient of X. In arbitrary separable X the usual category theorem on the product also gives failure on comeagre choices of planes for comeagre norms, from the open dense fixed-plane conditions.

Here is the simultaneous proof. We can handle one compact family at a time. Use a fixed reference norm R and projective distance
\[
 d_0([x],[z])=\min_{|\lambda|=1} R(x-\lambda z)
 \quad(R(x)=R(z)=1).
\]
The union S of the R-unit spheres of the family is norm compact. Indeed for a convergent subsequence of planes approximate the selected vectors by vectors in the limiting plane with errors tending to zero, then use finite-dimensional compactness. The flags (E,[x]) form a compact space as well. For each fixed 0<r<1 and k require (2), with the same every-support convention, in the relative projective ball of radius r about **every** such flag. This requirement is open. If norm perturbations violated it, take convergent offending flags. Transfer a witnessing pair from the limiting plane by linear isomorphisms to the nearby planes converging uniformly on the unit sphere to the identity. Such isomorphisms are obtained by approximating a fixed basis. Pull back supporting functionals and pass to a convergent subsequence in the limiting plane to get the same contradiction as above. The strict radius constraint persists.

For density, first perturb an arbitrary norm N to a norm N₁ strictly convex on the closed span of S. Add to N² a small multiple of \(\sum_j2^{-j}|f_j|^2\) and take a square root, where the uniformly bounded f_j separate points on this separable span. Use, for example, supports at a dense set of unit vectors. The Hilbert component and the square of the norm satisfy the strict midpoint inequality for distinct vectors on that span. For the dual family begin with N* on X* and take \(f_j\) from the bounded predual vectors by norming a dense sequence in the span to within a factor two. The resulting norm N₁ is weak-star lower semicontinuous and hence a genuine dual norm. This last fact follows from the bipolar theorem applied to its equivalent weak-star closed unit ball.

For a small ρ>0 choose finitely many N₁-dual unit-ball functionals b_j such that
\[
          M=\max\{(1-2\rho)N_1,\ |b_1|,\ldots,|b_m|\}
\]
satisfies \(\max_j|b_j|>(1-\rho)N_1\) on S. Use compactness for the finite choice. In the dual setting the b_j can be taken from the predual by the dual norm identity and the strict tolerance. M is still weak-star lower semicontinuous and comes from a perturbation of the primal norm by the same logarithmic distance. The nonpolyhedral first term never contributes on the prescribed planes. This term is important when X is infinite dimensional.

As ρ decreases, every set of points in S where a fixed b_j is active has uniformly small projective diameter, independently of the chosen list. Otherwise take two R-unit vectors with distances bounded away from zero, normalize them by N₁ and change phases so the b_j readings are positive. Their midpoint has N₁-norm at least 1−ρ, contradicting strict convexity on the span by compactness. Choose ρ to make all these diameters less than r/32.

Fix a plane in the family. Its norm is a maximum of finitely many absolute complex linear forms. Discard zero and redundant proportional restrictions. The active ties of two remaining forms lie on \(|b_i/b_j|=1\) in the complex projective line. This is a circle in the ratio coordinate. Triple ties occur at only finitely many points. Indeed a third form divided by b_j has the form A+Bz in the coordinate \(z=b_i/b_j\); if \(|A+Bz|=1\) at infinitely many points of the unit circle, expanding the square gives \(\overline A B=0\), which would be a redundant restriction.

In every projective ball of radius r there is a transverse active double tie away from all triples. To see this use an R-unit representative y of its center, a unit supporting form l at y and an R-unit v in its kernel on the plane. The projective path \([y+tv]\), \(0\le t\le r/4\), stays in the ball since its normalized distance is at most 2t. Its endpoints have distance at least \(t/[2(1+t)]\) at t=r/4 since the distance of v to the span of y is at least 1/2 by the projection \(I-y\otimes l\). Perturb the endpoints slightly to unique active points. They must have different active indices by the diameter bound. They remain in the same open connected component of the ball, which is a surface and stays path connected after removal of finitely many triple points. A path joining them there must have an active tie, necessarily double. Near this point the maximum consists just of the two terms.

Now choose two nearby points on opposite sides of the circle in the coordinate z, having distinct limiting arguments on that arc and radii tending to one. For points z₀ inside and z₁ outside, normalize the first contact by b_j=1 and the second by b_i=1. The product of the cross-readings is z₀/z₁. The left side of (2) tends to a strictly positive number and the sum of the two deficits tends to zero. For any k both witnesses can be chosen off the tie with unique supports. This proves density simultaneously on the compact family. Take countably many radii tending to zero, all integers k and the compact pieces of each family. For the dual family apply the invariant contact condition (1) under dual exchange and the canonical identification \((X/F_\perp)^*=F\). This proves both assertions.

The same finite-dimensional conclusion holds simultaneously with strict convexity and C1 smoothness off zero. Strict convexity on each compact sphere is a countable intersection of open conditions by testing a positive midpoint gap on pairs separated by each fixed positive distance, and is dense by adding a small Euclidean square to the squared norm. Apply the same statement to the dual norm using the homeomorphism under polarity. In finite dimensions strict dual convexity gives uniqueness and continuous dependence of normalized supporting functionals, hence C1 smoothness.
