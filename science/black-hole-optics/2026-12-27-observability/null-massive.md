# Actual weak all-spin massive EV: a continuous conformal null infinity reachable from every event
Private analytic extension of checkpoint 94, 27 Dec 2026. Candidate proof, not peer reviewed or formalized. This is a C^0 conformal completion of one end, not an assertion of smooth asymptotic simplicity/peeling.

## Theorem
Each sufficiently weak massive EV Cauchy development constructed in checkpoint 94 (all |a|<=M, sufficiently large R0/M, decreased threshold if needed) possesses a C^1-manifold-with-boundary completion at future null infinity with a continuous, nondegenerate Lorentzian unphysical metric and smooth defining function in its boundary charts. Its boundary is R_u x S^2, with unphysical metric at that boundary exactly 2 du d rho + d omega^2, rho=1/r in the harmonic chart. Every physical event is in the chronological past of some point of that null boundary (a piecewise timelike curve can terminate transversely there). Consequently the black region defined causally relative to this continuous null infinity is empty. In particular, the exact same prescribed Kerr exterior initial-data ambiguity of checkpoint 94 compares true Kerr black hole geometry to a genuinely coupled massive EV solution with an actual conformal escape boundary, rather than just access to finite-radius detectors. The solution is dispersive/diffuse; no stable compact star is claimed. Do not infer a C^2 or smooth Penrose completion, peeling or a theorem about complete affine generators from C^0 regularity.

