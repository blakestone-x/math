# Five directions suffice to select a four-dimensional Lorentz cone

**Research draft.** There is a shape adaptation rule with no time coordinate in its objective. It removes nonlinear conditional bias in the set of allowed changes while preserving conditional widths. At every step it improves, or leaves unchanged, the probability that several independently chosen inputs can all feed the same downstream task. It never consults a chain count. Its only stable shapes are the ones that minimize worst-case serialization. Five predetermined directions suffice in four dimensions, and four can be fooled. This counts directional tests on a whole body. A test may require infinitely precise distributional information.

## 1. Two tasks, one exact accounting identity

Let $K$ be a closed pointed convex cone with nonempty interior in dimension $D=d+1$. Write $Y\prec X$ if $X-Y$ is in its interior. Choose a linear budget $h$ strictly positive on nonzero allowed changes. Write $B$ for the compact convex body cut out by $h=1$, in arbitrary affine coordinates on this plane. Then
$$
K=\{(t,tz):t\ge0,\ z\in B\},\qquad C=K\cap\{h\le1\}.
$$
The scalar $t$ labels a budget. It need not be physical time. For $k\ge2$ draw $X,Y_1,\ldots,Y_k$ independently and uniformly in the cap $C$. Denote by $J_k$ the probability that **all** $Y_i\prec X$. This is the success probability of a random proposal to bring $k$ inputs together. There is no requirement on comparability among the inputs. Let $A_k$ denote the conditional probability that those inputs are totally ordered given success.

The following identity needs no assumption about the shape of $K$:
$$
J_k A_k=\frac{k!(D!)^{k+1}}{((k+1)D)!}. \tag{1}
$$
Indeed fix one ordering of the $Y_i$ below $X$. Passing from the ordered points to their $k+1$ successive increments from zero has unit Jacobian. The increments must lie in $K$ with the sum of their budgets at most one. At budget $u$ the integration factor is $D|C|u^{D-1}du$ by scaling. The elementary simplex integral of these factors, divided by $|C|^{k+1}$, gives $(D!)^{k+1}/((k+1)D)!$. Multiply by the $k!$ disjoint strict orders. Boundaries have zero volume.

Write $V(x)=|(0,x)|$ and $P_k(x)$ for the probability that $k$ independent uniform points in the order interval $(0,x)$ form a chain. Conditional on acceptance and $X=x$, each $Y_i$ has precisely this interval law independently. Thus $A_k$ averages $P_k$ with weight $V(x)^k$ on $C$, and $J_k$ is the $k$th moment of $V(X)/|C|$. Equation (1) converts *increased common accessibility* into *decreased conditional serialization*. These are distinct objectives on an individual proposal. A controller need only attempt the first. At error below one half the all-predecessor bit process of the companion research makes complete seriality equivalent to requiring all $k$ rounds.

## 2. A rule for changing allowed increments

Choose a nonzero direction $u$ in the section space. Use any complementary subspace to write points as $y+\tau u$. Let the fibers of $B$ be
$$
c(y)-r(y)\le \tau\le c(y)+r(y).
$$
For a uniformly sampled point, the conditional mean of $\tau$ given $y$ is $c(y)$. Its best affine least-squares predictor from $y$ is denoted by $L(y)$. This is the projection of $c$ onto the space of affine functions with probability weight $2r(y)\,dy/\int 2r$. Existence and uniqueness follow from boundedness and full-dimensional projection.

For a fixed $0\le a<1$, leave every radius alone and replace each center by
$$
c_a(y)=L(y)+a(c(y)-L(y)). \tag{2}
$$
Call the resulting body $B_a$. The update is independent of how the fibers are parametrized. Changing the complementary subspace adds an affine correction to both $c$ and $L$. Rescaling the representative of the direction multiplies both by the same factor. The rule commutes with invertible affine changes of coordinates when the directions are transformed with the body.

The lower endpoint after the change is a convex combination of the old lower endpoint and the negative of the old upper endpoint, plus an affine function, with respective weights $(1+a)/2,(1-a)/2$. Thus it is convex and lower semicontinuous. The analogous upper endpoint is concave and upper semicontinuous. Volume is preserved fiber by fiber. In the limit $a\uparrow1$ the Hausdorff change tends to zero. The rule is a partial Steiner symmetrization followed by an affine shear and translation, an instance of classical parallel chord movement [1,2].

