# Seven prescribed areas in a near-square rectangle: placement, flat families and failure of concavity

## 1. Problem and results

Let $R_r=(0,e^r)\times(0,e^{-r})$, a rectangle of area one. For positive $m=(m_i)_{i=0}^6$ summing to one let
$$
 I(r,m)=\min_{|F_i|=m_i}\frac12\sum_{i=0}^6 {\rm Per}(F_i;R_r)
$$
over all labeled measurable partitions up to area-zero changes. This counts shared interfaces once and omits the walls. Write $\mathbf a=(1/7,\ldots,1/7)$, $\rho=|r|$. The results below hold in **some common neighborhood** of $(0,\mathbf a)$. The size of the neighborhood is not given numerically. There are no topology or regularity assumptions on competitors.

**Theorem.** Subject to the [continuation criterion and its seven-area application](https://github.com/blakestone-x/math/blob/bcd1c5b7668e0a407e6fba9631b14b704f0089a4/Square-Partitions/rectangular-cluster-continuation-and-quadratic-envelope-2525/seven.md):

1. Every minimizer is an embedded wheel with six triple junctions, six arms and a central six-edge cycle, continued analytically from the equal-area square. If $r\ne0$ the opposite sides bearing two tips each are the **longer** sides. At $r=0$ both orientations occur by rotation. The two smallest masses occupy the caps (the two wall chambers not at corners), the third smallest the center, and the largest four the corners. The [switch rule](switches.md) classifies the remaining corner assignments, including unequal cap masses and ties, by signs of analytic functions.
2. For each such rectangle the equal vector is a strict local maximum of $I(r,\cdot)$. For each such mass vector the square is a strict local maximum of $I(\cdot,m)$. The sharp first-order expansion at the equal-area square is given in §3.
3. If the two smallest masses are equal, write the sorted masses
$$
 a,\ a,\ d,\ x_1,\ x_2,\ x_3,\ x_4,\qquad
 \bar x=\frac14\sum_i x_i,\quad
 \delta_L=x_2-x_1,\quad\delta_R=x_4-x_3,\quad
 \Delta=\delta_L^2+\delta_R^2.
$$
In a frame with double-tip walls horizontal, the optimal corner matrix, up to the two midline reflections, is
$$
 \begin{pmatrix} x_1&x_4\\x_2&x_3\end{pmatrix}.
$$
Allow free permutations of labels carrying equal masses. There is one unlabelled solution class modulo rectangle isometries. With $m^{\rm flat}=(a,a,d,\bar x,\bar x,\bar x,\bar x)$ one has
$$
 \boxed{\displaystyle
  .264\,\Delta\ \le\ I(r,m)-I(r,m^{\rm flat})\ \le\ .414\,\Delta .} \tag{1}
$$
Both bounds are strict for $\Delta>0$. For $\Delta=0$ the gap vanishes **exactly**, even if $x_1<x_4$. The family under horizontal translation changes the prescribed masses; it is **not** a flat deformation at fixed labeled masses.
4. In every neighborhood of the equal vector, the mass profile at each sufficiently near-square rectangle is neither concave nor Schur-concave. The violations use both signs of a split of two equal corner masses. The strict equal-vector maximum also precludes convexity and Schur-convexity. There is an exact rank defect of the pressure map on the translated family, despite nonsingularity of the volume-constrained shooting system.

The numerical equal-area geometry is due to [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). The exact square inputs are pinned in [2525, seven-area application](https://github.com/blakestone-x/math/blob/bcd1c5b7668e0a407e6fba9631b14b704f0089a4/Square-Partitions/rectangular-cluster-continuation-and-quadratic-envelope-2525/seven.md). For comparison the single-set square relative profile in [Brezis and Bruckstein, Theorem 1](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.5802/crmath.243.pdf#page=2) is concave. Our conclusions concern seven prescribed regions **confined to the rectangle**, not the volume profile in Euclidean space without walls.

## 2. Branches, orientation and ordering

Use the horizontal reference frame with two tips on each horizontal side. The [2525 application](https://github.com/blakestone-x/math/blob/bcd1c5b7668e0a407e6fba9631b14b704f0089a4/Square-Partitions/rectangular-cluster-continuation-and-quadratic-envelope-2525/seven.md) gives an analytic equilibrium branch with canonical slots
$$
 \begin{matrix}
 4&3&2\\
 &6&\\
 5&0&1
 \end{matrix}
$$
where 0 and 3 are the bottom and top caps, 6 is central and 5,1,4,2 are respectively bottom left, bottom right, top left and top right. Write $H(r;m_0,\ldots,m_5)$ for its length; the center mass is $m_6=1-\sum_{i<6}m_i$. We use the same notation with a whole seven-tuple when convenient. The branch is well defined also for nearby **unsorted** tuples. By uniqueness of the local continuation, reflecting the rectangle and assigning masses to the reflected slots reflects the drawing. In particular $H$ has both midline symmetries as simultaneous permutations of all its slots.

The global profile is exactly the minimum of $H(r;\sigma m)$ and $H(-r;\sigma m)$ over all slot assignments $\sigma$. Indeed these branch values are feasible, and **every** minimizer is one of the continuations by 2525, with the second sign obtained by quarter-turning the rectangle. This is the step that excludes new topologies; local invertibility at the wheel would not by itself suffice.

Normalize the central pressure to zero. Equation (2) of [2525](https://github.com/blakestone-x/math/blob/bcd1c5b7668e0a407e6fba9631b14b704f0089a4/Square-Partitions/rectangular-cluster-continuation-and-quadratic-envelope-2525/theorem.md) gives $H_{m_i}=p_i$ and the affine derivative in $r$. At the equal-area square the six pressures are $\alpha$ at the caps, $-\beta$ at the corners. Write $H_r(0;\mathbf a)=-\sigma_0$. The [signed derivative certificate](derivatives.md) proves
$$
\begin{aligned}
 .661608668075039&\le\alpha\le .661608668075040,\\
 .546826460895819&\le\beta\le .546826460895820,\\
 .433955973176496&\le\sigma_0\le .433955973176497.
\end{aligned}
$$

Consequently $H_r<-.433$ throughout a neighborhood. For fixed assigned masses and $\rho>0$, $H(\rho;\sigma m)<H(-\rho;\sigma m)$, so only the orientation doubled on the longer sides can win. When $r=0$ either orientation of a winner yields a winner. The right derivative of the equal-mass profile in **log width** at zero is $-\sigma_0$, the left derivative $+\sigma_0$. For the aspect ratio long side divided by short side, $e^{2\rho}$, the right derivative at 1 is $-\sigma_0/2$.

At every nearby assigned tuple both cap pressures remain positive and all corner pressures negative. The center has pressure zero. If a cap has greater mass than a center or corner, continuously interchange the two masses on this branch, transferring their difference from the cap to the other slot. At every point of this short line segment the derivative in the transfer direction is strictly negative. This yields a strictly shorter feasible branch at the original unordered masses, after relabeling. The same argument interchanges a heavier center with a lighter corner. Take the neighborhood permutation-invariant and convex in masses so all these comparisons are available. This proves the asserted ordering, allowing ties. The [switch proof](switches.md) settles the remaining comparisons, in particular the equal-cap matrix of part 3.

## 3. First-order profile with uniform remainder

Let $u_1\le\cdots\le u_7$ be the sorted deviations $m_i-1/7$, and $D_m=\tfrac12\sum|u_i|$. Then
$$
 I(r,m)= I(0,\mathbf a)-\sigma_0|r|+
 \alpha(u_1+u_2)-\beta(u_4+u_5+u_6+u_7)
 +O\big((|r|+D_m)^2\big). \tag{2}
$$
Indeed all the winning slots have the indicated first-order coefficients, with a uniform Taylor remainder on finitely many analytic branches. Equivalently the finite minimum differs from the minimum of the linearizations by at most the greatest absolute remainder. This establishes both directions, including masses tending to a tie faster than the scale of other variations.

The loss in the mass part is at least
$$
 \left(\alpha/3+\beta/2\right)D_m,\qquad
 .493949453139589\le \alpha/3+\beta/2\le .493949453139590.
$$
The coefficient is sharp. The cone of nondecreasing zero-sum vectors is generated by the six vectors with $k$ copies of $-1/k$ followed by $7-k$ copies of $1/(7-k)$: match successive jumps by nonnegative multiples, then use the zero sum. Each generator has $D_m=1$. The loss is linear on this cone, and [the calculation](verify.txt) checks the first five losses strictly exceed the sixth, which is the coefficient above. The triangle inequality for $D_m$ proves the claim for all sums.

More specifically, throughout a sufficiently small neighborhood,
$$
 I(r,\mathbf a)-I(r,m)\ \ge\ .49D_m,\qquad
 I(0,m)-I(r,m)\ \ge\ .433|r|.
$$
For the first inequality expand the winning assigned branch about $\mathbf a$ at the same $\rho$. Its value there is $I(r,\mathbf a)$, and the error relative to the base mass linearization is $O((\rho+D_m)D_m)$ by continuity with bounded second derivatives. For the second use $H_r<-.433$ on the branch winning at $(0,m)$. Thus neither local maximum claim relies on a nonuniform interpretation of (2).

## 4. Exact translations and the transverse gap

Assume the equal-cap hypotheses of part 3. Rotate to the reference orientation, writing the physical height as $h=e^{-\rho}$. Start with masses $m^{\rm flat}$. The canonical wheel is invariant under each midline reflection by local uniqueness, since these permutations preserve the slot masses. The two arms from the left and right sides are straight horizontal segments at height $h/2$: reflection in the horizontal midline fixes each tip and corresponding vertex, and the two adjacent corner pressures on a given side agree by symmetry, so curvature is zero.

Translate all vertices, horizontal-wall tips, other arms and the central cycle by $(s,0)$, retaining the two side tips at the midpoints of their walls. Change the lengths of the two straight arms by $+s,-s$ respectively. For small $s$ this stays embedded with all lengths positive; angles and pressures are unchanged. The cap and center areas are unchanged. Each left corner gains $sh/2$ and each right corner loses $sh/2$, since above and below the horizontal arms the new or removed side strips have height $h/2$ per corner. Length is unchanged. Taking
$$
 s=\frac2h\left(\frac{x_1+x_2}{2}-\bar x\right)
$$
realizes both left corners at their column mean $(x_1+x_2)/2$ and both right corners at theirs $(x_3+x_4)/2$. This equilibrium is the corresponding analytic branch by local uniqueness. The equal-cap assignment theorem makes it globally minimizing at these paired masses.

For the winning placement in part 3, starting at those means change the corner slots $(1,2,4,5)$ by
$$
 (u,-u,v,-v),\qquad u=-\delta_R/2,\quad v=-\delta_L/2.
$$
The first variation is zero at the starting point since the pressures in each vertical pair coincide. Use the Hessian entries of $H$ at the equal-area square:
$$
 D=H_{11},\quad B=H_{12},\quad C=H_{14},\quad A=H_{15},\quad
 J=D-B,\qquad K=A-C.
$$
Here subscripts denote mass derivatives in the six independent peripheral slots. The pairs in $B,C,A$ are respectively column, diagonal and row. By the two symmetries the quadratic term is $J(u^2+v^2)-2Kuv$. Thus with $\varepsilon=|r|+D_m$,
$$
 I(r,m)-I(r,m^{\rm flat})
 =\frac J4\,\Delta-\frac K2\,\delta_L\delta_R+O(\varepsilon\Delta). \tag{3}
$$
The error follows by integrating the Hessian along the indicated segment: all its points are $O(\varepsilon)$ from the base, with bounded third derivatives. It is crucial here that the first variation vanishes **at the displaced column means**, not merely at the equal-area square.

We have $K>0$, and the certified enclosures are
$$
 .26449759\le(J-K)/4\le .26449760,\qquad
 .41381424\le J/4\le .41381425.
$$
Since $0\le2\delta_L\delta_R\le\Delta$, this proves (1). Both limiting coefficients are sharp: take equal positive gaps for the first and one gap zero for the second, approaching the equal vector within the ordered cone. For example keep the two caps at $1/7-5s$ and the center at $1/7-2s$ with $s\downarrow0$, and put the four corners at $1/7+3s$ plus $(-s,0,0,s)$ or $(-s,-s,0,2s)$ respectively.

The translation with paired columns changes the mass vector and preserves the normalized pressures. Thus they do not furnish locally injective coordinates on this family. [The Hessian argument](derivatives.md) gives inertia $(3,2,1)$ (positive, negative, zero) in the six independent mass coordinates on the nearby equal-cap paired-column family. This is the Hessian of the analytic **assigned branch**, not an asserted Hessian of the entire minimum at a branch crossing. No zero-cost competitor at fixed masses is produced.

## 5. Both signs of the split

Fix a sufficiently near-square rectangle. For $s>0$ small put $a=1/7-5s$, $d=1/7-2s$ and $b=1/7+3s$. Start with the seven-vector
$$
 m^0=(a,a,d,b,b,b,b).
$$
For $0<t<5s$, put
$$
 m^+=(a,a,d,b+t,b-t,b,b),\qquad
 m^-=(a,a,d,b-t,b+t,b,b).
$$
These masses remain positive, sum to one, and the four corner masses all exceed the central mass. The two splits have the same sorted vector, with $\delta_L=\delta_R=t$ and mean $b$. By (1) and permutation symmetry,
$$
 I(r,m^+)=I(r,m^-)> I(r,m^0)+.528\,t^2.
$$
Since $m^0=(m^++m^-)/2$, concavity fails. Also $m^+$ majorizes $m^0$ (averaging its two split entries gives $m^0$), so Schur-concavity fails. For an entirely rational mass family one may set $s=t=1/N$ for all sufficiently large integers $N$; no explicit first $N$ is asserted. Conversely the equal vector is the average of the permutations of any vector and is majorized by it, so the strict maximum from §3 precludes both convexity and Schur-convexity.

## 6. Verification scope

The exact signed comparisons, interval arithmetic and dependency hashes are in [derivatives.md](derivatives.md). The [switch proof](switches.md) gives the full rule including unequal caps, with equality tests left as exact analytic equations rather than rounded numerical transition locations. All assertions are local in the parameter pair, global over the competitors at each such pair, and conditional on the pinned analytic and computer-assisted inputs. No transfer to smooth domains, other dimensions or weighted measures is made.
