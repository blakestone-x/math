# From elementary changes to real and complex matrix cones

**Main research theorem.** Suppose an elementary change is recorded by a continuous quadratic rule in a real amplitude. Every nonzero elementary change is indecomposable. A fixed number of independent elementary changes, added together, covers the possible totals with density bounded above and below even as one approaches the edge of the cone and the origin. We classify all such rules. For two contributions the only possibility in dimension at least two is a complex two-component amplitude and the four-dimensional Lorentz cone. The many-contribution result also gives a sharp limitation on this selection mechanism.

This algebraic route begins with no ambient spacetime, metric signature, group of boosts, matrix cone, spacetime dimension, or optimization of a clock. It assumes addition, a real linear amplitude space, a quadratic composition identity, an extremality rule and a strong regularity condition on frequencies. We give all details because the converse classification is the main claim requiring outside scrutiny.

## 1. Operational assumptions

Let $V$ be a real vector space of finite dimension $m$. An amplitude $v\in V$ produces a record $Q(v)$ spanning with the other records a real space $U$ of dimension $D\ge 2$. Assume the following.

1. **Two-input interference.** The map is continuous and
$$
Q(v+w)+Q(v-w)=2Q(v)+2Q(w).
$$
There exists a linear budget $\ell$ on $U$ with $\ell(Q(v))>0$ for $v\ne0$.
2. **Elementary records.** Define $K$ to be the cone of all finite sums of records. Every nonzero $Q(v)$ spans an extreme ray of $K$. This means that any decomposition of such a record into two arbitrary elements of $K$ has both parts on the original ray.
3. **Regular coverage by $n$ contributions.** Fix an integer $n\ge2$. Draw $n$ independent amplitudes with ordinary Lebesgue densities bounded above and bounded away from zero in some neighborhood of zero. Write $Y=\sum_i Q(v_i)$. On a small budget region $\{y\in K:\ell(y)<b\}$, for some $b>0$, assume
$$
c|A|\le \Pr(Y\in A)\le C|A| \tag{1}
$$
for every Borel subset $A$ of that region, with $0<c\le C<\infty$. Vertical bars denote volume in $U$. The constants need not be close and the amplitude densities need not coincide.

Condition (1) says that near zero the number of ways to produce outputs at a given resolution never vanishes or diverges relative to the size of the output cell. A nonsingular density on each compact set in the interior is **insufficient**. In (1) both bounds are uniform down to arbitrarily small cells including those approaching any boundary direction. This is a physical hypothesis to test, not a consequence of independence.

## 2. Classification

**Theorem A.** Up to real linear changes of input and output coordinates, precisely two families satisfy the assumptions.

- **Real.** $n\ge3$, $V=\mathbb R^{n-1}$, $Q(v)=vv^{\mathsf T}$ and $U$ consists of real symmetric matrices of size $n-1$. Hence $m=n-1$ and $D=n(n-1)/2$.
- **Complex.** $n\ge2$, $V=\mathbb C^n$ as a real space, $Q(v)=vv^\dagger$ and $U$ consists of complex Hermitian matrices of size $n$. Hence $m=2n$ and $D=n^2$.

In each case $K$ is the positive semidefinite cone. For $n=2$ only the complex case is available. The linear coordinates
$$
\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix}
$$
identify this cone with $t\ge\sqrt{x^2+y^2+z^2}$. The independent extremal result in the preceding research volume therefore applies. In particular the worst-window probability of requiring two rounds under the one-bit parity rule is the least possible in dimension four, namely $1/10$. No bound on that probability was imposed here.

If a single pulse must be insufficient but the fewest pulses that allow regular coverage are selected over the entire model class, the minimum is two and is attained by precisely the same system. At three pulses both a three-dimensional real cone and a nine-dimensional complex cone occur. Choosing two is substantive.

## 3. Scaling and linear fibers

The parallelogram law implies $Q(v)=B(v,v)$ for a symmetric real bilinear map $B$. Indeed $Q(0)=0$, $Q$ is even and polarization gives $B(v,w)=(Q(v+w)-Q(v-w))/4$. Applying the identity to the two differences gives the midpoint equation in each variable, with value zero at zero. Continuity gives linearity. Use the positive quadratic form $\ell Q$ as squared norm on $V$. Thus $\ell B(v,w)=\langle v,w\rangle$. The normalized base $S=K\cap\{\ell=1\}$ is the convex hull of the compact image of the unit sphere. It has dimension $D-1$, and the cone is closed, pointed and full-dimensional. Every extreme point of $S$ belongs to the image by finite convex decomposition. Conversely each image point is extreme by assumption.