**Theorem 1.** For every $k\ge2$ and $0\le a<1$, $J_k(B_a)\ge J_k(B)$. If $c$ is affine on the interior of the projection the update fixes the body. Otherwise there is a number $b>0$ depending on the body, direction and $k$ such that
$$
J_k(B_a)-J_k(B)\ \ge\ b(1-a).
$$
In particular a strictly improving change can be arbitrarily small. The same update improves the yield for *every* $k\ge2$ whenever it improves one of them.

**Proof.** An affine transformation of the section extends to a linear transformation of the cone preserving the budget. It preserves every probability under discussion. Hence the term $(1-a)L(y)$ can be dropped when comparing yields. The centers then become just $a c(y)$.

Define
$$
G_B(z)=\int_0^1(\mathbf1_{sB}*\mathbf1_{(1-s)B})(z)\,ds .
$$
At $X=(t,tz)$ its predecessors occupy a fraction $D t^D G_B(z)/|B|$ of $C$, by slicing at budgets $st$ and scaling. Integrating first over $t$ yields
$$
J_k(B)=\frac{D^k}{(k+1)|B|^{k+1}}\int G_B^k. \tag{3}
$$
Here the section coordinates use ordinary Lebesgue measure. One can choose coordinates with $u$ the last basis vector.

Fix an output $z=(x,\tau)$ in these coordinates. Integrate over $0<s<1$ and projected $y$ with $w=(x-sy)/(1-s)$ in the projection. Slicing the convolution in (3) gives a positive mixture with measure $s^{d-1}dy\,ds$ of functions
$$
T_{p,q}(\tau-a m),\quad
T_{p,q}=\mathbf1_{[-p,p]}*\mathbf1_{[-q,q]},\quad
(p,q)=(sr(y),(1-s)r(w)),\quad m=sc(y)+(1-s)c(w).
$$
Each such function is a symmetric trapezoid, possibly a triangle. Its superlevel set at height $0<l<2\min(p,q)$ is the interval of radius $p+q-l$ centered at $a m$.

Expand the $k$th power of the mixture and integrate the product along $\tau$ by integrating over the $k$ superlevel heights. For radii $R_i$ and centers $a m_i$, the common length is
$$
\left[\min_{i,j}\{R_i+R_j-a|m_i-m_j|\}\right]_+ .
$$
It is nonincreasing in $a$. All integrals are nonnegative, giving the first assertion.

For strictness, the center and radius are continuous in the interior and the radius there is strictly positive. A continuous nonaffine center fails the midpoint identity on arbitrarily small segments in some fixed interior ball on which $r$ is bounded below. Otherwise local affine descriptions would agree on overlaps throughout the connected interior. Take the endpoints $y,w$ of such a segment and $x=(y+w)/2$. The mixture at $x$ contains parameter choices $(s,y)=(1/2,y)$ and $(1/2,x)$ with centers $m_1=(c(y)+c(w))/2$ and $m_2=c(x)$ distinct. Choose the segment so short that the difference $\delta=|m_1-m_2|$ is positive and much smaller than $r(x)$, and both trapezoids admit superlevel radii in a neighborhood of $r(x)/2$. For $k>2$ use copies of the first choice as the other parameters.

For radii equal to $r(x)/2$ and $1/2\le a\le1$, the common length is positive and its minimum formula uses indices from different center groups. These two properties persist on a positive-measure neighborhood of all the chosen parameters, heights and output projections, by strict gaps at the given choices and continuity. Shrink that neighborhood to ensure every active pair has center separation at least $\delta/2$. On it the gain for $1/2\le a<1$ is at least $(1-a)\delta/2$. For smaller $a$ use monotonicity from $1/2$. This gives the claimed bound by integration. If $c$ is affine in the interior, $c=L$ there, so the bodies agree by closure. $\square$

## 3. A sharp finite family of tests

