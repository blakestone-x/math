# Exact long-torus edge stabilization and the leading exceptional-volume coefficient

## Results

Let \(N=(\mathbb R/\ell_1\mathbb Z)\times(\mathbb R/\ell_2\mathbb Z)\), \(0<\ell_1\le\ell_2\), and \(B=|N|=\ell_1\ell_2\). On \(T_h=N\times(\mathbb R/h\mathbb Z)\), \(h\ge\ell_2\), let \(I_h(a,b,c)\) denote the minimum total interface area among three labeled chambers of positive volumes \(a+b+c=Bh\), with unit tensions and each interface counted once. A Double Slab, consisting of three consecutive entire-cross-section intervals, has area \(3B\).

For nonnegative \(w\in BV(N)\) set
\[
 \Phi(w)=\int_{\{w>0\}}\bigl(\sqrt{4+|\nabla w|^2}-1\bigr)\,dy
                         +|D^s w|(N),
 \qquad F(a)=\inf_{\int_N w=a}\Phi(w),\quad F(0)=0.                    \tag{1}
\]
Here \(w\) is the **full** axial fiber thickness, \(\nabla w\) is the absolutely continuous density of its derivative, and \(D^s w\) includes jumps and Cantor part. The distinction between \(w=0\) and small positive \(w\) is part of the functional. Write
\[
    a_e=\sup\{a>0:F(a)<B\},\qquad
    a_0=\frac{\ell_1\ell_2^2}{4(2\pi/3-\sqrt3/2)},\quad
    a_1=\frac{\ell_1\ell_2^2}{\sqrt2\,\pi},\quad
    b_0=\frac{\ell_1\ell_2^2}{\pi}.
\]

**Theorem.**

1. \(F\) is continuous, nondecreasing and concave on \([0,\infty)\). Its infimum is attained, and for \(a\) bounded above the minimizing thicknesses satisfy \(\|w\|_\infty\le C a^{1/3}\). There is a positive finite plateau onset with
   \[
                          a_0\le a_e<a_1<b_0 .                         \tag{2}
   \]
   One has \(F(a)<B\) for \(0<a<a_e\), and \(F(a)=B\) for \(a\ge a_e\). At \(a_e\) both constant and nonconstant minimizing thicknesses occur; for \(a>a_e\) only the constant thickness minimizes.
2. For each compact \(K\subset(0,\infty)\), there is \(H_K<\infty\) such that for \(a\in K\) and \(b,c\ge H_K\),
   \[
                            I_h(a,b,c)=2B+F(a).                       \tag{3}
   \]
   Every minimizer has a pure axial window in each of the two bulk labels. Cutting once in each such window puts **all** of the finite chamber into one of the two arcs; the other arc has just one flat bulk-to-bulk interface. There is a minimizing representative in which the finite chamber is centered across the other bulk transition with thickness \(w\) minimizing (1).
3. A single \(H<\infty\), depending only on \(N\), works for the following deficiency criterion without requiring \(a\) to be bounded away from zero: for \(0<a\le b_0\) and \(b,c\ge H\), one has \(I_h(a,b,c)<3B\) if and only if \(a<a_e\). If \(\theta_h\) is the normalized Lebesgue area fraction of the full volume simplex where the Double Slab is strictly suboptimal, then
   \[
                            \theta_h=\frac{6a_e}{Bh}+O(h^{-2})
                                          \quad(h\to\infty).          \tag{4}
   \]
   This gives an exact variational characterization of the leading coefficient in the long-rectangular Double Slab theorem. It does not give a closed form for \(a_e\), identify the different infinite symmetric two-finite-chamber threshold, or settle the cubic transition.

## 1. Exact reduction of one axial bridge

On \(N\times\mathbb R\) consider partitions \((A,U_+,U_-)\) that are purely \(U_+\) above some axial window and purely \(U_-\) below it, with the only prescribed volume \(|A|=a\). Write \(L(a)\) for the infimum of their total interface area. In particular \(L(0)=B\), by axial slicing and a flat bulk interface.

