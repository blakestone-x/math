# From circuit sampling to a curved chain clock

**Claim and scope.** A probability law for qubit filters can generate a curved time-separation function by counting longest chains of possible extensions. The metric derived below is conformally flat. An explicit feedback sampler produces all possible finite order distributions in the conformally flat Einstein family on the full filter window. The Einstein condition is a selection rule in this construction. No dynamical explanation of that rule, matter content, or physical identification of the order is assumed proved.

## 1. Variable density and the longest-chain limit

Use the convention $q(x)=x_0^2-|\mathbf x|^2$, $\eta=-q$ in dimension $D\ge2$. Write $a<b$ for $b_0-a_0>|\mathbf b-\mathbf a|$. A future causal path allows weak inequality for its increments. Let $\rho$ be a probability density in affine coordinates on an open region. Fix any compact closed subdiamond $J$ inside the region and assume that $\rho$ is continuous and positive. Let $H_n(a,b)$ count the maximum number of sampled points of a strict chain in the open interval $(a,b)$, for the initial $n$ members of an independent sequence. Write
$$
\mathcal T(a,b)=\sup_\gamma\int_\gamma \rho(x)^{1/D}\sqrt{q(dx)} ,
$$
where paths run causally from $a$ to $b$. Use zero if there is no path. The integral is defined by using $x_0$ as parameter, so the spatial path is 1-Lipschitz and differentiable almost everywhere. Assign zero to a constant path.

**Theorem.** There is a constant $c_D>0$ independent of $\rho$ such that almost surely
$$
\sup_{a,b\in J}\left|n^{-1/D}H_n(a,b)-c_D\mathcal T(a,b)\right|\longrightarrow0.
$$
This also applies to the entire closed sampling diamond if $\rho$ is continuous and positive up to its boundary and zero outside, taking the inside boundary values. Counting links with marked endpoints changes the count by at most one. The time separation is precisely that of $g=\rho^{2/D}\eta$. If the input law is specified up to normalization, normalizing its density multiplies all durations by a common constant.

**Homogeneous input.** For a Poisson process of intensity $s$ in the full affine space, normalized height $s^{-1/D}H_s$ tends uniformly for endpoints in a compact set to $c_D\sqrt{q(b-a)}$ on strict intervals and zero elsewhere. The constant is for unit affine volume density. Here are details to keep the use of this fact explicit [1,2].

For unit intensity let $G(t)$ be expected open-chain height between $0$ and $te$ for $e=(1,0,\ldots,0)$. Concatenation gives superadditivity. For a linear upper bound, transform to $D$ independent increasing functionals such as $x_0$ and $x_0+x_j/2$ for $1\le j<D$. The image interval lies inside a box with expected count $Ct^D$. The expected number of increasing sets of $m$ points in the box is $(Ct^D)^m/(m!)^D$, by sorting the first coordinate. For $m\ge 2\exp(1) C^{1/D}t$ this bounds the height tail by $2^{-Dm}$. Summation bounds $G(t)$ by $O(1+t)$. Superadditivity on integers, positivity of $G(1)$ and monotonicity give $G(t)/t\to c_D\in(0,\infty)$. Scaling by $s^{1/D}$ and applying a determinant-one forward Lorentz transformation gives the required mean asymptotic for every fixed interval.

For a fixed interval approximate the Poisson sample with mean $\mu$ by $N$ independent slots occupied with probability $\mu/N$, each occupied point uniform. Deleting one slot reduces height by at most one, and only slots on a chosen maximizing chain can matter. The sum of squared deletion losses is bounded by height. Tensorization of variance over independent slots gives $\operatorname{Var}(H)\le\mathbb EH$, since conditional variance is no larger than the squared error using the deletion estimate averaged over the omitted slot. Occupied counts have uniformly bounded fourth moments at fixed $\mu$, and conditional points are uniform, so the variance bound passes to the Poisson limit.

Couple intensities by an independent mark coordinate on the positive half-line. For fixed endpoints, Chebyshev's inequality now gives summable deviation probabilities on each geometric sequence $s=(1+1/k)^j$ for positive integer $k$ as $j\to\infty$. Interpolate using monotonicity then let $k\to\infty$. Intersect the probability-one events for rational endpoints. Every point of a compact set can be approximated by a member of a finite rational net and bracketed by shifting that member forward and backward by a small rational multiple of $e$. Taking the inner and outer bracket intervals and using uniform continuity of the limit, extended by zero outside the forward cone, proves compact-uniform convergence. Restriction to a diamond does not affect counts in its subintervals.

