# The exact count with any combination of gain and polynomial drift

The same obstruction and a different readout construction complete the sampling table. Let $m$ be the number of unconstrained polynomial coefficients, starting with the constant. Thus $m=0$ means no drift and $m=d+1$ allows arbitrary drift up to degree $d$. Let $b$ be one for unknown nonzero real gain, zero for known nonzero gain. Allow $s$ arbitrary replacements at unknown positions and $e$ erasures at known positions.

**Proposed theorem.** For the suspended attractor of [the three-sample construction](three.md), the minimum scheduled count for exact state identification is
$$
                         3+m+b+2s+e .
$$
A fixed equally spaced design works for each specified set of budgets. With sufficiently small bounded residual error at honest samples, normalized reconstruction is Lipschitz in the sense of a bound on the diameter of all compatible states proportional to the error divided by the absolute true gain. The constant is design dependent. In particular it need not be small in original current or inventory units.

**Lower bound.** After the deletion argument in [the bad-reading proof](outliers.md) there would be fewer than $3+m+b$ common indices. Quotient by the polynomial columns, which have full available rank. If gain is known, the image would have to embed the attractor in at most two real dimensions, impossible by [the rectangle argument](three.md). If gain is unknown, also normalize the quotient away from zero as in [the drift proof](drift.md). This again leaves at most two dimensions. The argument includes no drift. An unknown sign can only make identification harder.

The case of unknown gain and $m>0$ is the bad-reading theorem. For the other cases we use a slowly rotating pair of disk coordinates, and one faster phase. The different rotation rates let us recover a third coordinate **after** eliminating an arbitrary polynomial. We first give a short criterion that permits many choices of clock spacing throughout the sampling results.

## 1. A half-turn suffices for all subsets

Choose $\beta>0$ with $(n-1)\beta<\pi$ for $n$ scheduled readings. Consider the columns $1,j,\ldots,j^{l-1}$ and the sine and cosine pairs of $r\beta j$ for $r=1,\ldots,k$. For every subset of $l+2k$ distinct row indices in $0,\ldots,n-1$, this real matrix is invertible. The assertion includes $l=0$ with $k>0$.

Indeed let $t=\beta j$. A vanishing combination would give a polynomial of degree below $l$ plus a trigonometric polynomial of degree at most $k$ without constant term, with at least $l+2k$ distinct zeros on an arc shorter than $\pi$. Differentiate $l$ times and apply Rolle's theorem. The resulting trigonometric polynomial has at least $2k$ zeros. If it is nonzero, multiplying by $z^k$ with $z=e^{it}$ yields an algebraic polynomial of degree at most $2k$ with zero middle coefficient. Hence its degree is exactly $2k$ and all zeros lie on that arc. But its $k$th derivative vanishes at zero. This contradicts Gauss–Lucas applied repeatedly, since the convex hull of the arc misses zero. Thus all trigonometric coefficients vanish and so does the polynomial. The purely polynomial case is ordinary interpolation.

This also supplies a spacing for [the unknown-gain and drift theorem](outliers.md) by taking $k=2$, $l=m$. The matrix inverses can be poorly conditioned. The proof uses only finitely many subsets at fixed budgets.

## 2. Known gain and $m$ drift coefficients

Use the solid torus and smooth target dynamics $\dot\phi=1,\dot z=W(\phi,z)$ of [the three-reading construction](three.md), with disk radius $R\ge1$ and complex disk coordinate $z$. Take $n=3+m+2s+e$. First choose a large positive integer $L$, then a much larger positive integer $K$. Define
$$
 h=\beta/K,\quad \epsilon=1/(2KR),\quad
 w=e^{iL\phi}z,\quad u=e^{iK\phi},\quad
 p=e^{i\phi}+\epsilon w .
$$
On two states $x,y$ use distance
$$
 D=a+c+\epsilon|w(x)-w(y)|,\qquad
 a=|e^{i\phi(x)}-e^{i\phi(y)}|,\quad c=|u(x)-u(y)|.
$$
For fixed parameters it is equivalent to the ordinary product distance. We want to recover
$$
                   ((2+\Re p)u,\ \Im p)\ \in\mathbb C\times\mathbb R .       \tag{1}
$$
Its Euclidean separation is at least $3D/10$ by the stronger frozen-triple estimate in [the decoder](decode.md), with $w$ replacing $z$.

Set $A=2+\Re p$. Choose the scalar target readout
$$
 \begin{split}
 U(\phi,z)&=h^m A\cos(K\phi)+B(\phi,z),\\
 B(\phi,z)&=\sin(\phi-m\pi/2)+
          \epsilon L^{-m}\Im(i^{-m} e^{iL\phi}z).
 \end{split}
$$
On each subset of $m+3$ readings invert the columns
$$
      1,j,\ldots,j^{m-1},\quad \cos(\beta j),-\sin(\beta j),\quad j^m/m! .
$$
When $m=0$ use only the last three columns. Take the last three output coordinates and divide by $h^m$, combining the cosine pair into a complex number. After undoing the known gain and applying the known affine calibration, this eliminates the unknown polynomial. For $m=0$ the known additive calibration must also be applied. We prove that the extracted pair for the undisturbed target differs from (1) by an arbitrarily small error in supremum norm and Lipschitz constant for $D$. This holds simultaneously on all subsets.

### Controlling the two scales

