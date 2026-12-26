# Martingale type and the transport comparison in Banach spaces

Independent derivation, 26 December 2026. These are mathematical working notes. The argument establishes the statements below. Priority has not been established.

## The exact geometric criterion through order two

Let \(X\) be a real Banach space, \(1<p\le2\), \(\alpha=p-1\). Use the seminorm
\[
 [g]_p=\sup_{x\ne y}\frac{\|Dg(x)-Dg(y)\|_{X^*}}{\|x-y\|^\alpha}
\]
on real Fréchet differentiable functions. Let \(K_X(p)\) be the least constant in \(W_p^p\le K_X(p)^p Z_p\) for Radon laws of finite \(p\)th moment with equal Bochner means. Let \(K_X^{\rm clip}(p)\) use cost \(\min(\|x-y\|,R)^p\) and the additional bounds \(\|g\|_\infty\le R^p,\|Dg\|_\infty\le R^{p-1}\) for every \(R>0\), with no moment or centering assumptions. Let \(T=T_p(X)\) denote the least constant in
\[
 \mathbb E\|M_n\|^p\le T^p\sum_{i=1}^n\mathbb E\|M_i-M_{i-1}\|^p
\]
for finite-length \(X\)-valued \(L^p\) martingales starting at zero. For \(X\ne\{0\}\) each comparison, rooted as above, satisfies
\[
 \boxed{\qquad pT^p\le K^p\le \frac{2p^p}{(p-1)^{p-1}}T^p.\qquad}
\]
The upper bound even uses bounded \(C^{1,\alpha}\) tests with bounded first derivative in the homogeneous comparison. The lower bound uses pairs with finite support. Thus both statements characterize martingale type \(p\), quantitatively up to absolute factors uniformly through \(p=2\). The same characterization works if a single clipped radius is fixed, by dilation. Ordinary Rademacher type is an immediate necessary condition. There is no assumption of differentiability of the given norm.

### Necessity

For a finite probability tree take \(\mu=\mathcal L(M_n)\), \(\nu=\delta_0\). Transport to zero costs exactly \(\mathbb E\|M_n\|^p\). For \([g]_p\le1\), integration along a segment gives
\[
 |g(x+h)-g(x)-Dg(x)h|\le \|h\|^p/p .
\]
At each step the conditional mean of the linear part is zero. Telescope to get \(Z_p\le p^{-1}\sum_i\mathbb E\|M_i-M_{i-1}\|^p\). For clipping, scale the finite tree so all terminal points are within \(R\) of zero and use that the test class only shrank.

Finite trees suffice for \(T\). Given a finite-length martingale, approximate \(M_i\) in \(L^p\) by an \(\mathcal F_i\)-measurable simple function and let \(\mathcal G_i\) be the join of the finite partitions for the first \(i\) approximants. Start with \(\mathcal G_0\) trivial. The finite conditional averages \(\mathbb E(M_n\mid\mathcal G_i)=\mathbb E(M_i\mid\mathcal G_i)\) approximate \(M_i\) with \(L^p\) error at most twice the initial error. Pass to the limit.

### A convex majorant with a one-step inequality

Assume \(T<\infty\). Define
\[
 H(x)=\sup_{M}\left\{\mathbb E\|x+M_n\|^p-T^p\sum_i\mathbb E\|\Delta M_i\|^p\right\}
\]
over finite trees rooted at zero, allowing length zero. Prepend an independent fair increment \(\pm x\) and continue with the corresponding sign times the original tree. The martingale inequality gives
\(\|x\|^p\le H(x)\le T^p\|x\|^p\). This is an even, convex, continuous and \(p\)-homogeneous function. Given any centered finitely supported \(Y\), first take this increment and continue with separately chosen nearly maximizing trees at each outcome, padding with zero steps as needed. Thus
\[
 \mathbb E H(x+Y)\le H(x)+T^p\mathbb E\|Y\|^p.                 \tag{1}
\]
One may instead supply any even continuous \(H\ge\|\cdot\|^p\) with \(H(0)=0\) satisfying (1) with some \(D\) replacing \(T^p\). For instance a norm satisfying the corresponding Taylor majorant supplies \(H\) directly. This step is a classical martingale renorming construction of Pisier type.

