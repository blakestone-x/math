# Global eventual time-monotonicity for smooth slowly varying KPP media in every dimension

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional. Not a solution of the unrestricted source coefficient class, and no external or medical application claim.

## 1. Source, prior and theorem

Emmanuel Grenier and François Hamel, *Large time monotonicity of solutions of reaction-diffusion equations in R^N*, J. Math. Pures Appl. 112 (2018), arXiv:1606.00176, https://arxiv.org/pdf/1606.00176. Theorem 1.1 printed p4 proves eventual strict u_t>0 where u≥ε for each fixed ε>0, for localized initial data (1.2) or two-sided exponential tails (1.3), diffusion (1.4)–(1.5) and reaction (1.6)–(1.9). Immediately after it they explicitly conjecture eventual u_t>0 on all R^N under those assumptions. Theorem1.2 proves a special one-dimensional case with homogeneous tails and reaction exactly linear near zero. The source p3 specifically identifies f(x,u)=r(x)g(u), slowly varying positive r, concave g, as important examples; coefficient convergence at infinity is not required. We prove global eventual monotonicity in every dimension for a broad smooth, spatially heterogeneous subclass of the source, including slow nonconvergent oscillations of diffusion and reaction. No unrestricted source conjecture claim.

Prior analytic tools: classical Li–Yau/Hamilton Bernstein logarithmic gradient estimates; Cao–Liu–Pendleton–Ward *Differential Harnack estimates for Fisher's equation*, arXiv1510.07606 Thm2; especially Zhihao Lu, *Differential Harnack inequalities for Fisher-KPP type equations on Riemannian manifolds*, https://arxiv.org/pdf/2404.06755, Theorem1.13 printed p5 gives an all-n, all-p>1 differential bound γ|∇u|²/u²−u_t/u+δ|a+b u^(p−1)|≤C(1/t+1/R²) on Ric≥0 manifolds. Taking R→∞ and combining with Grenier–Hamel Theorem1.1 **already yields** the homogeneous power-logistic source subclass. We explicitly credit this as a prior-derived link, not a newly invented Harnack principle. The mechanism below uses a small low-amplitude cutoff in the reaction term and local variable-diffusion curvature bounds, yielding arbitrary generalized monotone-quotient reaction and genuinely slowly varying spatial coefficients. No priority guarantee for broad nonlinear Harnack theory. Current targeted author/source/conjecture searches and author's publication page https://www.i2m.univ-amu.fr/perso/francois.hamel/ found source and adjacent front results, no exact later resolution of this heterogeneous subclass. Current live GitHub exact 1606.00176 search zero. Specialist registry gate remains provisional.

**Theorem.** In all d≥1, retain the literal source initial conditions (1.2) or (1.3) and source hypotheses (1.4)–(1.9) for

u_t=div(A(x)∇u)+f(x,u) on R^d, 0≤u_0≤1, nonzero.

Assume additionally:
- A symmetric smooth (C^3 suffices for the formal metric calculation; take smooth if desired) uniformly elliptic, |DA(x)|+|D²A(x)|→0 as |x|→∞. Constant A included. Take f sufficiently smooth for classical derivatives used below, e.g. locally C^3 in (x,u) for 0<u<1, with the source regularity up to endpoints.
- Standard KPP quotient f(x,u)/u is nonincreasing in u∈(0,1), in addition to the source's separate near-one monotonicity (1.7). This holds for concave f(x,·).
- The quotient has spatial gradient vanishing uniformly at infinity:
  sup_(0<u<1)|∇_x(f(x,u)/u)|→0.
  Spatial derivative here holds u fixed. Also assume this quotient and its logarithmic-state first derivative bounded globally, automatic from source uniform Lipschitz f when f is smooth.

Then there is T such that u_t(t,x)>0 for every t≥T and every x∈R^d. Moreover there exist δ>0 and ε_*>0 such that, for all sufficiently large t, at every x with u(t,x)≤ε_* one has u_t/u≥δ (uniform relative positivity in low-amplitude leading region). In particular includes f(x,u)=r(x)g(u), r smooth bounded above/below positive and |Dr(x)|→0, g any smooth concave monostable function satisfying source endpoint assumptions, including logistic and smooth generalized powers. The diffusion and reaction need not become constant at infinity. This establishes the source conjecture for this smooth monotone-quotient subclass, not for all source C^{1,α} diffusion and all merely locally homogeneous reaction derivatives.

## 2. Local weighted logarithmic framework