For a bridge of finite area, \(w(y)=\int_\mathbb R\chi_A(y,z)\,dz\) is bounded and in \(BV(N)\), by integrating the horizontal derivative. On almost every base fiber with \(w=0\), the two bulk labels have at least one transition, because the fiber has opposite pure ends and no \(A\). Thus slicing gives \(P_{+-}\ge|\{w=0\}|\); here \(P_{+-}\) is the interface area between the two bulk labels, and its axial projected area dominates this transition count. Scalar axial Steiner symmetrization gives
\[
 P_A\ge P(A^w),\qquad A^w=\{|z|<w(y)/2\},\qquad
 P(A^w)=\int_{\{w>0\}}\sqrt{4+|\nabla w|^2}\,dy+|D^s w|(N).            \tag{5}
\]
Use the localized scalar Steiner inequality [St] and the centered BV formula [BVF] on flat base charts. The local formula follows by truncating to a larger chart and measuring in an inner one; localization on arbitrary base Borel sets patches the equalities and inequalities without charging chart boundaries. Since \(P=P_A+P_{+-}\), these facts show \(P\ge B+\Phi(w)\).

Conversely, for bounded nonnegative \(w\in BV(N)\), take \(A^w\) between the upper and lower bulk labels. These labels are its upper/lower epigraph complements and have finite perimeter by the BV graph formula. Their common interface lies in \(z=0\) with area exactly \(|\{w=0\}|\). In fact at a.e. base point of the zero set, its base density is one and the central set has zero three-dimensional density at the plane, while the upper and lower phases have the two half-space traces. At a.e. point of \(\{w>0\}\), approximate continuity with positive value instead gives central-phase density one at the plane. This computes the full common interface, since the two bulk labels cannot both occur away from the plane. Thus this trial has area \(B+\Phi(w)\). The bounded minimizing thicknesses proved below give
\[
                              L(a)=B+F(a).                           \tag{6}
\]

Equivalently, \(F(a)/2\) is the one-chamber capillary perimeter profile in \(N\times[0,\infty)\) with volume \(a/2\), energy equal to interior perimeter minus one half of the wall trace area, and chamber bounded in the axial direction. Indeed reflect any such set in the wall, then apply scalar Steiner. Reflection doubles its interior perimeter with matching wall traces; the positive axial-fiber footprint contains its original wall trace up to null sets, by the flat BV trace and slicing theorem. The centered upper interval therefore reduces its capillary energy. Conversely the upper half of \(A^w\) has interior perimeter \(P(A^w)/2\) and trace area \(|\{w>0\}|\), so realizes exactly \(\Phi(w)/2\).

## 2. Existence, singular gradients and bounded thickness

