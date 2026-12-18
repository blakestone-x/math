# Growing-order density of repeated representations in iterated sumsets

Independently cold audited. This extends [the fixed-order answer](../collision-density-and-parity-3803/theorem.md), not an unrestricted growing-h theorem about frequency rankings.

Companion strengthening of the fixed-order answer to [Awan et al. Question 2](https://arxiv.org/html/2611.07303v2). Let \(k\ge3\) be fixed and \(N_{h,k}(q)\) count \(k\)-sets in \([q]\) that are not \(B_h\). Let \(c_{h,k}\) be the constant of the fixed-order section formula. We prove
\[
 c_{h,k}\sim C_k h^{k-2}\quad(h\to\infty),\qquad
 \frac{N_{h,k}(q)}{\binom qk}\sim \frac{C_kh^{k-2}}q
 \quad(h\to\infty,\ h^k=o(q)).
\]
This is the total non-\(B_h\) density, not a claim about consecutive most frequent cardinalities when \(h\) grows.

**Prior attribution (18 December 2026).** [Shin, Proposition 11.8](https://arxiv.org/html/2609.01690v1) already gives the same asymptotic aggregate coefficient after normalization by \(k!\). The primitive-lattice constant below is an independent derivation, not a new priority claim. The uniform joint error and growing-order density regime are the distinct conclusions; the later [rank-two theorem](../rank-two-incidence-and-thresholds-3811/theorem.md) sharpens the dilute regime further.

Put \(V=\{v\in\mathbb R^k:\sum_i v_i=0\}\), \(\Lambda=V\cap\mathbb Z^k\), \(d=k-1\), \(K=\{v\in V:\sum_i v_i^+\le1\}\), and \(P=\{x:0<x_1<\cdots<x_k<1\}\). Endow \(V\) with Lebesgue measure \(\lambda_\Lambda\) normalized so a fundamental cell of the lattice \(\Lambda\) has volume 1. For \(v\ne0\), write \(F(v)=\operatorname{vol}_{k-1}(P\cap v^\perp)/\|v\|_2\), with Euclidean section volume, and define
\[
 C_k=\frac{k!}{2\zeta(k-1)}\int_K F(v)\,d\lambda_\Lambda(v).
\]
This integral is finite and positive. In fact \(F(v)\ll_k\|v\|^{-1}\); and an open set of directions near \((1,-2,1,0,\ldots,0)\) has section interior and positive volume. The factor 2 passes from signed vectors to relation lines.

## Primitive Riemann sum

The function \(F\) is homogeneous of degree −1. Away from zero it is continuous except potentially when its section lies in a facet of the closed ordered simplex (equivalently at normals parallel to specific facet normals). To see this, project a section locally along a coordinate where the normal is bounded away from zero; solve for that coordinate, and use dominated convergence on the projection box. The boundary inequalities can be equalities on a set of positive projected volume only if their facet contains the full section hyperplane. This gives Riemann integrability away from zero, including the cut-off at the polytope \(K\). The singularity at zero does not affect the Riemann limit: dyadic annuli and lattice cell comparison show \(\sum_{0<\|v\|\le R,v\in\Lambda}\|v\|^{-1}\ll_k R^{d-1}\) for \(R\ge1\), and \(d\ge2\). Applying the ordinary Riemann sum to \(F(v/T)\) off a small ball about zero and then letting that ball shrink gives
\[
 A(T):=\sum_{v\in\Lambda,\ 0<\sum v_i^+\le T} F(v)
 = T^{d-1}\left(\int_K F(v)\,d\lambda_\Lambda(v)+o(1)\right),
 \qquad A(T)\ll_k T^{d-1}.
\]
The primitive means ordinary coordinate gcd one, equivalently indivisibility in \(\Lambda\) since it is saturated. Möbius inversion and homogeneity give a primitive signed sum \(\sum_{\ell\le h}\mu(\ell)\ell^{-1}A(h/\ell)\). After division by \(h^{d-1}\), terms are dominated by \(O_k(\ell^{-d})\), and each fixed \(\ell\) has the Riemann limit above times \(\mu(\ell)/\ell^d\). Therefore the primitive limit picks up \(1/\zeta(d)\). Now \(c_{h,k}=k!/2\) times the primitive signed sum by the fixed-order result, proving the first equivalent.

## Uniform estimate for relation hyperplanes

For \(2\le h\le q\) we have the actual error bound
\[
 N_{h,k}(q)=\frac{c_{h,k}}{k!}\,q^{k-1}
             +O_k(h^{2k-2}q^{k-2}).
\]
There are \(O_k(h^{k-1})\) primitive relation directions of degree at most \(h\), since one coordinate is determined by the others and all are bounded by \(h\). Distinct relations intersect in \(O_k(q^{k-2})\) points, uniformly, by assigning all but the two coordinates determined by an invertible minor. It suffices to bound the one-plane lattice count uniformly to the same per-plane error.

For a primitive normal \(u\), project by deleting a coordinate of maximal size \(D=\max|u_i|\), \(1\le D\le h\). Points integral after recovering that coordinate are those satisfying one linear congruence in the retained \(k-1\) coordinates modulo \(D\). That congruence is surjective because \(\gcd(u_i)=1\). Thus the projected lattice consists of \(D^{k-2}\) residue classes modulo the rectangular sublattice \(D\mathbb Z^{k-1}\). The projected section is a bounded polytope in \([0,q]^{k-1}\) with at most \(k+1\) facets. For any residue class, counting by cubes of side \(D\) yields volume divided by \(D^{k-1}\) with error \(O_k((1+q/D)^{k-2})\): a boundary facet lies on one affine hyperplane, and cubes meeting it have only a bounded number of choices along its largest normal coordinate after specifying the other cube coordinates. This is uniform in all slopes and covers missing or included boundary faces. Hyperplanes missing the open ordered simplex contribute exactly zero as in the fixed-order proof. Summing over classes gives error \(O_k(q^{k-2})\) since \(D\le q\). The projected volume equals the Euclidean section volume times \(D/\|u\|\), and the projected lattice density is \(1/D\), giving the stated main term. Pairwise intersection errors yield the uniform bound above. Dividing by the main term \(h^{k-2}q^{k-1}\) leaves relative error \(O_k(h^k/q)\); also \(\binom qk\sim q^k/k!\).

The source's most-frequent-count theorem operates under a separate growing-order regime and does not give this limiting total-density constant. No priority claim.

For k=3 and k=4, [the improved low-dimensional incidence bound](../most-frequent-thresholds-question-one-3808/theorem.md) extends the equivalent to h=o(q) and h²=o(q), respectively. In the first case the source's k=3 exact constants also give C₃=3/ζ(2). Related-text and attribution check 18 December 2026.
