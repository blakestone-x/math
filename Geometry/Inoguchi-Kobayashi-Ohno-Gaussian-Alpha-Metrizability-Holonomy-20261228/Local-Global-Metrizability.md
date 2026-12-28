# Complete local/global metrizability classification of Gaussian alpha-connections

Two independent internal mathematical audits passed; external review and historical priority remain provisional. Companion to exact7199B dilation-trace negative solution to Inoguchi FDIG2025 §1(3); stronger result classifies all possible local non-invariant metrics as well. No separate first source count. 

## Sources and precise theorem

Inoguchi question §1(3) in Sei–Matsuzoe, arXiv2509.06989v1 https://arxiv.org/html/2509.06989v1 asks existence of left invariant semi-Riemannian h with exponential LC on multivariate normals; univariate invariant obstruction is prior Inoguchi2024 DOI10.1007/s41884-024-00148-x. Direct background Kobayashi–Ohno arXiv2302.07471v3 https://arxiv.org/html/2302.07471v3 Eq0.2 alpha convention, Lemma2.1 Eqs2.2–2.3 Gaussian metric/cubic, Eq1.5 curvature convention, Eq1.6 ∇α=LC+αK, Remark1.5 dually flat Gaussian, Eq2.6–2.8 group, Theorem2.3 invariance. Flat e/m affine-coordinate metrics and curvature scaling for exponential families are classical (Burbea 1986 cited by older Gaussian geometry literature, standard expansion below). No novelty in these ingredients, and prior statements that only α=0 is compatible with Fisher are not the present classification of arbitrary h.

**Theorem.** For d≥1, on the connected manifold of all nondegenerate d-variate normal laws, let ∇α be the standard Amari–Chentsov alpha-connection. On any nonempty connected open subset U, the set of real nondegenerate symmetric smooth metrics h whose Levi-Civita connection is ∇α is as follows:
* α∉{−1,0,1}: none, even locally and irrespective of signature.
* α=0: exactly h=c g^F, c any nonzero constant (positive or negative, so no mixed-sign metric).
* α=1: exactly arbitrary constant nondegenerate real symmetric bilinear forms in the global exponential affine coordinates (Σ^-1 μ, −Σ^-1/2).
* α=−1: exactly arbitrary constant nondegenerate real symmetric bilinear forms in global mixture affine coordinates (μ, Σ+μμ^T).
Thus global classification is identical taking U entire. For α=±1 arbitrary signatures allowed but none of these metrics is left invariant under the Gaussian Lie group, or even invariant under its dilation subgroup, by dilation-trace theorem in companion (also immediate coordinate scaling weights all same sign). For α=0 exactly nonzero constant Fisher multiples are invariant. Distinguish flat local metrizability at α=±1 from invariant obstruction of named source problem.

Direct conventional searches for Gaussian alpha-connection metrizability and WRS/Diderot indexed aliases found classical Fisher-only metric compatibility, curvature scaling, prior univariate left-invariant theorem and source, but no full arbitrary-h classification. Repo source ID2509.06989 exact zero previously checked. Direct registry and independent priority gates remain mandatory. No first claim about local flat metrics, general curvature identity or Gaussian cubic.

## Curvature reduction

Write g=g^F, ∇0 its Levi-Civita and K=−C^sharp/2 so that ∇α=∇0+αK, source Eq0.2. For vector X, K_X is g-selfadjoint by cubic symmetry. Curvature convention source Eq1.5: R(X,Y)Z=∇_X∇_YZ−∇_Y∇_XZ−∇_[X,Y]Z. Since ∇0 is torsion free, direct expansion gives
 R^α(X,Y) = R^0(X,Y) + α[(∇0_X K)_Y−(∇0_Y K)_X] + α²[K_X,K_Y].
The Gaussian manifold is a full regular exponential family, so ∇^1 and ∇^−1 are both flat (source Remark1.5). Add and subtract these zero identities to obtain pointwise
 (∇0_X K)_Y−(∇0_Y K)_X=0,
 R^0(X,Y)=−[K_X,K_Y],
 R^α(X,Y)=(1−α²)R^0(X,Y).                            (1)
Only the last formula's nonzero scalar proportionality and first commutator are needed. No ambiguity if opposite curvature sign convention is used consistently.

Suppose h semi-Riemannian with ∇α h=0 (automatic if ∇α is LC; conversely ∇α torsion free). At each p write h_p(v,w)=g_p(A_p v,w), where A_p is g-selfadjoint and invertible even if h indefinite. For α≠±1, compatibility forces R^α(X,Y) h-skew (commutator of covariant derivatives on h). By (1), R^0(X,Y) then h-skew and also g-skew. Consequently A_p commutes with every R^0(X,Y): h-skew reads g(A Rv,w)+g(Av,Rw)=0, the second term equals −g(R A v,w).

We now prove the g-selfadjoint centralizer of all Gaussian Fisher curvature endomorphisms is exactly real scalar multiples of identity. It suffices at identity o=(μ=0,Σ=I) because affine group acts transitively preserving Fisher and its LC curvature (source Theorem2.3). This argument is purely pointwise; the open subset need not itself be invariant.

## Exact curvature centralizer, all d

