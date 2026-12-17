# A first-order Double Slab phase boundary under elongation

## Statement

On the orthogonal flat torus of side periods \((1,1,h)\), \(h\ge1\), prescribe three positive volume fractions \(\mathbf v=(v_1,v_2,v_3)\) with sum one. Count each interface once. The Double Slab normal to the third coordinate, abbreviated a \(z\)-slab partition, always has area \(3\). After pullback to the unit cube torus, write the physical perimeter as
\[
 P_h(\mathcal E)=\int_{\Sigma_{\mathcal E}}
     \sqrt{h^2(\nu_1^2+\nu_2^2)+\nu_3^2}\,dS,\qquad
 J(h,\mathbf v)=\min_{\mathbf v}P_h .
\]
Here \(dS\) and the unit normals are measured on the cube, and \(\Sigma\) counts the interfaces once. All comparisons use fixed fractions, not fixed physical volumes as \(h\) varies.

**Theorem.** There is a finite locally Lipschitz critical elongation \(H(\mathbf v)\ge1\) on the positive fraction simplex with the following properties.

1. For \(1\le h<H(\mathbf v)\), \(J(h,\mathbf v)<3\). For \(h\ge H(\mathbf v)\), the value is \(3\). For \(h>H(\mathbf v)\) every minimizer is a \(z\)-slab partition. If \(H(\mathbf v)>1\), at \(h=H(\mathbf v)\) a \(z\)-slab partition coexists with a non-\(z\)-slab minimizer.
2. At every \(h_0=H(\mathbf v)>1\), the one-sided aspect derivatives, with fractions fixed, are
\[
 \partial_h^-J(h_0,\mathbf v)=
       \max_{\mathcal E\in\mathcal M_*(h_0,\mathbf v)}\tau_{h_0}(\mathcal E)>0,
 \qquad
 \partial_h^+J(h_0,\mathbf v)=0,
 \tag{1}
\]
where \(\mathcal M_*(h_0,\mathbf v)\) consists of the minimizing clusters there that are not \(z\)-slab partitions, and
\[
     \tau_h(\mathcal E)=\int_{\Sigma_\mathcal E}
      \frac{h(\nu_1^2+\nu_2^2)}
           {\sqrt{h^2(\nu_1^2+\nu_2^2)+\nu_3^2}}\,dS .
\]
3. Let \(d\) be any tangent vector to the fraction simplex (\(\sum_i d_i=0\)). With \(p_{\mathcal E}\) the stationary area multiplier for the three fractions at fixed \(h_0,\mathcal E\) (defined modulo a common additive constant), the **Hadamard directional derivative**, with \(t\downarrow0\) and \(d_t\to d\), is
\[
 \lim_{t\downarrow0}\frac{H(\mathbf v+t d_t)-H(\mathbf v)}{t}
  =
 \begin{cases}
  \displaystyle\max_{\mathcal E\in\mathcal M_*(h_0,\mathbf v)}
             \frac{-p_{\mathcal E}\cdot d}{\tau_{h_0}(\mathcal E)},
                       & h_0>1,\\[7pt]
  \displaystyle\max\left\{0,\
    \max_{\mathcal E\in\mathcal M_*(1,\mathbf v)}
             \frac{-p_{\mathcal E}\cdot d}{\tau_1(\mathcal E)}\right\},
                       & h_0=1 .
 \end{cases}                                                   \tag{2}
\]
The sets in these maxima are nonempty and compact and their denominators are positive. In the \(h_0=1\) case they include the two transverse coordinate Double Slab orientations, whose pressure vectors are zero. All statements distinguish the aspect kink (1) from any unproved kink along a purely isotropic volume ray.

As an application, for \((u,u,1-2u)\), \(0<u\le1/3\), let \(b(h)\) be the supremum of the values of \(u\) with \(J(h,(u,u,1-2u))<3\). Then \(0<b(h)<1/3\) for every finite \(h\ge1\), \(b\) is strictly decreasing and right-continuous on \([1,\infty)\), and \(b(h)\to0\) as \(h\to\infty\). This does not assert left continuity, equality with a candidate cubic cutoff, or determine a different aspect transition at fixed unequal fractions.

## 1. The BV separation and positive stretching response