**Variable intensity.** Use a Poisson process with intensity $dx\,dt\,du$ on the region times two nonnegative mark coordinates, retaining $t\le s$ and $u\le\rho(x)$. For any positive rational $r$ use the same process with $u\le r$ instead. On one event of probability one the homogeneous convergence above holds simultaneously for all these rational thresholds on subintervals of $J$.

Put $\omega=\rho^{1/D}$ and fix $\epsilon>0$. For any sufficiently small time width $\delta>0$, the oscillation of $\omega$ on every subdiamond of width at most $\delta$ is at most $\epsilon$ by uniform continuity, since its Euclidean diameter is at most $2\delta$. Choose a finite list of positive rational thresholds with $D$th roots forming lower and upper approximations within $\epsilon$ to every value of $\omega$ on $J$. Bracket the minimum and maximum on each such small interval by these roots. Simultaneous comparison with the homogeneous samples gives for every strict such pair
$$
c_D(\max_{[a,b]}\omega-2\epsilon)\sqrt{q(b-a)}-o_s(1)
\ \le\ s^{-1/D}H_s(a,b)\ \le\
c_D(\min_{[a,b]}\omega+2\epsilon)\sqrt{q(b-a)}+o_s(1).
$$
The errors tend to zero uniformly at fixed $\epsilon,\delta$. Homogeneous samples used for the comparison can be extended independently outside the region if needed, since the subintervals lie entirely in the region. The maximum and minimum refer to the closed subdiamond. The lower estimate remains valid for null or constant displacements with zero right-hand length.

For the lower bound, split any causal path into at most $M=2+\lceil{\rm width}(J)/\delta\rceil$ consecutive time slabs, clipping the first and last. The sum of heights in the resulting open subdiamonds is a lower bound on the full height by concatenation, even with intervening null pieces. The flat length of each path piece is at most the duration of its chord by concavity of $\sqrt{1-|v|^2}$ in spatial velocity. The chord durations sum to at most the time width of $J$. Thus scaled height is at least the weighted path length times $c_D$, minus $2\epsilon c_D\,{\rm width}(J)+M o_s(1)$. Take the supremum over paths.

For the upper bound, split a maximizing sample chain into the same kind of slabs. Each nonempty block contains at most two endpoints plus the open height from its first point to its last. Join these endpoints by straight pieces, joining across blocks and to the prescribed endpoints as well. This gives one causal path inside the full subdiamond. The integral on each within-block chord is at least its flat duration times the minimum of $\omega$ on that subdiamond. Cross-block terms are nonnegative. The upper estimate gives the desired bound with the same error and an extra $2M s^{-1/D}$. Empty intervals have zero count and zero duration. Let $s\to\infty$ then $\epsilon\downarrow0$. This establishes uniform convergence. Finally stop the sample at its $n$th time mark. The retained locations are independent with density $\rho$ and the stopping mark divided by $n$ tends to one almost surely. This proves the theorem.

**Operational consequence.** At an interior point $x$ small intervals in a fixed timelike direction $v$ have
$$
\lim_{\delta\downarrow0}\frac{\mathcal T(x,x+\delta v)}{\delta}
=\rho(x)^{1/D}\sqrt{q(v)}.
$$
Use the straight path for a lower bound and the flat chord bound for an upper bound. Thus density changes clock rates even with exactly the same order cone. The entire family has zero Weyl curvature. Varying only the sampling law cannot produce a generic gravitational field.

## 2. A four-loop circuit sampler

A qubit loss effect is a Hermitian matrix $0<X<I$. Its surviving amplitude $K_X$ has $K_X^\dagger K_X=I-X$. An additional strictly contractive filter $L$ satisfies $K_Y=LK_X$ exactly when $Y-X>0$. Indeed solving for $L$ gives $I-L^\dagger L=(K_X^{-1})^\dagger(Y-X)K_X^{-1}$. Possible composition supplies direction without specifying an elapsed time. In the Pauli basis $X=x_0I+\mathbf x\cdot\sigma$ its determinant is $P=q(x)$. Write $Q=\det(I-X)=q(e-x)$. The available window is $W=(0,e)$ with the order of §1 for $D=4$.

A uniform proposal is obtained by applying a Haar-distributed two-qubit unitary to the input and a fixed auxiliary qubit, then measuring the auxiliary [4]. Assume the same proposed filter can be applied repeatedly to fresh inputs. Send a singlet through two copies. The probabilities of double survival, double loss and mixed outcomes are respectively $Q,P,1-P-Q$. Diagonalize the same qubit effect $X$ on both arms in a common basis. The singlet puts one probe on each eigenlabel, so both loss probabilities multiply. The same applies to $I-X$.