On positive times source strong maximum principle gives 0<u<1. Put p=log u<0, F(x,p)=f(x,e^p)/e^p. Let diffusion operator L=div(A∇), Γ(v,w)=∇v·A∇w, Γ(v)=Γ(v,v), Γ2(v)=(LΓ(v)−2Γ(v,Lv))/2. Then p_t=Lp+Γ(p)+F(x,p). Under assumptions F≥0, F_p≤0, |F|+|F_p|≤M, and for some fixed s0∈(0,1), F(x,p)≥µ>0 whenever e^p≤s0, by source (1.8). Choose a fixed nonnegative smooth cutoff χ:(0,1)→[0,1], equal1 for u≤s0/2 and zero for u≥s0, with derivatives bounded on its transition. Set G(p)=g0 χ(e^p), where g0>0 is a sufficiently small fixed constant. Thus |G|+|G'|+|G''|≤C g0 and all are zero for u≥s0; when any is nonzero F≥µ. Choose g0≤µ/2 so everywhere F−G≥0 and on the support of the cutoff F−G≥µ/2.

Fix γ=1/2 (any fixed 0<γ<1 works), and use the positive-time drifted differential operator D=∂t−L−2Γ(p,·). Define H=p_t−γΓ(p)−G(p). The exact differential identities are

D p_t=F_p p_t,
D Γ(p)=2F_p Γ(p)+2 Γ(p,F_x)−2Γ2(p),
D G=G'F−(G'+G'')Γ(p).

Here Γ(p,F_x) means ∇p·A∇_xF with p held fixed in the last derivative; not the full spatial derivative of F(x,p(x)). These follow by differentiation in t (L stationary), by the definition of Γ2 and the chain rule, and by Dp=F−Γ(p). Hence

