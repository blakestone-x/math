# Exact long-period stabilization of fixed-volume clusters and the eventual Double Slab scaling law

## Results

Let \(N\) be any connected closed smooth Riemannian manifold of positive dimension, \(n=1+\dim N\), and let \(k\ge1\) be the number of occupied chambers. Count each interface once in a finite-perimeter partition \((E_1,\ldots,E_k,E_0)\), where \(E_0\) is the exterior. On
\[
       M_h=N\times(\mathbb R/h\mathbb Z), \qquad
       M_\infty=N\times\mathbb R
\]
with their product metrics, write \(\mathcal J_h(\mathbf a)\) and \(\mathcal J_\infty(\mathbf a)\) for the corresponding infima at **fixed physical volumes** \(|E_i|=a_i>0\) of the occupied chambers. On the infinite product only the occupied chambers have prescribed finite volume; the exterior has infinite volume.

**Theorem 1 (exact stabilization).** For any compact \(K\subset(0,\infty)^k\), there exists a finite \(h_K\) such that for every \(\mathbf a\in K\) and every \(h\ge h_K\),
\[
                         \mathcal J_h(\mathbf a)=\mathcal J_\infty(\mathbf a).
 \tag{1}
\]
For these \(h\), every finite-period minimizer has a pure exterior axial interval, so a cut there lifts it to an infinite-product minimizer. Moreover, the occupied parts can be packed by translations of finitely many axial pieces into a bounded axial interval of length uniform on \(K\), keeping both volumes and interface area exactly. In particular \(\mathcal J_\infty\) is attained and has a bounded-axial-support minimizer for every prescribed positive vector.

The proof applies to arbitrary minimizing BV clusters. It does not assume connectedness, regularity at junctions, a component-count theorem, or prior compactness/existence of an infinite-product minimizer.

**Theorem 2 (eventual exact Double Slab law).** On the rectangular three-torus of periods \((1,1,h)\), \(h\ge1\), let
\[
 b(h)=\sup\{0<u<1/3:\ \mathcal J_h(hu,hu)<3\},
\]
where the two occupied fractions are \(u,u\) and the exterior fraction is \(1-2u\). Define the fixed physical-mass threshold in the infinite product by
\[
 m_\infty=\sup\{m>0:\ \mathcal J_\infty(m,m)<3\},
                   \qquad N=\mathbb R^2/\mathbb Z^2 .
\]
Then for all sufficiently large finite \(h\),
\[
                     \boxed{\,b(h)=m_\infty/h\,}.               \tag{2}
\]
One has the strict upper bound and explicit lower bound
\[
       \frac{3-\pi/3-\sqrt3/2}{4}\ \le m_\infty<\frac1\pi .
 \tag{3}
\]
At \(m_\infty\) on \(\mathbb T^2\times\mathbb R\), an axial Double Slab (two adjacent full-cross-section occupied slabs and exterior on their two outsides) coexists with a non-slab minimizer. The theorem does not identify \(m_\infty\) with the explicit lower endpoint, settle the cubic transition, or assert any fixed-volume pressure kink.

## 1. Standard product isoperimetry and a uniform trial bound

Write \(B=|N|>0\) and \(p=(n-1)/n\). The connected compact smooth product with boundary \(N\times[0,1]\) has the BV Sobolev–Poincaré inequality in its relative form. In particular, for \(1\le\ell\le4\),
\[
 \operatorname{Per}(F;N\times(0,\ell))
     \ge c_N\min\{|F|,B\ell-|F|\}^{p}.                           \tag{4}
\]
A fixed product coordinate change in the axial direction has uniformly bounded volume and area distortion on this interval of lengths, so a constant for \(\ell=1\) suffices. The relative form on the connected compact product is the usual bounded-domain BV inequality, transported in finitely many smooth charts (or the \(L^{n/(n-1)}\) BV Sobolev inequality after subtracting the median). See [BV] for the Euclidean relative inequality, slicing, traces, compactness and chart changes. In particular if a set of sufficiently small mass is contained in \(N\times[t-1,t+1]\subset M_\infty\), (4) on the larger product \(N\times(t-2,t+2)\) bounds its full perimeter below by \(c_N|F|^p\).

