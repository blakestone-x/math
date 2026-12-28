# Balanced planar trees and two bounded coordinate commutators

This note handles the actual point differences in the two-column reflection strategy. Its starting point is the exact constant-direction reflection of the combinatorics researcher. The perturbation argument below tracks the component of the inherited slope along the transverse row. Bounding the inherited slope alone would permit losses at every level.

## Result

Let a finite set of planar points support a rooted finite binary tree of clusters, with singleton leaves. Let μ be the probability giving each child half of its parent's mass. For p the planar point regarded as a column, let \(c_v\) be the μ-centroid on v. Write
\[
 d_v u_v=c_{v+}-c_{v-}, \quad d_v>0,\quad |u_v|=1.
\]
Assume \(d_w\le\delta d_v\) for every internal child w of v, where \(\delta\le10^{-3}\). Put \(L=\sum_{v\ {\rm internal}}\mu(v)\), the expected depth. Then for a scalar real 1-Lipschitz f on the point set there is a real skew matrix K in the standard orthonormal basis such that
\[
 \|[X,K]\|+\|[Y,K]\|\le C,\qquad
 \|[f,K]\|\ge c L,\qquad
 \|K\|\le C/\min_v d_v .
\]
Here X,Y are the two real coordinate diagonal matrices. The constants are absolute. If all paths have length at least \(c_0\log n\) this gives the desired logarithm. No lower ratio between successive scales is required. All constructions can be done by real matrices. A real skew-adjoint kernel on \(L^2(\mu)\) is converted to an ordinary skew matrix by multiplying its entries by \(\sqrt{\mu(x)\mu(y)}\).

A tree with a fixed lower separation \(\tau\,\mathrm{diam}(v)\) of the two children and diameters shrinking at a fixed geometric rate \(\theta<1\) suffices after passing to a subtree. At each step retain one descendant in each child, at depth b below the parent, with \(\theta^b\le\min(\tau/8,\delta\tau/2)\). One may end a branch earlier at a leaf if necessary. After the pruning the two retained centroids are at distance at least \((\tau-2\theta^b)\mathrm{diam}(v)\) and each next d is at most \(\theta^b\mathrm{diam}(v)\). Thus a lower bound on minimum depth loses at most the factor b and an additive constant. In particular the result applies to all size-balanced trees with the stated separation and shrinkage. An arbitrary residual subset may be discarded and f extended from the chosen leaves by the usual real Lipschitz extension.

## Recursion

Use two skew kernels in parallel, with their coefficient pair treated as a column \(k_v\in\mathbb R^2\). At the split v, assign the row of kernel entries
\[
       \frac{2k_v^\top}{\mu(v)d_v}
       \quad\text{on }v+\times v-,
\]
the opposite row on the transpose block, zero elsewhere. Add these for all splits. Put \({\cal T}\) for the two-by-two array of selfadjoint operators with rows corresponding to the two coordinate commutators and columns corresponding to these kernels. Thus the kernel of \({\cal T}\) on that block is \((p_x-p_y)2k_v^\top/(\mu(v)d_v)\). We control \((I+\mathcal T)1\), adding the fixed identity matrix entrywise to the commutator outputs on the constant.

Before processing v the ancestor contribution plus identity, as a function of \(x\in v\), is exactly
\[
             D_v+(p_x-c_v)r_v^\top .
\]
At the root take \(D=I,r=0\). Set \(e_v=d_v r_v/2\). Suppressing subscripts at v, use rows
\[
          a=D^\top u,\qquad b=D^\top u^\perp .
\]
Always take the same rotation through \(\pi/2\) in defining the transverse unit. Choose A any unit vector perpendicular to b, with sign such that \(A\cdot a\le0\). Set \(k=A-a\). In particular \(|k|\ge1\). For child w of sign \(\epsilon=\pm1\) the pointwise recursion gives
\[
 D_w=D+u(k+\epsilon e)^\top,\qquad
 r_w=r+\epsilon k/d_v,\qquad
 e_w=(d_w/d_v)(e+\epsilon k/2)
\]
where the last expression is only needed for internal children. Indeed the opposite child centroid differs by \(\epsilon d_v u\) from the current one, and each child centroid differs by \(\epsilon d_v u/2\) from that of v. The new two rows expressed in the old basis are \(A+\epsilon e,b\).

## Uniform perturbation bounds

Define
\[
 B=|b|^2,\qquad \ell=b\cdot e,\qquad p=b\cdot a,\qquad
 E=20\ell^2+200\delta^2 p^2 .
\]
At all internal nodes we claim
\[
 |B-1|+E\le1/2,\qquad |a|\le2,\qquad |e|\le2\delta.
\]
These hold initially. They imply \(|k|\le3\), so that \(|e_w|\le\delta(2\delta+3/2)\le2\delta\). Each new row in any rotated basis has norm at most \(\sqrt{(1+2\delta)^2+3/2}<2\).

