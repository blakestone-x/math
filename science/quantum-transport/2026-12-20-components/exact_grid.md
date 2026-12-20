# Exact heat coincidences in a single rational scatterer

## 1. Statement

Use the notation and assumptions of [the output array](grid.md). There is an exact rational version of (1) there.

**Proposed theorem.** Prescribe any one pole in the open lower half-plane. For all sufficiently large $N$ there exists a single symmetric rational inner scattering matrix with poles only at that point, one mode at each terminal and at most $N$ probes. At fixed matched voltage the matrix admits locally exponentially attracting equilibria with the full array of outputs
$$
 (P_{\rm top},Q_{\rm top})-
 \frac{B}{L}\big[l(r_1,1)+m(r_2,1)\big],\qquad
               l,m=0,\ldots,L,\qquad L=2^k-1,\quad k\asymp N.
$$
Here $B>0$ is fixed, $0<r_1<r_2<1$ stay separated, $J_0=\lfloor L/k^2\rfloor$, $Q_{\rm top}=Q_*+BJ_0/L$ and $|P_{\rm top}-P_m|=O(N^{-2})$. In particular the row $l+m=J_0$ gives an exact arithmetic progression of $2^{\Theta(N)}$ distinct attracting powers at **exactly the same heat $Q_*$**, with $0<P_m-P=O(N^{-2})$ throughout. The stability assertion holds under the same prescribed positive bounds on the storage densities as in [the attraction theorem](attract.md).

No bound is given on pole multiplicity, delay or the number of probe links. Dynamics still use instantaneous currents. Nearby output spacings can be exponentially small. The additional links in the rational device need not preserve the original component structure. We enforce the balance of each probe simultaneously across all binary combinations by canceling two moments per other switch. This takes only polynomially many equations.

## 2. Controls at the starting array

Use the construction in [Sections 2–5](grid.md), at fixed sufficiently large mesh size $k$. There are $2k$ separately switchable blocks of four-cycles and a background of four-cycles always in their high states. Each switchable block has a high and a low setting, shared by all its cycles. Its binary weight is its hot output at high minus that at low, measured in $(P,Q)$.

For each four-cycle, its sixteen balance equations at its two states, together with its two binary-weight coordinates, have derivative of full row rank in the twenty variables of Section 2 there. This holds at fixed sufficiently small positive remote-energy parameter $\theta$. Indeed the joint Jacobian of that section stays invertible there. The two ordinary total exterior rows and the eight cumulative internal rows linearly imply the eight high-state balance rows by differencing adjacent cumulative targets and using total closure at the last vertex. To spell out the rank, for either particle or scaled energy take arbitrary errors in the four oriented edge rows. Their cyclic differences span the zero-sum subspace of four vertex errors. The corresponding total exterior error supplies their sum. The conversion of ordinary energy to scaled energy multiplies by $\theta>0$. These eight rows, the eight low balances and the two output differences are therefore independent. Power and heat are invertible linear combinations of the two hot moments since $v_m\ne0$.

It follows that the joint system consisting of all the probe balances at both settings of their own switch and all $2k$ binary weights has full row rank there. For each block choose one cycle for the two extra controls of its weight. Background probes need their balances only at the high setting and have invertible state derivative by strict stability. We allow the displayed control variables to vary in a small open neighborhood. The disjointness needed for the eight adjustable internal widths in each cycle is strict among incident windows. Windows in different cycles use disjoint probes.

### Four reference vertices

Select four distinct logit labels of shared positive hot bins from the triangle allocation, and one cycle realizing a positive shared portion of each. Such labels exist in any four disjoint open subintervals of $I_P$ for sufficiently fine mesh. Indeed the shared density is strictly positive there by [the allocation estimates](triangles.md), and the elimination preserves the amount in each label. Use the corresponding hot vertices as references. Their limiting high logits are distinct constants $A_1<A_2<A_3<A_4$, and their low logits tend to the common hot lead logit $a_H(x)=(x+v_m)/2$ as $\theta\to0$. Here $x=E-v_m$ as in the array proof. The extra high intercept adjustment before continuation changes only cold vertices.

Add copies of these four complete reference cycles to **each** switchable block. Each copy has its own probes and follows its block's bit. This adds $32k$ probes. For now work with fixed convex mixtures of energy-dependent swap patterns, meaning time-independent transmission probabilities. Give each copy a term of weight $\varepsilon>0$ in the mixture using only its own swaps. The remaining positive weight goes to the original array. The copy states solve both balances exactly and are exponentially attracting, with time rescaled by $\varepsilon$.

At sufficiently small positive $\varepsilon$ restore the original binary weights exactly by the full-rank controls above. More explicitly, freeze the copies in their two states with their own windows fixed. The original balance rows divided by the remaining weight are unchanged. Each binary weight is the original contribution times that remaining weight plus $\varepsilon$ times the sum of its copy contributions. Hence the implicit function theorem applies at zero. The original state changes are arbitrarily small. The copy states can subsequently be taken as additional controls for their own balance rows, by invertibility at each setting. Thus the enlarged balance and binary-weight system still has full row rank.