Near zero the total budget is $\sum_i\|v_i\|^2$. Its probability of being below $s$ is comparable to $s^{nm/2}$, by scaling a ball, whereas the volume of output records below $s$ scales as $s^D$. Hence
$$
nm=2D. \tag{2}
$$
We may always shrink $b$ in (1) so all relevant amplitudes are in the region of density bounds. By the upper bound on their joint density and the lower bound in (1), the smooth sum map $V^n\to U$ must have surjective differential somewhere by Sard's theorem. Its differential is surjective on a dense open set, since a nonzero maximal minor is a polynomial. In particular $m\ge2$ since a quadratic in one variable spans at most one dimension.

Let $f$ denote $Q$ restricted to the unit sphere. Write $q$ for its maximum differential rank and $k=m-q$. For an extreme point $p$ let $E_p=\{v: Q(v)=\|v\|^2p\}$. It is a linear subspace. Indeed for two such vectors the parallelogram identity and extremality put their sum and difference in the same fiber. On it $B(v,w)=\langle v,w\rangle p$. If $p,p'$ are different, their subspaces intersect only at zero. The rank satisfies $q\ge1$ since the sphere is connected and the image spans $U$.

We record the regularity facts we need. A generic choice here means a dense open choice of amplitudes, with additional finitely many dense open conditions imposed as specified.

**Lemma 1.** There is a dense open set of unit amplitudes whose **entire** fiber on the sphere has rank $q$. At such $p$, $\dim E_p=k$, and the subspace
$$
T_p=B(v,V)\quad(0\ne v\in E_p)
$$
is independent of $v$ and has dimension $q+1$. For every such $v$ the map $B(v,\cdot)$ is injective on $E_p^\perp$ with image $T_p\cap\ker\ell$. Its kernel on $V$ is $E_p\cap v^\perp$. Some such $p$ is exposed in $S$.

**Proof.** For every nonzero $v\in E_p$, even before any regularity choice, $B(v,w)=0$ implies $w\perp v$ by applying $\ell$. Then $v+w\ne0$ and $Q(v+w)=Q(v)+Q(w)$. Its extremality forces $w\in E_p$. Conversely, $w\in E_p\cap v^\perp$ gives zero by the fiber formula. Hence the rank of the differential on the sphere is $m-\dim E_p$ everywhere over $p$. Maximum rank is open dense by the polynomial minors of $B(v,\cdot)$, whose rank is one more than the spherical rank. The constant rank theorem gives the same tangent image locally along a regular fiber. The sphere of $E_p$ is connected if $k\ge2$, and antipodal lifts give the same image if $k=1$. All assertions about $T_p$ follow. Finally exposed points are dense in extreme points by Straszewicz's theorem. The regular image points form a nonempty relatively open subset of the extreme points, since the image of the lower-rank locus is compact and disjoint from it. $\square$

## 4. The exponent at an exposed ray

Choose a point $p$ as in Lemma 1 that is exposed. Put $E=E_p$, $F=E^\perp$ and $L=T_p\cap\ker\ell$. Choose a supporting linear functional $a$ nonnegative on $K$, with zero set there precisely $\mathbb R_+p$. Then $aQ$ is positive semidefinite with kernel $E$ and positive definite on $F$. Its bilinear form vanishes between $E$ and $V$.

For small $\delta>0$ the cap $S_\delta=\{y\in S:a(y)\le\delta\}$ satisfies
$$
|S_\delta|\asymp\delta^{D-1-q/2}, \tag{3}
$$
using $(D-1)$-volume and two positive constants independent of $\delta$. To prove the upper bound write each generating unit vector as $v+w$ with $v\in E,w\in F$. Then
$$
Q(v+w)-p=2B(v,w)+Q(w)-\|w\|^2p.
$$
The first term lies in the $q$-space $L$ and is $O(\|w\|)$, while the remainder is $O(\|w\|^2)$. For any convex combination with $a$-value at most $\delta$, the weighted average of $\|w\|^2$ is $O(\delta)$. Cauchy–Schwarz bounds the displacement in $L$ by $O(\sqrt\delta)$ and in a complementary space by $O(\delta)$.

For the lower bound fix a unit $v\in E$ and a basis $w_1,\ldots,w_q$ of $F$. The images of the normalized vectors $v+c_0\sqrt\delta\,w_j$ belong to the cap for small fixed $c_0>0$. Their differences from $p$, divided by $\sqrt\delta$, tend to a basis of $L$. Complete it to an affine simplex using $D-1-q$ points $p+c_1\delta(y_i-p)$ with $y_i\in S$ whose displacement classes form a basis modulo $L$. Such points exist since $S$ spans its hyperplane. Taking $c_1$ small puts them in the cap. The determinant has the stated order. This proves (3).