At o, split tangent as V⊕W, V=R^d mean, W=Sym_d covariance, orthogonal with inner products usual dot on V and (1/2)tr(HJ) on W. Let D=(mean0,covariance2I), the dilation vector. Source cubic Eq2.3 (independent standard normal score verification in dilation companion) gives
 K_D|V=−I, K_D|W=−2I.
For mean vector u∈V, the same formula gives
 K_u(v)=S_u(v)=−sym(u v^T)∈W for v∈V,
 K_u(H)=S_u^*(H)=−H u/2∈V for H∈W,
and no diagonal blocks. Here sym(M)=(M+M^T)/2; check g_W(S_u v,H)=−tr(sym(uv^T)H)/2=−u^THv/2=g_V(v,−Hu/2), ensuring adjoint constants exactly correct. Both formulas follow from C(u,v,H)=u^T H v and vanishing of mean-only/covariance-pair with mean cubic. Then by (1)
 R^0(D,u) = −[K_D,K_u] = L_u = [[0,−S_u^*],[S_u,0]].          (2)
This is g-skew, as required.

Let arbitrary g-selfadjoint A commuting with all L_u be written in blocks
 A=[[P,T^*],[T,Q]],
 with P=P^* on V, Q=Q^* on W, T:V→W. Commutation A L_u=L_u A gives block equations
 Q S_u=S_u P,                                             (3)
 T^* S_u+S_u^* T=0.                                      (4)
Other two blocks not needed. Equation(3) applied to v and interchanged u,v (since S_u v=S_v u) gives S_u P v=S_v P u for all u,v. Diagonalize the real symmetric P in orthonormal basis e_i. Taking u=e_i,v=e_j with i≠j yields (p_j−p_i) sym(e_i e_j^T)=0, so all eigenvalues equal; d=1 automatic scalar. Thus P=pI_V. Since the tensors sym(uv^T) span W (diagonals u=v=e_i and offdiagonals u=e_i,v=e_j), (3) now yields Q=pI_W.

Equation(4) gives a trilinear tensor F(x,y,z)=<T x, S_y z>_W satisfying
 F(x,y,z)=F(x,z,y) (symmetry of S_y z),
 F(x,y,z)=−F(z,y,x) (from <Tx,S_y z>+<S_y x,Tz>=0).
Use swaps explicitly:
 F(x,y,z)=F(x,z,y)=−F(y,z,x)=−F(y,x,z)=F(z,x,y)=F(z,y,x)=−F(x,y,z).
Hence F≡0, and since S_y z span W, Tx=0 for all x, T=0. This includes d=1 with no distinct eigenvector step needed. Therefore A=pI on V⊕W. No irreducible-holonomy assertion needed; selfadjoint centralizer of selected curvature blocks suffices.

## Compatibility and all cases

For α≠±1, transfer centralizer argument to every point via affine homogeneity. Consequently any compatible h at every p must equal f(p)g_p for smooth nowhere-zero scalar f, e.g. f=(1/N)tr(g^-1 h). Source alpha connection formula and cubic symmetry give ∇α g=α C: indeed ∇0 g=0 and correction contributes −α g(K_XY,Z)−αg(Y,K_XZ)=α C(X,Y,Z). Therefore
 0=(∇α_X h)(Y,Z)=X(f) g(Y,Z)+ f α C(X,Y,Z).             (5)
At any point transport dilation D and normalized mean and covariance vectors via affine action. For equal unit norm Y in mean block vs covariance block, C(D,Y,Y)=2 vs4 from above K_D. Evaluating (5) gives D(f)+2αf=0 and D(f)+4αf=0. Subtract: 2αf=0, impossible for α≠0. Thus no compatible metric for α not 0,±1 even on any nonempty open ball. When α=0, (5) implies df=0, so f constant on connected U; conversely nonzero constant g indeed compatible with LC. Positive constant Riemannian, negative constant negative-definite semi-Riemannian; no genuine mixed signature.

For α=±1, the Gaussian manifold's exponential affine coordinate chart is global on R^d×negative-definite Sym_d via (Σ^-1 μ, −Σ^-1/2). Its dual mixture coordinate chart is global on {(m,M): M−mm^T positive definite} by (m=μ,M=Σ+μμ^T), open in full V⊕W. The affine connections ∇^1,∇^−1 respectively have zero Christoffel symbols in these charts by exponential-family dual flatness. Hence compatibility ∇α h=0 is simply all partial derivatives of the matrix entries zero, so h is any constant nondegenerate symmetric form on connected chart image, and conversely its LC is this flat connection. Torsion free uniqueness of Levi-Civita in arbitrary signature standard. Under left dilation A=e^t I, exponential coordinates scale e^-t mean and e^-2t precision; mixture coordinates scale e^t mean and e^2t raw second moment. Any constant matrix invariant under this nontrivial common-direction scaling must have every block zero, so none nondegenerate. This supplies direct invariant endpoint distinction, consistent with dilation-trace companion for all α≠0. All conclusions global as charts global, no topology/holonomy obstruction hidden.

One corollary: Gaussian Fisher LC fixes only one-dimensional real space of parallel symmetric 2-tensors (argument did not use nondegeneracy for α0 and connected U). This is not classification of parallel skew tensors nor full holonomy group. No non-Gaussian claims, no physics or external publication.
