# Adversarial review of trace-class Lipschitzness on the whole plane

28 December 2026. I reviewed the proposed proof of Theorem \(\mathrm{thm:classes}\) in `plane-classes.tex`, including the transition from finite spectra to continuous spectral measures. I found no fatal gap. In my judgment the argument establishes the stated separation, conditional on the independently checked variation argument in `rotating.tex`. The estimates apply uniformly to ordinary differences of bounded normal operators for every \(1\le p\le2\). The examples showing failure of operator Lipschitzness are unitarily equivalent normal matrices supported inside the unit disk. This is a proof review. It gives neither a priority determination nor a formal verification.

## 1. Stability of the variation estimate

The variation proof only needs nested pinching algebras. If \(a<i\le b\), then \(D_i E_a T=D_iT\). The column polar isometry \(V\) of \(E_b T\) is block diagonal over the depth-\(b\) partition. Left multiplication by its components commutes through both pinchings forming \(D_i\). With \(C=E_a T\), \(F=V|C|-C\) and \(H_i=D_i|C|\), this gives the exact relation
\[
 V H_i-u_i\otimes B_i=D_iF+G_i.
\]
The sign of the added error is correct. It costs at most a constant times \(\|G_i\|_p\) for each recovery power, since every \(W_i\) is contractive. The \(2m^2\) powers, the second telescoping step and the \(j=0\) term cost \(O(m^2)\) in all. The positive compression estimate keeps \(m^{1/p'}\). The polar losses still telescope to at most one after normalization, including if \(E_h T\ne0\). With \(q=\lceil h/m\rceil\), the other term is \(O(m^{5/2}\sqrt q)=O(h/m)\). This verifies (19) including \(p=1,2\). The zero-column case is trivial. For general spectral subspaces, take direct sums of finite-dimensional projections inside the finitely many terminal blocks. Such projections commute with all the partition projections and preserve the identities under compression. Finite rank approximation gives convergence in each of the Schatten norms in question, using a net if necessary. One only compresses \(T,B_i,G_i\) for (19). Compressing the original spectral operators would require a separate justification and is unnecessary.

## 2. Geometry at exits and boundaries

Each depth-\(i\) parent has radius \(\lambda r_i=100r_{i+1}\). Its two children of radius \(\lambda r_{i+1}\) are separated and lie inside the parent. A bump at level \(i\) has support of radius at most \(r_i/4\), hence lies inside its parent when \(i>1\). It equals one on the 1-child and vanishes on the 0-child. All later bump supports descending from a depth-\(i\) child are within \(r_{i+1}((1-\rho)^{-1}+1/4)<2r_{i+1}\) of that child's center. Earlier bumps are constant there. Bump gradients at different levels have disjoint supports, as do gradients at the same level in distinct parents. This yields the uniform \(C^1\) bound. The construction is a finite Borel partition at each level, even when the spectral measure charges a circle. The closed child contains its boundary, which is disjoint from the exit.

The point where a gap could most easily occur is a child and an exit whose mutual distance is zero. A bound on all of \(PKQ\) would generally be false there. The proof uses a cutoff only for the later terms. If \(P\) is the row child, \(Q\) any other piece, \(\tau\) its later terms and \(\chi(x)=\psi((x-c_w)/(\lambda r_i))\), then \(\chi Q=0\) and \(\tau P\chi=\tau P\). In fact the radius where \(\chi=1\) is \(10r_{i+1}\), compared to the support radius \(2r_{i+1}\) of \(\tau P\). Thus
\[
 \tau P K Q=\tau P[\chi(X),K]Q .
\]
No claim that \(\chi\) equals one on the whole child is needed. The price \(O(r_{i+1}/(\lambda r_i))\) is uniformly bounded. The column version follows by adjoints. The current bump itself needs no separation because it is smooth at scale \(r_i\) and has amplitude \(r_i\). On an exit diagonal block all earlier terms are constant and all later terms vanish. Hence only its own level's bump remains. This treats arbitrary spectra inside the transitions, outside all bumps, and on the boundaries.

## 3. Operator estimates over all the rectangles

For (21), use \(L=\xi\cdot(X-c)/r\) and
\[
 P[e^{iL},K]Q
 =i\int_0^1e^{itL}\left(\sum_{\ell=1}^2
        \xi_\ell P[X_\ell,K]Q/r\right)e^{i(1-t)L}\,dt .
\]
The projections commute with the exponentials. The integral and its subsequent Fourier average are Bochner integrable in \(S_p\), since the Fourier density of a smooth compactly supported function has finite absolute first moment. Equality follows first in operator norm by boundedness of \(X\) and \(K\). This proves the restricted estimate without any ideal assumption on \(K\).

Only sibling disks allow recovery of \(PKQ\), using a cutoff taking the values one and zero. Their center difference is \(r_i u_i\), so the perpendicular coordinate has a common center value on both. Subtracting that scalar puts a bound \(2\lambda r_i\|PKQ\|_p\) on its commutator rectangle. For each fixed ordered pair of labels among the children and the exit, the corresponding rectangles across all active parents are the left and right compression of \(D_i Y\) by the sums of the row and column projections. Terms between distinct parents have already been removed. Consequently their \(p\)-norms add in \(p\)-th powers, and the \(\ell^p\) triangle inequality recombines the two coordinate estimates without a factor depending on the number of parents. The same argument works on all terminal diagonal blocks simultaneously, bounding their contribution by the pinching of each coordinate commutator. There is no factor of \(h\) in that diagonal estimate.

For the exit errors, \(P_i\) commutes with every partition projection, so \(P_iD_iY=D_i(P_iY)\). The reverse rectangles cost the same since the components are selfadjoint. The exit projections at different depths are orthogonal. With \(Y=A B\) factored using \(A\in S_2\), \(B\in S_{2p/(2-p)}\), one obtains
\[
 \sum_i\|P_iY\|_p\le
 \sqrt h\left(\sum_i\|P_iA\|_2^2\right)^{1/2}\|B\|_{2p/(2-p)}
 \le\sqrt h\,\|Y\|_p .
\]
At \(p=2\) the last factor can be the identity in the operator norm. For the child pairs use \(\|D_i T\|_p\le2\|T\|_p\) before summing, so there is no circular estimate. This yields \(\sum_i\|G_i\|_p\lesssim( h\lambda+\sqrt h)\|T\|_p\) and (20). All constants here are uniform in \(p\).

## 4. Ordinary perturbations and the divergent tests

For a bounded normal pair with \(A-B\in S_p\), the real and imaginary parts of \(A-B\) each have \(p\)-norm at most \(\|A-B\|_p\). The skew flip gives the desired ordinary difference as a corner, with input costs at most \(2^{1/p}\|A-B\|_p\) per coordinate. Since
\[
 (h/m)m^{1/p'}=h m^{-1/p}\le h^{11/12},\qquad
 m^2\sqrt h\le4h^{5/6},
\]
this yields the uniform \(h^{11/12}\) bound. At \(p=1\) both costs are \(O(h^{5/6})\).

For the operator lower bound, the floating-coefficient argument freezes all but two coefficients at each prefix. Their eventual changes have total absolute size at most four. Thus every signed coordinate prefix has absolute value at most four. The leading input Haar eigenvalues are bounded by \(1+2\cdot4=9\) and the output on constants is \(h\). The common error is at most \(2h\rho/(1-\rho)\). In particular the commutator with \(X_1+iX_2\) has absolutely bounded operator norm. It is nonzero since the diagonal has distinct complex entries and the skew matrix has nonzero off-diagonal entries. Functional calculus respects unitary conjugation, so the ordinary perturbation quotient tends to the commutator quotient as \(t\to0\). This needs no uniform lower bound on an admissible \(t\) as \(h\) varies.

The scaled supports lie in disjoint disks inside the unit disk. The coefficient \(2^{-j} h_j^{-11/12}=2^{-23j}\) is summable after differentiation, even at the accumulation point zero. Uniform convergence of the functions identifies the spectral-calculus limit, and the \(S_p\) norm convergence of the difference series follows by summing the \(2^{-j}\) upper bounds. The lower tests involve only the single selected summand because both spectra stay in its disk. Their quotients are at least \(c2^{-j}h_j^{1/12}=c2^j\).

## 5. Comparison and scope

I checked Aleksandrov and Peller, *Operator Lipschitz functions*, arXiv:1611.01593v1, §§3.1 and 3.6, in particular Theorems 3.1.4, 3.1.5, 3.6.3 and 3.6.5. Their ordinary perturbation and unrestricted quasicommutator classes use different hypotheses. The adjoint term in the former is exactly what the two-coordinate proof supplies. The equality for the unrestricted class on closed planar sets and the equality for ordinary perturbations on the real line present no contradiction. Their initial definitions in §3.1 use bounded operators.

An optional strengthening, independent of the stated bounded-operator convention, is available for unbounded normal \(A,B\) on the same domain with \(A-B=D\in S_p\) there. Take their respective spectral disk projections \(P_R,Q_R\). On \(P_R H\oplus Q_R H\) use the bounded spectral restrictions and the skew block with upper-right entry \(P_R Q_R\) and lower-left entry \(-Q_R P_R\). The direct and adjoint quasicommutator corners are \(P_R D Q_R\) and \(P_R D^* Q_R\) because the domains agree and a bounded perturbation passes to adjoints. Thus (20) and the series argument bound \(P_R(f(A)-f(B))Q_R\) uniformly in \(S_p\). Strong convergence of both projections to the identity and lower semicontinuity of the Schatten norm by finite-dimensional compression give the same estimate in the limit. This extension is unnecessary for the theorem as written.

## 6. Optional quantitative consequence for the same global function

If one also invokes the project's general Schatten upper bounds, the constructed \(f\) already has an explicit growth rate above two. For unitary-orbit or arbitrary rank-\(N\) ordinary perturbations the latter need separate rank bookkeeping. A straightforward statement uses ordinary pairs of normal matrices of size at most \(N\), for \(N\ge2\). Their largest \(S_p\) ratio for \(2\le p\le\infty\) has order
\[
             \min(p,\log N)^{1/24}
\]
with simultaneous infinite values interpreted appropriately. Indeed the per-level and final-block Fourier estimates apply without the variation step in every \(S_p\), including the operator norm, and give an upper bound \(O(h)\) by \(\|D_i\|\le2\). The general Lipschitz estimates on finite matrices give \(O(\min(p,\log N))\) independently of \(h\), using the uniform scalar Lipschitz bound and the two real coordinates. Thus for \(L=\min(p,\log_2 N)\) the sum for \(f\) is bounded by
\[
 C\sum_{j\ge1}2^{-23j}\min(2^{24j},L)\lesssim L^{1/24}.
\]
For the lower bound take the largest \(j\) with \(h_j\le L\), so \(2^{h_j}\le N\) and \(2^{h_j/p}\le2\). The operator test on this block retains half its ratio in \(S_p\) by the elementary rank inequality. It gives at least \(c2^j\gtrsim L^{1/24}\). For bounded \(L<h_1\), use any two scalar points where the function differs, or a two-dimensional rotation. The same orders hold using only unitarily equivalent examples. This corollary is optional and uses the general Schatten upper estimates, which the basic separation proof avoids.
