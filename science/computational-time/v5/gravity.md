# Measuring all twenty curvature components with eleven ordered landmarks

**Candidate result.** A finite local configuration of 11 timelike ordered events admits a reconstruction of the full four-dimensional Riemann tensor to first order in the probe scale, including its Weyl part. The measurements are 54 of the 55 interval volumes. Alternatively, Section 9 uses only a matrix of elapsed times and in particular applies to limits of computational depths. The locations of the landmarks in spacetime need not be supplied. Unknown positions drop out through an affine projection. The configuration size is minimal for a generic first-order recovery of this kind. With a known Poisson sampling intensity the method gives a local root mean square error of order $\rho^{-1/10}$ on a bounded smoothness class. A conformal perturbation proves the matching minimax power for scalar curvature, even if every random event's coordinate is supplied. A separate observer condition on pair waiting probabilities is equivalent to the Einstein equation with a cosmological constant.

**Scope and precedent.** All results in this note assume a smooth Lorentzian continuum in a small region, its chronological order and sampling proportional to its volume. They show what can be inferred if such a continuum is present. The broad possibility of reconstructing curvature from causal order and counts has precedent. Gibbons and Solodukhin [1] computed the relevant small-diamond volume. Roy, Sinha and Surya [2] developed local chain statistics. Madsen [3] reports full Riemann reconstruction using approximate normal coordinates and parallel transport. The specific claims for review here concern a small finite set of volume measurements, elimination of position errors, statistical rates and observer conditions. No priority claim is made.

## 1. Setup and result

Use signature $(-,+,+,+)$ and the curvature convention in which a round unit sphere has sectional curvature $+1$. In components, $R_{abab}$ is the sectional numerator for the plane of $a,b$, $\mathrm{Ric}_{bd}=g^{ac}R_{abcd}$ and $S=g^{bd}\mathrm{Ric}_{bd}$. Put $\kappa=\pi/24$. Take a timelike chain of landmarks
$$
 p=p_0\ll p_1\ll\cdots\ll p_{10},\qquad
 p_i=\exp_p(hv_i),\qquad v_0=0 .
$$
Here $h$ is a design scale tending to zero. The $v_i$ are unknown. Work in a causally convex normal neighborhood, with the scaled configuration in a compact family of strictly ordered configurations in the tangent Minkowski space. Thus all successive gaps are uniformly timelike in scaled units. Configurations can vary with $h$. Impose the two open rank conditions below with margins bounded away from zero. The data are
$$
 D_{ij}=\frac{1}{h^2}\sqrt{\frac{\mathrm{Vol}(p_i,p_j)}{\kappa}}
 \quad(i<j),\qquad D_{ii}=0,\quad D_{ji}=D_{ij}.
$$
The volume refers to the open chronological interval. The pair $(9,10)$ is optional.

**Theorem 1.** From these data alone one can reconstruct the 20 independent components of $R_p$ in a landmark-defined orthonormal frame, up to $O(h)$. A perturbation of size at most $\epsilon$ in every entry of $D$ adds error at most $C\epsilon/h^2$ for sufficiently small $\epsilon$. Constants depend on curvature bounds, the scaled configuration bounds and conditioning. No known geodesic lengths, velocities, common affine chart or parallel transport data are needed. The frame uses the true tangent vectors of the first four nonzero landmarks as specified below. If the configuration varies there is no claim that this frame stays fixed. Contracted invariants have no frame ambiguity.

## 2. A fourth-degree response

In an orthonormal frame write $\eta$ for the tangent metric, $d=v_i-v_j$, and $q(d)=\eta(d,d)$. The needed formula is
$$
 D_{ij}=-q(d)+h^2 K_R(v_i,v_j)+O(h^3),
$$
$$
 K_R(v_i,v_j)=\tfrac13 R(v_i,v_j,v_i,v_j)
 -\tfrac1{360}q(d)\{S q(d)+6\mathrm{Ric}(d,d)\}.              \tag{1}
$$
This is linear in the tensor. The intrinsic volume correction alone would only see the Ricci tensor. The squared distance between different radial geodesics contributes the missing sectional information.

