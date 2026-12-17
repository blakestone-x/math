# Exact cubic Double Slab–Cylinder String crossover for coincident axial fiber supports

## Theorem

On the unit cubic three-torus take volumes \((u,u,1-2u)\) and count each interface once. Assume that for at least one coordinate axis, **almost every fiber circle either meets both small labels \(A,B\) in positive length or meets neither in positive length**. No equality of their lengths on individual fibers is assumed, and the labels need not be supported in opposite half-periods.

For \(.543\le 2u\le .544\) the exact minimum in this class is
\[
                        \min\{3,\ 4u+\pi/3+\sqrt3/2\}.
\]
Only coordinate Cylinder Strings minimize below \(u_C=(3-\pi/3-\sqrt3/2)/4\), only Double Slabs above, and exactly these two model families at \(u_C\). The classifications include translations and coordinate choices and are modulo null sets. In the stated class one may choose the axis for the test; all listed models admit such an axis.

For arbitrary competitors there is also an error estimate. For each choice of a coordinate fiber direction, let \(D_0\) be the base area on which just one small label occurs and the union does not fill the fiber, and \(D_1\) the corresponding base area on which just one small label fills the fiber. Then throughout the same volume interval
\[
                  P\ge \min\{3,\ 4u+\pi/3+\sqrt3/2\}-D_0-2D_1 .     \tag{A}
\]
Thus an undercut of the model scores would require a positive costed area of one-label-only fibers in **every** coordinate direction. Neither assertion proves an unrestricted cubic crossover.

## 1. Projected counts and two gradient costs

Write the space as \(T_y^2\times S_x^1\) for the chosen axis, \(U=A\cup B\), and \(s(y)=|U_y|\in[0,1]\). Then \(s\in BV(T^2)\), \(\int s=\mu=2u\). Push the vector \((|\nu_x|,-\nu_y)\) from the reduced boundary of \(U\) to the base. The first density is \(N_E(y)\), the count of ends of the \(U\)-intervals on a fiber, by BV slicing. The second component is \(Ds\) by testing against base functions. Consequently the pushed perimeter dominates the variation of this vector measure, with absolutely continuous density at least \(\sqrt{N_E^2+|\nabla s|^2}\) and singular part at least \(|D^s s|\). Separately the pushed \(A,B\) interface dominates the count \(N_{AB}(y)\) of their mutual transitions on a fiber. A third interface or a horizontal-normal part discarded in these inequalities only adds cost.

In a partly filled fiber containing both small labels, either \(N_E\ge4\) (an even count) or \(N_E=2\), in which case their one union interval contains at least one \(A,B\) transition. Thus for \(0<s<1\) the cost is at least
\[
      \min\{1+\sqrt{4+|\nabla s|^2},\ \sqrt{16+|\nabla s|^2}\}.
\]
For \(s=1\) with both small labels it is at least 2 by the circle transition count. For \(s=0\) the basic lower bound is zero. For \(0\le p\le1\) put
\[
             G(p)=\min\{1+2\sqrt{1-p^2},\ 4\sqrt{1-p^2}\},
       \qquad K(d)=\sup_{0\le p\le1}\{p d+G(p)\},\quad d\ge0 .
\]
The vector Cauchy inequality for each of the two original costs shows that their minimum dominates \(K\), and it follows that
\[
 \mathcal P(s)=2|\{s=1\}|+
     \int_{\{0<s<1\}}K(|\nabla s|)\,dy+|D^s s|(T^2)\le P.          \tag{1}
\]
If only one small label occurs on a partly filled fiber, the bound is still at least \(\sqrt{4+|\nabla s|^2}\), losing at most 1 relative to \(K\le1+\sqrt{4+d^2}\). A fiber filled by just one label loses at most 2. There is no change in the singular bound. This proves (1) with \(P+D_0+2D_1\) replacing \(P\) for arbitrary partitions.

For later use \(K(0)=3\) and \(K(d)>3\) for \(d>0\) by taking small \(p>0\). The two intercept branches switch at \(p_*=\sqrt3/2\). At \(p>p_*\) the first underlying cost \(1+\sqrt{4+d^2}\) is strictly larger than \(p d+G(p)\), since its support intercept is \(1+2\sqrt{1-p^2}>4\sqrt{1-p^2}\). The second supports this affine bound exactly at \(d=4p/\sqrt{1-p^2}\).

## 2. The scalar lower bound uses the same certified range dual