### An insertion without slack

For bounded continuous transport dual potentials \(a,b\), use \(a(u)-b(v)\le\|u-v\|^p\). Clipped potentials can first be normalized into \([0,R^p]\) by a common shift and truncation that only improves the objective. Set \(A=2^{p-1}\), \(B=AD\), and
\[
 L(x)=\sup_u\{a(u)-A H(x-u)\},\qquad
 U(x)=\inf_v\{b(v)+A H(x-v)\}.
\]
The power triangle inequality gives \(a\le L\le U\le b\). By (1), the infimum has the upper inequality \(\mathbb E U(x+Y)\le U(x)+B\mathbb E\|Y\|^p\), and the supremum has the lower inequality \(\mathbb E L(x+Y)\ge L(x)-B\mathbb E\|Y\|^p\). Use
\[
 F(x)=\inf_M\left\{\mathbb E U(x+M_n)+B\sum_i\mathbb E\|\Delta M_i\|^p\right\}.
\]
The lower bound for \(L\) telescopes to \(L\le F\), and \(F\le U\) by the zero tree. Concatenation as above gives \(F(x)\le\mathbb E F(x+Y)+B\mathbb E\|Y\|^p\). Conversely shift the same nearly minimizing tree by an independent \(Y\) and apply the upper inequality for \(U\) at each terminal point. Thus
\[
 |\mathbb E F(x+Y)-F(x)|\le B\mathbb E\|Y\|^p.              \tag{2}
\]
All trees and all auxiliary increments have finite support. No measurable selection, existence of an extremizer or compactness of balls is needed.

### Regularity and constants

By (2) applied about the midpoint of \(x,x+h\), the functions \(2^n(F(x+2^{-n}h)-F(x))\) are uniformly Cauchy on the unit ball since the \(n\)th consecutive difference is bounded by \(B2^{(1-p)(n+1)}\|h\|^p\). Their limit \(D_x(h)\) satisfies the midpoint identity by scaling (2), vanishes at zero and is bounded on the unit ball by boundedness of \(F\) and the geometric sum. Hence it is continuous linear. Summing the differences gives a remainder \(O_p(B\|h\|^p)\), establishing Fréchet differentiability. Apply (2) with \(Y=h\) with probability \(t\) and \(-th/(1-t)\) otherwise. Divide by \(t\) and send \(t\downarrow0\) to sharpen this to
\[
 |F(x+h)-F(x)-D_x(h)|\le B\|h\|^p.                           \tag{3}
\]
Compare the two Taylor affine forms at \((x+y)/2\pm re\), \(\|e\|=1\), subtract, and set \(w=(x-y)/2,\ d=\|x-y\|\). Then
\[
 |(D_x-D_y)e|\le \frac B r\{\|w+re\|^p+\|w-re\|^p\}
 \le \frac{2B}r(d/2+r)^p .
\]
Taking \(r=d/(2\alpha)\) gives \([F]_p\le 2^{2-p}p^p\alpha^{-\alpha} B=2p^p\alpha^{-\alpha} D\). The factor \(2^{2-p}p^p\alpha^{-\alpha}\) is at least 2, for example by logarithmic differentiation. In the clipped case \(0\le F\le R^p\), and (3) along a step of length \(R\) gives \(\|DF\|_\infty\le(1+B)R^{p-1}\), absorbed by the same constant because \(D\ge1\). For bounded unrestricted potentials a step of length one gives bounded derivative. Kantorovich duality now yields the claimed upper bound. On a nonseparable \(X\), restrict the laws to a closed separable subspace of full mass. Either use duality for Radon measures or extend bounded admissible potentials \(a,b\) from that subspace, e.g. by first extending \(a\) as a sufficiently negative constant outside, then \(b\) as a sufficiently large constant outside. Continuity of these extensions is immaterial for the insertion, which uses finite trees and yields a globally continuous \(F\).

