# Finite-Lp stirring budgets: universal inverse lower for every temperature Lq norm and sharp mean cooling in the Iyer–Van strip

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [geometry-audit.md](geometry-audit.md), [prior-audit.md](prior-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 b0ce7225fbf5cd9d7bd2de6249e82ba5245cecea7df8eb9b8ffdad60a24392fb. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Independent-source companion to Tobasco sharp disk result. ArXiv:2101.10287v3, Gautam Iyer and Truong-Son Van, *Bounds on the Heat Transfer Rate via Passive Advection*, DOI10.1137/21M1394497, printed p4 explicitly states no lower bound known for E^{0,p}_q(U) for p<∞. The source Thm1.1/Prop1.2 proves lower c/U when p=∞ and upper near scales in periodic strip, and Eq1.9 credits forthcoming Doering–Tobasco upper C/U for every finite p,q in that strip. We supply the missing inverse lower for all p≥1 and q≥1 for smooth admissible velocities (and approximation/renormalized weak classes specified below), in general bounded domains and dimensions. An independent variable-amplitude steady construction achieves C/U for q=1 and every finite p in the actual mixed-boundary periodic strip, not merely the disk. This does not prove q=∞ upper, nor claim first finite-p,q upper in view of Eq1.9. No undefined rough-velocity PDE uniqueness claim.

## 1. Source model and bounds
Let Ω be bounded connected smooth domain, or the source horizontal period-2 strip Ω=(R/2Z)×(0,1). Nonempty Dirichlet boundary portion Γ_D, other walls Neumann, divergence-free v with v·ν=0. Assume Poincaré inequality for H¹ functions vanishing on Γ_D (holds in usual nontrivial Dirichlet geometry, including strip). Source steady temperature
\[
-\kappa\Delta T+v\cdot\nabla T=1,\quad T|_{\Gamma_D}=0,\quad \partial_\nu T|_{\Gamma_N}=0,
\qquad \kappa=1/2.
\]
For every smooth admissible v with ||v||_{L^p}≤U, 1≤p≤∞, and every 1≤q≤∞, there is c=c(Ω,κ,p,q)>0 such that
\[
\|T\|_{L^q(\Omega)}\ge \frac{c}{1+U}.
\]
More precisely bound depends only on ||v||₁, so all finite p follow by Hölder. In the source strip, for every fixed 1≤p<∞ and U≥1 there is a smooth periodic admissible v of exact ||v||_p=U with ||T||₁≤C_p/U. Consequently for smooth velocities the source E^{0,p}_1(U) is comparable to U^-1 for every finite p. For larger q the lower is proved and Eq1.9 upper is credited as author's reported prior, not independently reproved. For p∞ the prior lower is known; no new matching upper asserted.

## 2. Nonlinear clipping yields universal Lq lower
For the smooth steady equation existence and uniqueness by coercivity/skewness, and T≥0 by negative-part test. Fix nonnegative nonzero φ∈C_c∞(Ω), supported away from walls (periodic coordinates as needed). For a>0 take smooth concave nondecreasing ζ_a, ζ_a'=1 on [0,a], 0 above2a, and 0≤ζ_a≤2a for nonnegative argument. Then
\[
-\kappa\Delta\zeta_a(T)+v\cdot\nabla\zeta_a(T)
=\zeta'_a(T)-\kappa\zeta_a''(T)|\nabla T|²\ge1_{\{T\le a\}}.
\]
Integrating against φ, putting M=∫T=||T||₁, yields
\[
\int\phi-\|\phi\|_\infty M/a
\le 2a(\kappa\|\Delta\phi\|₁+\|\nabla\phi\|_\infty\|v\|₁).
\]
The transport integration uses distribution divergence zero and compact test, and no derivative bound on v enters the result. Choose a=2||φ||∞ M/∫φ, where M>0 follows from the same inequality by sending a↓0 if M=0. We obtain the explicit
\[
\boxed{\|T\|₁\ge
\frac{(\int\phi)^2}{8\|\phi\|_\infty(\kappa\|\Delta\phi\|₁+\|\nabla\phi\|_\infty\|v\|₁)}} .
\]
Then ||T||_q≥|Ω|^{1/q−1}||T||₁, ||v||₁≤|Ω|^{1−1/p}U, with 1/∞=0. This answers the lower bound question not only in the strip but every such mixed-boundary domain and every dimension. It is materially different from source's eikonal method requiring pointwise sup-speed bound U: a large drift on a tiny region cannot evade the nonlinear estimate because it sees a clipped temperature capped by its L¹ mean. The favorable diffusion defect is essential.

### Precise rough scope
The same inequality holds for any nonnegative steady weak solution for which the displayed concave renormalized inequality is valid; it is local in interior. No boundary renormalization is required. In d=2, the CLMS Jacobian argument from Tobasco weak-class addendum proves the local identity for v∈L², T∈H¹ on compact interior sets: cut off T in a larger interior set, use local streamfunction of divergence-free L² v (or zero-extension of a potential locally), and approximate T by smooth in H¹; φζ'(T) converges in H¹ and the bilinear pairing follows. For general mixed-boundary problems one may assume the standard nonnegative energy solution and use only its local identity. For smooth v, all such identities are automatic. We do not assert existence, uniqueness, or renormalization for every arbitrary distributional solution with merely L¹ drift when that is not defined in source.

There is also a canonical approximation version covering all 1≤p<2 in the source strip: approximate periodic Lp divergence-free tangent v by smooth tangent velocities v_n by reflection across horizontal walls (horizontal component even, vertical component odd) to a doubled periodic cylinder, then ordinary convolution respecting parity. The extension is distributionally divergence-free by the zero-normal-trace condition; normalized mollification contracts extended Lp, and parity ensures restriction to strip has the same bound. v_n→v in Lp. Take smooth steady solutions T_n. Energy test gives uniform H¹ via Poincaré, T_n≥0. They are uniformly bounded in L∞ independently of v_n: to see this, test by (T_n−k)_+ for k≥0, advection cancels, giving κ||∇w||₂²=∫w≤||w||_r |A_k|^(1−1/r), where A_k={T_n>k}, choose fixed r>2 with ||w||_r≤C||∇w||₂ by Sobolev/Poincaré. Hence ||w||_r≤C |A_k|^(1−1/r), and for h>k,
|A_h|≤C^r(h−k)^−r |A_k|^(r−1). Since r−1>1, standard iteration with k_j=M(1−2^-j) gives |A_M|=0 for sufficiently large fixed M depending only Ω,κ, not n. For explicit iteration, if Y_j=|A_{k_j}|/|Ω|, then Y_(j+1)≤D M^-r2^(rj)Y_j^(r−1), so choose M sufficiently large to get Y_j≤2^(-Bj) with B>r/(r−2) by induction. Mixed boundary w has zero Dirichlet trace, so same Poincaré. By Rellich extract subsequence converging strongly L² and a.e to nonnegative bounded H¹ function T. Since v_n→v in L¹ and T_n uniformly bounded, v_nT_n→vT in L¹ (split v_n−v and dominated convergence against |v|). Passage in distribution weak equation follows, including smooth test with top zero and natural bottom Neumann in weak formulation. Strong L¹ convergence preserves the uniform lower for ∫T_n; any such approximable steady solution therefore satisfies all q lower bounds. No uniqueness for p<2 or statement about other nonapproximable distributional solutions. In arbitrary domain, if an admissible smooth approximation sequence exists with a uniform velocity budget and its temperatures converge L¹, the same lower holds.

## 3. Actual source strip upper for all finite p and q=1
Let horizontal x have period2, vertical y∈[0,1], bottom insulated and top cold. Put k_j=πK2^j, l_j=1/k_j, K integer≥4, a=2/(p+2), β=ap=2p/(p+2)=2−2a<2. Choose fixed b with max(1,β)<b<2. Set x_j=(1/2)2^(-bj), y_j=1−x_j (the symbol x_j here is boundary distance, not horizontal coordinate), J maximal l_J≤x_J, transitions I_j=[y_j,y_(j+1)] with δ_j∼x_j for j<J and last δ_J=x_J. Then x_J/l_J in [1,2^(b−1)), δ_J∼K^(-b/(b−1))≤CK^-2 since b<2. Use identical two-mode smooth flat cosine/sine cutoffs χ_j from disk proof, bulk χ0=1 on y≤1/2, no other modes there, sum χ²=1 outside last layer, last χ_J vanishes flat at y=1. Thus l_j≲δ_j, and
\[
\sum_j\delta_j l_j^{-\beta}=O_p(K^\beta),\qquad
\sum_j l_j²/\delta_j=O_p(K^{-2}).
\]
These follow from respective geometric factors 2^{-(b−β)j} and 2^{-(2−b)j}. Frequency factors π do not affect estimates.

Let A_j=l_j^-a, and define smooth streamfunction and test
\[
\psi(x,y)=-\sqrt2 y\sum_j\chi_j(y)A_j l_j\cos(k_jx),
\qquad
\eta(x,y)=\sqrt2\sum_j\chi_j(y)A_j^{-1}\sin(k_jx).
\]
Set v=(-∂_yψ,∂_xψ). Then v_y=√2 y∑χ_j A_j sin(k_jx) vanishes at y=0, and at top both velocity components vanish. η=0 at top and unrestricted at bottom, as required for mixed weak form; ψ and η are smooth up to boundary. Periodicity exact. Unlike disk, no center issue.

### Norm estimates
On I_j at most two neighboring active scales, amplitudes comparable by a fixed factor 2^a. Hence |v|≤C_p A_j(1+l_j/δ_j)≤C_p A_j and |∇η|≤C_p A_j^-1(l_j^-1+δ_j^-1)≤C_p A_j^-1/l_j. Bulk uses A0 and A0^-1/l0. It follows
\[
\|v\|_p^p\le C_p K^\beta,
\qquad \|\nabla\eta\|₂²\le C_p K^{2−2a}=C_p K^\beta.
\]
Indeed A_j^p=l_j^-β and A_j^-2/l_j²=l_j^-β. In particular ||v||_p²||∇η||₂²≤C_p K^{2a+β}=C_p K².

### H^-1 advection defect
Let B=vη−y e_y. Then div B=v·∇η−1. Write L=∑χ_j² and
\[
Q=2\sum_{i,h}\chi_i\chi_h(A_i/A_h)\sin(k_i x)\sin(k_h x)-L.
\]
Its horizontal average is zero, active nonzero frequencies ≥k_j on I_j; coefficients O_p(1), y derivatives O_p(δ_j^-1). Denote periodic zero-mean primitive P=∂_x^-1Q, so |P|≤C_p l_j and |P_y|≤C_p l_j/δ_j. Bulk P_y=0. Then B_y=y(L−1)+yQ. The divergence-free correction ∇^⊥(yP)=(-∂_y(yP),∂_x(yP)) has vertical part yQ, and vanishes in normal component at bottom. Thus W=B−∇^⊥(yP) has W_y=y(L−1), supported last layer, and W_x=B_x+∂_y(yP), bounded by C_p l_j(1+δ_j^-1). This last estimate follows from v_xη using derivative ∂_y(yχ_i) and ratio A_i/A_h bounded for active neighbors. Bulk bound O_p(l0). Hence
\[
\|W\|₂²\le C_p(l0²+\sum_j l_j²/\delta_j+\delta_J)\le C_pK^{-2}.
\]
Both B and corrected W have zero vertical component at bottom y=0, and horizontal sides are periodic. Top test vanishes. Therefore for every smooth test φ in H¹_D periodic with φ=0 at top, exact integration by parts yields ⟨v·∇η−1,φ⟩=−∫W·∇φ, extended by density. Thus mixed H^-1 dual norm ≤C_p/K, not merely an interior estimate. 

### PDE estimate and optimization
Rescale V=λv with λ=U/||v||_p (v nonzero), set h=η/λ. Let T solve actual mixed problem −κΔT+V·∇T=1. Weak difference equation tested by T−h (allowed since h has zero top trace, no imposed bottom derivative) yields
\[
\|\nabla(T-h)\|₂\le \kappa^{-1}\|1-v\cdot\nabla\eta\|_{H^{-1}}+\|\nabla h\|₂.
\]
By triangle, squared norm and above estimates, ||∇T||₂²≤C_{p,κ}(K^-2+K²/U²). The exact steady energy identity κ||∇T||₂²=∫T=||T||₁ converts to actual source q=1 cooling norm (T≥0). Choose K comparable U^1/2 for U≥16, otherwise use fixed smooth nonzero divergence-free tangent v rescaled and uniform energy bound. This proves independent sharp upper for all finite p. For p→∞ constants and choice b degenerate; no p∞ uniform statement.

## 4. Source and prior boundaries
Iyer–Van source p2–4: actual unit-source mixed problem with diffusivity1/2, norm not RMS unless normalized, E^{0,p}_q(U) defined in W^{0,p} tangent divergence-free class. They explicitly state no lower bound for finite p and q all. Their p∞ lower and Eq1.9 reported all finite p,q upper credited. Their q∞ upper question is not settled. The present lower is universal over smooth admissible velocities, over source-style valid renormalized solutions, and over smooth-approximable rough solutions as proved; unrestricted ill-defined weak solution uniqueness is not claimed. This distinction is important for p<2. In actual strip smooth upper lies in every indicated finite p class. If one defines the infimum through the natural approximation class, then the matching q1 two-sided result holds there as well. Main proof uses Tobasco's branching inspiration and new paired amplitude allocation, no novelty claim for branching itself. No external edits or accepted erratum; independent audits and priority provisional.