Let \(m(v)=|\{s>v\}|\), \(r=|\{s=1\}|\), \(R=|\{s>0\}|\), and \(g\) the square two-torus scalar perimeter profile from [H, §1]. Then \(r\le\mu\le R\) and \(\int_0^1 m(v)\,dv=\mu\). Take an affine \(T(a)\le g(a)\) on \([r,R]\), and put \(p_a=\max(T(a),0)/g(a)\) when \(g(a)>0\), and \(p_a=0\) otherwise. With \(p(v)=p_{m(v)}\), the weighted BV derivative bound and coarea give
\[
              \mathcal P(s)\ \ge\
                    2r+T(\mu)+\int_r^R G(p_a)\,da.                \tag{2}
\]
Here are details starting from the possibly discontinuous distribution, to account for all jumps and level atoms. On \(\{0<s<1\}\) the gradient term uses \(p(s)|\nabla s|\) and the offset \(G(p(s))\). The primitive of \(p(v)\), \(0\le p\le1\), has its total-variation charge on the singular part paid by \(|D^s s|\), by the BV chain rule or weighted coarea. The total derivative charge is \(\int_0^1 p(v)P_{T^2}(\{s>v\})\,dv\ge\int_0^1 T(m(v))\,dv=T(\mu)\). At points where \(g(m(v))=0\), this still holds because \(T(m(v))\le0\).

To handle the offset, on values \(0<v<1\) of zero level area, the map from \(s\) to descending mass rank \(m(s)\) pushes area forward exactly to Lebesgue measure in the corresponding portion of \([r,R]\). The rank interval skipped at a level \(v\) of positive area is \([m(v),m(v)+|\{s=v\}|]\), up to endpoints. This follows by the decreasing rearrangement \(s^*(a)=\sup\{v:m(v)>a\}\): it has the same distribution as \(s\), equals \(v\) on that skipped interval, and otherwise \(m(s^*(a))=a\) for a.e. \(a\). To see the last identity, the one-sided values of \(m\) at \(s^*(a)\) bound \(a\), and agree whenever there is no atom. At an interior level atom \(\nabla s=0\) a.e. on the level, so \(K(0)=3\) pays the entire integral of \(G(p_a)\le3\) over its rank interval. Thus exactly the offset integral in (2) is charged without pretending \(s\) has no plateaus. The endpoints \(s=0,1\) use their separate costs in (1), not the interior offset.

Writing \(S(a)=\sqrt{1-p_a^2}\), the right side of (2) is
\[
        2\left[r+\tfrac12 T(\mu)
                   +\int_r^R\min\{2S(a),S(a)+1/2\}\,da\right].
\]
This is precisely **twice** the range lower bound certified in [H, (6), §§4–5]. Its two exterior rectangles, analytic corner and all integer witness bytes are unchanged. Consequently whenever \([r,R]\) is not central, the bound exceeds 3 except possibly when \(r=0,R=1\). At that exceptional corner take \(T=0\): directly (1) has baseline 3 and equality requires \(\nabla s=0\) a.e. and no \(D^s s\), so \(s\) is constant on the connected base.

If \([r,R]\subset[1/\pi,1-1/\pi]\), apply instead the level-dependent calibration
\[
                  p(v)=\sqrt{1-v^2/4},\qquad G(p(v))=2v
                      \quad(0<v<1).
\]
This exact pointwise offset, counted on the mixed set and with \(2|\{s=1\}|\), gives \(2\mu\). The coarea charge is at least \(2\int_0^1 p(v)\,dv\), because \(g(m(v))=2\). Thus (1) is at least \(2\mu+\pi/3+\sqrt3/2\). This proves the claimed minimum lower bound, and (A) by the earlier count adjustment. Both model geometries meet the coincident-support condition (choose the slab axis for Double Slab, and the chain direction for Cylinder String) and attain the listed areas, proving sharpness.

## 3. Equality: reconstruction from the projected measures

In the corner \(r=0,R=1\), equality gives the constant \(s=\mu\in(0,1)\). In (1) equality at almost every fiber forces \(N_E=2,N_{AB}=1\). The two projected perimeters saturate their counts: \(|\nu_x|=1\) on all interfaces, since their sum of areas equals their sum of projected counts. All distributional derivatives in base directions vanish. The cluster therefore depends only on \(x\), with exactly three unit jumps around its fiber circle. This is the coordinate Double Slab.

In the central case, equality in the level calibration forces \(D^s s=0\). One rigorous way to see strictness for all singular parts, including jumps, is to restrict weighted BV coarea to a null set supporting \(D^s s\). It compares the singular variation \(\int_0^1 P(\{s>v\};\text{null set})\,dv\) with its derivative charge after multiplying by \(p(v)<1\) for every \(0<v<1\). Equality eliminates this variation. In the mixed set equality also forces
\[
                  |\nabla s|=4p(s)/\sqrt{1-p(s)^2}=8p(s)/s>0          \tag{3}
\]
and excludes the first projected-cost branch. Thus \(N_E=4,N_{AB}=0\) there. The excess singular part of projected perimeter must vanish since it was discarded in (1) and \(D^s s=0\). On the core \(s=1\), the perimeter saturates the count \(N_{AB}=2\); on \(s=0\) there is no perimeter left.