On \(M_h\) with \(h>\sum_i a_i/B\), and on \(M_\infty\), lay out \(k\) consecutive axial slabs of lengths \(a_i/B\), with exterior beyond the two ends. This gives the same area bound \(C_0=(k+1)B\). On any finite \(M_h\) where the prescribed volumes fit and exterior is positive, BV compactness gives a minimizing partition. Its total perimeter is at most \(C_0\), so the single-chamber perimeter of each occupied label is also at most \(C_0\): each of its boundary interfaces is counted among those of the cluster.

## 2. Compactness supplies a uniformly effective volume repair on finitely many windows

We first work along an arbitrary sequence \(h_j\to\infty\) and \(\mathbf a_j\in K\) of finite minimizing clusters. Constants in this construction may depend on the sequence and the subsequence, but will be independent of \(j\) there. At the end this implies the uniform conclusion by contradiction.

Divide each axial circle into intervals of equal lengths in \([1,2]\). For each occupied label \(i\), at least one such block has a mass bounded below by a positive constant independent of \(j\). To see this, assume all the block masses \(m_\alpha\) for that label are less than \(B/2\) (the other case already gives the bound). Sum (4) on the disjoint block interiors. Relative perimeters there sum to at most the full perimeter; possible charged cutting slices can only reduce the sum. Therefore
\[
 C_0\ge c_N\sum_\alpha m_\alpha^{p}
       \ge c_N (\max_\alpha m_\alpha)^{-1/n}\sum_\alpha m_\alpha .
\]
The last sum is \(a_{j,i}\), bounded below on \(K\). This proves nonvanishing on some block for each \(i\).

For each \(i\) choose the center of one such block. Pass to a subsequence such that every pair of these finitely many centers has bounded distance on its circle, or has distance tending to infinity. Bounded distance is an equivalence relation here, by the triangle inequality. Choose one representative center from every class. Translating that center to zero and using diagonal BV compactness on bounded product intervals gives, for each class, a limiting partition on \(N\times\mathbb R\). Its occupied labels have finite total volume because the original volumes are bounded; each label represented in that class has positive limit volume in some bounded interval by the chosen blocks. Different representative centers are increasingly far apart on the circles. The finite family of these concentration limits together has positive volume of every occupied label. The exterior of each limit has infinite volume.

In one limit let \(S\) be the set of occupied labels of positive mass. Smooth compactly supported vector fields have first volume responses spanning \(\mathbb R^S\). If a coefficient vector annihilates all such responses, the function \(\sum_{i\in S}a_i\chi_{E_i}\) has distributional gradient zero on the connected product and is constant. Its value is zero on the exterior of infinite volume; since each label in \(S\) has positive measure, all coefficients vanish. The responses for absent labels are zero. Taking fields from the finitely many limits, their response vectors together span \(\mathbb R^k\), because the sets \(S\) cover all labels. Select \(k\) such fields with independent joint responses.

Translate these fixed compactly supported fields back to the large circles. Their supports lie in finitely many axial windows of bounded lengths. The derivative of the joint occupied-volume map for the composition of their flows converges to the selected invertible response matrix, by \(L^1\) convergence on these windows. As the fields, their charts, and the sizes of their supports are fixed up to translation, the volume map has uniformly bounded second derivatives near zero. Hence there exist uniform \(\epsilon>0,C<\infty\) along this subsequence such that any exact change of the occupied volume vector of norm at most \(\epsilon\) is achieved by flow parameters \(O(|\Delta\mathbf a|)\). This assertion holds also after any modification disjoint from these windows: the variation of volumes under the chosen flows depends only on the restriction of the chambers to their supports and is unchanged by such a modification. The area cost of the repair is at most \(C|\Delta\mathbf a|\) for clusters of uniformly bounded area, by the area formula and the uniform smooth-flow bounds. When it is used below the modified cluster has area at most \(C_0+2B\) before repair, so this bound is uniform.

## 3. Axial clearing, packing, and equality of the two infima