**Theorem 2.** Suppose $d\ge2$. Given any basis $e_1,\ldots,e_d$ of the section's direction space take the following $d+2$ directions, written using nonzero representatives:
$$
e_1,\ldots,e_d,\qquad S=\sum_i e_i,\qquad
T=\lambda e_1+\sum_{i=2}^d e_i. \tag{4}
$$
It suffices to use any positive rational $\lambda=p/q$ in lowest terms with $\max(p,q)>(4d)^d$. For $d=3$ one can use $1729/1000$. Any positive transcendental $\lambda$ also works.

If, for a fixed $k\ge2$, none of these directions permits a strict increase of $J_k$ by arbitrarily small updates, then $B$ is an ellipsoid and $K$ is linearly Lorentzian. Conversely an ellipsoid is unchanged by every update. No family of $d+1$ or fewer predetermined directions can establish this conclusion for all convex bodies by this test.

**Proof of sufficiency.** By Theorem 1 the chord centers in each tested direction are affine. Reflecting each chord through its midpoint therefore defines an affine involution of the body with that direction as its negative eigenspace. Normalize the centroid to zero and covariance to the identity by an affine map with linear part $M$. Each transformed symmetry is linear since it fixes the centroid, and orthogonal since it preserves the uniform law and its covariance. The transformed involutions are ordinary orthogonal reflections with normals $Me_i,MS,MT$. The inner product in this argument is only a proof device.

Some two of these normals must form an angle which is an irrational multiple of $\pi$. To prove this normalize each vector to unit length and write $v_1,\ldots,v_d,s,t$ for the resulting vectors. If $s=\sum_i\alpha_i v_i$ and $t=\sum_i\beta_i v_i$, the ratio $\beta_1\alpha_2/(\alpha_1\beta_2)$ equals $\lambda$. If all angles were rational multiples of $\pi$, twice every inner product would be a sum of two roots of unity. These numbers belong to one cyclotomic number field, are algebraic integers and have every conjugate of modulus at most two.

Let $G$ be the matrix of twice the inner products of $v_1,\ldots,v_d$. Solve the two coefficient systems with right sides $(2v_i\cdot s)_i$ and $(2v_i\cdot t)_i$ by Cramer's rule. The determinants of $G$ cancel from the ratio, giving $\lambda=U/V$ with $U,V$ nonzero products of two $d$ by $d$ determinants of such algebraic integers. For every field embedding the row lengths are at most $2\sqrt d$, so Hadamard's inequality gives $|U|,|V|\le(4d)^d$ in every embedding. A transcendental ratio is impossible. For the specified rational choice, $U/p=V/q$ is an algebraic integer by Bézout's identity. All its conjugates have modulus strictly below one. This contradicts its nonzero integer norm. The same argument excludes all but countably many real choices of $\lambda$.

Two reflections at an irrational multiple of $\pi$ generate a dense rotation subgroup in the plane spanned by their normals. Indeed their product rotates through twice their angle, and integer multiples of an irrational turn are dense by the pigeonhole principle. Since the symmetry group is closed, it contains all orthogonal maps of that plane acting trivially on its complement. Call the plane $W$.

The graph on the listed normals with edges for nonzero inner products is connected. The first $d+1$ form a minimally dependent set. An orthogonal partition would split its dependence into separate smaller ones. The last vector has a nonzero inner product with some member of the basis. Consequently whenever $W$ is proper and contains all the normals used so far, there is a listed unit normal $v$ outside $W$ with nonzero projection onto it.

Here is the enlargement argument. If all orthogonal maps on $W$ are symmetries, conjugating reflection in $v$ by those maps gives all normals with its fixed component perpendicular to $W$ and its fixed projection length. Take a unit $z\in W$ perpendicular to the projection of $v$ and put $u$ along that projection. Reflections in $v$ conjugate rotations of the plane $z,u$ to rotations of the plane $z,R_vu$, where $R_vu$ has a nonzero component orthogonal to $W$. Taking linear combinations of their skew generators gives rotations in the plane of $z$ and this new orthogonal direction. For clarity, the sum rule follows from
$$
\exp(t(A+B))=\lim_{n\to\infty}
\big(\exp(tA/n)\exp(tB/n)\big)^n,
$$
by first-order expansion with $O(n^{-2})$ local error and bounded powers. Scalar multiples simply rescale $t$. Conjugating by the orthogonal maps of $W$ gives all coordinate-plane rotations in the larger space, which generate its special orthogonal group by elimination of coordinates. A reflection supplies the other component. Induction therefore makes the normalized body a ball.