The area formula for \(\mathrm{diag}(1,1,h)\) gives the displayed \(P_h\); normalized cubic volumes are precisely physical fractions. The reference \(z\)-slab \(S\) with smallest fraction \(\rho\) has a positive cubic BV basin: if a partition of cubic area at most \(3\) has mismatch less than \(\rho^3/192\) from \(S\), then it is a coordinate Double Slab [B, Theorem 1 and §2]. This basin does not require equal competing volumes. In using the basin for a convergent sequence, the other two slab orientations are excluded automatically once the sequence is close enough to the fixed \(S\): for a slab normal to \(x\) or \(y\) with any fractions \(w_i\), the overlap of its \(i\)-th label with the \(i\)-th label of \(S\) is exactly \(w_i v_i\) by independent coordinates. Thus the mismatch is \(1-\sum_i w_i v_i\ge1-\max_i v_i>0\). Consequently a sequence of non-\(z\)-slab partitions of area at most \(3\) cannot converge to any positive-volume \(z\)-slab.

Write \(r^2=\nu_1^2+\nu_2^2\) and \(q_h=\sqrt{h^2r^2+\nu_3^2}\); \(1\le q_h\le h\) on the unit sphere. Fix any compact subset \(K\) of the positive simplex. There is \(\eta_K>0\) such that whenever a non-\(z\)-slab partition has fractions in \(K\), \(h\ge1\), and \(P_h\le3\),
\[
                          \int_\Sigma r^2\,dS\ge\eta_K.         \tag{3}
\]
Otherwise its cubic perimeters are at most \(3\), and Cauchy–Schwarz forces the horizontal variations of all chamber indicators to tend to zero. An \(L^1\) subsequential limit exists by BV compactness, depends only on \(z\), has three positive volumes in \(K\), and has cube area at most \(3\). Each nontrivial one-dimensional chamber has at least two jumps; the total therefore has at least three jumps, with equality only for a \(z\)-slab partition. This contradicts the preceding basin. The lower bound (3) gives \(\tau_{h'}(\mathcal E)\ge\eta_K\) for this fixed cluster at *every* \(h'\ge1\), since \(h'r^2/q_{h'}\ge r^2\).

Also, for all sufficiently large \(h\), uniformly for \(\mathbf v\in K\), the only partitions with \(P_h\le3\) are \(z\)-slabs. Indeed \(P_h\ge h\int_\Sigma r\ge h\int_\Sigma r^2\), so (3) rules out a non-\(z\)-slab for \(h>3/\eta_K\). This compactness argument gives a finite threshold without claiming a numerical value for \(\eta_K\).

## 2. Threshold, compactness and locally uniform volume adjustments

For fixed fractions \(J\) is continuous and nondecreasing in \(h\), with \(J\le3\). The integrands increase pointwise and satisfy \(|\partial_h q_h|\le1\); testing any minimizer at the other aspect gives \(|J(h,\mathbf v)-J(k,\mathbf v)|\le3|h-k|\). BV compactness after any fixed affine map gives existence and lower semicontinuity. For continuity as fractions also vary, and for later estimates, we use the following elementary uniform volume adjustment.

For fractions in \(K\), partitions of cubic perimeter at most \(3\) form a relatively compact \(L^1\) family with positive limiting volumes. For any limiting partition, the two independent first volume derivatives can be realized by smooth fields: if a vector of coefficients annihilates all such derivatives, the corresponding piecewise constant linear combination of the chamber indicators has distributional gradient zero and hence is constant on the connected torus. All three coefficients must then be equal. Choose two independent such flows near each limit. Volume and its derivatives under a fixed smooth flow are integrals of the transported volume Jacobian against the chamber indicators. The two-by-two volume response therefore remains nonsingular nearby in \(L^1\), with uniformly bounded inverse on a smaller neighborhood. Compactness gives finitely many such neighborhoods and flow pairs. The inverse function theorem supplies an exact adjustment from \(\mathbf v\) to nearby \(\mathbf w\) by parameters \(O(|\mathbf w-\mathbf v|)\), uniformly. For \(h\) in any fixed compact interval this costs at most \(C|\mathbf w-\mathbf v|\) in \(P_h\): the area integrand after a smooth diffeomorphism is the fixed norm \(q_h\) applied to its cofactor action on the normals, and all flow derivatives and the cubic perimeter are bounded. This proves the required volume continuity and will also apply later to non-minimizing corrected competitors.

Let \(H(\mathbf v)=\inf\{h\ge1:J(h,\mathbf v)=3\}\). The previous section proves finiteness and local boundedness, and continuity in \(h\) proves the two value alternatives in part 1. At \(h>H(\mathbf v)\) any non-\(z\)-slab minimizer would have strictly smaller \(P_{H(\mathbf v)}\) by (3), impossible. At \(H(\mathbf v)>1\) take minimizers at smaller aspects tending to it; their \(L^1\) limit is a minimizer there by lower semicontinuity for the fixed anisotropic perimeter and uniform variation of the integrand with \(h\). The limit cannot be a \(z\)-slab by the basin, since the approximating clusters have cubic area at most \(3\) and are not \(z\)-slabs. At \(H=1\) the other two coordinate slab orientations are minimizing, and are not \(z\)-slabs.