The regularity class in this argument is \(C^{1,\alpha}\). Finite-dimensional convolution gives the same upper bounds for \(C^\infty\) bounded tests with bounded derivatives. For spaces with finite-rank linear contractions converging strongly to the identity on a common separable support space, one may use restrictions and cylindrical lifts. The statement does not assert density of bounded \(C^\infty\) tests on arbitrary Banach spaces.

## Consequences in \(\ell_q^d\)

All orders and estimates below use the norm of \(\ell_q^d\) on both sides, in particular on all arguments of the derivative tensors. Both the clipped and the ordinary constant obey these bounds.

### Uniform joint estimates for \(1<p\le2\)

For \(1\le q\le \infty\), with absolute implicit constants,
\[
 K_{\ell_q^d}(p)\asymp
 \begin{cases}
 d^{1/q-1/p},&1\le q\le p,\\
 (1+\min(q,\log d))^{1-1/p},&p\le q\le\infty.
 \end{cases}
\]
At \(p=1\) the full comparison is Kantorovich–Rubinstein, and the clipped one also has constant one by centering a bounded metric potential.

For \(q\le p\), disjoint coordinate Rademacher increments give the lower bound for martingale type. For the upper bound use \(\|x\|_p\le\|x\|_q\le d^{1/q-1/p}\|x\|_p\) and the scalar Taylor inequality summed in \(\ell_p^d\), whose constant is at most 2. For \(q\ge p\), let \(m=\lfloor\min(q,\log_2 d)\rfloor\) and, when \(m\ge1\), use \(m\) independent Rademacher increments along the columns of the \(2^m\)-row matrix of all signs, padding with zeros. Each increment has norm \(2^{m/q}\le2\), and every ultimate outcome has norm at least \(m\). Dimension one follows directly.

For the upper bound at \(p\le q\le2\), concavity of the \(p/q\) power and the summed scalar Taylor bound give
\[
 \|x+h\|_q^p-\|x\|_q^p-D(\|\cdot\|_q^p)(x)h\le 2\|x\|_q^{p-q}\|h\|_q^q
\]
for \(x\ne0\). This suffices for \(\|h\|_q\le\|x\|_q\). For larger increments the trivial power and first derivative bounds suffice. For \(q\ge2\) finite use
\[
 D^2(\|\cdot\|_q^p)(x)[h,h]\le p(q-1)\|x\|_q^{p-2}\|h\|_q^2,\qquad x\ne0.
\]
Indeed the term with factor \(p-q\) is nonpositive and the other term uses Hölder. A step of size \(\le\|x\|_q/q\) then gives Taylor remainder at most \(Cq^{p-1}\|h\|_q^p\). For intermediate steps \(\|x\|_q/q\le\|h\|_q\le\|x\|_q\) use the first derivative bound \(C\|x\|_q^{p-1}\|h\|_q\), and for larger steps use the trivial bound again. Summing conditional increments proves \(T_p^p\lesssim q^{p-1}\). When \(q\ge \max(2,\log d)\) replace it by that latter exponent with norm distortion at most \(\mathrm e\).

### Higher orders

For each fixed \(p>2,\ 1\le q<\infty\),
\[
 K_{\ell_q^d}(p)\asymp_{p,q} d^{\max(1/q,1/2)-1/p}.
\]
Here are the dimension bounds with their known uniformity. For \(q\le2\), transferring the Euclidean upper bound directly by norm distortion \(d^{1/q-1/2}\) proves the fixed-order upper bound. Use the manuscript's block-packing lower construction in unit \(\ell_q^h\) balls for \(h=\lceil p\rceil\). The same volume argument works for every norm, and product support separation is now at least \(n^{1/q}/5\) for \(n=\lfloor d/h\rfloor\) blocks. Along with the line bound this gives lower \(cp(1+d/p)^{1/q-1/p}\) jointly. The upper and lower are within \(O(p^{1/q-1/2})\) uniformly.