Let $\mathcal D$ be differentiation along the target flow, and write $x_t$ for the trajectory from $x$. By the product rule,
$$
 \mathcal D^m B=\Im p+\epsilon Z_L,\qquad
 Z_L=\Im\left(e^{iL\phi}\sum_{r=1}^m
                 {m\choose r}(iL)^{-r}\mathcal D^r z\right).
$$
The empty sum vanishes. The supremum and the disk derivative of $Z_L$ are $O(1/L)$, and its phase derivative at fixed $z$ is $O(1)$, since the field and all the required derivatives are bounded on the fixed torus. The ordinary disk difference is bounded by
$$
        |z(x)-z(y)|\le |w(x)-w(y)|+RL a .
$$
Consequently $\epsilon Z_L$ has Lipschitz constant $O(1/L+\epsilon)$ for $D$, with constants independent of both frequencies.

Hold $L$ fixed. Taylor expansion along the flow gives
$$
 B(x_{jh})=\sum_{r=0}^m (jh)^r\mathcal D^r B(x)/r!
                           + h^{m+1} E_j(x).
$$
The supremum and phase derivative of $E_j$ are $O_L(1)$, and its disk derivative is $O_L(\epsilon)$. Indeed the only disk-dependent term in $B$ carries that factor and the clock runs uniformly. Use the integral remainder and smooth dependence of the flow. Thus $E_j$ has Lipschitz constant $O_L(1)$ in $D$. Likewise $A(x_{jh})-A(x)$ has size and Lipschitz constant $O_L(h)$ by integrating its time derivative. Multiplication by $\cos(K\phi+j\beta)$ preserves this order since its Lipschitz constant in $D$ is at most one.

The first $m$ Taylor terms vanish in the extraction. The remaining principal terms are exactly (1) with $\epsilon Z_L$ added in its last coordinate. All other errors have size and Lipschitz constant $O_L(h)$ after division by $h^m$ and multiplication by the fixed inverse matrices. Taking $L$ large and then $K$ large proves the desired bound. The argument only needs high derivatives of the smooth **target**. Freeze the frequencies first. By [the simultaneous realization theorem](../2026-12-20-dynamics/observer.md), the physical samples can then approximate the target samples in $C^1$ to any required tolerance. At fixed parameters the extra extracted errors are as small as desired in supremum and Lipschitz norms. Require the total Lipschitz error below $1/10$, giving separation at least $D/5$ on every subset. No uncontrolled differentiation of a physical approximation has been used.

Two admissible explanations have at least $m+3$ common honest indices. Comparing on those indices after extraction proves exact recovery without residual noise. At uniform honest-reading error $\eta$ the separation estimate bounds their distance by $10M\eta/|g|$, where $M$ is the largest operator norm of the extraction maps including the calibration slope and $g$ is the physical gain. All bounds here are finite for each fixed design.

## 3. Unknown gain without offset

Take $n=4+2s+e$ and use the preceding target with $m=1$. No polynomial drift is now allowed. On each subset of four, keep both the extracted three-vector $T(x)$ and the coefficient $a(x)$ in the constant column of the calibrated noiseless samples. The latter is not divided by $h$. Both maps are bounded and Lipschitz uniformly over sufficiently close realizations, at fixed frequencies. The former separates by $D/5$.

Write the calibrated current as $F=a_0 J_H+b_0$ with $a_0\ne0$. By the [large calibration offset lemma](headroom.md) we may choose $|b_0|$ arbitrarily large relative to the fixed bounds just obtained. The four physical data with unknown gain $g$ yield
$$
       \frac{g}{a_0}\big(a(x)-b_0,\ T(x)\big)
$$
after linear extraction. Divide the vector component by the scalar and multiply by $-b_0$. The result
$$
                         \frac{T(x)}{1-a(x)/b_0}
$$
is independent of the gain and its sign. As $|b_0|$ grows the difference from $T$ tends to zero in Lipschitz norm by the product and quotient rules. Choose a device giving separation at least $D/6$ on all subsets.

For sufficiently small $\eta/|g|$ this normalization is stable. More explicitly let $M$ bound the extraction norms including $|a_0|$, take $|a(x)|<|b_0|/2$, and require $M\eta/|g|<|b_0|/8$. For two explanations restrict to four common honest indices and divide both predictions by the true factor $g/a_0$. The two scalar-vector pairs then differ by at most $2M\eta/|g|$. The scalar magnitudes are at least $|b_0|/4$ and the vector norms at most $\sup\|T\|+|b_0|/4$. Direct subtraction of the ratios bounds their normalized distance by a design constant times $\eta/|g|$. Applying separation proves the asserted state bound, including exact identification at zero error.

## 4. Replay

Run [scales.py](scales.py) with Python 3 and mpmath. It tests the two-frequency construction on $\dot z=iz$ over every subset of the required size for $m=0,1,2,3$ with one erasure and one replacement. The 195 subsets include nearby phase windings and pairs with identical initial clock angle. At $K=2^{36}$, $L=2^{18}$, disk radius one and $\beta=\pi/n$, the [100-digit test](scales.txt) gives separation above $0.94D$ for the sampled pairs. This uses extremely small amplitudes and cannot estimate physical performance. The same script checks the two-sign periodic count and divisibility for primitive orbit numbers through $n=100$ by integer arithmetic.