Now look at the radial shell $b/3\le\ell(Y)\le 2b/3$ with $a(Y)\le\delta\ell(Y)$. Its volume is comparable to (3). Its probability in amplitude coordinates is comparable to $\delta^{nq/2}$. Indeed the sum of the squared $F$ components must be $O(\delta)$ and conversely a sufficiently small such ball works with the $E$ components in a fixed slightly narrower shell. This uses only positive density bounds. Comparing exponents by (1) and (2) gives
$$
\frac{nq}{2}=D-1-\frac q2,\qquad q=nk-2,\qquad m=(n+1)k-2. \tag{4}
$$

## 5. Two nonsingular bilinear maps

Call a bilinear map nonsingular when two nonzero arguments always give a nonzero result. Lemma 1 gives a nonsingular map
$$
\mathbb R^k\times\mathbb R^q\longrightarrow\mathbb R^q,\quad
(v,w)\longmapsto B(v,w)\quad(v\in E,\ w\in F). \tag{5}
$$
If $k=1$, equation (4) already gives $m=n-1$ and $D=m(m+1)/2$. Linearizing the quadratic map gives a surjective linear map from real symmetric $m$-by-$m$ matrices onto $U$, hence an isomorphism by dimension. This proves the real alternative.

Assume $k\ge2$. Choose $n$ regular fibers $E_i$ as in Lemma 1 in direct sum with $\sum_i T_i=U$, where $T_i=T_{p_i}$. Here are details justifying the choice. The latter spanning property holds on a nonempty open product of neighborhoods by surjectivity of the sum differential. In these neighborhoods choose regular unit vectors successively. If $W$ is the sum of already chosen fibers, its dimension is at most $(n-1)k\le q$ by (4). Its unit sphere maps into a set of dimension at most $q-1$, which cannot cover a local $q$-dimensional image of regular points. This last statement also follows by projecting onto $q$ local submersion coordinates and using Sard. Avoid that compact image to make the next fiber disjoint from $W$.

Let $v_i\in E_i$ be the chosen unit vector. The map adding the components from $\bigoplus_i T_i$ onto $U$ has kernel of dimension
$$
n(q+1)-D=\binom n2 k. \tag{6}
$$
For each $i<j$, take the space $B(v_i,E_j)\subset T_i\cap T_j$. It has dimension $k$ by Lemma 1. Each of its elements gives a kernel vector by inserting opposite signs in slots $i,j$. These kernel subspaces form a direct sum. In any nontrivial relation take the smallest participating index $i$. Its slot is the image under $B(v_i,\cdot)$ of a sum of vectors in the later $E_j$. Injectivity on this direct sum follows because the kernel lies in $E_i$. This rules out the relation. By (6) the listed relations exhaust the kernel.

Consequently $\dim(T_i\cap T_j)=k$ for every pair. To see it, order the indices with that pair last and repeat the argument. A kernel vector supported just on those two slots has no contribution from an earlier pair, by successive elimination of the smallest index. All $B(E_i,E_j)$ lie in this intersection by Lemma 1, and nonzero arguments give nonzero images. Thus we have a second nonsingular map
$$
\mathbb R^k\times\mathbb R^k\longrightarrow\mathbb R^k. \tag{7}
$$

**Elementary dimension obstruction.** Suppose there is a nonsingular map $\mathbb R^a\times\mathbb R^b\to\mathbb R^b$. If $a\ge2$, $b$ must be even because the determinant of the matrix in the second argument has constant sign on the connected sphere of first arguments. If $a\ge3$, then $4$ divides $b$. After left multiplying by an invertible matrix we have a three-dimensional pencil generated by $I,M,N$ with every nonzero combination invertible. For $M_\theta=M\cos\theta+N\sin\theta$, there are no real eigenvalues. In the complexification take the sum of generalized eigenspaces for eigenvalues with positive imaginary part and its conjugate. Multiplying the former by $i$ and the latter by $-i$ defines a real complex structure $J_\theta$. It varies continuously by the spectral projection formula, integrating the resolvent on a contour separating upper from lower spectra locally. Since $J_\pi=-J_0$, the orientation of the complex basis regarded as a real basis changes by $(-1)^{b/2}$. A continuous path of complex structures cannot change orientation, so $b/2$ is even.

If $k\ge3$, (7) implies $4\mid k$ and (5) implies $4\mid q$. This contradicts $q=nk-2$. Hence $k=2$.

## 6. Coherence of the complex coordinates