Conversely the midpoint of parallel chords of an ellipsoid is affine by solving a quadratic along the line. Homogenization maps any ellipsoidal section to the usual cone $t\ge\|x\|_2$. Any bounded transverse section of such a cone is ellipsoidal by the defining quadratic.

**Proof of necessity of the count.** If the tested lines span a proper nonzero subspace, a product of balls on that subspace and a complement is a nonellipsoid with affine chord centers on all tested lines. With no tests any nonellipsoid works. In the spanning case discard repetitions. Map $d$ independent lines to independent edge directions of a regular $d$-simplex. If there is a remaining line, express it as a linear combination of these basis representatives. Suppose $m$ coefficients are nonzero. Choose the corresponding $m$ edges consecutively along a path on $m+1$ vertices. Scale each image basis vector by the inverse of its coefficient, so the extra line maps to the edge closing that path. Complete the path to a spanning tree with the remaining independent edges. Tree edges form a basis, as seen by eliminating leaves. Every edge direction is the normal of a reflection preserving the regular simplex, namely exchange of its endpoints. Pulling back gives a simplex with affine chord centers on every tested line. This proves sharpness. $\square$

In dimension $D=2$ every bounded section is already an interval. The count result concerns fixed directions chosen in advance. It does not lower-bound adaptive probing with unrestricted access to the body.

## 4. Deterministic relaxation without a target metric

**Theorem 3.** Fix $0\le a<1$. Cycle through (4), recomputing the affine predictor at each step. From every full-dimensional compact convex section the bodies converge in Hausdorff distance to an ellipsoid. The centroid and volume remain fixed. The covariance decreases in the positive semidefinite order. No step requires evaluating a probability of serialization, a cone-distance function or a preferred quadratic form.

**Proof.** Couple a uniform point before the update to the point in its moved chord with the same offset from center. The displacement is $-(1-a)R u$ where $R=c(y)-L(y)$. The conditional offset has mean zero, and the predictor makes $R$ orthogonal to constants and every linear function of $y$. Thus the centroid is fixed and
$$
\Sigma_{\rm new}=\Sigma_{\rm old}-(1-a^2)\mathbb E[R^2]\,u u^\top. \tag{5}
$$
This formula is independent of the normalization of $u$ when the residual is computed in the corresponding fiber coordinate. The matrices converge by monotonicity. In any auxiliary coordinates with centroid zero, the uniform bound on trace gives a common enclosing ball. Indeed for any $z\in B$ the half-sum of $z$ and the body occupies a fraction $2^{-d}$ of its volume. Integrating the squared norm on that subset gives
$$
\operatorname{tr}\Sigma\ge2^{-d-2}
(\|z\|^2+\operatorname{tr}\Sigma).
$$
The sequence is precompact in Hausdorff distance by compactness of closed subsets of a compact ball. Limits remain convex and full-dimensional since a lower-dimensional limit would force volumes to zero by enclosing neighborhoods. Volume and moments converge by almost-everywhere convergence of the indicators. This follows by interior and exterior approximation of convex bodies, whose boundaries have zero volume.

The directional update is continuous at any full-dimensional limit. To see this, the best predictor depends continuously on moments by ordinary least squares with nonsingular projected covariance. After dropping the term $(1-a)L$, the rule is inclusion preserving by the endpoint formula in Section 2. It commutes with dilation at the origin and transforms translations by multiplying their fiber component by $a$. A convergent sequence of convex bodies is sandwiched between homothetic copies of its full-dimensional limit with factors tending to one about an interior point. This follows from support-function convergence and an interior ball. The same sandwich after the update gives continuity.

Now take any subsequential limit at the beginning of a cycle. Apply continuity successively for one cycle. Every intermediate limit has the same covariance because the full covariance sequence converges. By (5) every residual vanishes almost everywhere. Continuity of the interior centers and closure give exact stationarity. Theorem 2 identifies the limit as an ellipsoid. Such an ellipsoid is uniquely specified by its centroid and covariance, since the uniform unit ball has covariance $I/(d+2)$. Thus the whole sequence converges. $\square$