Here are details of the expansion and its uniformity. In radial normal coordinates the metric on tangent vectors $a,b$ is $\eta(a,b)-R(a,x,b,x)/3+O(|x|^3)|a||b|$. This follows by solving the radial Jacobi equation in a parallel frame once by integration, giving a first correction $-R(a,x)x/6$ to each coordinate vector with the indicated sectional convention. The remainder is uniform with bounded curvature and first derivative, in a controlled local frame. For two points of coordinate norm $O(h)$ the affine-parameter geodesic between them differs in velocity from its coordinate chord by $O(h)|\Delta x|^2$, since the Christoffel symbols are $O(h)$ and the connecting velocity is $O(|\Delta x|)$. The linear correction to the flat chord energy integrates to zero by its fixed endpoints. Along the chord $R(\Delta x,x,\Delta x,x)$ is constant by antisymmetry. Thus the signed squared geodesic distance is
$$
 q(\Delta x)-\tfrac13 R(x_i,x_j,x_i,x_j)+O(h^3)|\Delta x|^2.
$$
Negate for squared timelike length. This is the usual normal coordinate distance expansion, cf. [4].

For a small timelike interval of length $\tau$ write $u$ for its central unit tangent. The volume formula [1, equation (36)] is
$$
 V=\kappa\tau^4
 \left(1+\tau^2\left[\frac{\mathrm{Ric}(u,u)}{30}-\frac{S}{180}\right]
 +O(\tau^3)\right).                                        \tag{2}
$$
One check uses midpoint normal coordinates with tips $\pm t u$, $t=\tau/2$. At coordinate time $s$ the null radius in a unit spatial direction $n$ is
$(t-|s|)(1+t^2 R(n,u,n,u)/6+O(t^3))$.
Indeed the squared-distance estimate from each tip gives the factor multiplying the corresponding flat cone radius, and taking the smaller gives the displayed formula. The remainder proportional to $|\Delta x|^2$ controls the relative radius even near a tip. Angular averaging of the cubed radius contributes $t^2\mathrm{Ric}(u,u)/6$. The normal volume density is $1-\mathrm{Ric}(x,x)/6+O(t^3)$. In the flat diamond the time second moment is $t^2/15$ and each spatial second moment is $2t^2/15$, from slicing by balls of radius $t-|s|$. Combining the two contributions yields (2). Transporting the curvature back to $p$ changes it by $O(h)$, and in the same frame the unit tangent is $\pm d/\sqrt{-q(d)}+O(h)$ by the chord estimate. Taking the square root of (2) now gives (1).

## 3. Recovering the tensor while canceling position errors

**First rank condition.** $v_1,\ldots,v_4$ are independent. The frame is obtained by Lorentzian Gram–Schmidt in this order, with a future timelike first vector, followed by ordinary Euclidean Gram–Schmidt in its positive orthogonal complement.

Form a Gram estimate
$$
 G_{ij}=(D_{ij}-D_{0i}-D_{0j})/2,\qquad 1\le i,j\le10.
$$
Use just its first four columns. Realize the leading four-by-four block as the exact Gram matrix of $y_1,\ldots,y_4$ in the above triangular frame. This is smooth locally. It uses a square root of the negative first norm and a positive-definite Cholesky factor on the spatial complement. Put $y_0=0$ and solve $\eta(y_i,y_a)=G_{ia}$, $1\le a\le4$, for every other $i$. By (1) and the first rank margin,
$$
                      y_i=v_i+O(h^2+\epsilon).
$$
Let $W(y)$ be the $11$-by-$6$ matrix whose columns are the affine dependencies of the realized configuration with rows 5 through 10 equal to the identity. More explicitly each column has sum zero and $\sum_i W_{ij} y_i=0$. The first five rows solve an invertible system. The columns are indexed 5 through 10 and depend smoothly on $y$.

Apply $W^T(\cdot)W$ to the distance data. For the flat squared distances $D^0_{ij}=-q(v_i-v_j)$ this gives exactly
$$
        W^T D^0 W=2\big(W^T(v-y)\big)\eta\big(W^T(v-y)\big)^T ,
$$
where coordinates occupy rows. Both pure norm terms vanish since the columns sum to zero. All first-order position errors therefore disappear. Let $\mathrm{ut}$ take the upper triangle, including the diagonal, of a symmetric six-by-six matrix. If the volume for $(9,10)$ is omitted, drop the corresponding upper-triangle entry. It is the only affected entry because of the bottom identity block. Set
$$
 Z=\mathrm{ut}(W^TDW),\qquad
 L_y R=\mathrm{ut}\left(W^T[K_R(y_i,y_j)]_{ij}W\right).
$$
The preceding identity, smoothness of the polynomial in (1), and bounded weights give
$$
                       Z=h^2 L_y R_p+O(h^3+\epsilon).          \tag{3}