Choose strictly positive numbers $f_0,f_1,f_m$, scaled to have maximum one. Put
$$
F=f_0 Q+f_1 P+f_m(1-P-Q).
$$
Choose $0<\delta<\min f_j$. At each iteration of a loop, immediately pass with probability $\delta$. Otherwise measure a fresh singlet pair and, after outcome type $j$, repeat with probability $(1-f_j)/(1-\delta)$. In all remaining cases fail. The repeat probability is $1-F$. Hence one loop passes with probability $\delta/F$. Run $\ell$ independent loops on the same proposal. Retain it if all pass, otherwise start over with a new uniform proposal. The retained filter density is proportional to $F^{-\ell}$. Each loop uses at most $1/\min f_j$ iterations in expectation, and a proposal is accepted with probability at least $\delta^\ell$. The proposal is an ideal reusable quantum device. Exact random choices are assumed.

**Four-loop characterization in this architecture.** By §1 the calibrated metric is $g=F^{-\ell/2}\eta$ up to overall scale. Let $a=\ell/4$. The reciprocal conformal factor is $F^a$. Along every null vector $k$ the function $F$ has zero second directional derivative because both determinants do. The conformal Ricci identity therefore gives
$$
\operatorname{Ric}_g(k,k)=2a(a-1)\left(\partial_k F/F\right)^2.
$$
If $F$ is nonconstant there exists an interior point and a null direction with nonzero derivative, since the null vectors span. An Einstein metric must have zero Ricci contraction on every such vector. Thus among positive numbers of identical loops only $\ell=4$ can yield an Einstein metric. Conversely at four loops the reciprocal conformal factor is $F$ itself. The calculation in the companion pair theorem gives
$$
K=4(f_m^2-f_0f_1),\qquad
\lambda=\sqrt{f_0f_1}/f_m
$$
for $g=F^{-2}\eta$ in these units. A constant rescaling of the metric changes the magnitude of $K$. Its sign and $\lambda$ are unaffected. Fewer than four loops give a negative null Ricci contraction somewhere and more than four give a positive one somewhere. The number four is specific to this sampler and to the effect-space dimension. Grouping several trials into one larger operation could change the number called a loop.

Every $\lambda>0$ occurs by choosing $f_0=f_1=\lambda$, $f_m=1$ and then rescaling the triple if necessary. By the pair theorem this realizes every finite-order distribution in the four-dimensional Einstein family on the full window. This is a statement about the order law. A preferred physical density in fixed laboratory coordinates is more information than that law.

**A local operational condition.** In this same window a given positive smooth density has an Einstein chain metric exactly when $\rho^{-1/4}$ is affine on every available rank-one segment. A rank-one positive increment is a future null displacement, so the condition is vanishing Hessian along all null directions. Evaluating a symmetric Hessian on $(1,\mathbf n)$ and $(1,-\mathbf n)$ for all unit vectors forces the mixed time-space terms to vanish and the spatial block to be a scalar multiple of the identity with the opposite sign to the time component. Hence that Hessian is proportional to $\eta$, precisely the trace-free Ricci criterion in the pair theorem. The local density is measurable in principle through small interval frequencies. This is an additional rule one could test. Quantum theory alone does not require it.

## 3. A restriction on random gate sizes

Alternatively choose the split of the output of a uniformly random isometry from a two-dimensional input into two orthogonal blocks of dimensions $i+2,j+2$, $i,j\ge0$. The first block is the loss branch. The density of its effect is $P^i Q^j/Z_{ij}$ with $Z_{ij}=\int_W P^iQ^j dx$ [4]. This follows by orthonormalizing the columns of a complex Gaussian matrix, with the two row blocks giving independent Wishart matrices. If future operations require a two-dimensional surviving map, the image of its two input columns can be compressed isometrically after specifying the realized map.

**Classification.** Within arbitrary probability mixtures over these block sizes, positive smooth Einstein laws on $W$ are exactly the densities proportional to
$$
(1-bP-cQ)^{-4},\qquad 0\le b,c<1.
$$
Only the uniform density arises from a finite mixture. Every other Einstein density in this class has positive constant curvature in the stated sign convention. Thus the possibility of negative curvature in §2 uses the extra control on mixed outcomes.