## 5. Which optimization follows?

The join yield is continuous under the preceding convergence by dominated convergence of the bounded cap experiments. All ellipsoids have the same yield by affine change of variables. Theorems 1–3 therefore give a proof that $J_k$ is uniquely maximal at ellipsoids. Starting elsewhere, at least one step of the first cycle makes strict progress. Equation (1) shows that the conditional serialization probability $A_k$ is uniquely minimal there.

For the Lorentz cone all $P_k(x)$ are equal to one number $P_k^L(D)$ by transitivity of boosts and dilations on its interior. For any other cone,
$$
\sup_x P_k(x)\ge A_k(B)>A_k(\text{ball})=P_k^L(D).
$$
Hence local passivity for a single join reward selects the global minimax shape for every $k$, including $P_2^L(4)=1/10$. This is a separate proof of the qualitative extremal inequality. It requires no quantitative rearrangement theorem.

There is a practical distinction between the limit and the trajectory. Normalize endpoints to budget one and retain only windows with $V(x)/|C|\ge\eta$ for fixed $\eta>0$ below the largest such fraction in the limiting body. The supremum over these windows tends to $P_k^L(D)$. Indeed endpoint subsequences have convergent subsubsequences. The interval volumes and the corresponding chain integrals converge by bounded convergence, using null cone boundaries. The volume cutoff excludes singular denominators and boundary endpoints. The limiting probability is constant. This also gives convergence for every fixed positive-mass resolution in any nested cap scan.

## 6. A sharp warning about unrestricted worst cases

For every proper polyhedral cone of dimension $D$,
$$
\sup_x P_k(x)\ \ge\ (k!)^{1-D}. \tag{6}
$$
To prove this take an extreme ray and use a coordinate $\tau$ increasing along it, with transverse coordinates $y$. The homogeneous facet inequalities through the ray give $y\in K'$ for a proper polyhedral cone of dimension $D-1$. It has full dimension by projection of interior points and is pointed since the common kernel of the active facet forms is just the ray's line. Otherwise a small perturbation of a point on the ray in both directions within that kernel would contradict extremality. All other inequalities take the form $\tau\ge l_j(y)$ for linear functionals $l_j$. Such inequalities exist by pointedness.

Replace $\tau$ by $\tau/R$ for $R\to\infty$. The conditions become $\tau\ge l_j(y)/R$ in the new coordinates, tending to the product of a ray and $K'$. At any fixed endpoint $(1,b)$ with $b$ interior to $K'$, all intervals stay bounded because $y$ lies between zero and $b$, and the lower and upper bounds on $\tau$ are uniform there. Indicator convergence away from null boundaries gives convergence of the volumes and chain probabilities. In a product with a ray the $k$ sampled scalar coordinates must give the same ranking as in the other factor, introducing a factor $1/k!$. Since the linear transformation leaves the original supremum unchanged, induction from a single ray proves (6).

Every update of a polytope gives another polytope, since the lower and upper fiber endpoints are piecewise affine with finitely many pieces. For $D\ge3$ the orthant value in (6) is strictly above the Lorentz optimum by Section 5 applied to a simplex. Thus **a sequence can improve the join yield and converge to an ellipsoid while its unrestricted worst-case cost stays bounded away from optimum at every finite step**. In four dimensions the pair cost stays at least $1/8$ despite the limiting body's value $1/10$. Any claim of a monotone descent to the full optimum in this update class fails. This does not decide the existence of other small deformations that lower the unrestricted supremum.

## 7. A way to restore convergence of the full supremum

A vanishing amount of angular averaging suffices if applied to the output of the iteration. This is a separate regularized readout, not an assertion of stepwise monotonicity. In fixed affine coordinates in which the limiting ellipsoid is the unit ball, suppose the support functions of bodies $E_n$ converge to one in $C^2$ on the unit sphere. We first show that the window probabilities converge uniformly even for arbitrarily small volumes.

