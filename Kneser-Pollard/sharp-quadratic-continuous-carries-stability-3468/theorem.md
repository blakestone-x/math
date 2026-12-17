# Sharp quadratic stability for continuous planar carries

**Abstract.** The deficit from the sharp \(7/12\) zero-sum probability of three measurable planar lattice tiles controls the square of their total symmetric-difference distance to one common unimodular hexagon with compatible translations. The exponent is sharp. The proof is local after qualitative rigidity, and uses only continuous geometry: move far exterior points profitably, center two slots exactly, then estimate a paired-boundary expansion.

## 1. The result

Let \(F_1,F_2,F_3\subset\mathbb R^2\) be measurable fundamental domains for \(\mathbb Z^2\), each of area one. In the zero-sum convention put
\[
T(F_1,F_2,F_3)=\int 1_{F_1}(x)1_{F_2}(y)1_{F_3}(-x-y)\,dx\,dy,
\qquad \delta=7/12-T(F_1,F_2,F_3).
\]
Let
\[
H=\{(x,y): |2x-y|,\ |2y-x|,\ |x+y|\le1\},
\quad
D(F)=\inf_{\substack{M\in\mathrm{GL}(2,\mathbb Z)\\ t_1+t_2+t_3=0}}
             \sum_{a=1}^3 |F_a\triangle(t_a+MH)|.
\]

**Theorem.** There exists an absolute \(c>0\) such that \(\delta\ge cD(F)^2\) for every triple. The exponent two cannot be replaced uniformly by a smaller exponent. A fixed linear change of coordinates gives the same normalized statement for any common full-rank planar lattice. This proof does not calculate the optimal constant or an effective global constant.

We use the [qualitative continuous inverse][Inv] only to infer \(D(F)\to0\) when \(\delta\to0\). The argument below proves a universal local constant for small \(D(F)\); it does not invoke a weighted discrete estimate.

## 2. Geometry, profitable truncation and centering

Use the plane coordinates \(z=(2x-y,2y-x,-x-y)\) with coordinate sum zero, and normalized area \(dz_1\,dz_2/3\). The corresponding lattice is \(\Gamma=\{z\in\mathbb Z^3:\sum z_i=0,\ z_1\equiv z_2\equiv z_3\bmod3\}\). Write \(q(z)=\max_i|z_i|\), identify \(H\) with \(q\le1\), and let \(d_i\) have \(2\) at coordinate i and \(-1\) at the other two. The even reference \(B=1_H\) has triangle count \(7/12\) and overlap \(G=B*B\). The geometric overlap formula in [the exact one-system proof, §3][G], which is a real area formula here, gives
\[
3G(z)=2-\tfrac12\sum_i z_i^2+(1-q(z))_+^2+\sum_i(|z_i|-1)_+^2\quad(q(z)\le2).
\]
For \(q(z)=1+k\), \(0<k\le1\), take a maximizing coordinate i of sign \(\xi\) and put \(y=z-\xi d_i\). Then \(y\in H\), \(1-k\le q(y)\le1\), and
\[
G(y)-G(z)\ge k/3,\qquad
G(y)-G(z)=k+O(k^2).
\tag{2}
\]
Indeed \(\sum z_i^2-\sum y_i^2=6k\), and the positive parts have magnitude \(O(k^2)\); more precisely \(3(G(y)-G(z))\ge3k-2k^2\). If \(q(z)>2\), use the unique same-residue representative \(y\) in \(H\) almost everywhere, then \(G(y)\ge1/3\), \(G(z)=0\). Lattice-periodic residue maps are measurable since they are given by countably many translations on measurable pieces. All boundaries in these assignments have zero planar area.