The equality levels \(\{s>v\}\) are bands in the base. More explicitly there are no interior level atoms by (3) and the a.e. vanishing of the gradient on a constant level set. Also no open interval of intermediate values can be omitted in measure: since both pure sets have positive measure in this central range, composing the \(W^{1,1}\) function \(s\) with a bounded linear truncation across such a gap would be a nonconstant function with zero gradient on the connected torus. Therefore for each interior level the area lies strictly between \(r\) and \(R\), so the strict-plateau band equality of the scalar profile applies. By nesting, bands at a.e. levels all use the same coordinate orientation (a positive proper coordinate band cannot be contained in a proper perpendicular one). After a coordinate permutation write \(s=s(\eta)\) with third coordinate \(z\) passive. The core and support are nested circle intervals. On the two tail intervals the one-variable \(s\) is continuous, absolutely continuous, and respectively increasing or decreasing by this nesting. Equation (3) fixes the two profiles: compose with the primitive of \(v/(8\sqrt{1-v^2/4})\) to get derivative \(+1\) or \(-1\) on the two tails. Hence the tails have equal width, align the centers of all level bands, and trace the circular-section profile against a core interval of width \(x\).

We next check the phase geometry, not just the union thickness. In the mixed set, equality in the projected \(U\)-perimeter norm makes the unit vector \((|\nu_x|,-\nu_y)\) constant on the reduced-boundary part of almost every fiber, given by the direction of \((4,\nabla s)\). This follows by testing the pushforward against its unit direction, with pointwise saturation of the Cauchy norm bound. Its \(z\) component is zero. The same is true for the two \(A,B\) contacts on the core, because their area equals their \(x\)-projected count, and there are no other interfaces or a base singular perimeter part. Thus the cluster does not depend on the third coordinate \(z\).

On a mixed fiber the four \(E\)-contacts and no \(A,B\) transition imply one \(A\)-interval and one \(B\)-interval separated by two \(E\)-intervals. Each small label has two outside contacts. The common normal direction, divided by \(|\nu_x|\) to convert to a fiber count, shows that their length derivatives in \(\eta\) are each \(s'/2\) and their absolute boundary fluxes are each \(|s'|/2\). This is equality in the same slicing computation, separately for the two endpoints of each small label, since their \(U\)-outward normal is its own outward normal there. The lengths vanish at the zero end of the tail, hence each equals \(s/2\). The absolute flux also makes the interval slices locally \(L^1\)-Lipschitz away from the tip; local lifts of both endpoints are Lipschitz by the symmetric-difference formula for overlapping intervals. Their two endpoint speeds have absolute value \(|s'|/4\) by the common direction of the \(U,E\) normals, so the interval center is fixed as its length grows or shrinks. On the core the two \(A,B\) interfaces have horizontal normal in the \(x\)-direction, so their positions are constant in \(\eta\). At each core end the traces match those from the tails because there is no projected singular perimeter. There the two tail intervals tend to complementary intervals of length \(1/2\). Thus their centers are exactly half a period apart and match across both tails. This gives the two straight core separators and four exterior radius-\(1/2\) arcs of the coordinate Cylinder String. Its width is fixed by the volume and equals \(x=2u-(\pi/3-\sqrt3/2)/2\).

The outer-tail and corner lower bounds are strict except for the two mechanisms just classified. At the tie they do not create additional geometries.

## References and unchanged certificate

- [H] [Exact Double Slab–Cylinder String crossover for axially separated labels in the cubic three-torus](https://github.com/blakestone-x/math/blob/0beb5050bd97c8e516f352088d7caa6c6a42ba57/Square-Partitions/cubic-half-support-crossover-and-separation-3478/theorem.md), exact theorem SHA-256 `f98d02cd40e3d16c5f6dc2df492b71e8046aef3f7f99f09ab336f568d982bd0d`, especially (6) and §§4–5. The two exterior range bounds in this proof are twice the same checked expressions, with the same \(\mu\) interval. Checker SHA-256 `1cd8cda89e04105385119e671305bb7198053a8173b77cb37c81d2fb469d2536`, replay SHA-256 `c472e7b1f341ae8e7fccd61d45d14719bac994cb2ab73829c4a3d05b5b163733`; no new computational assumptions.
- [C] M. Carrión Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), model shapes and original broader phase conjecture. The result here is an exact comparison under a different, explicit support condition, not the whole conjecture.
- [3409] [The Double Slab persists across all scalar slab ties on the cubic three-torus](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), model competitor and invariant comparison.

Primary literature screened December 17, 2026. No claim of historical priority, external peer review, or unrestricted cubic classification is made.