To prove locally Lipschitz dependence, choose nearby fractions \(\mathbf v,\mathbf w\in K\) and assume \(H(\mathbf v)>H(\mathbf w)\). In particular \(H(\mathbf v)>1\), so choose a non-\(z\)-slab minimizer at the larger threshold. At aspect \(H(\mathbf w)\) its area is at most
\[
                         3-\eta_K[H(\mathbf v)-H(\mathbf w)]
\]
by integrating (3) in the aspect variable. Correct its fractions to \(\mathbf w\), using the locally uniform bound \(C|\mathbf v-\mathbf w|\) of the preceding paragraph and a common upper bound on both thresholds. At \((H(\mathbf w),\mathbf w)\) the new area is at least \(3\). Therefore \(H(\mathbf v)-H(\mathbf w)\le(C/\eta_K)|\mathbf v-\mathbf w|\). Exchanging the two vectors gives the Lipschitz claim, including pairs where one threshold is \(1\).

## 3. First variations and differentiation of the critical graph

We record the precise compactness needed for the derivative claims. If \(h_j\to h_0\) and \(\mathbf v_j\to\mathbf v_0\) are positive and the partitions \(\mathcal E_j\) minimize, every \(L^1\) convergent subsequence converges to a minimizer at \((h_0,\mathbf v_0)\). Continuity of \(J\) and the aspect-integrand bound imply \(P_{h_0}(\mathcal E_j)\to P_{h_0}(\mathcal E_0)\). Under the *fixed* affine map \(\mathrm{diag}(1,1,h_0)\), this is ordinary total-perimeter convergence. Lower semicontinuity of the three single-chamber perimeters, and the fact that their sum is twice total perimeter, imply strict BV convergence of each chamber there. Thus integrals of continuous position-normal integrands (in particular even normal integrands on the total interface) converge, by the strict BV continuity theorem for the polar derivative measure [BV]. Pulling back by the fixed affine map preserves this conclusion for the relevant integrands. It gives continuity of \(\tau\), and of every first area derivative under a fixed smooth flow. First volume derivatives are continuous directly in \(L^1\).

The value \(p_{\mathcal E}\) is the unique multiplier modulo the common constant on the tangent plane of fractions. Indeed, for a minimizing cluster, the area first derivative vanishes on the kernel of the volume first derivative by correcting a smooth variation via the two independent fields; this makes it the linear functional \(p_{\mathcal E}\) on the fraction responses. In a converging sequence of minimizers, the fields for its limit can be used eventually for all members, so both volume-response matrices and area first derivatives converge and the normalized pressure vectors converge. The same two fields give the expansions below along exact volume changes, with \(O(t^2)\) uniform along a fixed converging subsequence: volumes under the fixed smooth maps have uniformly bounded second derivatives, and the area cofactor formula and bounded perimeters give the corresponding bound for area as a function of flow parameters and \(h\). This uses no uniqueness or stability of the minimizer.

At \(h_0=H(\mathbf v)>1\), the fixed competing minimizers give
\[
 J(h_0-t,\mathbf v)\le 3-t\tau_{h_0}(\mathcal E)+O(t^2)\qquad(t\downarrow0).
\]
Conversely a minimizing \(\mathcal E_t\) at the smaller aspect, tested unchanged at \(h_0\), gives
\[
 3\le P_{h_0}(\mathcal E_t)
        = J(h_0-t,\mathbf v)+t\tau_{h_0}(\mathcal E_t)+O(t^2).
\]
Passing to a convergent subsequence by the strict continuity just established and noting that any \(z\)-slab has \(\tau=0\) proves the maximum formula (1). Uniform positivity (3) on the minimizing non-\(z\)-slabs proves the strict inequality. The right derivative is zero by the plateau in \(h\).

For (2), fix \(\mathbf v_t=\mathbf v+t d_t\), \(d_t\to d\), and write \(h_0=H(\mathbf v)\). The set of non-\(z\)-slab minimizers at \((h_0,\mathbf v)\) is compact in the required \(L^1\) topology, since if a sequence of them converged to a \(z\)-slab its cubic perimeters would be at most \(3\) and the BV basin would give a contradiction. Thus (3) and continuity make the maximum in (2) well defined.

