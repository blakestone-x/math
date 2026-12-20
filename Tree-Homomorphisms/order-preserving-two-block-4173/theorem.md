# Sharp even-path comparison on order-preserving hosts and exact two-block shift classification

Let W be a bounded nonnegative symmetric kernel on a probability space. Say that its integral operator T preserves increasing nonnegative functions on a totally ordered probability space if T f is again increasing and nonnegative whenever f is. This includes a finite ordered set with positive masses, where the condition is equivalent to all upper-tail weighted row sums being nondecreasing in row index. Indeed each nonnegative increasing vector is a nonnegative linear combination of upper-tail indicators.

**Theorem.** In any such order-preserving host, the E-edge path minimizes homomorphism density among all E-edge trees. In particular, if m is odd and E≥m, every E-edge tree H satisfies
\[
 t(H,W)^{1/E}\ge t(P_{m+1},W)^{1/m}.
\]
If T is additionally positive semidefinite, the same conclusion applies to every m≥1, without a parity assumption.

**Two-block classification for the method.** Write the positive block masses as p, q=1−p with 0<p<1, and write \(a,b,c\ge0\) for the two diagonal block values and the cross value in the order \(W_{++}=a,W_{+-}=b,W_{--}=c\). Let \(d_+=pa+qb\) and \(d_-=pb+qc\), relabeling so \(d_+\ge d_-\). Every generalized tree shift weakly increases the density on this host if and only if
\[
                    d_+=d_- \quad\hbox{or}\quad a\ge b.
\]
Thus every two-block kernel with \(ac\ge b^2\) satisfies the theorem, with no lower bound on edge density, no closeness to regularity, and no spectral-gap assumption. The class also contains indefinite connected hosts, e.g. \(p=q=1/2\), \(a=1,b=4/5,c=1/5\): \(d_+=9/10,d_-=1/2\), and \(ac-b^2=-11/25\). For \(a<b\) and unequal degrees, it is the shift method that fails, not necessarily path minimization or larger-tree domination.

## Shift identity