If \(D=0\) the bound is immediate. Otherwise pick a nearly best compatible family, and undo its common unimodular map and translations. They preserve \(\delta,D\) and make
\[
D\le\ell:=\sum_a|F_a\triangle H|\le2D.
\tag{3}
\]
Assume \(\ell\) is small. In each slot success as a function of a point \(z\) has score \(W_a(z)=(1_{F_r}*1_{F_s})(-z)\) for the other slots \(r,s\). \(\|W_a-G\|_\infty\le\ell\) follows from the \(L^1\) errors and the bound one on indicators. Process the slots in order: move every exterior point with \(q>1+12\ell\) to its unique same-residue point in \(H\). Here the exterior subset is a countable disjoint union over \(\gamma\in\Gamma\) of the subsets whose partners are \(z-\gamma\in H\). The translated pieces are measurable, mutually disjoint up to null sets, and disjoint from the unchanged representatives, since otherwise the old tile used two members of the same coset. Thus the simultaneous switch preserves the fundamental-domain property and reduces the area difference to \(H\) by twice the moved area. Its score change is the sum of the integrals of \(W_a(z-\gamma)-W_a(z)\) over these pieces, absolutely integrable since the score is bounded by one. By (2) each replacement gains at least \(2\ell\) per unit area: for \(k\le1\) the overlap gain is at least \(4\ell\), and for \(k>1\) it is at least \(1/3\), exceeding \(4\ell\) for small \(\ell\). The score comparison subtracts at most \(2\ell\). If \(R\) denotes the sum of areas moved, the final count cannot exceed \(7/12\), so
\[
R\le\delta/(2\ell).
\tag{4}
\]

The truncated domains are supported in \(q\le1+12\ell\). Their centroids \(\mu_a\) have \(q(\mu_a)\le(1+12\ell)\ell\), by comparison with the zero centroid of \(H\). Translate the first two by \(-\mu_1,-\mu_2\) and the third by \(\mu_1+\mu_2\). Write \(Y_a\) for these translated tiles. This preserves the count, makes the first two centroids exactly zero, and for an absolute constant ensures support in \(q\le1+K\) for some \(K=O(\ell)\). The area of the symmetric difference of \(H\) and any small translate by \(w\) is \(O(q(w))\), by its finite side strips, so with
\[
L=\sum_a|Y_a\setminus H|,\qquad
S=\sum_a\int_{Y_a\setminus H}(q(z)-1)\,dz
\]
we have \(L=O(\ell)\). Comparing the original triple to the compatible translates of \(H\) just used gives
\[
D\le 2R+2L.
\tag{5}
\]
In fact moving an area \(R\) changes the total symmetric difference by at most \(2R\); undoing the centroid translations produces a compatible family, and \(|Y_a\triangle H|=2|Y_a\setminus H|\).

## 3. The continuous joint expansion

Move each exterior point of \(Y_a\) back to its closed partner in \(H\). This produces \(H\) up to null sets. Express the signed difference \(h_a=1_{Y_a}-B\) in pairs \(\Delta_i(t,h)=\delta_{P_i^+(t,h)}-\delta_{P_i^-(t,h)}\) with
\[
P_1^+(t,h)=(1+h,-t,t-1-h),\qquad
P_1^-(t,h)=(-1+h,1-t,t-h),
\]
and cyclic rotations for the other axes. More explicitly, integrate the signed pair against the area of exterior points of each facing; the sign is positive on a positive facing and negative on a negative facing. The parameter planar measures have density \(1/3\) on their occupied subsets of \(-K\le t\le1+K,\ |h|\le K\), since the maps have unit coordinate Jacobian. Each signed difference has total mass zero, and both endpoints are in \(|q-1|\le K\). There are no boundary-vertex atoms.

Let \(E_{a,i}\) be the signed areas of the corresponding positive minus negative facings. Since each pair difference is \(d_i\), the centroid of \(Y_a\) is exactly \(\sum_i E_{a,i}d_i=3\Pi E_a\), where \(\Pi\) projects to coordinate sum zero. Thus \(\Pi E_1=\Pi E_2=0\).

The quadratic pair test uses the kernel \(B(p+q)\), with \(p,q\) here denoting the endpoints of two pairs. For fixed first \((i,t,h)\), the coefficient is \(-2\) on the same axis, \(+1\) on different axes, except when
\[
\operatorname{dist}(u,\{0,1,t,1-t\})\le20K
\tag{6}
\]
for the second pair's parameter \(u\). Moreover outside (6) **all** four endpoint sums miss \(|q-1|\le K\). Here is a direct margin check without a discrete rounding error. First set \(h=l=0\) and clamp \(t,u\) to \([0,1]\). For the same axis the two mixed-sign sums have norm \(|1-t-u|<1\), with margin at least \(\min(u,1-u)\), and the equal-sign sums have coordinate norm at least two. For axes 1 and 2 the two equal-sign sums are \((u,1-t,t-u-1)\) and \((u-1,-t,t-u+1)\), inside exactly when \(t>u\), respectively \(t<u\); each has margin at least \(\min(u,1-u,|t-u|)\). The mixed-sign sums have an absolute coordinate \(1+u\) or \(2-u\) and are outside with that margin. Interchanging the last two axes reverses the axis order and sends \((t,u)\) to \((1-t,1-u)\). Outside (6), \(u\) needs no clamping and clamping \(t\) changes threshold distances by at most \(K\). Restoring depths and parameters changes each endpoint by norm at most \(2K\), so the displayed margins are still greater than \(K\). This proves both claims. The extra exception near \(1-t\) is harmless.