Write \(u_w=c u+s u^\perp\), so \(c^2+s^2=1\). With \(a'=A+\epsilon e\) we have \(a_w=c a'+s b,\ b_w=-s a'+c b\), where \(a'\cdot b=\epsilon\ell\). Consequently
\[
 \begin{aligned}
 |B_w-1|&\le c^2 |B-1|+5\delta s^2+2|cs\ell|,\\
 |p_w|&\le |\ell|+|s|,\\
 |\ell_w|&\le \delta(|\ell|+|p|/2+2|s|).
 \end{aligned}
\]
The second inequality uses \(\big||a'|^2-B\big|\le 1/2+5\delta<1\). The third uses \(b\cdot k=-p\) and \(|a'|\,|e+\epsilon k/2|\le2\).
Squaring and adding yields
\[
 E_w\le460\delta^2\ell^2+15\delta^2p^2+640\delta^2s^2
       \le E/4+640\delta^2s^2.
\]
Using \(2|cs\ell|\le8c^2\ell^2+s^2/8\), we deduce
\[
 |B_w-1|+E_w
 \le c^2(1/2-3E/5)+s^2/4+E/4
 \le c^2/2+s^2(1/4+1/8)\le1/2.
\]
This proves the induction. At singleton leaves their D in the old frame still has both rows bounded. Hence \(\|\mathcal T1\|_\infty\le C\) for each entry, without replacing any actual direction by a fixed direction in the kernel.


## Elementary operator estimate

We have \(|p_x-c_v|\le d_v/(2(1-\delta))\) on v by summing centroid increments. Thus \(\mathrm{diam}(v)\le d_v/(1-\delta)\), and across the two children \(p_x-p_y\) differs from \(d_vu_v\) in norm by at most \(\delta d_v/(1-\delta)\).

Consider one scalar entry T of \({\cal T}\), and let \(b=T1\). Use the orthonormal basis consisting of 1 and
\(h_v=\mu(v)^{-1/2}(\mathbf1_{v+}-\mathbf1_{v-})\).
The h-diagonal entries of T are bounded since on opposite children of v the kernel is at most \(C/\mu(v)\) and on either child the contributions are controlled by the bounded row on that child. More explicitly, the sum of the kernel applied to 1 over the complement of v is the ancestor affine function minus the identity, uniformly bounded on v by the recursion. The v-restricted row sum is therefore bounded. For \(x\in v\), the term \(T h_v(x)\) differs from \(h_v(x)T(\mathbf1_v)(x)\) by at most \(C\mu(v)^{-1/2}\), using just the pair block across v. The constant-constant entry is also bounded. On disjoint nodes all Haar entries are zero because on their product the kernel is additive in x and y.

For proper descendants w of v at depth difference j≥1, write \(h_v(w)\) for the constant value there. We claim
\[
 \left|\langle h_w,T h_v\rangle-h_v(w)\langle h_w,b\rangle\right|
 \le C\delta^j\sqrt{\mu(w)/\mu(v)} .
\]
Indeed \(h_v-h_v(w)1\) vanishes on the child of v containing w. For y outside that child the kernel in the x-variable on w is affine, of slope at most \(6/(\mu(u)d_u)\) where u is v or an ancestor of v, and each corresponding set of y's has measure \(\mu(u)/2\). Integrating in y costs at most \(C\mu(v)^{-1/2}\sum_{u\supseteq v} d_u^{-1}\le C'\mu(v)^{-1/2}/d_v\) in slope. The zero mean h_w, its \(L^1\) norm \(\sqrt{\mu(w)}\), and the diameter bound give the claim. For fixed j each w has at most one such ancestor and the descendant masses sum to at most the ancestor mass. Thus the error matrix has norm at most \(C\delta^j\). Sum over j and include the transpose.

The remaining strictly triangular part, including the constant column, is the paraproduct
\[
      \Pi_b f=\sum_w \langle f\rangle_w\,\langle h_w,b\rangle h_w .
\]
It has norm at most \(2\|b\|_\infty\). Indeed \(\sum_{w\subseteq v}|\langle h_w,b\rangle|^2\le\mu(v)\|b\|_\infty^2\). For each threshold λ, take maximal nodes with \(|\langle f\rangle_w|>\lambda\), apply this bound on each, and integrate \(2\lambda\,d\lambda\). The result is at most \(\|b\|_\infty^2\) times the squared \(L^2\) norm of the martingale maximal function, bounded by \(4\|b\|_\infty^2\|f\|_2^2\). Including the transpose proves \(\|T\|\le C\).

The original skew kernels themselves have norm at most \(C/\min_v d_v\) by the absolute row bound \(3\sum_{v\ni x}d_v^{-1}\), a geometric sum, and skew symmetry.

## Scalar witness and rotations

Pick the column j with \(\sum_v\mu(v)|k_{v,j}|\ge L/2\). Starting with value zero at the root, assign the increments \(\epsilon\,\mathrm{sgn}(k_{v,j})d_v/2\) when passing to the two children at each node. Across a split the leaf difference is \(d_v\mathrm{sgn}(k_{v,j})\) with error at most \(\delta d_v/(1-\delta)\). Thus the Lipschitz constant is at most two and we divide this function by two to obtain f. The constant-constant pairing against \([f,K_j]\) is at least
\[
  \frac12\left(1-\frac{\delta}{1-\delta}\right)
        \sum_v\mu(v)|k_{v,j}|\ge c L ,
\]
because both ordered pair blocks at v together have measure \(\mu(v)^2/2\). The same witness can also be used for a rotation. For \(s\|K_j\|\le1/2\), integrate \(e^{-tK_j}[f,K_j]e^{tK_j}\) from 0 to s and compare with \(s[f,K_j]\) to bound the conjugated difference from below by \(s\|[f,K_j]\|/2\). The normal operator with entries \(X+iY\) changes by at most \(Cs\), by integrating its derivative. If the leaves are initially h-separated then \(\min d_v\ge(1-\delta)h\). A sufficiently small absolute multiple of h is admissible for s.

The proof handles balanced trees even with superlacunary decay. No planar claim for an arbitrary unbalanced tree follows merely from the expected depth under the dyadic probability, as a comb can have bounded expected depth in that measure.