$$
The calculation holds for any smoothly chosen basis of affine dependencies when all entries are retained.

**Second rank condition.** The linear map $L_v$ on the space of algebraic curvature tensors has rank 20. Solve $Z/h^2=L_y R$ by least squares, or directly if one pair was omitted. The inverse on the image is uniformly bounded under the stated margins. This proves Theorem 1.

## 4. Exact rank certificate and a minimality statement

Take $v_i$ with time coordinate $10i$. For $i=0,\ldots,10$ take the following spatial triples in that order:
$$
\begin{aligned}
 &(0,0,0),\ (-6,0,6),\ (-9,-7,11),\ (-2,-7,16),\\
 &(4,-11,10),\ (1,-18,15),\ (8,-14,11),\ (12,-10,17),\\
 &(5,-5,20),\ (-1,-5,14),\ (5,1,11).
\end{aligned}
$$
The minimum successive squared proper time is 12 and the first five affine columns have determinant $-9680$. Use the coordinate bivectors $01,02,03,12,13,23$ in that order, numbered $0,\ldots,5$. A curvature tensor corresponds to a symmetric six-by-six matrix $B$ on these bivectors with $B_{23}=B_{14}-B_{05}$ by the first Bianchi identity, where these last indices are bivector numbers. Use its other 20 upper entries as the lexicographically ordered coordinates. Compute $W$ as above, with columns in increasing order. Delete row $(9,10)$ from the lexicographic upper triangle of the response. In these original coordinates, using $360K_R$ to clear the coefficients of (1), the determinant of the resulting 20-by-20 matrix is
$$
                              599\pmod {1009}.
$$
The script gravity_check.py computes this with exact rational arithmetic. Its verification consists of contracting the six alternating basis matrices in each pair of slots, setting $\mathrm{Ric}_{bd}=\sum_a\eta_{aa}R_{abad}$, applying (1), then multiplying by the rational null-space basis and taking the determinant. The prime does not divide the affine denominator. This proves full rank at the witness and on a dense open set because the determinant is rational in the coordinates and nonzero somewhere. Overall scaling, a Lorentz frame change and choice of basis preserve rank.

**What is minimal.** Consider $n$ affinely spanning unknown landmarks in four dimensions and all their squared intervals. The differential of the flat distances has rank $4n-10$. Indeed subtract a translation so the first point is fixed, and form the Gram matrix of the remaining points. Zero Gram variation on four basis vectors determines an infinitesimal Lorentz transformation. Their inner products with every remaining point force that same transformation on those points. Conversely these ten motions preserve all distances. Hence after allowing unknown order-$h^2$ adjustments in scaled positions, the dimension available for a linear curvature signature is at most
$$
                 \binom n2-(4n-10)=(n-4)(n-5)/2.
$$
For $n\le10$ in this spanning class it is at most 15. A tensor direction in the kernel modulo position changes can be canceled to this order by those changes. Arbitrary algebraic curvature tensors occur locally by inserting their quadratic normal-coordinate terms into the metric near the origin. Small changes preserve the strict comparison pattern. This proves minimality of 11 generic landmarks for first-order identification with all pair volumes and unknown positions. For 11 generic landmarks deleting any one edge still leaves full position rank, using five independent anchors outside the deleted pair and their distances to each point. In particular the 54-volume design is square after eliminating positions. There is no claim of optimality over additional directional information, nonlinear higher-order assumptions or other order statistics.

## 5. Poisson rates and a matching lower bound

Assume an independent Poisson sprinkling of intensity $\rho$ per unit metric volume. Write $m=\rho h^4$. Replace the true volume by $N_{ij}/\rho$, where $N_{ij}$ is the interval count. For the fixed number of entries, the root mean square error in $D$ is $O(m^{-1/2})$. Indeed $\mathbb E(\sqrt N-\sqrt\lambda)^2\le1$ for a Poisson variable of mean $\lambda>0$ by rationalizing the difference. The counts may overlap. For a uniform statement take a controlled class with common compact local chart bounds, bounded metric derivatives through order three and inverses, fixed normal-neighborhood margins, bounded boosts relative to that chart and both rank margins. The normal-coordinate estimates used above follow uniformly from these bounds, by the geodesic and Jacobi equations. Use a bounded fallback when the computed frame or inverse is ill-conditioned and clip fitted components to a common a priori bound. The probability of leaving a fixed small estimation neighborhood is $O(m^{-1})$ by the same second-moment estimate. Thus the root mean square error is
$$
              O\left(h+\frac{1}{\sqrt{\rho}\,h^4}\right).       \tag{4}