We need one more control to set the all-high heat to $Q_{\rm top}$ exactly. In the original array choose a closed interval of positive length strictly inside the direct band and another at negative absolute energies below the finite union of occupied windows. In the first interval thin the direct swap by a fraction $\tau(1-t)$ and in the second introduce it with probability $\tau t$, where $0<t<1$. These changes keep all other swaps in their respective patterns and have no effect on probe equations or binary weights. Both intervals have strictly positive heat density under full direct transmission. For fixed small $\tau>0$, choose $\varepsilon$ sufficiently small, so the tiny change from the copy step is strictly bracketed by these two choices at $t=0,1$. The heat correction is then exact at an interior $t$ with nonzero derivative. Take both parameters sufficiently small for the all-high power change to be less than $k^{-2}$. All strict stability assertions persist. We now have full row rank including the all-high heat condition.

## 3. Canceling the effect of a different switch

For every probe $i$ belonging to a switchable block write
$$
 u_i(x)=f_i^{\rm high}(x)-f_i^{\rm low}(x),\qquad e(x)=(1,x)^{\mathsf T}.
$$
For each probe $i$ and each switchable block $D$ other than its own require
$$
               \sum_{j\in D}\int e(x) T_{ij}(x)u_j(x)\,dx=0.       \tag{2}
$$
Background probes require (2) for every switchable block. For general reciprocal transmissions impose each probe's two balances at each setting of its own switch with all other switches high. Then (2) implies all balances at every binary combination. This follows by expanding the outgoing currents linearly in neighboring occupations. Likewise each binary weight is the hot output difference when only that switch is changed from high to low, and the outputs at any combination follow by addition.

To enforce (2) after rational smoothing we need an interior set of controls. We prove that arbitrary sufficiently small changes to these residuals can be supplied by adding **positive** interblock transmissions. Fix two distinct switchable blocks $D,G$. A unit swap of $i\in G$ and $j\in D$ at energy $x$ contributes a column in $\mathbb R^{2(|D|+|G|)}$ with entries $e(x)u_j(x)$ at $i$, $e(x)u_i(x)$ at $j$, zero elsewhere.

**Claim.** These columns, over all such $i,j$ and real $x$, generate the full space as a positive cone.

Otherwise a nonzero separating linear functional would give affine polynomials $p_i,p_j$ with
$$
            p_i(x)u_j(x)+p_j(x)u_i(x)\ge0
                    \quad\text{for every }i,j,x.                 \tag{3}
$$
Equivalently one may work first with unit separating vectors. Excluding them gives a finite collection of columns excluding every unit vector by compactness of the sphere. Their convex hull then contains zero in its interior.

In both blocks take the four reference vertices supplied by the copies. Their $u_i$ change sign once from negative to positive at the respective crossings $z_i$, tending to $2A_i-v_m$ as $\theta\downarrow0$. Indeed the high logit slope is smaller than the low one. These crossings are ordered in the same way across copies, which start with identical states. The second and third crossings in either block lie strictly inside the outer crossings of the other block. Substitution of each such $z_i$ into (3), using both extreme reference vertices opposite it, gives $p_i(z_i)=0$. Thus $p_i(x)=a_i(x-z_i)$ at every interior reference vertex.

Take the second reference on one side and the third on the other. Put $g_i(x)=u_i(x)/(x-z_i)$ with its positive continuous value at the crossing. The product
$$
          (x-z_i)(x-z_j)\big(a_i g_j(x)+a_j g_i(x)\big)
$$
is nonnegative, forcing the last factor to vanish at both distinct crossings. The resulting system is nonsingular for small enough $\theta$. Indeed in the limit
$$
  g_i(z_i)=g(A_i)/2,\qquad
  g_i(z_j)=g_j(z_i)=\frac{F(A_i)-F(A_j)}{2(A_j-A_i)},
                 \quad g=F(1-F).
$$
The cross value divided by the geometric mean of the two diagonal values is
$$
              \frac{2\sinh((A_j-A_i)/2)}{A_j-A_i}>1.
$$
This identity follows from the logistic formula. All four values depend continuously on the slopes and intercepts near the limit. Hence $a_i=a_j=0$. Reverse the two choices to obtain both interior polynomials zero in each block. Now each remaining polynomial must have nonnegative product with each of two opposite $u_j$ having distinct sign changes. It vanishes between the two crossings and hence identically. This contradicts separation.

For a background probe paired with a switchable block only the background side of (2) is required. The same argument uses just the final observation with two reference crossings, since the second polynomial term in (3) is absent.

## 4. Opening all control directions