For a fixed such minimizer \(\mathcal E\) and a real \(c\) with \(h_0+t c\ge1\), volume adjustment and aspect change give a competitor of area
\[
           3+t[\,c\tau_{h_0}(\mathcal E)+p_{\mathcal E}\cdot d_t\,]+O(t^2).
\]
For \(c\) less than the maximum of the ratio in (2), some non-\(z\)-slab gives a strictly deficient competitor for small positive \(t\). This bounds \(\liminf (H(\mathbf v_t)-h_0)/t\) below by that maximum if \(h_0>1\), and below by its positive part if \(h_0=1\) (where the nonnegative lower bound is automatic).

For the upper bound along a subsequence taking the limsup, let \(h_t=H(\mathbf v_t)\), \(c_t=(h_t-h_0)/t\). These ratios are bounded by the Lipschitz theorem. If \(h_0=1\), a limsup of zero already proves the upper bound, so otherwise pass to a subsequence with \(h_t>1\); if \(h_0>1\) this holds eventually anyway. At each \(h_t\) choose a non-\(z\)-slab minimizing cluster \(\mathcal E_t\) with area \(3\), and extract a limit \(\mathcal E\) at \((h_0,\mathbf v)\). It remains a non-\(z\)-slab by the basin. Correct the volumes of \(\mathcal E_t\) to \(\mathbf v\) and evaluate at \(h_0\). Its area is
\[
 3-t[\,c_t\tau_{h_t}(\mathcal E_t)+p_{\mathcal E_t}\cdot d_t\,]+O(t^2).
\]
This must be at least \(J(h_0,\mathbf v)=3\). Pass to the limit using exact first-variation continuity and \(\tau_{h_0}(\mathcal E)>0\). The limiting \(c_t\) is at most \(-p_{\mathcal E}\cdot d/\tau_{h_0}(\mathcal E)\), giving precisely the asserted upper bound. In particular no smoothness of the geometric coexistence boundary in a fixed aspect slice was presumed.

## 4. The equal-fraction application and its limits

At \(u=1/3\) the cubic profile is \(3\) with only coordinate Double Slabs throughout a neighborhood [B, part 1]; stretching preserves the value \(3\) by monotonicity. At each finite \(h\), two disjoint small Euclidean balls of volumes \(hu\) in the physical torus give area tending to zero as \(u\to0\). Thus \(0<b(h)<1/3\). Continuity gives \(J(h,(b(h),b(h),1-2b(h)))=3\). If \(h'>h\), this fraction vector has \(h'>H(\mathbf v)\), and by the local continuity of \(H\) so do a neighborhood of its fractions. Also every \(u>b(h)\) remains nondeficient by monotonicity. Hence \(b(h')<b(h)\). The supremum over the open deficient set shows \(b\) is lower semicontinuous: any strictly deficient \(u\) persists at nearby aspects. Combined with monotonicity this proves right continuity, not left continuity. Finally, uniform eventual slabs on every compact subset of the positive simplex give \(b(h)\to0\).

In fact at any \(h>1\), the left limit of \(b\) is the supremum over \(u\) with either deficiency at \(h\) or a non-\(z\)-slab minimizing tie at \(h\). For the lower inequality use \(H(\mathbf v)\ge h\) at such a point, so it is deficient for every \(h'<h\) close enough. For the reverse take deficient \(u_j\) approaching that left limit at \(h_j\uparrow h\). Their limit is in the positive simplex and below \(1/3\) (use the uniform cubic neighborhood above), and continuity of \(H\) gives \(H(\mathbf v)\ge h\). If its threshold equals \(h>1\), part 1 gives the tie. Thus any possible left jump is governed by a tie higher than the largest strictly deficient value on the same ray; it is not ruled out by the present argument.

## Exact starting inputs

* [B] [The Double Slab persists across all scalar slab ties on the cubic three-torus](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), exact theorem SHA-256 dc43933be5f18dbd82891985a5bef50595b327601c2ae712ba07ded9e841974b, part 1 and §2. Only the BV basin and the cubic neighborhood of equal fractions are used.
* [BV] L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford University Press, 2000, §2.6 and Chapters 3–4, strict continuity of the polar derivative measure, compactness, and the finite-perimeter partition area formula.

The theorem tracks the aspect boundary at fixed fractions. It does not solve the cubic equal-fraction transition, a first-order rectangular transition with a Cylinder String as reference, or the full three-torus isoperimetric classification. No claim of historical priority, outside peer review, or formal proof-assistant verification is made.