$$
Choose $h\asymp\rho^{-1/10}$ to obtain $O(\rho^{-1/10})$. Constants can be large. The asymptotic bound is not a practical density prescription.

**Selecting the nine interior landmarks by order alone.** It suffices to supply $p$ and a nearby future anchor $b=p_{10}$ with proper time comparable to $h$ and bounded boost, leaving the actual duration unknown. Thin the sample independently into two equal-intensity Poisson samples. Use the first for selection. Rescale the witness by its endpoint duration and retain as template all squared intervals divided by the full squared interval. Search ordered nine-tuples between the anchors whose first-sample square-root counts divided by the full square-root count agree with that template to a small fixed tolerance. Reject a zero denominator. Use the second sample at its known half intensity for the reconstruction. No efficiency of the tuple search is asserted.

Here are the uniform selection details. In scaled normal coordinates, use a bounded frame change to put $b$ on the time axis. The unit-duration template can be placed there by a fixed boost followed by scaling. Nine disjoint small neighborhoods of its interior positions preserve the strict gaps and satisfy the template with slack. Each has mean count at least $cm$. The probability one is empty is at most $9e^{-cm}$. For arbitrary causal pairs in the scaled diamond, scaled volumes converge uniformly to flat volumes even near the null cone. In these coordinates the metric differs from the flat one by $O(h^2)$ on a fixed box containing the diamond. Coordinate light speeds are bracketed by $1\pm C h^2$, so each interval lies between the corresponding flat comparison intervals with its own endpoints. Their volumes converge uniformly by continuity, with empty intervals given volume zero. The box may be enlarged by a fixed factor to include the comparison intervals. Local causal convexity and a uniform speed bound confine all relevant curves to the box.

All first-sample interval counts divided by $m$ differ from their scaled means by at most any fixed tolerance with failure probability at most $C(1+m)^2 e^{-c m}$. For fixed endpoints this follows from Poisson tails and mean at most $C m$. For random endpoint pairs, integrate the same bound after inserting one or two points using the Poisson factorial moment identity. Equivalently, condition on the total count and apply the binomial tail bound given the endpoint locations, then sum over pairs. The open intervals exclude their defining endpoints. The anchor counts have means bounded below by $cm$. Together these estimates ensure existence of a fitting tuple with exponentially high probability. Any tuple passing a sufficiently close fit has timelike gaps bounded below and both rank margins by continuity of the flat reconstruction from squared intervals. Selection therefore preserves (4) by independence. In the scalar statement the fitted frame, which can vary between tuples, is immaterial.

**Sharp power for the scalar.** Consider a fixed bounded flat-coordinate observation diamond containing $p=0$, with marked endpoints $0$ and $b=h e_0$ chosen in these coordinates. Let $g_0=\eta$ and
$$
       g_1=e^{2f}\eta,\qquad f(x)=a h^3\phi(x/h),
$$
where $\phi$ is smooth, supported in the Euclidean ball of radius $1/4$, has vanishing value and gradient at zero, and $\Box_\eta\phi(0)\ne0$. One may use a squared spatial coordinate times a smooth cutoff. These are uniformly controlled smooth metrics through three derivatives for a fixed small $a>0$. They have exactly the same causal order, including both anchors. Both satisfy the local design hypotheses. The scalar curvature difference at zero has magnitude $6a h|\Box_\eta\phi(0)|$ by the conformal transformation law. Even if every sprinkled coordinate is revealed, the divergence between the two Poisson laws is
$$
 D_{\rm KL}(P_0\|P_1)=\rho\int(e^{4f}-1-4f)\,dx\le C\rho a^2 h^{10}.
$$
The equality follows by taking the expectation of the Poisson log likelihood ratio. For $h=\rho^{-1/10}$ choose $a$ making the total variation distance at most $1/2$ by Pinsker's inequality. Choosing the nearer of the two scalar values from any estimate gives a test. The sum of the two test errors is at least $1/2$ and a mistake means absolute estimation error at least half the scalar gap. Thus worst-case root mean square error is at least $c\rho^{-1/10}$. This matches (4) for the stated class containing these alternatives. It applies also to full tensor estimation in a norm controlling the scalar contraction. No lower bound for Weyl curvature alone, smoother classes, additional physical rulers or exact volume oracles follows.

## 6. One redundant measurement permits a model check

