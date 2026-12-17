# Three smooth, identically tied tensions can have infinitely many wetting tips

Author proof, 17 December 2026. The accompanying audit is internal mathematical review.

**Theorem.** There are three positive \(C^\infty\) symmetric surface tensions on the plane, satisfying \(\sigma_{AB}=\sigma_{AM}+\sigma_{MB}\) identically, and a locally finite-perimeter partition into \(A,M,B\), minimizing under every compactly supported perturbation, with infinitely many interior three-branch wetting tips accumulating at \((0,0)\). Its restriction to \(Q=(-1,1)^2\) minimizes for its own boundary trace, with or without additionally prescribing its three chamber areas. In particular it obeys the compact-edit comparisons with zero pressures and zero error. The example can be chosen in Gevrey class \(G^s\) for any \(s>1\). No free-wall, closed-surface, or uniqueness claim is made.

## 1. Smooth graph stack and smooth prices

Let \(\eta(t)=\exp[-1/(1-t^2)]\) for \(|t|<1\), and zero otherwise. For \(n\ge2\), put \(x_n=2^{-n}\), \(r_n=2^{-n-3}\), and set
\[
 h(x)=\epsilon\sum_{n\ge2}2^{-n^2}\eta((x-x_n)/r_n).
\]
The positive intervals \((x_n-r_n,x_n+r_n)\) have disjoint closures and accumulate only at zero. For each derivative order \(k\), the \(n\)-th summand has global derivative bound \(\epsilon\|\eta^{(k)}\|_\infty 2^{-n^2+k(n+3)}\), which is summable. Hence \(h\) is \(C^\infty\) by uniform convergence at every derivative order, and all its derivatives vanish at zero because each summand vanishes on a neighborhood of zero. At each individual tip all derivatives vanish by flatness of \(\eta\) at its endpoints.