For \(q\ge2\) including infinity the uniform lower bound is \(cp(1+d/p)^{1/2-1/p}\). Choose \(h=\lceil p\rceil\), \(n\) a power of two with \(n\le d/h<2n\), and a unit cube \([-1,1]^h\) packing separated in Euclidean norm by \(c\sqrt h\) of cardinality \(>4^h\). Existence follows by comparison with the volume of a Euclidean ball of radius \(c\sqrt h\), bounded by \((C c)^h\). Use the null vector and opposite laws as in the manuscript. For a product of \(n\) copies, map the \(n\) blocks indexed by \(i\) to \(n\) output blocks by a Hadamard matrix \(H_{ji}\) with entries \(\pm1\), multiplying the whole map by \((nh)^{-1/q}\). A single block injection from \(\ell_\infty^h\) into \(\ell_q^{nh}\) contracts the norm, so telescoping gives \(Z_p\le2n/m!\). Every product cross difference after the unnormalized matrix has Euclidean norm at least \(c n\sqrt h\) by orthogonality of its columns. The normalized \(\ell_q\) norm is at least the root mean square, hence at least \(c\sqrt n\). This proves the bound, also for \(q=\infty\), with the line case covering \(d<h\).

For fixed \(p>2\) the upper bound in this latter range is
\[
 C_p d^{1/2-1/p}(1+\min(q,\log d))^{1/p}.
\]
Indeed the Bellman construction at order two supplies the preliminary cutoff with Hessian bound \(C(1+\min(q,\log d))=:D\), gradient bound \(C\sqrt D\) by Taylor, and flat neighborhoods of the prescribed sets. For this step choose bounded potentials equal to the respective plateau values by taking \(a=1\) on \(\{\operatorname{dist}(\cdot,A)\le1/4\}\) and zero elsewhere, \(b=0\) on \(\{\operatorname{dist}(\cdot,A)\ge1/2\}\) and one elsewhere. The pair satisfies \(a(x)-b(y)\le16\|x-y\|^2\), so one applies the sandwich to \(a/16,b/16\) and rescales. Use a first smooth convolution with radius \(1/16\) as in the manuscript. A second product kernel has coordinate widths \(d^{-1/q}/16\) and is a convolution of \(m+1\) identical scaled products of a fixed smooth scalar bump probability with finite Fisher information. Each product has width \(d^{-1/q}/(16(m+1))\) per axis. For a direction \(e\), the single-product directional derivative has \(L^1\) norm at most \(C(m+1)d^{1/q}\|e\|_2\), by independence, centering and Cauchy–Schwarz for the summed logarithmic derivatives. This is at most \(C(m+1)\sqrt d\) on the unit \(\ell_q\) ball. Assign distinct differentiated factors to each of the extra directions after order two.

The rest of the manuscript construction uses only the metric triangle inequality, multiplication of cutoff bounds and interpolation. More explicitly the first derivative factor is \(C\sqrt D\), and for order \(j\ge2\) the factor is \(C^j D ((m+1)\sqrt d)^{j-2}\). Multiplying any two such bounds costs no extra power since \(\sqrt D\lesssim\sqrt d\), and the subsequent Hölder interpolation gives a full bound \(C^p D ((m+1)\sqrt d)^{p-2}\). In particular the constants are sharp in the dimension for fixed \(p,q<\infty\), with a possible \((\log d)^{1/p}\) gap at \(q=\infty\). The argument here does not settle the latter case or full joint uniformity for \(p>2\).

A route to a dimension penalty in every infinite-dimensional real Banach space for \(p>2\) uses Dvoretzky's theorem. For each \(d\) find an almost Euclidean subspace of dimension \(d\) with distortion at most 2. Restriction of tests to this subspace and the Euclidean product lower bound show \(K_X(p)=\infty\). Thus the type criterion together with this obstruction gives the entire finiteness range.