Write $h$ for one support function. The operator $\nabla_S^2 h+h I$ on tangent spaces lies between $(1-\epsilon)I$ and $(1+\epsilon)I$ with $\epsilon\to0$. At a supporting point $p=h(u)u+\nabla_S h(u)$ of unit normal $u$, there are tangent inner and outer balls of radii $R_\pm=1\pm\epsilon$, with centers $p-R_\pm u$. Indeed along any unit-speed great circle $v(t)$ from $u$ the function $H(t)=h(v(t))-p\cdot v(t)$ has zero initial value and derivative. It satisfies $R_-\le H''+H\le R_+$. The integral kernel $\sin(t-s)$ is nonnegative for $0\le s\le t\le\pi$. Thus $H(t)$ lies between $R_\pm(1-\cos t)$, exactly the ball support comparisons.

For an interior point $z$ of $E_n$, take a nearest boundary point $p$ and write $z=p-\delta u$. Such a normal exists by the supporting plane at contact with the inscribed ball centered at $z$. Since $E_n$ lies in a ball of radius $1+o(1)$, $\delta\le1+o(1)$ and $z$ lies inside the inner tangent ball for large $n$. At endpoint $(1,z)$ the order interval volumes for the two ball cones are
$$
V_\pm=c_D R_\pm^d
\left(\frac{2\delta}{R_\pm}-\frac{\delta^2}{R_\pm^2}\right)^{D/2},
$$
by affine scaling of the unit ball cone and its Lorentz volume formula. Their ratio is $1+O_D(\epsilon)$ uniformly even as $\delta$ tends to zero, by canceling the common power of $\delta$. Containment bounds the unnormalized $k$-chain integral and the $k$th power of volume separately. Consequently $P_k(1,z)/P_k^L(D)$ lies between $(V_-/V_+)^k$ and $(V_+/V_-)^k$ uniformly. This proves the assertion.

To obtain such a sequence from Theorem 3, normalize *each* iterate by its own centroid and covariance so the target is the unit ball. Write $\delta_n=\|h_n-1\|_\infty$. Average the support function over smooth probability densities on the rotation group supported within angular distance $\sigma_n$ of the identity, obtained by rescaling a fixed smooth local bump in rotation coordinates. The average is a support function since the homogeneous extension is sublinear. Differentiating the averaging kernel by invariance of Haar measure gives a $C^2$ distance to one at most $C_d\delta_n/\sigma_n^2$. Indeed first and second derivatives of a rescaled kernel have integral norms of order $\sigma_n^{-1}$ and $\sigma_n^{-2}$ in a fixed smooth chart, and rotation derivatives span the tangent directions on the sphere. Taking $\sigma_n=\delta_n^{1/3}$ for small positive $\delta_n$ gives the desired convergence. Exact balls need no averaging. The change from the original normalized bodies also tends to zero in Hausdorff distance. This additional resolution rule controls the sharply pointed windows missed by the unregularized dynamics.

## 8. An exact four-dimensional example

Take the tetrahedron $1\ge x_1\ge x_2\ge x_3\ge0$. The first four directions in (4) are edge directions of this simplex and give no change. Use $\lambda>1$ for the fifth. Put $p=(\lambda-1)/\lambda$ and $q=1/\lambda$. After the update with retained fraction $a$, the accepted serialization probability for two inputs is exactly
$$
A_2(a)=\frac{1}{8+2pq(1-a^2)},\qquad
\frac{J_2(a)}{J_2(1)}=1+\frac{pq}{4}(1-a^2). \tag{7}
$$
Here $a=1$ labels the initial shape. At $\lambda=1729/1000$, the full update $a=0$ raises yield by $6.09646\%$ and lowers conditional serialization from $12.5\%$ to $11.78173\%$. By (6) the worst-window probability still cannot be below $12.5\%$.

**Calculation.** Use homogeneous coordinates for the tetrahedral cone. To avoid ambiguity write $(t,x_1,x_2,x_3)$ here for a cone point with $t\ge x_1\ge x_2\ge x_3\ge0$. Set
$$
(\xi_0,\xi_1,\xi_2,\xi_3)=(t-x_1,x_1-x_2,x_2-x_3,x_3).
$$
Along the fifth direction these change proportionally to $(-\lambda,\lambda-1,0,1)$. At fixed $t$ let $W=\xi_0/\lambda$, $U=W+\xi_1/(\lambda-1)$, $V=W+\xi_3$. The admissible interval is $0\le W\le\min(U,V)$ with $t=(\lambda-1)U+V+\xi_2$. Drop the affine predictor contribution by an affine shear, then double the fiber coordinate. The cone becomes a product of the ray $\xi_2\ge0$ and
$$
u,v\ge g(w),\quad
g(w)=\begin{cases}
w/(1+a), & w\ge0,\\
-w/(1-a), & w<0.
\end{cases}
$$
Here $u=U$, $v=V$, and $w$ is the doubled updated coordinate after shear. The exponential weight on this factor may use $pu+qv$, by dividing the original linear budget by $\lambda$. Work with $a<1$ and take the continuous limit for $a=1$.