Choose a finite collection of swap columns for each pair of blocks or background probe and block as above. Replace each by the column integrated on a sufficiently short fixed interval around its energy. Dividing by the length gives arbitrarily close approximations by continuity, so zero stays interior to the convex hull of the normalized columns. Thus the integrated columns span and have a strictly positive linear combination equal to zero. Indeed each negative column is a nonnegative combination of the list, and one can sum the resulting relations. These lists address disjoint sets of equations in (2).

Introduce one additional term of the mixture for each such column. It swaps only its named pair on the chosen interval and reflects everywhere else. Give it weight $\xi a_l$, where the $a_l$ are variables initially set to the strictly positive coefficients of the relations. Multiply the preceding mixture by $1-\xi\sum_l a_l$.

Use the original balance, weight and all-high heat constraints from Section 2 with all other blocks high for each balance equation, and append (2) divided by $\xi$. These last equations extend smoothly through zero. The preceding mixture has no interblock transmissions, so only the newly chosen columns contribute. At $\xi=0$ every equation holds. In the earlier control variables and a full-rank minor of the new weights the derivative is block lower triangular with both diagonal blocks invertible, keeping unused earlier variables fixed as necessary. The earlier equations are independent of the new weights at zero. The implicit function theorem now gives exact solutions at all sufficiently small positive $\xi$, still with all added weights positive and all strict conditions preserved. In particular, after restoring the factor $\xi$ on (2), the simultaneous derivative remains surjective at this fixed positive parameter.

At fixed $k,\varepsilon$ there are only finitely many products of switch states. Every one is locally exponentially attracting before adding the new terms, even for the copies with slowed time scale. The derivatives of the vector field converge at all these products as $\xi\downarrow0$. Thus all are locally exponentially attracting afterward. This holds uniformly over storage densities in the given bounds by compactness of the closure of capacity matrices at the finitely many original states, with strict stability there from the attraction proof. The matrices vary uniformly continuously near the reference states by dominated convergence against the common density bound. Impose also an all-high power change less than $k^{-2}$.

## 5. From mixtures to one rational device

At this point the controls refer to fixed convex combinations of swap patterns. We give the correction argument because mixing different physical devices in time would change the dynamics.

Choose a square invertible control minor from Section 4, including the probe coordinates used as solution variables. Use the simultaneous residuals as local coordinates $z$ on a small closed ball around zero by the inverse function theorem. Take the ball small enough for every preceding strict inequality on stability, control positivity and output accuracy to hold with slack at the trial states. At every energy every mixture pattern consists of disjoint swaps. The weights and interval endpoints depend continuously on the coordinates. Thinning a direct swap in Section 2 just means using two patterns differing on that interval with the indicated weights. The number of patterns and jumps is bounded for fixed $k$.

Use the circle coordinate and reciprocal gates of [the prescribed-pole theorem](../2026-12-19-prescribed/one.md), Sections 3–4. Divide the circle into a fixed fine mesh. In each cell route the successive patterns for the assigned fractions of arc length, evaluating each pattern with its actual energy-dependent endpoints. These indicators vary continuously in integral norm on the ball. The residuals and all fixed-device state derivatives at the finitely many trial configurations approach those of the mixture uniformly as the mesh is refined. Indeed the moment integrands, including the Jacobian of the circle coordinate, are uniformly bounded and equicontinuous by uniform exponential Fermi tails over the compact state set. On cells avoiding pattern endpoints use their common modulus of continuity. The total length of cells meeting any endpoint is bounded by a constant times the mesh.

Now fix the mesh and use one reciprocal gate per unordered pair, smoothing its activation indicator as in the cited theorem. The resulting product with its transpose is symmetric rational inner and uses only repetitions of the prescribed pole. The uniform integrated square-root error bound there applies since the total number of indicator jumps is bounded. Hence the same residuals and state derivatives approximate the mesh values uniformly as smoothing order grows. At fixed order the residuals are continuous in the ball. For nonconstant gates use the continuous spectral factor there. If an indicator tends to a constant in integral norm then its convolution tends uniformly to that constant, and the completion terms vanish uniformly by their squared norm formula. Use the same scalar phase at constant gates as at nearby nonconstant gates.

Choose first the mesh and then the smoothing order so that stability persists at every trial product whenever the balances vanish, the all-high power changes by less than $k^{-2}$, and the simultaneous residuals are $z+e(z)$ with $\sup|e(z)|$ less than the ball radius. Brouwer applied to $-e$ gives a zero. At that single control value, (2) gives every balance at every product exactly. The exact binary weights and all-high heat give the claimed array. The power error is still $O(k^{-2})$. Positivity of both outputs on and below the matched heat row follows from the choice of $B$ in the array proof. The count of probes is $O(k)$ throughout, so a sufficiently small fixed multiple of the probe budget suffices for $k$. The loss on the matched row is strictly positive by [the resource obstruction](four.md). This proves the theorem.

This is an AI-assisted mathematical derivation for independent review.