## 1. Input from published massive nonlinear stability theorem
Use Lindblad–Taylor, Global Stability of Minkowski Space for the Einstein–Vlasov System in the Harmonic Gauge, arXiv:1707.06079v2 (https://arxiv.org/pdf/1707.06079), published Arch. Rat. Mech. Anal. 235 (2020), 517–633, https://doi.org/10.1007/s00205-019-01425-1. Numbering below follows the preprint. All hypotheses of Theorem 1.1 and 1.2 were checked in checkpoint94 (dimensionless mass coefficient m=2mu, which is twice ADM mass in those units). We only use estimates already proved there, not a claim of null infinity made in that theorem.

Let (t,x) be the resulting global future harmonic chart; t>=0, r=|x|, eta=diag(-1,1,1,1). Write g=eta+h, h=h0+h1, h0 is the LT cutoff mass term, equal to (m/r) delta_ab in the large wave zone where r/t is near 1; delta denotes the positive Euclidean 4x4 diagonal tensor. LT uses chi(r/t)chi(r) for h0 in (1.10) and chi(r/(1+t)) in the inverse decomposition in Section 6, equal in the region used here. Put q=r-t, q_+=max(q,0), q_-=max(-q,0), H=g^{-1}-eta^{-1}, H0= -(m/r)chi delta, H1=H-H0. Choose 0<gamma<1 and sufficiently small delta_exponent>0 (write d below) such that 8d<gamma<1-8d; choose data small enough for LT energy exponent as well as 4d<1. Denote every generic constant by C. From equations (6.3)-(6.5), for low order I (N>=11 suffices):
  |Z^I h1| <= C eps (1+t)^(2d) / ((1+t+r)(1+q_+)^gamma),
  |(modifiedLie_Z^I H1)_{LT}| <= C eps (1+t+r)^(-1-gamma+2d) (1+q_-)^gamma,
where L=partial_t+partial_r is the flat outgoing null vector, T denotes L or either unit angular direction. Indices here are lowered by eta. Time translations and rotations are among Z. At |t-r|<=C r^(2d), t~r and chi=1 for large r. Thus
  |h|+|partial_t h|+|angular tensor derivatives of h| <= C r^(-1+2d),
  |h1_LL|+|h1_LA|+|partial_t h1_LL|+|angular derivative h1_LL|
       <= C r^(-1-sigma),
where choose any 0<sigma<=min(gamma-2d(1+gamma),1-4d).
Details:
- The sharp exponent arises by inserting q_-<= C r^(2d) into LT's H1 estimate. Raising/lowering uses eta; h1 = -H1_lowered+O(h^2) by matrix inversion, and the same quadratic error with time/rotation derivatives from differentiating the smooth inversion map. Hence O(r^-2+4d) from the weak bounds, accounted for by sigma.
- Translations and rotations have zero divergence, so modified Lie derivative agrees with Lie derivative. The ordinary angular derivative of a scalar contraction h1(L,L) is exactly (Lie_Omega h1)(L,L), since the radial L commutes with each spatial rotation. On a finite atlas, rotations span all spherical tangent directions with bounded coefficients locally. Cartesian components of angular derivatives have additional bounded frame terms, already absorbed into weak estimates. For time translations L independent of t.
- In this zone h0_LL=2m/r, h0_LA=0 and the mass term has zero t and angular derivative in these contractions.
Constants can depend on the fixed strip coefficient C and chart. No estimate of high-order derivatives of normalized matter at a vanishing edge is needed now.

## 2. Exact radial-null slope and its controlled asymptotics
At fixed angular position omega in the global harmonic chart, let D=D(t,r,omega)>0 be the root
 g_tt D^2 + 2g_tr D + g_rr =0
near 1, where radial coordinate vector partial_r has Euclidean norm one. Uniform smallness ensures the unique positive root is smooth and bounded, e.g. 1/2<D<2, and partial_t is uniformly future timelike. Taylor expansion of this algebraic smooth root about eta gives
 D=1+1/2 h_LL+O(|h|^2).
For derivatives t and angle the O term satisfies |partial O|<= C |h| (|partial h|+|h|) (frame derivatives bounded). Therefore in the above strip
 F(t,r,omega):=D-1-m/r satisfies
 |F|+|partial_t F|+|partial_omega F|<= C r^(-1-sigma).
D does not require radial null curves to be null geodesics. Null curves suffice to determine causal access, and below we use strictly timelike curves.

As an optional asymptotic dynamics check: solve t'=D or t'=D+r^-2 from any r>1, t>=0, fixed omega. Bounded positive slope ensures global existence for r to infinity, t~r. From the weak estimate for h and h0, initially |t'-1|<= C r^(-1+2d) for large r even without a strip assumption (q_+ decay only improves it), hence |t-r|<= C r^(2d). The above sharp F bound then applies, so both curves satisfy
 t(r)=r+m log r+u_infty+O(r^-sigma)
with finite limit u_infty (decrease sigma<1 if using +r^-2).

## 3. Terminal-value outgoing radial coordinates
For any fixed U>0, choose R large enough that the tube r>=R, |u|<=U+1, |z|<=1, t=r+m log r+u+z lies in the above strip, t>=0, chi=1. Seek t=T(u,r,omega)=r+m log r+u+z(u,r,omega) for a radial-null curve labelled by its limiting retarded time u. Terminal condition z->0 at infinity is equivalent to
 z(r) = - integral_r^infty F(s+m log s+u+z(s),s,omega) ds.
The integral is absolutely convergent. On the closed sup-norm ball ||z||<=1 in continuous functions on [R,infty), the map sends ball to itself and is a contraction with Lipschitz constant <= C R^-sigma/sigma <1/2. Thus a unique z. Uniform estimates and smooth finite-radius coefficients allow differentiation in u and local angular coordinates: the parameter-dependent contraction is C^1 (dominated convergence by the integrable bound on partial_t F and partial_omega F); its derivative solves a linear integral equation with operator norm <1/2. Consequently
  |z|+|z_u|+|z_omega| <= C r^-sigma,
  T_u=1+O(r^-sigma)>0, T_omega=O(r^-sigma), T_r=D.
For the decay of derivatives one can first obtain boundedness from the contraction in the sup norm and then reapply the integral equation starting at r. For stronger finite-order differentiability, higher LT commutations and the same contraction proof apply when the corresponding N and threshold are chosen; only first derivatives are required here.

For overlapping U/R charts uniqueness on the tail forces exactly the same T for the same (u,r,omega). Hence these charts consistently attach boundary R_u x S^2 with rho=1/r, rho=0. The interior transition t<->u is invertible C^1 with positive T_u; this construction gives a C^1 completion atlas (or selected higher finite regularity by using higher derivatives). The coordinate atlas at the boundary is the usual product with smooth u/omega transition functions and rho shared. This specifies a Hausdorff end attachment, because bounded u patches live at r arbitrarily large, escaping every compact physical subset; different (u,omega) labels have disjoint product neighborhoods.

## 4. C^0 nondegenerate conformal metric at the attached boundary
Use g in (u,r,omega) coordinates with t=T. Let K=T_r partial_t+partial_r=D partial_t+partial_r be the r coordinate vector holding u and omega fixed. Let S_A=partial_A omega denote angular tangent on the unit sphere lifted radially, so the spacetime angular coordinate vector is r S_A+T_A partial_t. The u vector is T_u partial_t. Exactly:
 g_rr=g(K,K)=0,
 g_ru=T_u g(K,partial_t) -> -1,
 g_rA=r g(L,S_A)+r(D-1)g(partial_t,S_A)+T_A g(K,partial_t) ->0.
Indeed h_LA=O(r^-1-sigma) and the mass and Minkowski terms vanish in this cross contraction. Also D-1=O(1/r), h_tA (unit angular) is O(r^-1+2d), and T_A->0.
Further
 g_uu=O(1), g_uA=O(1+r^(2d)), g_AB/r^2 -> omega_AB
from the weak h decay and T_A->0; all limits uniform on compact u and angular patches. Upon set rho=1/r, dr=-rho^-2 d rho, so for tilde g=rho^2 g,
  tilde g_rhorho=0, tilde g_rhou=-g_ru ->1, tilde g_rhoA=-g_rA ->0,
  tilde g_uu->0, tilde g_uA->0, tilde g_AB->omega_AB.
The resulting continuous limit has Lorentzian signature with nonzero determinant, and d rho is a nonzero null covector there. All generator labels omega have full u in R. This is an actual conformal null boundary, not merely an assertion that physical coordinates tend to infinity. It is meaningful as a C^0 conformal causal completion. Smoothness of the boundary induced metric does not upgrade the *transverse* regularity of tilde g. In particular derivatives in rho may diverge; the present inequalities do not prove C^1 conformal metric or higher differentiability.

## 5. Every physical event reaches the boundary timelike
From any event p in the future harmonic chart, use uniform smallness to take a future timelike segment with coordinate spatial speed <=1/2 to a chosen point q at r>1, t>=0. There choose fixed omega and follow the outgoing **timelike** ODE t'=D(t,r,omega)+r^-2 for increasing r. It lies inside the future causal cone since the positive radial-null root has been increased and g_tt<0 (so g(v,v)<0 for v future with dt/dr above D). By section 2 the curve has limiting u_infty. It eventually lies in any terminal chart containing that u_infty: because t-r-m log r tends to u_infty, and T(u,r,omega)=r+m log r+u+o(1) uniformly with T_u>0, it can be inverted to u(r)->u_infty. Differentiating the identity t(r)=T(u(r),r,omega) gives
 du/dr = r^-2/T_u,
 du/d rho = -1/T_u -> -1.
Thus the curve reaches the conformal boundary transversely, its endpoint tangent in (rho,u,omega) coordinates is future timelike (take parameter -rho; tangent (d rho,d u)=(-1,1), boundary norm -2). Causality persists in the continuous extension; one may extend the exterior metric continuously across rho=0 using the product limit metric if a two-sided definition is wanted. Hence p is in I^-(I^+_C0). This proves the whole future development escapes to conformal null infinity in this precise causal sense. For events in the past MCD, extend a future timelike curve to the Cauchy surface and concatenate; the statement relative to future null boundary persists.

## 6. Exact scope and prior art
Kerr has event horizon relative to its standard smooth future null infinity. The weak EV comparison has no black region relative to the explicit C^0 null completion above. No claim that it has a *smooth* conformal boundary of a specified standard, or that geodesic completeness alone implies horizonlessness. The completed metric on the boundary is regular as a continuous Lorentzian metric, with vanishing gradient norm of rho there but nonvanishing gradient; no affine completeness statement for boundary generators is made. The estimates used here are for a full nonlinear matter geometry, not a test field and not a frozen matter model. The retarded logarithmic shift is expected from established harmonic-gauge asymptotics; cf. Lindblad's 2016 vacuum asymptotics https://arxiv.org/abs/1606.01591. Novelty of this precise C0 causal construction has not been checked exhaustively. 
No change to earlier exact observation gate. This does not settle astrophysical compactness, stationary microscopic transport, or indefinite horizon ambiguity. Next: strengthen transverse regularity via wave-zone vacuum asymptotic equations or true optical/angular transport coordinates; the known LT bounds alone give only C0 here.