For a cone with positive linear budget $l$, put $\phi=\int_K e^{-l(X)}dX$ and $L_2=\int_K e^{-l(X)}V(X)^2dX$, with $V(X)$ again denoting order interval volume. The notation $\xi_i$ above is independent of this $V(X)$. The ratio $L_2/\phi^3$ multiplies under direct products with additive budget by Fubini. A single ray contributes two. Radial integration gives $\phi=D!|C|$ and $L_2=(3D)!|C|^3 J_2$, so (1) gives $A_2=2\phi^3/L_2$.

In the three-dimensional factor put $z=g(w)$, $x=u-z$, $y=v-z$ and $l_\pm=1\pm a$ on the two signs of $w$. The Jacobian is $l_\pm$, the density is proportional to $e^{-px-qy-z}$, and $\phi=2/(pq)$. Direct slicing of the order interval gives
$$
V(X)=l_\pm zxy+(1-a^2)P(x,y),\qquad
P(x,y)=\int_0^{\min(x,y)}(x-r)(y-r)\,dr.
$$
Indeed an intermediate coordinate $w'$ between zero and $w$ uses $g(w')+g(w-w')=z$. Off this segment the excess increases at slope $2/(1-a^2)$ with distance on each side. Integrating the squared expression in $z$ and adding the two signs gives twice the integral against $e^{-px-qy}dx\,dy$ of
$$
2(1+3a^2)x^2y^2+2(1-a^4)xyP+(1-a^2)^2P^2.
$$
On $x\le y$ write $y=x+b$, giving $P=x^3/3+x^2b/2$. Before the outer factor of two, integrating each monomial $x^i b^j$ contributes $i!j!/q^{j+1}$. The resulting half-plane integral is
$$
8\big(2q^2(13-a^2)+q(13-a^2)+4\big)/q^3 .
$$
The other half-plane exchanges $p$ and $q$. Dividing their doubled sum by $\phi^3$ gives $8+2pq(1-a^2)$. Restoring the ray proves (7). The companion script checks the integral by independent Gaussian quadrature and the interval formula by three-dimensional half-space intersection.

## 9. Status and scope

The directional rule uses full conditional information about *allowed increments* at fixed budget. It is local in deformation size and acts along one direction at a time. Its predictor uses whole-section moments. The index of iteration is a mathematical relaxation parameter. Equating that index to physical time would assume part of what is at issue. Neither the cap budget, uniform proposals nor adjustment of admissible dependencies is forced by general laws of computation. The result identifies a sufficient, independently stated mechanism and an exact obstruction to a stronger conclusion about its transient behavior.

The proof uses established ideas about parallel chord movement, symmetrization, reflection groups and interval rearrangements. The proposed contributions include the strict join-yield test, its finite direction count and the connection between a bias-removal dynamic and order statistics. Independent verification and a priority search remain necessary.

[1] C. Saroglou, [Characterizations of extremals for some functionals on convex bodies](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E4A1908B28E5B5FA2616CC5B533C8FE7/S0008414X00005794a.pdf/characterizations-of-extremals-for-some-functionals-on-convex-bodies.pdf), Canadian Journal of Mathematics 62 (2010), pp. 1404–1418, for parallel chord movements.

[2] A. Burchard, [A short course on rearrangement inequalities](https://www.math.toronto.edu/almut/rearrange.pdf), especially the slicing argument and sliding intervals in Section 4.

[3] A. Burchard and M. Fortier, [Random polarizations](https://arxiv.org/abs/1104.4103), for background on convergence of symmetrization and finite direction families with a prescribed Euclidean metric.