Use all 55 counts, conditioning on the landmarks chosen independently of the counted sample. Let $m=\rho h^4$ use the actual counting intensity. Index the intervals by $I=(i,j)$, $i<j$. Intersections are themselves intervals $(\max(i,k),\min(j,l))$ when the index range is positive and otherwise empty. Define, for a matrix of squared lengths $D$,
$$
 \Gamma_{IJ}(D)=\frac{D_{I\cap J}^2}{4\kappa D_I D_J},
$$
using zero in the numerator for empty intersections. For $D$ evaluated at true volumes this is the delta-method covariance of the scaled fluctuations $\sqrt m(\widehat D-D)$. Indeed the count covariance is the expected count in the intersection. The derivative of the square root of the normalized count yields the denominator above.

For clarity, define $P_y$ as the linear map on the 55 off-diagonal entries that symmetrizes them with zero diagonal and applies $\mathrm{ut}(W(y)^T(\cdot)W(y))$. Use
$$
       \widehat\Sigma=P_y\Gamma(\widehat D)P_y^T
$$
with $y$ computed from $\widehat D$. The limiting covariance is positive definite. To see this, each interval $I=(i,j)$ contains an open set of points for which $i$ is the last earlier landmark and $j$ the first later one. In the limiting flat diamond between these two points, a point on the equatorial sphere is strictly spacelike to all intermediate landmarks by the strict triangle inequalities in the diamond. Move slightly inside. These 55 disjoint regions have positive volume, and the counts of their unions forming the intervals are related by the invertible inclusion matrix of the subintervals. Compactness gives uniform nondegeneracy. The map $P_y$ has full row rank. A symmetric six-by-six matrix $A$ annihilating its image in the trace pairing would make $WAW^T$ diagonal. It annihilates the all-ones vector, so must vanish, forcing $A=0$.

Let $\mathcal H$ be a fixed linear subspace of algebraic curvature tensors in the orthonormal frame, of dimension $s$. For intrinsic tests use Lorentz-invariant subspaces. With $Z$ from the observed counts form
$$
 Q_{\mathcal H}=m\min_{R\in\mathcal H}
                 (Z-h^2 L_yR)^T\widehat\Sigma^{-1}(Z-h^2 L_yR).
$$

**Theorem 2.** Suppose $\rho h^8\to\infty$ and $\rho h^{10}\to0$. Under $R_p\in\mathcal H$, $Q_{\mathcal H}$ converges in law to $\chi^2_{21-s}$. If the distance of $R_p$ from $\mathcal H$ in the selected frames stays bounded below, the statistic diverges in probability. For example $h=\rho^{-1/9}$ suffices. Using the rate-optimal scale in Section 5 without addressing its bias would invalidate the null approximation.

**Proof.** Along any convergent subsequence of valid scaled configurations, the vector of centered independent region counts divided by $\sqrt m$ tends to a normal vector by the Poisson central limit theorem. The square-root map is smooth at every limiting positive interval mass. The flat-distance projection identity and $y-v=O_{\Pr}(h^2+m^{-1/2})$ give
$$
 \sqrt m(Z-h^2 L_yR_p)=P_v\sqrt m(\widehat D-D)+o_{\Pr}(1).
$$
The deterministic bias contributes $O(\sqrt m h^3)=o(1)$, and the quadratic coordinate errors and changes in the noise weights vanish by the same bounds. The estimated covariance converges to the true limiting covariance. Whitening leaves a standard normal vector projected away from an $s$-dimensional linear space because $L_v$ has full rank. This proves the null statement by compactness, including random independently selected configurations. The alternative residual has a component of order at least $\sqrt m h^2\to\infty$ after whitening, proving consistency. Use bounded fallbacks for singular sample calculations, whose probability tends to zero.

In particular the limiting degrees of freedom are 21 for local flatness, 11 for vanishing Weyl tensor, 10 for $\mathrm{Ric}$ proportional to the metric, and 1 for the unrestricted local tensor model. The last is a consistency diagnostic for this finite list of measurements. Passing it does not establish a continuum embedding.

## 7. A field equation as an observer condition on waiting

There is a simpler observable if only the field equation is at issue. Consider a small interval $I$ of proper duration $\tau$ centered at $p$ along a future unit timelike direction $u$. Let $P(I)$ be the probability that two independent volume-uniform events in the interval are comparable. In an intervention process where two calls require separate batches exactly for comparable sites, this is the two-site waiting probability. The four-dimensional specialization of Roy, Sinha and Surya [2, equation (53)], including the factor of two from either orientation, gives
$$
 10P(I)=1+\tfrac{2}{105}\tau^2
      \left(\tfrac13 S-\mathrm{Ric}(u,u)\right)+O(\tau^3).