D H = F_p H+(G'+G''−γF_p)Γ(p)+F_p G−G'F
      −2γ Γ(p,F_x)+2γΓ2(p).                              (1)

There are no assumed bounds on ∇p near u=0.

## 3. Curvature bound from slowly varying A

On any Euclidean ball B(x0,2R) equip coordinates with metric g=A^-1. Then Γ is its gradient inner product, and L=Δ_g+∇_g Φ·∇_g with Φ=(1/2)log det A. Indeed Δ_g differs from divergence form by A∇log√det g·∇, and log√det g=−Φ. The standard weighted Bochner identity gives

Γ2(p)=|Hess_g p|²+(Ric_g−Hess_g Φ)(∇_g p,∇_g p).

With uniform ellipticity constants, the coordinate Christoffel symbols are O(|DA|), curvature and Hess_g Φ are bounded by C(|D²A|+|DA|²), and |∇_g Φ|²≤C|DA|² by derivative of log determinant. These assertions follow immediately from the standard metric formulas: inverse metric derivative −A^-1 (DA)A^-1, connection linear in first metric derivatives, curvature derivative of connection plus quadratic connection, and covariant Hessian ordinary second derivative minus connection times first derivative. Thus on the ball, set K=C sup_(ball)(|D²A|+|DA|²)≥0 (C depends only on d and ellipticity). By Cauchy–Schwarz trace Hessian ≥(Δ_g p)²/d and Δ_g p=Lp−Γ(Φ,p), use (a−b)²≥a²/2−b² to obtain

Γ2(p)≥(Lp)²/(2d)−K Γ(p).                                (2)

Also define E=sup_(ball, p<0) |∇_x F(x,p)| (finite on sufficiently far balls by assumption), B_A=sup_ball |DA|. On balls of any fixed radius with |x0|→∞, K,E,B_A→0. Constant A has K=B_A=0. This avoids assuming Ricci nonnegative for the variable coefficient problem.

## 4. Coercive estimate at negative H

At any point where H<0 write h=−H>0 and w=Γ(p)≥0. The evolution p_t equation and definition of H give exactly

Lp=−h−(1−γ)w−(F−G).

Thus (Lp)²≥h²+(1−γ)² w², and on the support of G and its derivatives it additionally dominates a positive constant µ²/4 and a positive linear term µ(1−γ)w, because F−G≥µ/2. From (1), (2), and F_p≤0, the two potentially bad G terms are bounded below by −C g0(1+w) on that support, and identically zero off it. (The term −γF_p w itself is nonnegative.) Choose g0 sufficiently small based on µ,d,M,γ and the fixed cutoff so the positive constant/linear terms of (Lp)² absorb all those G errors. The same argument off the support requires no absorption. Since F_p H≥0, this proves, at H<0,

D H ≥ c(h²+w²)−C K w−C E √w.

Here uniform ellipticity bounds the frozen gradient term. Young's inequality absorbs K w and E w^(1/2) into half of c w² at costs C K² and C E^(4/3). Hence for c1>0,

D h ≤ −c1(h²+w²)+C(K²+E^(4/3))       wherever h=−H>0.     (3)

All constants independent of center/radius/time and of local lower bounds on u. The state derivative F'' is not needed: cutoff derivative bounded in p, and F_p appears with favorable sign. This is the crucial low-state cutoff improvement over simply subtracting a fixed fraction of the general reaction quotient, which would require extra second-state derivative conditions.

## 5. Local maximum estimate despite unbounded logarithmic gradients

Take R≥1, any t0>0, and final T>t0. On the compact cylinder B(x0,2R)×[t0,T] all needed derivatives continuous and u bounded away from zero (depending on cylinder only); smoothness can be obtained by standard parabolic bootstrap under our additional hypotheses, or take coefficients smooth. Choose a smooth nonnegative Euclidean cutoff ψ=η², supported in B(x0,2R), equal1 on B(x0,R), 0≤ψ≤1, |∇η|≤C/R, |D²η|≤C/R². Then Γ(ψ)≤Cψ/R² and |Lψ|≤C(R^-2+B_A/R) from divergence form. Set B=R^-2+B_A/R. Consider maximum of W=(t−t0)ψ h (where h=−H everywhere; inequality (3) used only at positive h). If maximum≤0 the desired upper bound is automatic. Otherwise it occurs at time t_*>t0 and interior ψ>0, h>0. At the maximum ∇h=−h∇ψ/ψ and D W≥0 (upper endpoint time derivative from left if t_*=T). Put s=t_*−t0, X=ψ h, Y=ψ w. Product rule at maximum and Cauchy–Schwarz yield

0≤ψh+s[ψ D h+h(−Lψ−2Γ(p,ψ))+2h Γ(ψ)/ψ]
≤ψh−c1 s ψ(h²+w²)+C s ψ(K²+E^(4/3))
  + C s h(B+√ψ √w/R).

Multiply by ψ and use ψ≤1 to get

0≤ X−c1 s(X²+Y²)+C s(K²+E^(4/3))+C s X(B+√Y/R).

Absorb X B by a small part of X² and cost C B²; absorb X√Y/R first by a small part of X² and C Y/R², then latter by small part of Y² and C/R^4. Therefore s X²≤C X+C s(B²+K²+E^(4/3)), since B≥R^-2. Solving yields sX≤C+C s(B+K+E^(2/3)). Thus W maximum obeys this bound with s≤T−t0, giving at center and final T

−H(T,x0)≤ C/(T−t0)+C(R^-2+B_A/R+K+E^(2/3)).             (4)

Crucially unbounded drift 2Γ(p,·) caused no global maximum issue: its cutoff error was absorbed by −Y². No global lower bound for state u or its derivatives is needed. The argument works for each fixed positive time t0 and compact cylinders; all estimates uniform where coefficients obey the specified bounds.

## 6. Conclude global time-monotonicity in the exact subclass

Set t0=1, fix ε_*=s0/2. Choose R large so C/R²<g0/8. Then choose outer radius M0 such that if |x0|≥M0 all of C B_A/R, C K and C E^(2/3) have total <g0/8 on the fixed ball B(x0,2R), using spatial assumptions. Finally t large so C/(t−1)<g0/8. At such x0 with u≤ε_*, G=g0 and (4) yields

u_t/u=p_t=H+γ w+G≥g0/2

(after harmless tightening constants), uniformly. This is the missing leading-edge monotonicity, including arbitrarily small solutions at all distant positions. On the compact ball |x|≤M0 source invasion gives u→1 uniformly, so eventually u≥ε_* there. Source Theorem1.1 gives strict positive u_t everywhere u≥ε_* for all sufficiently large t. Combining covers all R^d and proves theorem.

For constant A and spatially homogeneous reaction, send R→∞ directly in (4), giving p_t≥γ Γ(p)+G(p)−C/(t−t0) for every point. In particular arbitrary smooth homogeneous concave KPP satisfying source assumptions, not just logistic. For pure power logistic Lu Theorem1.13 already gives an alternative proof of low-state positivity; acknowledge this prior-derived case. For variable A our proof uses D²A→0, not supplied by source C^{1,α} assumption; for f it uses full monotone quotient and uniform frozen spatial gradient smallness, not just asymptotic homogeneity of f_u(x,0). These extra assumptions delimit the partial resolution, and should be emphasized in any description. No general source conclusion, medical efficacy or experimental claim, no external publication before independent audits.