For a rooted source tree, its rooted homomorphism function is nonnegative and increasing: each child subtree contributes T applied to its rooted function, and the rooted value is the product of these terms (the empty product is 1). Consider a generalized tree shift along a positive-length, degree-two-interior path of length ℓ. Let F and G be the products of rooted branch contributions at its endpoints, after its path edges have been removed. In the shifted source all the second endpoint's extra branches move to the first. The original density is \(\int F(x)G(y) W^{(\ell)}(x,y)\,d\mu(x)d\mu(y)\), where \(W^{(\ell)}\) is the nonnegative symmetric path kernel for \(T^\ell\). The shifted density replaces \(G(y)\) by \(G(x)\). Symmetrizing their difference gives exactly
\[
 \frac12\int W^{(\ell)}(x,y)(F(x)-F(y))(G(x)-G(y))\,d\mu(x)d\mu(y).
\]
It is nonnegative when F,G are increasing in the same order. The path is the minimum of the generalized tree-shift poset by [Csikvári, *On a poset of trees*, Theorem 2.4 and Corollary 2.5](https://csikvarip.web.elte.hu/csikvarin2002uj.pdf). The use of rooted message closure and the path factorization directly follows the method of [Csikvári–Lin, *Homomorphisms of trees into a path*, §3](https://csikvarip.web.elte.hu/tree_hom2_V3.pdf); neither the shift nor the rooted-function technique is claimed new.

It remains to compare two paths. For E and m odd this follows from [Blekherman–Raymond, *Proof of the Erdős–Simonovits conjecture on walks*](https://arxiv.org/abs/2009.10845) (divide walk counts by \(|V|^{k+1}\); their blow-up formulation is normalized), and extends to nonnegative graphons by independent-edge sampling and then to bounded nonnegative kernels by scaling. If E is even and m is odd, the probability spectral measure ν of the unit constant vector gives \(\langle 1,T^m 1\rangle\le\int|\lambda|^m d\nu\le(\int|\lambda|^E d\nu)^{m/E}=\langle1,T^E1\rangle^{m/E}\). When T is positive semidefinite the same power-mean argument directly compares all E≥m.

## Exact two-block shift criterion

If degrees are equal, all rooted functions are constant by induction, and every tree with E edges has density \(d_+^E\); all shifts tie. If \(a\ge b\), then for any \(f_+\ge f_-\ge0\)
\[
 (Tf)_+-(Tf)_-=(d_+-d_-)f_-+p(a-b)(f_+-f_-)\ge0.
\]
So the host is order-preserving. If \(ac\ge b^2\) and \(a<b\), then \(c>b\) (the strict assumption forces \(b>0\), and \(a=0\) is impossible), hence \(d_+<d_-\), contrary to the labeling unless the blocks are relabeled. Thus every two-block positive semidefinite kernel is covered.

Conversely, suppose \(d_+>d_-\) and \(a<b\). Then \(b>0\) and both \(d_+>d_->0\), since \(p>0\). Use a connecting path of length one. At one endpoint take F to be the single attached leaf contribution, namely F=d. At the other endpoint attach a neighbor which has L further leaves: its contribution is \(G=T(d^L)\), so
\[
 G_+-G_-=p(a-b)d_+^L+q(b-c)d_-^L.
\]
This is strictly negative for sufficiently large L because \(d_-/d_+<1\), whereas \(F_+-F_->0\). The exact shift difference \(pq\,b(F_+-F_-)(G_+-G_-)\) is negative. The shift is proper, since both endpoints of the connecting edge have additional branches. For an all-positive rational reversal take \(p=1/4\), \(a=1/20,b=1,c=1/4\), and L=2. Then \(d_+=61/80,d_-=7/16\); the G difference is \(-19(61/80)^2/80+9(7/16)^2/16<0\). This is a six-vertex KC reversal, not a counterexample to even-path domination.

For two blocks one can also compare normalized paths without the general walk theorem: if the second eigenvalue is negative, divide by the largest eigenvalue \(\rho>0\) and write the density ratio as \(A+B(-z)^k\), \(A+B=1\), \(0<z\le1\), \(A,B\ge0\). For odd E≥m, \(A-Bz^E\ge A-Bz^m\ge0\); for even E the left ratio is at least A. Taking roots gives the claimed comparisons since the ratios are at most one. If W=0 the comparison is immediate.

**Why the target's edge-count parity matters.** In the order-preserving kernel with a=b=1,c=0, let the high block have mass p tending to zero. The successful high-block vertex sets in any source path are exactly the vertex covers. For m even, P_{m+1} has minimum cover size m/2; for fixed odd E>m, P_{E+1} has minimum cover size (E+1)/2. Their normalized densities therefore have orders p^{1/2} and p^{1/2+1/(2E)}, respectively, and the larger odd-edge path fails to dominate the even-edge target for sufficiently small p. This kernel satisfies the shift criterion but is not PSD.

These are host-side comparisons in the setting of [Behague–Crudele–Noel–Simbaqueba, Conjecture 8.1](https://arxiv.org/html/2305.16542v2#S8), not an unrestricted linear threshold. The tail-sum test and the KC argument for finite unweighted targets already appear in [Galvin, Marmorino, McMillon, Nir, and Redlich, *Hoffman–London graphs*, Definition 1.4 and Theorem 1.5](https://arxiv.org/html/2512.23828v1#S1); their Corollary 4.3 explicitly covers the two-class adjacency-count specialization. The present formulation takes block weights into account and distinguishes the converse failure of KC monotonicity from failure of the final domination inequality. No priority claim is made for the general shift criterion; the exact two-block obstruction and restricted comparison are the scope here.

**Verification.** A cold internal audit checked the direction of the shift poset, the two-block obstruction, and the normalization of Blekherman–Raymond's walk inequality. No external peer review is claimed.