$$
For example their unnormalized two-chain coefficients are $-1/210$ for $S$ and $1/21$ for $\mathrm{Ric}(u,u)$. Subtracting twice the corresponding volume coefficients of (2) gives $2/315$ and $-2/105$. Thus the order and volume response
$$
 E_p(u)=\frac{105}{2}\lim_{I\downarrow p}
          \frac{10P(I)-1}{\sqrt{V(I)/\kappa}}
       =\tfrac13 S-\mathrm{Ric}(u,u)                         \tag{5}
$$
is accessible without an independent measurement of proper duration. This limit is taken at each fixed direction before any unbounded boosts are considered. Empirically the pair indicators sharing an endpoint are dependent. The pair fraction for $N$ independent events has variance $O(1/N)$ by counting the overlapping index pairs. Thus a single shrinking interval with known orientation suffices for pointwise consistency when $\rho\tau^8\to\infty$, using the sample count for the volume. No uniform approximation over the entire noncompact boost group is implied.

Let $T$ be a specified symmetric conserved stress tensor on a connected domain and $\lambda$ a fixed coupling. Define $F_p(u)=E_p(u)+\lambda T_p(u,u)$. The following four postulates are equivalent.

1. At each point $F_p$ stays bounded in absolute value over all future unit observers.
2. At each point $F_p$ is stationary with respect to all infinitesimal boosts at four linearly independent future unit observers.
3. At each point $F_p$ is independent of the observer.
4. For one constant $\Lambda$ on the domain,
$$
             \mathrm{Ric}-\tfrac12 Sg+\Lambda g=\lambda T .
$$

**Proof.** Write $B=\mathrm{Ric}-\lambda T$. Boundedness forces $B(k,k)=0$ for every null $k$ by approaching each future null direction with rescaled unit timelike vectors. In an orthonormal frame evaluate $B$ on $(1,\pm n)$ for all unit spatial $n$. Subtraction kills the time-space components and addition forces the spatial block to be scalar with opposite sign to the time component. Thus $B=\phi g$. Alternatively, stationarity at $u$ means $B(u,w)=0$ for every $w$ orthogonal to $u$. Each selected observer is an eigenvector of the self-adjoint operator $g^{-1} B$. Any two timelike directions have nonzero inner product, so their eigenvalues agree. Four independent directions span, giving the same conclusion. Conversely $B=\phi g$ gives observer independence and both other tests. Conservation and the contracted Bianchi identity yield $d(\phi-S/2)=0$, giving the constant $-\Lambda$. This proves the equivalence.

Three independent observers do not suffice for the local linear algebra test. A nonzero rank-one form along their common spacelike normal is stationary at all three. In vacuum the compensated response is simply $E_p(u)$. If the equation holds, its observer-independent value in vacuum is $7\Lambda/3$. Vacuum Weyl curvature can nevertheless be nonzero, which is why the cross-interval measurements of Sections 1–6 carry additional information. The compensation, stress conservation, coupling and boundedness or stationarity postulate are physical inputs. The equivalence does not predict the coupling or force nature to obey a field equation.

## 8. An independent calculation with nonzero Weyl curvature

The companion script gravity_check.py tests the formula on the product of a flat one-time, one-space plane and a round unit two-sphere, with the witness vectors multiplied by $h/100$. The scalar curvature is 2 and, in the product frame, $R_{2323}=1$ with all other independent entries zero. The component $C_{2323}=1/3$ of the Weyl tensor is nonzero. No small-diamond expansion is used to generate these volumes.

For any pair boost in the flat factor to put its displacement at $(T,0)$, and write $d$ for the angular separation in the sphere. A spherical point at distances $r,s$ from the angular ends admits a flat section of area
$$
 Tz-r^2\operatorname{arsinh}(z/r)-s^2\operatorname{arsinh}(z/s),
 \qquad z=\frac{\sqrt{(T^2-(r+s)^2)(T^2-(r-s)^2)}}{2T}.
$$
This follows by integrating $T-\sqrt{x^2+r^2}-\sqrt{x^2+s^2}$ on $[-z,z]$. Put $U=r+s,\ V=r-s$. By the spherical cosine rule, including both reflected points, the spherical area element is
$$
 \frac{\sin r\sin s\,dU\,dV}
 {\sqrt{(\cos d-\cos U)(\cos V-\cos d)}} ,
 \qquad d<U<T,\quad -d<V<d .