Write
\[
 \Phi(w)=|\{w>0\}|+G(w),\qquad
 G(w)=\int_N(\sqrt{4+|\nabla w|^2}-2)\,dy+|D^s w|(N).
\]
The gradients vanish a.e. on \(\{w=0\}\). The convex term \(G(w)\) equals the mass of the vector measure \((2\,dy,Dw)\) minus \(2B\), hence is lower semicontinuous in \(L^1\) under bounded variation. The positivity-set term is lower semicontinuous by Fatou along an a.e.–convergent subsequence. Also
\[
   |Dw|(N)\le G(w)+2|\{w>0\}|\le 2\Phi(w).
\]
The constant thickness has energy \(B\) for \(a>0\). BV compactness at prescribed \(a\) gives attainment. Uniformly for \(0<a\le a_{\max}\) one has \(F(a)\le C a^{2/3}\): for small \(a\) take a coordinate disk of radius \(r\) and constant thickness \(r\) on it, with \(\pi r^3=a\), whose energy is \(3\pi r^2\). For the remaining bounded range use the constant trial. The two-dimensional BV inequality on \(N\) gives \(\|w\|_2\le C(|Dw|+a)\le C'a^{2/3}\) for a minimizing \(w\) on this range.

For a level \(M>0\) put \(w_M=\min(w,M)\), \(\eta(M)=\int(w-M)_+\), and \(\mu(M)=|\{w>M\}|\). Clipping leaves the positivity set unchanged. The scalar BV chain rule gives the exact splitting of the singular variations of \(w_M\) and \((w-M)_+\): all gradients have the same directed polar part, and a jump of \(w\) is split into two nonnegative pieces with the same sign. In the a.c. part, \(\nabla w_M=0\) above the cut and \(\nabla(w-M)_+=0\) below it. Thus the energy loss \(\Delta=\Phi(w)-\Phi(w_M)\) is bounded below by
\[
             \Delta\ \ge\sqrt{4\mu^2+T^2}-2\mu,\qquad
                   T=|D(w-M)_+|(N).                                 \tag{7}
\]
For the a.c. term use the triangle inequality for the integral of \((2,|\nabla(w-M)_+|)\) over \(\{w>M\}\), and add the singular mass. The map \(x\mapsto\sqrt{4\mu^2+x^2}\) is 1-Lipschitz, so this also gives (7) with the full total variation. No replacement of \(|D^s w|\) by a jump approximation is needed.

When \(\mu\le B/2\), the relative two-dimensional isoperimetric lower bound on \(N\) and coarea give \(T\ge k_N \int_M^\infty |\{w>s\}|^{1/2}ds\ge k_N \eta/\sqrt\mu\) if \(\mu>0\). If \(\eta\le a/2\), restoring the mass by multiplying \(w_M\) by \(a/(a-\eta)\) increases its energy by at most
\[
 \frac{\eta}{a-\eta}|Dw_M|(N)
                     \le C_a\eta,\qquad C_a=C\,a^{-1/3}.              \tag{8}
\]
Indeed the area integrand has gradient Lipschitz constant one, the singular term scales exactly, the positivity set is unchanged, and \(|Dw_M|\le2\Phi(w)\). Minimality gives \(\Delta\le C_a\eta\). Combining (7)–(8) yields
\[
    k_N^2\eta/\mu\le4C_a\mu+C_a^2\eta,\qquad
      \eta\le (8C_a/k_N^2)\mu^2
             \quad\text{if }\mu\le k_N^2/(2C_a^2),\ \eta>0.           \tag{9}
\]

We can enforce all these hypotheses for every \(M\ge M_0=C_0 a^{1/3}\) with one sufficiently large \(C_0\) on \(0<a\le a_{\max}\). In fact \(\eta(M)\le\|w\|_2^2/M\le C a^{4/3}/M\) and \(\mu(M)\le a/M\). The continuous absolutely continuous tail function satisfies \(-\eta'=\mu\) a.e., so (9) forces \((\sqrt\eta)'\le -k_N/(2\sqrt{8C_a})\) wherever the tail is positive beyond \(M_0\). Since \(\eta(M_0)\le a\), the tail vanishes after an additional distance at most \(C\sqrt{C_a a}\le C' a^{1/3}\). This proves the claimed bound of all minimizers, as well as (6). Axial scaling of \(w\) gives nondecrease of \(F\); rescaling costs at most \(|t-1|\,|Dw|\) locally at factor \(t>0\), so \(F\) is locally Lipschitz at positive masses. Its small-mass upper bound gives continuity at zero.

## 3. Capillary concavity and why a split cannot minimize

A centered minimizing bridge from §1 is a genuine local perimeter minimizer with the single volume constraint on \(A\). The local three-dimensional regularity of minimizing clusters applies: in each small Euclidean chart it has the \((\Lambda,r_0)\) comparison by a fixed smooth volume-restoring field supported on a regular \(A\) interface outside that chart. To justify the field, choose independent *locations* on the nonzero reduced boundary of \(A\) and support a nonzero normal-flux variation near one of them; the one-volume implicit function theorem supplies cost \(O(|\Delta a|)\). Choosing distinct locations permits a sufficiently small competing ball to miss one such support. Thus [LM] applies locally (the ambient product charts are flat), with the smooth upgrade along the ordinary \(120^\circ\) triple lines from [MN, Theorem 2.15 and Remark 2.17]. The bulk phases have no global finiteness requirement for this local argument. There is no tetrahedral point: in a tetrahedral chart all four sectors have pairwise distinct labels, whereas there are only three. In dimension three the higher singular set is absent.

The symmetry \(z\mapsto-z\) fixes \(A\) and exchanges the pure upper and lower bulk labels. Their mutual interface lies in the wall \(z=0\). A regular interface at that wall either separates the two bulk labels or cannot be an interface incident to \(A\): reflection would give another incident pair at that same regular point. Therefore the contact boundary of the upper free surface consists precisely of the smooth \(Y\)-curves in the plane. At any such point let \(\nu\) be the outward \(A\)-normal on the upper free surface and \(e\) the upwards vertical unit vector. The oriented cycle of interface normals sums to zero; its three normals are \(\nu,-e,-R\nu\), where \(R\) is reflection of the vertical component. Hence \(2\nu\cdot e=1\). In particular the upper surface is transverse to the wall. Its free sheets are compact smooth surfaces with boundary, possibly with multiple components, and with no interior singularity. Compactness and the finite local sheet descriptions give a finite regular chart cover at all contacts. They have one constant scalar mean curvature \(H_\Sigma\), with the outward sign convention, by volume-constrained first variation of the capillary problem. One pressure rather than a separate pressure on each connected component follows by using independent test variations on pairs of components and matching their volume derivatives.

Take \(\sigma=1/2\). On every component of a capillary minimizing surface \(\Sigma\), simultaneously use the parallel-offset comparison
\[
                              x_t=x+t(\nu-\sigma e).
\]
For sufficiently small signed \(t\), this gives compact embedded smooth surfaces: the ordinary normal offset is in a tubular neighborhood and the vertical translation preserves the metric embedding. At contact \(x_t\) stays on the plane exactly, and the normal at the corresponding point is the original normal, since the derivative along the surface is \(1+t\,d\nu\). Hence the angle is preserved. Transversality and compactness keep the interior strictly above the wall: this holds in a compact boundary collar by the nonvanishing inward derivative of height there, and outside it by a positive height lower bound. Separate components do not collide for small \(t\). The deformation is an admissible one of wall-bounded sets: the sheet isotopy, whose boundary velocity is tangent to the wall, extends locally to an ambient isotopy preserving the wall, using an extension in contact charts and away from the wall. Thus no volume condition is imposed on the comparison before its final reparametrization.

The normal speed is \(f=1-\sigma\nu\cdot e\ge1-\sigma>0\), also at perturbed parameters in these material coordinates. At each contact curve the outward conormal has horizontal part \(\sigma\omega_t\), where \(\omega_t\) is the outward planar normal of the wetted region: the outward free normal is \(\sqrt{1-\sigma^2}\,\omega_t+\sigma e\), as is seen from the local capillary sector. Thus the boundary term in the area derivative cancels the derivative of the wetting term \(-\sigma\,|\text{wall trace}|\) at every component. Let \(v(t)\) be the upper-chamber volume and \(C(t)\) its capillary energy. The exact first variations are
\[
           v'(t)=\int_{\Sigma_t} f\,dS_t>0,\qquad
           C'(t)=\int_{\Sigma_t}H_t f\,dS_t .
\]
Write \(C\) as a function of \(v\). At \(t=0\) the ordinary curvature under parallel offset satisfies \(H'_0=-|\mathrm{II}|^2\) in material coordinates (each principal curvature is \(\kappa/(1+t\kappa)\)); the translation has no effect. Constancy of \(H_0\) cancels the derivative of the moving flux measure in the derivative of the quotient \(C'/v'\). Hence
\[
     \left.\frac{d^2C}{dv^2}\right|_{0}
                     =-\frac{\int_\Sigma|\mathrm{II}|^2 f\,dS}
                                   {(\int_\Sigma f\,dS)^2}
                     \ \le0 .                                       \tag{10}
\]
The comparison is at positive volume with nonempty free surface, so the denominator cannot vanish.

This proves concavity of the **minimum**, not of a selected branch followed through jumps. At every positive mass there is a smooth upper support to \(F\) (twice this single comparison curve at half the volume) with nonpositive second derivative at the touching point. If a continuous function with this property lay strictly below a chord, one could subtract a sufficiently small positive-curvature parabola agreeing with the chord at the two ends; the difference has a negative interior minimum. Translating this parabola down to that minimum produces a smooth lower support of strictly positive second derivative, contradicting contact with the smooth upper support. Thus \(F\) is concave, including zero by continuity.

Moreover equality in (10) forces all upper free sheets flat. The height is harmonic on each of them, with zero boundary value at any wall contact, so no nonempty sheet of positive height can be flat and have a contact boundary. A closed flat sheet is horizontal by the same harmonicity. A connected compact embedded horizontal sheet is the entire horizontal torus; the subgraph representatives therefore give a constant thickness when all sheets are flat. In particular at any point with \(F<B\) the displayed upper support has strictly negative curvature. Since the small capillary trial has \(F<B\) on a positive interval near zero, \(F\) has no affine interval starting at zero. Concavity and \(F(0)=0\) now give
\[
                 F(a_1)+F(a_2)\ \ge\ F(a_1+a_2),                    \tag{11}
\]
with strict inequality when both \(a_i>0\): equality in the chord inequality at an interior point would make \(F\) affine on the interval from zero to \(a_1+a_2\). Thus splitting positive finite mass between two bridge transitions never improves or ties the one-bridge competitor.

## 4. Exact pure windows in the two bulk labels

We prove the following uniform compactness assertion: for \(a\) in a positive compact interval, all minimizing clusters have pure axial windows in both bulk labels once \(b,c\) are sufficiently large, uniformly in \(a,b,c\). The proof is a remote-volume-repair argument related to [L], but neither bulk mass is bounded here.

Assume a contrary sequence with the two bulk masses tending to infinity. Total perimeter is \(\le3B\). On \(N\times(0,\ell)\) for \(\ell\) in any fixed positive compact interval the relative BV inequality gives
\[
             P(D;N\times(0,\ell))
                   \ge k\,\min(|D|,B\ell-|D|)^{2/3},                \tag{12}
\]
with \(k>0\) uniform by rescaling the bounded axial interval. Partition the axial circles into equal blocks with lengths in \([1,2]\) tending to one. If all blocks of any bulk label had occupancy at most \((1-\varepsilon)B\ell\), its block relative perimeter sum, by (12), would bound its total mass uniformly: \(\min(m,B\ell-m)\) is then at least a fixed positive multiple of \(m\), and \(m^{2/3}\ge(2B)^{-1/3}m\). Thus there is a nearly pure block for each bulk label. Sliding a block of the same length from a nearly pure block of one bulk label to a nearly pure block of the other, continuity gives a half-filled block for each bulk label in turn. Translate each to the origin and use BV compactness on bounded windows. The resulting two local limit partitions have, respectively, the two bulk labels nontrivial, since the half-filled block masses converge to \(B/2\).

There is also a block with a uniformly positive amount of \(A\): otherwise all its block masses tend uniformly to zero, and summing \(k m^{2/3}\) over the blocks in (12) would diverge since the total \(a\) is bounded below. Its shifted local limit has \(A\) of positive volume and finite total volume at most \(\sup K\), so this label is nontrivial there. Take all three local limits on the same subsequence, by exhaustion.

The volume responses for \(A\) and the first bulk label of smooth compactly supported vector fields in these three local limits span \(\mathbb R^2\). Otherwise give the third label coefficient zero and let a nonzero annihilator assign coefficients to the other two. In every local limit the corresponding piecewise constant linear combination of label indicators has distributional derivative zero, hence is constant on the connected product. Among three coefficients not all equal at least one is a singleton value. The local limit where that label is nontrivial contradicts this constancy. Thus two fields selected from these limits have an invertible response matrix. Translate them back to the original tori. The first volume derivatives converge by local \(L^1\) convergence; the second derivatives of their flows and composed volume map are uniformly bounded. The inverse function theorem gives a uniform correction of both prescribed volume errors, supported in finitely many bounded axial repair windows, at area cost at most \(C|\Delta \mathbf v|\), for sufficiently small errors and uniformly bounded modified area. The correction remains available after any modification outside these windows, since their volume response there is unchanged. Overlap of the support windows does not affect the two-column response calculation.

Now fix one bulk label, and call its complement \(D\). Away from all repair windows, at an axial support point \(t\) of the pushed-forward \(D\)-volume measure, the mass \(m(s)=|D\cap(N\times(t-s,t+s))|\) is positive for every \(s>0\). For a.e. \(0<s<1\), fill this interval entirely with that bulk label and repair the volume errors remotely. The two good cuts add at most \(m'(s)\) area, and the repair costs at most \(C m(s)\) when this is sufficiently small. Thus the original relative cluster perimeter in the interval was at most \(m'(s)+C m(s)\). Extend the truncated \(D\) by empty inside the larger fixed axial window of length four, at cap cost at most \(m'(s)\). The scalar bound (12) then gives
\[
                          k m(s)^{2/3}\le 2m'(s)+C m(s).
\]
If \(m(1)\) is small enough, this implies \(m'\ge (k/4)m^{2/3}\), contradicting arbitrarily small \(m(1)\) by integrating \((m^{1/3})'\) and using positivity at all positive radii. Thus a uniform \(\delta>0\) bounds \(m(1)\) from below at every such remote support point.

Finally partition the circles into blocks with lengths in \([4,8]\). Discard the bounded number meeting the repair windows with a two-unit enlargement. The total mass of the chosen bulk label in remaining blocks still tends to infinity. If every remaining block had complement mass at least \(\delta\), (12) would again bound that total mass, since \(\min(m,B\ell-m)\ge\min(1,\delta/(8B))m\) for its block mass \(m\). There is therefore a remote block with complement mass less than \(\delta\). Its central open subinterval at distance more than one from both ends has no complement support point by the clearing estimate. This is an exact pure bulk window. The argument applies to both labels and contradicts the contrary sequence. The assertion is consequently uniform for \(a\) in any positive compact interval and for sufficiently large \(b,c\).

## 5. Finite-volume identification and exact onset bounds

Cut an isoperimetric cluster at one pure slice in each bulk label. Both arcs extend without any cost to bridges with the two pure opposite ends, reversing the axial coordinate on one arc if necessary. If the two finite masses are \(a_1,a_2\), then its area is at least \(2B+F(a_1)+F(a_2)\). By (11) this is at least \(2B+F(a)\), with strictness if both are positive. Conversely take a minimizing thickness for \(a\), start with two bulk slabs of widths \((b+a/2)/B,(c+a/2)/B\), and insert the centered chamber at one of their interfaces. This is possible whenever the two bulk masses exceed a common bound on the half thickness times \(B\), since it then stays away from the other interface. The BV volume is exactly \(a\), removing \(a/2\) from each initial bulk slab. The unchanged interface contributes \(B\), and (6) gives \(B+F(a)\) at the selected site. This proves (3) uniformly on positive compact intervals. The converse trial also works uniformly down to \(a=0\) on each bounded range by §2. At equality both arcs individually minimize their bridge costs; the zero-mass arc has just one flat bulk interface, since equality in the axial slicing estimate forces axial normals and exactly one jump.

To estimate the onset, the wrapped lens trial of [V, §3] is a bridge modification of excess area less than \(B\) for \(a<a_0\), so \(F(a)<B\). An improved upper endpoint follows by the paired lens calibration below. Let
\[
       K_{\rm lens}=\overline B_1(e/2)\cap\overline B_1(-e/2)
\]
in the unit tangent model, and let \(h_K\) be its support function on unit normals. Direct calculation gives, for \(t=|\nu\cdot e|\),
\[
  h_K(\nu)=
   \begin{cases}(\sqrt3/2)\sqrt{1-t^2},&0\le t\le1/2,\\
                 1-t/2,&1/2\le t\le1.
   \end{cases}
\]
In particular
\[
             \tfrac12\sqrt{2-t^2}\ \le h_K(\nu)\le 1-t/2,
\]
with strictness in the first inequality unless \(t=1\). The lower inequality follows by squaring; the gaps are \(1/4-t^2/2\) on the rim case and \((1-t)^2/2\) on the cap case. For a bridge, \(\phi=(\chi_{U_+}-\chi_{U_-})/2\) has total axial variation at least \(B\), by its opposite end values. Its directional jump weight is one on the bulk interface and one half on the interfaces incident to \(A\). Subtracting this directional variation from the total perimeter thus leaves at least \(P_K(A)=\int_{\partial^* A}h_K(\nu_A)\). Consequently \(F(a)\) is at least the scalar profile for volume \(a/2\) after compressing both horizontal periods by \(1/\sqrt2\): the cofactor of that compression has norm \(\tfrac12\sqrt{2-t^2}\). The rectangular scalar inequality [V, (2)] applies on the infinite product by putting bounded sets into sufficiently long finite periods without seams (and truncating finite-volume finite-perimeter sets at good slices if needed). It gives
\[
 F(a)\ \ge\ \min\{(36\pi)^{1/3}(a/2)^{2/3},
                  \ 2\sqrt{\pi(\ell_1/\sqrt2)(a/2)},\ B\}.            \tag{13}
\]
This reaches \(B\) at \(a_1\). At \(a=a_1\), equality for a minimizing centered bridge forces equality in the support inequality, so the horizontal perimeter derivatives of \(A\) vanish. Thus \(w\) is the positive constant \(a_1/B\).

We record an exact basin for any positive constant \(k\). If \(w_j\to k\) in \(L^1\), then for all sufficiently late \(j\) one has \(\Phi(w_j)\ge B\), with equality only for constants. To see this, put \(t=k/2,\ \mu=|\{w_j<t\}|,\ \delta=|\{w_j=0\}|\); then \(\mu\to0\). The coarea total variation of \(w_j\wedge t\) is at least \(c t\sqrt\delta\) since every sublevel of threshold in \((0,t)\) contains the holes and has area at most \(\mu\le B/2\). Its a.c. derivative is supported within \(\{w_j<t\}\), and its singular variation is at most that of \(w_j\). The same mass inequality as in (7) gives
\[
                    G(w_j)\ge\sqrt{4\mu^2+c^2t^2\delta}-2\mu .
\]
If \(\delta>0\), this is strictly larger than \(\delta\) for sufficiently late \(j\), since \(c^2t^2>4\mu+\delta\). If \(\delta=0\) then \(G\ge0\), with equality only for zero distributional derivative. This proves the basin.

If masses with \(F<B\) tended to \(a_1\), BV compactness and lower semicontinuity would give at the limit the constant minimizer just proved there, contradicting the basin. Thus \(a_e<a_1\). Monotonicity, continuity, the lens trial and constant competitor give the stated plateau. The same basin shows that a limit of minimizers from masses tending up to \(a_e\) from below is nonconstant at \(a_e\), giving coexistence. Above \(a_e\), any nonconstant minimizer could be axially compressed to a strictly smaller energy at a still larger-than-\(a_e\) volume: the positivity set remains unchanged and either a.c. nonzero gradient or positive singular derivative strictly decreases its contribution in (1). This contradicts the plateau, proving the scalar equality claim.

## 6. Leading coefficient and uniform deficiency

For \(a\in[a_0/2,b_0]\), (3) holds with one bulk bound, and determines deficiency exactly by \(a<a_e\). For \(0<a<a_0/2\), the centered trial of §5 already gives strict deficiency under the same or a larger uniform bulk bound, because \(F(a)<B\). This proves the uniform criterion stated in the theorem, even though the pure-cut proof of the profile itself is only uniform with \(a\) bounded away from zero. For \(\min(a,b,c)\ge b_0\), deficiency is impossible by [V].

Increase \(H\) if necessary to have \(H>b_0\). In the simplex of physical volumes with total \(V=Bh\), consider three disjoint strips where one designated volume \(a\) satisfies \(0<a<b_0\) and both others are at least \(H\). The complement of these strips within the potentially deficient set has at least two volumes \(<H\); in the ordinary two-volume coordinates its area is \(O(1)\) as \(h\to\infty\). On each strip the deficient coordinate area is exactly
\[
                     \int_0^{a_e}(V-2H-a)\,da
                       =a_e V-2H a_e-\tfrac12 a_e^2
\]
for all sufficiently large \(h\). Divide the sum of three such areas and the \(O(1)\) remainder by \(V^2/2\). This proves (4). In particular the sharp-order result for the whole simplex is refined to a genuine limiting coefficient given by the single scalar capillarity threshold, not by a relaxation with an unknown two-bridge choice.

## References and scope

- [V] [The very-long-three-torus Double Slab conjecture, with sharp order of the exception set](https://github.com/blakestone-x/math/commit/ed285303758c2fc9ae8a1eaa8fbc5219e1424fba), batch 3452, exact theorem SHA-256 dc612e732de6312016bebaa92283a0c543e844770a988419ec60f189a1310639.
- [L] [Exact long-period cluster stabilization](https://github.com/blakestone-x/math/blob/a64527e210be5aefc8cc8f0a7a156d164e070f55/Square-Partitions/exact-long-period-cluster-stabilization-3435/theorem.md), §§1–3 for the related fixed-physical-mass repair and remote clearing method.
- [St] M. Chlebík, A. Cianchi and N. Fusco, [The perimeter inequality under Steiner symmetrization: cases of equality](https://annals.math.princeton.edu/wp-content/uploads/annals-v162-n1-p10.pdf), Lemma 3.4. [BVF] F. Cagnetti, M. Colombo, G. De Philippis and F. Maggi, [Rigidity of equality cases in Steiner's perimeter inequality](https://arxiv.org/pdf/1309.1639), Corollary 3.4.
- [LM] G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. II. The three-dimensional case](https://arxiv.org/pdf/1505.06709v1), Theorem 1.1 and §2.2, local minimizing-cluster regularity. [MN] E. Milman and J. Neeman, [The Structure of Isoperimetric Bubbles on \(\mathbb R^n\) and \(\mathbb S^n\)](https://arxiv.org/pdf/2205.09102v4), Theorem 2.15, Remark 2.17 and Lemma 2.20.
- Standard BV compactness, coarea, trace and scalar chain rules are used in flat product coordinates. No regularity of arbitrary finite-torus competitors is assumed in the pure-window proof.

Literature screen December 17, 2026: rectangular long-torus double bubbles, capillary perimeter and one-chamber contact-angle profiles, scalar anisotropy comparisons, and minimizing cluster regularity. The scalar plateau constant in (1) is not evaluated in closed form. No external peer review or formal verification is claimed.