Let \(U_j=\bigcup_{i=1}^k E_{j,i}\), and let \(f_j(t)\) be the horizontal volume of its axial section. Consider a unit-radius axial window about a point \(t\) whose distance from each repair-support window exceeds one. For \(0<s\le1\) put
\[
 m(s)=\int_{t-s}^{t+s} f_j(r)\,dr .
\]
For almost every \(s\), the two cuts have their ordinary BV traces and no charged interface area on the cut itself, and \(m'(s)=f_j(t-s)+f_j(t+s)\). Erase every occupied label between these cuts, replacing it by exterior. If \(m(s)\) is small enough, exact volume repair from §2 restores the occupied masses at area cost at most \(C m(s)\). Erasure added at most \(m'(s)\) in cut interface. By minimality of the original partition this gives
\[
 P(\mathcal E_j;N\times(t-s,t+s))\le m'(s)+C m(s).              \tag{5}
\]
This comparison is wholly on the finite torus. The interval embeds in the infinite product for large \(j\); extend the cut part of \(U_j\) by zero in that product. Its perimeter is no greater than the left side of (5) plus \(m'(s)\), because the perimeter against exterior inside the window is among the interfaces counted there. The small-set form of (4) therefore gives
\[
                 c_N m(s)^p\le 2m'(s)+C m(s)                  \tag{6}
\]
for small enough \(m(s)\).

There is a uniform \(\delta>0\) along this subsequence such that any \(t\) in the support of the projected occupied-volume measure, outside the widened repair windows, has \(m(1)\ge\delta\). Indeed at a support point \(m(s)>0\) for all \(s>0\). If \(m(1)<\delta\), choose \(\delta\) small enough for all comparisons and for \(C m\le (c_N/2)m^p\). Then \(m'\ge(c_N/4)m^p\) almost everywhere on \((0,1)\). Integrate the derivative of \(m^{1/n}\) first away from zero, then let the lower endpoint decrease to zero. This gives \(m(1)^{1/n}\ge c_N/(4n)\), a contradiction for sufficiently small \(\delta\).

Choose a maximal set of projected support points outside the widened repair windows with mutual circle distances at least two. Their open unit windows are disjoint and each contains occupied mass at least \(\delta\), so their number is bounded by \(\sum_i\sup_K a_i/\delta\). Their radius-two windows cover all the projected support outside the repair windows. Enlarge the covering windows and the repair windows by a fixed extra amount. The projected occupied support is thus contained strictly inside a finite union of axial intervals of bounded total length and bounded number. Merge any overlapping intervals, leaving a positive margin between the occupied support and their endpoints. For large \(j\) this union cannot fill the axial circle. The complement has pure exterior, and the chosen cuts in the margins carry no occupied trace.

Each interval containing occupied material may now be translated independently in the \(z\) direction into \(N\times\mathbb R\), putting the finitely many intervals in succession with small positive exterior gaps. This fits into a uniform bounded axial length along the subsequence. Exact volume and interface area are preserved, since the translations are isometries and the axial seams are pure exterior. A cut in any original pure gap also embeds the *uncut cluster*, without independently translating its pieces, in \(M_\infty\). The packing construction works for each cluster in the subsequence, not just its limit.

It follows that there are \(H_K,C_K<\infty\) such that every minimizing cluster with \(h\ge H_K,\mathbf a\in K\) has a pure gap and admits packing into length \(C_K\). Otherwise, for each integer \(j\) choose a counterexample with \(h_j\ge j\) having no pure gap or unable to pack into length \(j\). The preceding subsequence construction contradicts this for all large \(j\) in its subsequence. Increasing \(H_K\) to exceed \(C_K+1\) also ensures that a packed cluster fits at any other such period, with pure-exterior margins. Testing packed finite minimizers in both directions shows \(\mathcal J_h(\mathbf a)\) is exactly constant as a function of \(h\ge H_K\) for each \(\mathbf a\in K\).

Finally, the infinite infimum can be approximated by bounded-axial-support competitors of the *same* volumes. For any finite-perimeter competitor of finite occupied masses, choose good left and right cuts receding to infinity where the occupied traces tend to zero; such cuts exist by the integrability of the occupied slice volumes. Truncate there and replace the omitted volume of each occupied chamber by a sufficiently small Euclidean-coordinate ball, or a smooth small geodesic ball, in the exterior far from the truncated cluster and the other added balls. Small balls give every sufficiently small prescribed volume by continuity and cost \(O(\Delta^{p})\) for that missing volume \(\Delta\). The caps, omitted volumes, and added areas all tend to zero. This proves the approximation claim. Every one of these bounded competitors fits in all sufficiently large finite periods without seams, so the stable finite infimum is at most the infinite one. The opposite comparison follows by cutting a finite minimizer in a pure gap, proving (1). The lift attains the infinite infimum; a packed cluster provides the claimed bounded-support representative.

## 4. A uniform physical upper bound for the three-dimensional equal-mass transition

For this section \(N=\mathbb T^2=\mathbb R^2/\mathbb Z^2\) and \(h\ge1\). The relative rectangular isoperimetric theorem [DLL, Theorem 1.2] gives the following scalar lower bound on \((1,1,h)\) with physical volume \(w_0\):
\[
 \operatorname{Per}(F)\ge
 \min\{(36\pi)^{1/3}w^{2/3},\ 2\sqrt{\pi w},\ 2\},
                     \qquad w=\min(w_0,h-w_0).                 \tag{7}
\]
Here is the passage to the torus. Complement if necessary, then successively bisect the occupied volume of the current region by opposite coordinate half-period cuts in each of the three directions. A bisecting translation exists by continuity of the occupied volume in a moving half-period and complementation. At each step keep the half of no larger relative perimeter. The perimeter of the two open halves sums to at most the previous relative perimeter, including when a cut carries charged perimeter. This gives a relative box of side lengths \((1/2,1/2,h/2)\) of occupied volume \(w/8\) and relative perimeter at most the original perimeter divided by eight. Applying [DLL] to it gives (7). This argument uses only the stated exact relative profile and not a transfer of its equality classification. For \(1/\pi\le w\le h/2\), (7) is \(2\), and the coordinate \(z\)-slab realizes it.

If the occupied masses are \(m,m\) and \(m\le h/3\), the smaller of each chamber's mass and complementary mass is at least \(m\) (the exterior gives \(\min(h-2m,2m)\)). Hence no cluster has total area below \(3\) when \(m\ge1/\pi\): all three scalar bounds are at least \(2\). The same conclusion on the infinite product for every \(m\ge1/\pi\) follows by applying (1) at the particular fixed mass pair and choosing \(h\) large enough.

At \(m=1/\pi\) and any fixed \(h\ge2\), only \(z\)-slab partitions attain \(3\). Indeed the three single-chamber perimeters must each be \(2\). The occupied union \(U\), of mass \(2/\pi\), is an isoperimetric scalar region at a *strict interior* point of the scalar slab plateau of (7). In dimension three its minimizing boundary is smooth. Because the scalar profile is locally constant there, every sufficiently small unconstrained ambient variation has area at least \(2\), so its mean curvature is zero. Constant normal speed on its smooth compact boundary has second derivative of area \(-\int|\mathrm{II}|^2\) in the flat torus. Unconstrained minimality thus forces every boundary sheet to be totally geodesic. Disjoint closed flat sheets in a rectangular three-torus are parallel: levels of two independent integral characters would intersect. Each plane parallel to level sets of a primitive covector \((k_1,k_2,k_3/h)\) has area \(h|(k_1,k_2,k_3/h)|\ge1\), with equality only for the \(z\) direction when \(h>1\). At least two are needed to bound a nontrivial region. Perimeter \(2\) therefore gives exactly two horizontal tori, and \(U\) is a horizontal slab.

Inside \(U\), the \(A,B\) interface has area \(1\). Reflect \(A\) across an end of the occupied slab and then periodically identify the two remaining outer ends, forming a set on the torus of periods \((1,1,4/\pi)\). Reflection matches traces on both seams, so the new set has volume \(2/\pi\) and perimeter \(2\); the relative perimeter of \(A\) in \(U\) is exactly the \(A,B\) interface. Its volume is again in the strict scalar slab plateau of (7). The same unrestricted scalar argument makes the reflected set a \(z\)-slab. A circle interval invariant under the reflection about the two marked ends has its center at one of the two reflection planes, so its restriction to \(U\) is an end slab of volume \(1/\pi\). Thus \(A,B,E\) are consecutive \(z\)-slabs as asserted.

By [B, Theorem 1 and §2], the cubic Double Slab has a positive BV basin among partitions of area at most \(3\), allowing the competitors' volumes to vary. This applies to limits of partitions on any fixed \((1,1,h)\), \(h\ge1\): pull back to the cubic torus, where the area only decreases since the physical stretch has cofactor density \(\sqrt{h^2(\nu_1^2+\nu_2^2)+\nu_3^2}\ge1\). A fixed \(z\)-slab limit has a fixed positive normalized width, so competitors close in \(L^1\) are coordinate slabs. At \(h>1\) the other two orientations cost \(3h>3\) physically. At a sufficiently large fixed \(h\) for which (1) holds on a compact mass neighborhood of \(1/\pi\), this rules out a sequence of deficient masses tending up to \(1/\pi\): their minimizers would converge to an exact \(z\)-slab there by the preceding classification and compactness. Therefore the infinite equal-mass threshold is *strictly* smaller than \(1/\pi\).

## 5. Lower trial, exact scaling, and coexistence

On the infinite product use coordinates \(x\in\mathbb R\), \(y,z\in\mathbb R/\mathbb Z\). Take two occupied cells with \(y\) in the two consecutive half periods, each symmetric in \(x\), invariant in \(z\), and at coordinate \(y\) with interval width
\[
             x_0+2\sqrt{\tfrac14-(y-y_0)^2}-\tfrac{\sqrt3}{2},
 \qquad |y-y_0|\le\tfrac14,
\]
where \(y_0\) is the midpoint of its half period and \(x_0>0\). The two straight separators have width \(x_0\); the four outer circular arcs have radius \(1/2\) and angle \(\pi/3\). Integration gives each physical mass
\[
                m=x_0/2+\pi/12-\sqrt3/8
\]
and total area \(2\pi/3+2x_0=4m+\pi/3+\sqrt3/2\). For all \(m\) just below \(u_C=(3-\pi/3-\sqrt3/2)/4\), the width \(x_0\) is positive and the area is less than three. This gives \(m_\infty\ge u_C\).

Choose any fixed positive lower endpoint \(m_-<u_C\). By (1), for all sufficiently large \(h\) the finite and infinite profiles agree at every \((m,m)\) with \(m\in[m_-,1/\pi]\); also \(h/3>1/\pi\). Deficiencies at physical \(m\) greater than \(1/\pi\) are impossible in either setting by (7) and (1) at fixed masses as above. Values below \(m_-\) cannot affect the two suprema because the explicit trial gives deficiencies above \(m_-\) in the common interval. This proves (2), without any assumption that the one-dimensional deficient sets have no gaps.

The infinite profile on the indicated compact interval is continuous since it equals the profile on a single fixed large finite torus; continuity of the finite profile follows by BV compactness and the smooth exact volume adjustments for positive masses, as in §2 with a fixed manifold. Consequently the profile at \(m_\infty\) equals three. In a fixed sufficiently large \((1,1,h)\), take minimizing clusters at deficient masses tending to \(m_\infty\). A limit is a minimizer there and cannot be a \(z\)-slab by the cubic BV basin just described. Theorem 1 applies on this whole compact mass range, so the finite limit has a pure gap and lifts to an infinite minimizer. If that lift were an axial Double Slab, its projection at the original period would be a \(z\)-slab, which it is not. The infinite axial Double Slab is also a minimizing competitor of area three at the same masses. This is the claimed coexistence.

## References and scope

* [BV] L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford University Press, 2000, Chapters 3–4 (relative BV Sobolev inequalities, product slicing and traces, compactness, area formula).
* [DLL] B. Deng, J. Li and Y. Liu, [Relative isoperimetry in three-dimensional rectangular boxes, arXiv:2610.08644v3](https://arxiv.org/pdf/2610.08644v3), Theorem 1.2, exact relative scalar profile. Only its inequality is pulled back to tori here.
* [B] [The Double Slab persists across all scalar slab ties on the cubic three-torus](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), exact theorem SHA-256 dc43933be5f18dbd82891985a5bef50595b327601c2ae712ba07ded9e841974b, part 1 and §2, arbitrary-BV slab basin.

A December 17, 2026 literature screen covered single-volume product profiles, long cylinders, and double bubbles in flat three-tori. No historical priority, formal verification, or outside peer review is claimed.