$$
The script uses $U^2=d^2+(T^2-d^2)\sin^2\theta$ and $V=d\cos\varphi$ to regularize the integrable endpoint singularities and integrates by Gauss–Legendre quadrature. Using all 55 volumes, relative Frobenius errors in the full tensor in the selected orthonormal frame are about $0.03498,0.008734,0.002183,0.0005454$ at $h=0.7,0.35,0.175,0.0875$ respectively. The last scalar estimate is $2.000232$. This locally symmetric example has unusually small bias. The response condition number with the script's orthonormal dependency basis is about 4,618 at the smallest scale. Substantial sampling noise can erase the signal. Quadrature at two resolutions is a numerical control, not a certified measurement or a proof of practical sample efficiency.

For a second diagnostic the script draws the independent Poisson counts of the 55 disjoint regions in Section 6 under the flat model. Their exact means follow from four-term inclusion-exclusion on interval volumes. At $m=10^{11}$, 1,500 replicates of the flatness statistic had mean 21.32 and variance 44.84. The limiting values are 21 and 42. This high-intensity simulation checks the covariance computation.

## 9. Full curvature from a matrix of computational depths alone

The same eleven-landmark design works if the input is the elapsed time between sites instead of their interval volume. This gives a way to connect a limiting path-length theorem to the full curvature tensor. The proof below uses no counts, coordinate observations or known local velocities.

**Theorem 3.** Replace $D_{ij}$ by $\tau(p_i,p_j)^2/h^2$, where $\tau$ is Lorentzian time separation. The same witness and the same omission of $(9,10)$ work. The tensor error is
$$
             O\left(h+\frac{\max_{i<j}|\widehat\tau_{ij}^2-\tau_{ij}^2|}{h^4}\right) .
$$
In particular, squared-time errors $o(h^4)$ suffice for consistency on conditioning sets for this response. A common unknown positive multiplier $c$ on all times changes the target to the curvature of $c^2g$. In orthonormal frames the reported curvature components are then divided by $c^2$.

**Proof.** In (1) simply replace the response by
$$
                    K_R^{\rm clock}(v_i,v_j)=\tfrac13R(v_i,v_j,v_i,v_j).
$$
This follows from the signed distance expansion alone. All of Section 3 applies with this response. For the exact-integer witness of Section 4 and the same coordinate and minor conventions, the determinant using $3K_R^{\rm clock}$ is $878$ modulo $1009$. The proof of the rate follows by substituting the normalized squared-time error into (3). The script independently tests this variant on the product geometry of Section 8 using the exact pairwise times $\sqrt{T^2-d^2}$. The full-tensor relative error at $h=0.0875$ was about $0.0000649$, with a condition number of about 38,300. This last figure is a warning about sensitivity to measurement errors.

**Corollary for marked sequences.** Suppose for each fixed $h$ one is given eleven marked sequences of graph vertices converging to the specified landmarks, and their calibrated directed path lengths tend to the corresponding time separations. For fixed $h$ the fit converges by continuity at the limiting data. Letting $h$ decrease after that limit gives the curvature components up to the stated choice of frame. The weaker requirement of convergence without a rate cannot by itself justify a prescribed simultaneous choice $h=h(n)$ as a function of sample size.

### Reducing the external markers to five fixed events

A stronger conclusion is possible for an entire labelled depth matrix. Suppose a nested sequence of finite vertex sets becomes dense in a compact causally convex normal diamond with continuous time separation. Assume the calibrated directed path length matrix $\widehat\tau_n$ approximates $\tau$ uniformly on all pairs of current vertices, with zero target time when there is no timelike path. One can equally use nonnested sets whose covering radii tend to zero. Assume the targets below are interior. Mark a base event $p$ and four fixed events $b_a$ in its timelike future, $1\le a\le4$, with independent future unit initial tangents $u_a$ of the geodesics from $p$. Marked sequences converging to these five points also suffice. The labels specify a frame reference, and the $u_a$ themselves are unknown. No common chart need be supplied.

**Theorem 4.** For each sufficiently small $h$ there is an estimator using only the labelled matrix and these five markers whose error in the single fixed orthonormal frame determined by $u_1,\ldots,u_4$ obeys
$$
 \lim_{h\downarrow0}\ \limsup_{n\to\infty}
               \|\widehat R_{n,h}-R_p\|=0 .                   \tag{6}