We now have $m=2n$, $D=n^2$, and $V=\bigoplus E_i$. Since the outputs span $U$, the lines $\mathbb R p_i$ and the planes $\operatorname{span} B(E_i,E_j)$ together span it. Their dimensions add to $n^2$, so this sum is direct as well. In these coordinates a record has diagonal entries $\|z_i\|^2$ for $z_i\in E_i$ and one cross entry $B(z_i,z_j)$ in each plane, absorbing factors of two in the output coordinates.

Fix $i,j$. For fixed unit $v\in E_i$, varying $w$ on the unit circle of $E_j$ gives a centered ellipse in the cross plane at fixed diagonal entries one and all other entries zero. Its entire disk belongs to $K$ in this slice. Every point on each such ellipse is extreme in the slice, since an extreme ray intersects that fixed-diagonal slice at a single point. Two centered ellipses with this property must coincide, by comparing their radial distances in each direction. A linear change in the cross plane therefore gives
$$
|B(v,w)|=\|v\|\,\|w\|\quad(v\in E_i,w\in E_j).
$$
Fix orthonormal coordinates on all the $E_i$ and identify each with $\mathbb C$. For a given pair, use an output isometry to send $B(1,w)$ to $w$. Then $B(i,w)$ is an orthogonal map with $\langle B(i,w),w\rangle=0$ for all $w$, hence is multiplication by $i$ or $-i$. Up to conjugating the output coordinate, each cross entry is $z_i z_j$ or $z_i\overline z_j$.

Take a regular vector with all components nonzero. Its full quadratic differential has one-dimensional kernel. The diagonal conditions imply that a nonzero kernel vector is of the form $\dot z_i=i\theta_i z_i$ for real $\theta_i$. The cross conditions say $\theta_i=\theta_j$ on a conjugated product and $\theta_i=-\theta_j$ on an ordinary product. Thus all absolute values are a common nonzero number. Conjugating each input with negative sign, and individual output coordinates as needed, leaves only $z_i\overline z_j$ entries. This is exactly the complex family.

## 7. Converse and checks

Both listed rules obey the parallelogram identity and their rank-one nonzero outputs span extreme rays. This last fact follows by restricting positive summands to the orthogonal complement of the defining vector. The trace is a budget. To verify coverage, let $r$ denote the size of the matrices. The pushforward of Lebesgue measure on the $n$ amplitudes under summation has Laplace transform at a positive definite test matrix $H$ proportional to $\det(H)^{-n/2}$ in the real case and $\det(H)^{-n}$ in the complex case by Gaussian integration.

Lebesgue measure on the positive cone has corresponding transform proportional to $\det(H)^{-(r+1)/2}$ or $\det(H)^{-r}$. Indeed substitute $X=H^{-1/2}ZH^{-1/2}$, diagonalize $H$, and multiply the diagonal and off-diagonal Jacobians with one or two real coordinates per off-diagonal entry. The transforms agree up to a constant because $n=r+1$ or $n=r$. Uniqueness follows by exponential tilting to finite measures and the ordinary uniqueness of moment generating functions on an open neighborhood. Thus the pushforward is a constant multiple of volume. Multiplying by independent amplitude densities bounded between positive constants near the origin preserves (1) after shrinking the budget. $\square$

**Why a regularity test matters.** On real two-component amplitudes, two rank-one additions fill the real positive cone but their density diverges near singular matrices. One extra pulse makes the density regular. Conversely, in a four-dimensional positive orthant let $Q(v)_i=v_i^2$. Two additions have constant output density under Lebesgue input, by planar polar coordinates in each coordinate pair. Generic outputs of one amplitude are decomposable there. Thus regular coverage alone cannot select Lorentz geometry. Even belonging to the boundary is weaker than being on an extreme ray, as the real rank-two example of waves.md shows.

**A version with no named cone.** A measured system could in principle test the interference identity, positivity of a budget, indecomposability in its generated set of outputs and coverage by two pulses. These rules fix both the least possible worst-window serialization probability of the previous paper and the complex two-component realization. They do not force nature to use these records, identify signals with physical spacetime, or account for the absolute direction of time.

## Sources and status

The forward distribution of quadratic images is established in the Riesz and Wishart literature. See P. Graczyk and H. Ishi, [Riesz measures and Wishart laws associated to quadratic maps](https://arxiv.org/abs/1107.0147). Nonsingular bilinear maps and restrictions on their dimensions have a much older theory. We give the elementary special cases needed above. Other standard inputs are Sard's theorem, the constant rank theorem and Straszewicz's exposed point theorem. The converse classification under local two-sided density bounds is proposed for review. No priority claim is made.