**Proof.** The law is invariant under spatial rotations, forcing the vector $h$ of the pair theorem to have vanishing spatial part. Its reciprocal fourth root is therefore proportional to $1-bP-cQ$ for $b,c<1$ by positivity at the two tips. Any such mixture has a series in $P,Q$ with nonnegative coefficients. The feasible $(P,Q)$ include an open rectangle adjacent to $(0,0)$, since the eigenvalue invariants obey $\sqrt P+\sqrt Q<1$ for interior points with distinct eigenvalues, and every positive pair satisfying that inequality occurs. To see the converse, take eigenvalues as roots of $z^2-(1+P-Q)z+P=0$. Positivity and the inequality give both roots in $(0,1)$. A point of convergence within that rectangle gives absolute convergence in a smaller rectangle down to zero. If equality of densities holds only almost everywhere, change to $(P,Q)$ off the scalar axis, where the map has rank two. The resulting analytic identities agree on a smaller rectangle by continuity. The degree-one coefficients force $b,c\ge0$. A nonconstant reciprocal fourth power has infinitely many nonzero coefficients.

Conversely the binomial series has weights proportional to
$$
\frac{(i+j+3)!}{3!\,i!\,j!}\,b^i c^j Z_{ij}.
$$
They are summable by integration since $bP+cQ\le\max(b,c)<1$. The resulting density is the one claimed, and the coefficients determine the mixing probabilities uniquely. In the four-loop parametrization take $f_0=1-c,\ f_1=1-b,\ f_m=1$, giving $K=4(b+c-bc)$ up to scale.

## 4. Evidence and scope

The file curvature_check.py integrates the comparability probability from the original matrix coordinates. For ordered eigenvalues $u>v$ of one effect and $r>s$ of another, the relative direction cosine is uniform on $[-1,1]$ by rotational symmetry. For the latter effect to be larger one needs $r>u$ and $s>v$. If $s>u$ every direction works. If $v<s<u<r$, the determinant difference test is affine in that cosine, with endpoint values $(r-u)(s-v)$ and $(r-v)(s-u)$. The allowed fraction is $(r-u)(s-v)/((r-s)(u-v))$. The radial volumes contribute factors $(u-v)^2$ and $(r-s)^2$. Integrating the two orderings gives a check independent of the hyperbolic-coordinate comparison in the companion proof.

In the canonical family the script also simulates the renewal loop on complex Gaussian QR proposals. It uses 150,000 independent proposals at each parameter and pairs retained points in their original proposal order, discarding an unpaired last point if necessary. The singlet outcomes are sampled from their exact probabilities. The following simulated fractions are shown with one Monte Carlo standard error computed under the predicted fraction.

$$
\begin{array}{r r r r}
\lambda & \text{Quadrature} & \text{Disjoint pairs} & \text{Simulated fraction}\\
0.5 & 0.188450 & 8{,}646 & 0.191649 \pm 0.004206\\
1 & 0.100000 & 61{,}042 & 0.100783 \pm 0.001214\\
2 & 0.042852 & 21{,}997 & 0.042460 \pm 0.001366
\end{array}
$$

The normalized longest-chain clock, sampling law, and finite comparability law describe the same order model. No limiting metric was inserted into the acceptance algorithm. Choosing the qubit algebra, a strict extension order, independent sampling, and the feedback rule supplies substantial structure. In particular the metrics here are locally constant-curvature only in the Einstein subfamily, and no gravitational field equation for matter has been deduced. The interpretation of height as necessary computation additionally requires an intervention or dependency model.

[1] B. Bollobás and G. Brightwell, [Box-spaces and random partial orders](https://doi.org/10.1090/S0002-9947-1991-0986685-9). Homogeneous longest-chain precedent.

[2] E. Bachmat, [book manuscript](https://www.cs.bgu.ac.il/~ebachmat/book-26-11-11.pdf#page=87), Chapter 3, especially Theorems 19 and 24 and discussion of curved domains. The proof here specializes to a fixed flat order with varying volume density.

[3] W. Kühnel and H.-B. Rademacher, [Conformally Einstein product spaces](https://arxiv.org/pdf/1607.03332), §§1–2. See also the proof of the companion pair theorem.

[4] T. Heinosaari, M. A. Jivulescu and I. Nechita, [Random positive operator valued measures](https://arxiv.org/pdf/1902.04751), Theorems 5.9, 5.13 and Corollary 5.14.

The sampling rules and characterizations are research drafts. Publication priority and independent verification remain open.