Let \(u_1=-h/2\) and \(u_2=h/2\), and choose \(\epsilon>0\) small enough that \(|u_i|,|u_i'|,|u_i''|\le 1/10\). Let \(E_A\) lie below \(u_1\), \(E_B\) above \(u_2\), and \(E_M\) between them, first on the plane and then by restriction to the rectangle \(Q=(-1,1)^2\). These sets have locally finite perimeter on the plane and finite perimeter in the rectangle, since the first and third regions are restrictions of smooth subgraphs or supergraphs, and the middle one is their complementary strip. All three have positive area. Prescribe the trace of this partition: \(A\) below \(z=0\), \(B\) above \(z=0\) on the boundary, up to boundary-null sets; the middle chamber does not meet the boundary.

Fix a smooth cutoff \(0\le\chi\le1\), equal to one on \([-1,1]\) and supported in \((-2,2)\). For \(i=1,2\), define the smooth functions
\[
 a_i(x)=\frac{u_i'(x)}{1+u_i'(x)^2},\qquad
 \phi_i(x,z)=x+a_i(x)\chi(z)(z-u_i(x)).
\]
On the plane, \(|a_i|\le 1/10,\ |a_i'|\le1/10\), hence
\[
 \partial_x\phi_i=1+\chi(z)[a_i'(z-u_i)-a_i u_i']\ge 1-21/100-1/100=39/50>0.
\]
In particular,
\[
 \sigma_{AM}=|\nabla\phi_1|,\qquad
 \sigma_{MB}=|\nabla\phi_2|,\qquad
 \sigma_{AB}=|\nabla\phi_1|+|\nabla\phi_2|
\]
are positive and smooth on the plane. Use zero diagonal and symmetry. They satisfy all triangle inequalities, including the stated identical tie. These prices really are nonanalytic at the origin: \(\sigma_{AM}(x,0)-1\) and \(\sigma_{MB}(x,0)-1\) are flat there, since all derivatives of \(u_i\) vanish at zero. At the center \(x_n\) of each bump, \(u_i'=0\) and \(u_i''u_i<0\) (the bump has a strictly negative second derivative at its center), and \(\sigma_{AM}(x_n,0)\) or \(\sigma_{MB}(x_n,0)\), respectively, is \(1-u_i''u_i>1\). Thus neither restriction is identically one near the origin.

## 2. Exact calibration and fixed-trace comparison

Let \(J(x,z)=(-z,x)\) denote rotation by \(90^\circ\). Set
\[
 Z_B=0,\qquad Z_M=J\nabla\phi_2,\qquad Z_A=J\nabla\phi_1+J\nabla\phi_2.
\]
Each field is divergence-free by equality of mixed partial derivatives. The two middle pair differences attain their norm bounds pointwise, and \(|Z_A-Z_B|\le|\nabla\phi_1|+|\nabla\phi_2|=\sigma_{AB}\).

On the \(i\)-th graph,
\[
 \nabla\phi_i(x,u_i(x))=(1-a_i u_i',a_i)
                       =\frac{(1,u_i')}{1+u_i'^2}.
\]
Thus \(J\nabla\phi_i\) is a positive multiple of the conormal \((-u_i',1)\) from lower to upper label. This gives equality on the lower \(AM\) sheet and the upper \(MB\) sheet wherever \(h>0\). On the dry graph \(h=0\), differentiable nonnegativity gives \(h'=0\); hence \(u_i=u_i'=0\) and \(\nabla\phi_i(x,0)=(1,0)\). The direct stress difference is then \((0,2)\) and attains \(\sigma_{AB}=2\) in the upward direction.

For clarity, the graph descriptions suffice at the level of BV reduced interfaces. The lower and upper boundaries are those of the respective smooth subgraph and supergraph in the open rectangle. Where the graphs coincide, their conormals agree when oriented upwards and the two contributions to the middle chamber variation cancel, as seen by writing the strip indicator as the difference of the two subgraph indicators. Where the graphs are separated the chamber pairs are the stated ones. This accounts for all pair-interface measure; the isolated tips themselves carry no length charge.

For any finite-perimeter partition \(F\) with the prescribed trace, Gauss–Green and \(\operatorname{div}Z_i=0\) imply
\[
 \sum_{\{i,j\}}\int_{\Sigma_{ij}(F)} (Z_i-Z_j)\cdot\nu_{i\to j}\,d\mathcal H^1
 =
 -\sum_i\int_{\partial Q}\operatorname{Tr}(\mathbf 1_{F_i}) Z_i\cdot\nu_Q\,d\mathcal H^1 .
\]
Here the sum over pairs counts each interface once, and either orientation gives the same term if both signs are reversed. The right side is independent of \(F\) by the fixed trace. The left side is at most the weighted relative perimeter by the pointwise pair bounds; for the graph partition it equals that perimeter by saturation. This proves the stated minimality. For a compactly supported edit of the plane partition, choose a larger rectangle containing the edit in its interior. The same flux argument applies with the plane partition's trace on that rectangle; outside the edit the perimeter is unchanged. Thus the plane partition minimizes against every compactly supported perturbation, with no area repair and zero comparison error. Its total perimeter on the plane is not asserted finite.

## 3. The tips and the analytic threshold

Each endpoint of each positive bump interval is an actual three-branch point of the support of the reduced-interface measure: on the dry side there is one direct graph, while on the wet side there are two distinct graphs. A sufficiently small punctured neighborhood isolates the three branches, and all three tangents agree in the outgoing line because the bump is flat at the endpoint. The endpoints accumulate at the interior origin. Their topology is independent of choices of graph or phase representatives on null sets.

This example lies in the fixed-trace compact-edit class and has the same local comparison hypotheses as the analytic finite-network theorem; the failed condition is analyticity of the tensions. It is already identically tied and has only three labels, so neither strict metric defects nor competing intermediate labels are needed for smooth accumulation.

## 4. Sharpness in every nonanalytic Gevrey class

Fix \(s>1\) and choose \(\tau\in(1,s)\), \(\nu=1/(\tau-1)\). Use the compactly supported bump
\(\eta_\nu(t)=\exp[-(1-t^2)^{-\nu}]\) for \(|t|<1\), zero otherwise. It lies in \(G^\tau\). Indeed, for a real interior \(t\), set \(d=1-t^2\). In a complex disc \(|w-t|<c_\nu d\), the ratio \((1-w^2)/d\) stays in a sufficiently small disc about \(1\). The analytic branch of its inverse \(\nu\)-th power has real part uniformly positive there. Cauchy's estimate then gives
\[
 |\eta_\nu^{(k)}(t)|\le k! (c_\nu d)^{-k}\exp(-c'_\nu d^{-\nu})
 \le C^{k+1}(k!)^{1+1/\nu}.
\]
The last inequality follows by maximizing \(y^{k/\nu}e^{-c'_\nu y}\) for \(y=d^{-\nu}\) and using \((k/e)^k\le k!\). The first bound tends to zero at each endpoint for every fixed \(k\), justifying extension by zero with all derivatives vanishing. The bump is positive inside and has strictly negative second derivative at zero, so it has all the qualitative properties already used.

Replace the amplitudes \(2^{-n^2}\) by \(\exp(-r_n^{-1/(s-\tau)})\). For every fixed \(k\) the scaled \(k\)-th derivative bounds are summable and all derivative jets still vanish at the accumulation point. More quantitatively, maximizing the same elementary expression gives
\[
 \sup_n r_n^{-k}\exp(-r_n^{-1/(s-\tau)})\le C^{k+1}(k!)^{s-\tau}.
\]
The bumps have disjoint supports, so the derivative of the sum is bounded by the largest individual derivative at every point. Combining the two factorial estimates gives the \(G^s\) estimate \(C^{k+1}(k!)^s\) for \(h\) and both graphs. For the vertical cutoff \(\chi\), convolve the indicator of \([-5/4,5/4]\) with a nonnegative integral-one \(G^\tau\) bump supported in \((-1/4,1/4)\). This gives \(\chi=1\) on \([-1,1]\), support in \((-2,2)\), and the same Gevrey order by the derivative convolution bound. Differentiation, products, and composition with analytic functions preserve \(G^s\); for composition see, e.g., [Cordero–Nicola–Rodino, after (3.8)](https://ems.press/content/serial-article-files/38539#page=8). Thus the rational coefficients and the positive gradient norms in the construction are \(G^s\). The same geometric comparison and nonanalyticity checks apply. No conclusion is drawn for nonanalytic quasianalytic classes.

### Related proofs

- [3527: Smooth variable prices and infinitely many wetting tips](https://github.com/blakestone-x/math/blob/9553af309c7972e53770ca5db3ac03ba77026673/Square-Partitions/smooth-variable-infinite-wetting-tips-3527/theorem.md), SHA-256 474f710bdd4f7b41fca8307fc8f5163a3291324fe4b9157454ceb6e3fc1dc3ca, is a prior five-label fixed-trace construction with nonmedian metric and an additional uniqueness result. This note reduces the number of labels to three using rotated gradients and makes no uniqueness claim.
- [3539: analytic three-phase ordered contact rays](https://github.com/blakestone-x/math/blob/81303a0a7b22361b9acbd1122d795fe35e3b0c7a/Square-Partitions/analytic-three-phase-defect-no-accumulation-3539/theorem.md), SHA-256 70cc1559351a873801818c7e0798c27845f23918ea0ef75e2a739fca97a35b36, excludes accumulation under analyticity, even for nonzero analytic defects. The [local all-interior-center real-analytic lift](theorem.md) is the companion result. This example makes no assertion about the failure of a volume-only, free-wall problem.