The exceptional second pairs have area \(O(K^2)\) per first pair, since their depth interval has length \(O(K)\) and their exceptional parameter intervals total length \(O(K)\), with bounded facing multiplicity. The same test bounds the cubic term: for two fixed endpoints outside the exceptional sets, their negative sum misses the support of the third \(h_a\), and \(|h_a|\le1\). Thus the combined quadratic and cubic errors are \(O(LK^2)\). The constant quadratic table is \(-3\Pi\) on the signed areas, and its mixed bilinear form vanishes for every pair of slots, because the first two projections are zero. The linear term for an exterior replacement is \(-k+O(k^2)\) by (2). Expanding the trilinear count therefore gives
\[
T(Y_1,Y_2,Y_3)-7/12=-S+O(KS+LK^2).
\tag{7}
\]

The exterior depth distribution at \(k\in[0,K]\) has density bounded by an absolute constant, by summing finitely many facing parameter strips of length at most \(1+k\). Consequently \(S\ge c_0L^2\) for an absolute \(c_0>0\): a fixed total mass at that density cap is cheapest if placed at the smallest depths. Since \(K,L=O(\ell)\) and the cutoff moves only improved the count, (7) yields
\[
\delta\ge c_1 L^2-C\ell^3
\tag{8}
\]
for universal positive constants and small \(\ell\).

If \(\delta\ge D^2/4\) the desired bound already holds. Otherwise (3)–(5) give \(R<D/8\) and \(L>3D/8\); (8) implies \(\delta\ge c_2D^2\) for small enough \(D\). By [Inv], small \(\delta\) guarantees such small \(D\). For larger \(\delta\) use \(D\le6\) and reduce the absolute constant. This proves the global statement.

## 4. Sharpness of the exponent

Take \(F_1=F_2=H\), \(F_3=H+w\) with \(w\to0\). Here \(\delta=O(|w|^2)\). Indeed the overlap \(G\) is globally Lipschitz because the \(L^1\) difference between \(1_H\) and its translate is \(O(|w|)\) for small shifts. The shifted success \(\int_H G(z+w)\,dz\) has gradient \(\int_{\partial H} G(z+w)n(z)\,d\mathcal H^1(z)\) in original Euclidean coordinates. Mollifying \(G\) justifies the formula and locally uniform convergence of those gradients, by the boundary formula for smooth functions. The gradient is Lipschitz and vanishes at zero by central symmetry. This gives the upper bound.

For any near-best family in \(D(F)\) its first tile has overlap with \(H\) near one. Such overlap bounds the integer matrices: an unbounded entry would constrain a coordinate of the bounded preimage \(H\) to a strip of vanishing width in a fixed output box. Since \(|\det M|=1\), this would give vanishing overlap. Among finitely many bounded matrices, every \(MH\ne H\) has a positive minimum translated area difference from \(H\): a sequence with vanishing difference has bounded shifts, so a limit gives equality and the common zero centroid forces zero limiting shift. Thus for small \(w\) all sufficiently close families have \(MH=H\). For small translations \(u\), \(|(H+u)\triangle H|\ge c_3|u|\), by slicing parallel to \(u\) through a fixed inscribed disk: on a fixed-width set of slice heights both intervals have length bounded below, and their symmetric difference is twice their displacement. Large shifts have positive difference by the same slice bound. Compatible translations \(t_1+t_2+t_3=0\) must therefore have total area error at least a fixed multiple of \(|t_1|+|t_2|+|w-t_3|\ge|w|\) for every near-best family. Hence \(D(F)\gg|w|\). Together with \(\delta=O(|w|^2)\), this rules out any uniform exponent below two. \(\square\)

[Inv]: https://github.com/blakestone-x/math/blob/90d5a21e214e4a75d6f4fe4e32d9c8bffa08a1eb/Kneser-Pollard/continuous-planar-carries-rigidity-stability-3466/theorem.md
[G]: https://github.com/blakestone-x/math/blob/3aa0141ce231c0f634abd9e2f66e3fb45ba7cd91/Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/theorem.md