$$
When density and uniform approximation hold almost surely, the conclusion holds on the same event. The estimator can be computationally expensive. It is a statement of identifiability.

**Step 1. Locate short reference segments.** Fix $h<\min_a\tau(p,b_a)$ and select a vertex $q_a$ minimizing
$$
 |\widehat\tau_n(p,q_a)-h|+
 |\widehat\tau_n(q_a,b_a)-(\widehat\tau_n(p,b_a)-h)|.
$$
Use any fixed tie rule and write marked labels as their target names. The minimum tends to zero by density. By compactness, every limiting minimizer realizes equality in the reverse triangle inequality with both times positive. It belongs to the unique maximizing geodesic, since otherwise the concatenation would either have a timelike corner or give a second maximizer. Hence the selected point tends to $\exp_p(h u_a)$. In particular the first marker $q_1$ gives a controlled local future anchor. This prevents arbitrarily large boosts at small measured time.

**Step 2. Select a local configuration.** Put $p_0=p$, $p_{10}=q_1$. Rescale the squared-time witness of Section 4 to unit endpoint duration. Among ordered choices of nine further distinct vertices minimize the maximum discrepancy of $\widehat\tau_n(p_i,p_j)^2/h^2$ for $i<j$ from the corresponding witness entries. A candidate with limiting discrepancy $O(h^2)$ exists. Place the rescaled witness in the tangent space with endpoint $u_1$ by a boost, exponentiate its $h$-multiple, and use the expansion in Theorem 3 and density. For fixed small $h$, every subsequential limiting minimizer therefore has all consecutive separations positive. It lies inside the actual local diamond, whose coordinates are $O(h)$ by bounded coordinate speeds. The scaled tangent configurations have bounded boosts, strict gaps and both required rank margins. Indeed the flat squared-time matrices differ from the template by $O(h^2)$ by the chord estimate in Section 2, and the triangular realization and both rank tests are continuous there. Apply Theorem 3 to the measured matrix. Along every such subsequence this gives error $O(h)$ in the *local* landmark frame. The frame can vary between subsequences.

**Step 3. Align the frames.** Use the finite differences
$$
 B_a(x)=\frac{\widehat\tau_n(x,b_a)-\widehat\tau_n(p,b_a)}{h}.
$$
In a subsequential continuum limit at fixed $h$, the first variation of timelike length gives
$$
 B_a(\exp_p(hv))=g_p(u_a,v)+O(h)
$$
for all bounded $v$. The sign follows from moving the initial endpoint. The uniform quadratic Taylor remainder uses smoothness of the distance to each fixed timelike reference near $p$. Taking $x=q_b$ estimates the Gram matrix of the $u_a$ to $O(h)$. Symmetrize, use the same triangular orthonormalization as in Section 3, and solve against $B_a(p_i)$ to obtain the four independent local vectors $v_1,\ldots,v_4$ in that fixed reference frame to $O(h)$. Orthonormalize these four vectors to estimate the local frame relative to the reference frame. Transform the already fitted tensor by that change of frame. All operations have bounded derivatives on the conditioning sets. These $O(h)$ direction estimates are used only for final alignment. Using them inside the projection that cancels position errors would generally destroy the curvature signal. Every subsequential limit now differs from the fixed tensor by $O(h)$ with a common constant, proving (6).

The uniform path theorem and density assumption do substantial work. A single path length, one unlabeled distribution of heights, or pointwise convergence on a fixed list without further markers does not supply the full data of Theorem 4. This construction recovers curvature of the metric actually measured by the path limit. An unknown spatially varying clock bias can change that metric.

## Sources

[1] G. W. Gibbons and S. N. Solodukhin, [The Geometry of Small Causal Diamonds](https://arxiv.org/pdf/hep-th/0703098), equation (36).

[2] M. Roy, D. Sinha and S. Surya, [The Discrete Geometry of a Small Causal Diamond](https://arxiv.org/pdf/1212.0631), equations (27) and (53).

[3] N. Madsen, [Reconstruction of the Riemann tensor from causal order and element counts](https://arxiv.org/abs/2610.36695), preprint. The abstract states the earlier reconstruction claim. No comparative rate or priority claim is made here.

[4] L. Brewin, [Riemann Normal Coordinate expansions using Cadabra](https://arxiv.org/abs/0903.2087), on normal coordinate and geodesic expansions. The low-order calculation is supplied in Section 2.
