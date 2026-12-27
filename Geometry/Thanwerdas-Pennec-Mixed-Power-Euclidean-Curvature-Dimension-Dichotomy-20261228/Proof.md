# Mixed-power-Euclidean curvature: exact dimension dichotomy, all real exponents

Candidate pending independent cold audit; same Thanwerdas–Pennec source, distinct curvature question. No publication or external acceptance.

## 1. Source and statement
Y. Thanwerdas and X. Pennec, The geometry of mixed-Euclidean metrics on symmetric positive definite matrices, Differential Geometry and its Applications 81 (2022) 101867, arXiv2111.02990v1 https://arxiv.org/pdf/2111.02990, §5.3, after Thm5.1 Eq(31), printed preprint p15 and Fig.2 caption p16 (journal pp13–14). The authors derive the curvature tensor and nonpositive curvature at identity, and for MPE(α,β) with α²≠β² already establish global negative lower bound −∞ via scaling. They explicitly say theoretical positive curvature is difficult and give numerical min<0,max>0 for sampled powers with α²≠β². The figure's simulations are specifically dimension 3. Their abstract also labels the positive curvature observation experimental. We answer this theoretical question for every real exponent pair and identify matrix dimension threshold.

Let SPD(n) denote positive definite real symmetric matrices, with the source normalized mixed-power-Euclidean metric. Then:
- If α=β (including 0,0), the metric is flat. If α=−β≠0, it is the scaled power-affine metric and all sectional curvature is nonpositive, with known sharp interval [−α²/2,0] for n≥2 (prior, not new).
- For every α²≠β² and n≥3, there are both strictly positive and strictly negative sectional curvatures; global supremum +∞ and infimum −∞.
- For every α²≠β² and n=2, all sectional curvatures are nonpositive, supremum 0, infimum −∞. Indeed the curvature operator at every point has one strictly negative and two zero eigenvalues. Thus positive sectional curvature is a genuinely size≥3 effect for this family, consistent with source dimension-3 numerical scope.
- n=1 has no sectional planes.
The positive and 2×2 nonpositive findings are the substantive new statements. No general arbitrary-deformed ME curvature classification is claimed. Prior source Eq(30) curvature formula, Eq(31) identity sign and scaling, known flat/Hadamard exceptions all credited; our proof uses standard Hessian and warped-product curvature formulas explicitly derived below.

Priority check: exact ID 2111.02990 and broad Thanwerdas Pennec power Wasserstein queried live repo earlier with zero, current source program private. Conventional specific mixed-power-Euclidean curvature positive all exponents, sectional curvature 2x2, Thanwerdas Pennec curvature numerical conjecture, indexed registry searches on exact ID returned original paper and related quotient-affine geometry, no matching all-parameter theorem. Direct author's INRIA page https://www-sop.inria.fr/members/Xavier.Pennec/PSDMetrics.html discusses different quotient-affine full-correlation metric with unbounded positive curvature, not this full SPD MPE result. No absolute priority guarantee.

## 2. Reduction to a single scalar Hessian metric
The source Def5.1 and Eq(13) describe mixed-Euclidean metric
  g_Σ(X,Y) = [u′(1)v′(1)]^{-1} tr(d_Σu(X) d_Σv(Y)),
where u=x^α if α≠0 and u=log if α=0, likewise v with β. Real symmetric trace pairing, divided differences, normalization makes positive definite even if one derivative sign is negative. The metric is invariant on exchanging u,v and hence α,β. With α≠0, use new coordinate U=Σ^α, global diffeomorphism of SPD(n). Put q=β/α and define
  w(x)=x^q/q if q≠0, w(x)=log x if q=0,
so w′(x)=x^{q−1}>0 always. In U coordinate,
  g_Σ = (1/α²) h_U,     h_U(A,B)=tr(A d_U w(B)).
Indeed for β≠0, v∘u^{-1}=U^q=q w(U), and q/(αβ)=1/α². For β=0, v∘u^{-1}=log U/α and u′(1)v′(1)=α, giving same factor. This is also source Thm5.1 coordinate transformation. Since the case both α=β=0 already flat, always choose α≠0 by exchanging if necessary. Positive constant rescaling changes magnitude not sign.

The operator G_U=d_Uw is positive selfadjoint for Frobenius because its divided differences are positive. Let C_U(A,B)=d²_U w(A,B). The scalar potential Ψ(U)=tr(W(U)), W′=w, has gradient w(U) and Hessian G_U. Hence tr(C_U(A,B)D) is completely symmetric in A,B,D. This follows by ordinary differentiation of the spectral trace, or from divided difference formula and cyclic trace (source Lemma2.1). Thus h is an ordinary Hessian Riemannian metric in the affine coordinates U.

All curvature signs below use the convention giving sphere positive, and sectional numerator h(R(A,B)B,A). This agrees with source sign since affine-invariant planes at identity nonpositive. In particular the source writes its covariant tensor with first/third slots paired for κ=R(X,Y,X,Y)/(norm product−...). The Hessian metric Levi-Civita connection on constant tangent vector fields is
  Γ_U(A,B)=(1/2) G_U^{-1} C_U(A,B)
by Koszul and complete symmetry. Taking derivative, the third derivative terms cancel in R(A,B)B and derivative of inverse contributes −G^{-1}(dG)G^{-1}; incorporating two Christoffel products leaves
  h(R(A,B)B,A)
  = (1/4)[ tr(C(A,B) G^{-1} C(A,B))
            − tr(C(A,A) G^{-1} C(B,B)) ].                 (1)
This directly follows since the coefficient of C_A G^{-1}C(B,B) is −1/2+1/4=−1/4 and coefficient of C_B G^{-1}C(A,B) is 1/2−1/4=1/4, then complete trace symmetry identifies both contractions. No choice of sign inferred from numerical source.

## 3. Explicit positive curvature in every n≥3 and every nonspecial pair
Take U=diag(1,b,1,1,...,1), b>0, choose tangent symmetric matrices A=E12+E21, B=E23+E32. Let
  S_b=w[1, b, 1]=[w(b)−w(1)−w′(1)(b−1)]/(b−1)²,
  T_b=w[b, 1, b]=[w′(b)(b−1)−w(b)+w(1)]/(b−1)²
be second divided differences with repeated nodes (continuous at b=1).
For clarity source notation w[x,y,z]=w^{[2]}(x,y,z). Source formula for Hessian:
  C(A,B)_ij = Σ_k w[d_i,d_k,d_j](A_ik B_kj+B_ik A_kj).
For chosen A,B, C(A,B)=S_b(E13+E31); C(A,A) has diagonal entries 2S_b at index1 and 2T_b at index2, no others; C(B,B) has 2T_b at index2 and 2S_b at index3. Extra coordinates n>3 vanish automatically. G diagonal in matrix entries, with G_13=w′(1)=1 and G_22=w′(b)=b^{q−1}. Therefore (1) equals
  N(b)= (1/4)[2 S_b²−4 T_b²/b^{q−1}].                    (2)
The tangent plane is valid independent A,B; its denominator is 4 w[1,b]²>0, hence sign exactly (2). At b=1, S=T=w″(1)/2=(q−1)/2, yielding N(1)=−(q−1)²/8, strictly negative unless q=1. This corroborates source Eq(31) negativity. To produce positive, it suffices that
  Z(b)= S_b² b^{q−1}/(2 T_b²)>1.
For α²≠β² we have q≠±1. If q≠0, exchange α,β to replace q by 1/q if necessary, thereby ensuring either q>1 or q<−1. If one exponent vanishes choose the nonzero one as α, giving q=0. All cases:
(i) q>1, b→∞. From explicit formula,
  S_b ∼ b^{q−2}/q,
  T_b ∼ (q−1)b^{q−2}/q.
Indeed w(b)=b^q/q dominates b and constants, while b w′(b)−w(b)=(1−1/q)b^q dominates lower terms. Thus Z(b)∼ b^{q−1}/[2(q−1)²]→∞.
(ii) q<−1, b↓0. Now S_b∼ b^q/q (negative), T_b∼−b^{q−1} (negative): w(b) dominates constants in S and w′(b)(b−1) dominates w(b) in T. Then Z(b)∼ b^{q+1}/(2 q²)→∞.
(iii) q=0, b→∞. w=log x; S_b∼−1/b, T_b∼−log b/b². Then Z(b)∼ b/(2(log b)²)→∞.
In each case b finite but sufficiently extreme gives strictly positive numerator, proving existential positive plane for every nonspecial pair in n≥3 without numerical sampling; no exact finite b required. In original coordinates Σ=U^{1/α}, use inverse differential for tangent plane. Positive scaling 1/α² leaves sign unchanged.

## 4. Exact nonpositivity in 2×2 dimensions
Now n=2. For α²≠β² and nonzero q, exchange α,β when q<−1 so q>−1; for q=0 no exchange. This ensures m=(q+1)/2>0. The proof below also handles q=1 flat; q=−1 is known affine case. On distinct eigenvalues x1>x2>0, write spectral-coordinate chart U=R(ϑ)diag(x1,x2)R(ϑ)^T with orthogonal rotations. Locally this is a chart since diagonal eigenvalues distinct, irrespective of finite angle ambiguity. The metric h is exactly
  x1^{q−1} dx1² + x2^{q−1} dx2² + 2(x1−x2)(w(x1)−w(x2)) dϑ²,
because derivative in ϑ has two off-diagonal entries x1−x2 and the divided difference G_12=w[1,2]; cross terms zero. Let r_i=x_i^m/m, so dr_i=x_i^{(q−1)/2}dx_i. Thus
  h = dr1²+ dr2²+F(r1,r2)² dϑ²,
  F=√[2(x1−x2)(w(x1)−w(x2))]>0.
With z=r2/r1∈(0,1) and exponents a=1/m=2/(1+q)>0, b=q/m=2q/(1+q), so a+b=2, if q≠0 then F(r1,r2)=const· r1 f(z), with
  f(z)=√|(1−z^a)(1−z^b)|, constant positive depending q only.
This follows x_i=(m r_i)^a, w difference=(1/q)(m r1)^b(1−z^b), product scaling exponent a+b=2; sign q canceled by absolute. If q=0, same formula with a=2,b=0 in limiting sense, f(z)=√[(1−z²)(−log z)] up to positive constant, since log x1−log x2=−2 log z and x1−x2 ∝ r1²(1−z²).

The Hessian of F in flat radial coordinates is a positive scalar factor times
  f″(z)/r1 · [[z²,−z],[-z,1]].
We prove f″(z)≥0 everywhere (strict unless q=1).

Set z=e^{-2s}, s>0, c=|b|. Then f(z) is a constant times e^{-s} J(s), where
  J(s)=[sinh(as)sinh(cs)]^{1/2} if c>0,
  J(s)=[s sinh(as)]^{1/2} if c=0.
Indeed |1−e^{-2as}|=2 e^{-as}sinh(as), likewise for signed b, net exp factor e^{-(a+b)s/2}=e^{-s}. For c=0, sqrt(1−z²)(−log z) gives same formula directly. Since ds/dz=−1/(2z), differentiation yields f″(z) = const/(4 z^{3/2}) [J″(s)−J(s)], positive coefficient. For c>0,
  J″/J = (a²+c²)/2 − (a coth(as)−c coth(cs))²/4.            (3)
To verify log derivative (a coth as+c coth cs)/2; second log derivative minus half(a² csch² as+c² csch² cs), combine coth²−csch²=1. For c=0 same identity holds with c coth(cs) interpreted 1/s, by exact differentiation (or C² limit J/√c→√[s sinh(as)]).

Write δ=|a−1|, then a²+c²=a²+b²=2+2δ². For fixed s>0, the function k↦k coth(ks), continuous at k=0 with value 1/s, is strictly increasing with derivative in (0,1) for k>0. The derivative coth(ks)−ks csch²(ks) strictly increases from 0 to 1: derivative with respect to its argument is 2 csch² t(t coth t−1)>0. Therefore
  |a coth(as)−c coth(cs)| ≤ |a−c| ≤ |a−b| = 2δ.
The second inequality follows ||a|−|b||≤|a−b| and a>0. With q≠1, δ>0, and inequality is strict because a≠c (a=c would require b=±a, with a+b2 only b=a=1 is possible) and derivative strictly <1 on finite positive k. Equation (3) gives J″/J≥1, strict unless q=1. Thus f″≥0, strict unless q=1 as claimed.

For the warped metric above, the only nonzero Christoffel symbols in base coordinates i=1,2 and fiber ϑ are Γ^i_{ϑϑ}=−F F_i and Γ^ϑ_{iϑ}=Γ^ϑ_{ϑi}=F_i/F; their direct substitution into curvature gives base-base curvature zero, all three-base/fiber components zero, and
  h(R(e_i,e_ϑ)e_ϑ,e_j)=−F_ij/F
where e_i=∂_{r_i} and e_ϑ=F^{-1}∂_ϑ are orthonormal. Thus curvature operator on bivectors decomposes into zero base direction and −Hess F/F on the two mixed directions. Since Hess F positive semidefinite of rank one for q≠1, there is exactly one negative eigenvalue and two zero at every distinct-eigenvalue point. All sectional curvatures nonpositive; maximum zero attained by pure base plane. This proves sign of every plane, not merely coordinate planes.

At repeated eigenvalues U=t I, the metric itself is smooth (analytic scalar spectral function on positive spectra), so upper nonpositivity follows by continuity. Rank-one negative curvature there follows directly from (1) with G=w′(t)I on symmetric entries and C(A,B)=w″(t)(AB+BA)/2. For q≠1, w″(t)≠0, so the curvature operator represents a strictly negative multiple of squared norm of commutator [A,B], whose linear extension ∧² Sym(2)→skew(2) has rank one (E11 and E12+E21 have nonzero commutator). Hence one negative and two zeros at all points. In original coordinates, pullback and positive constant scaling preserve signs and ranks. This strengthens simple nonpositive sign, and it requires no claim about arbitrary mixed-Euclidean w.

## 5. Scaling and special families
Original MPE metric on fixed coordinate tangents has homogeneity g_{λΣ}(X,Y)=λ^{α+β−2}g_Σ(X,Y) even if one exponent zero (log derivative scales λ^{-1}). The dilation Φ_λ:Σ↦λΣ then obeys Φ_λ^*g=λ^{α+β}g. Hence sectional curvature at corresponding plane scales λ^{−(α+β)}. For α²≠β², α+β≠0; by λ↓0 or λ↑∞ according to sign, any nonzero signed curvature gives arbitrarily large absolute value. In n≥3 both signs already exhibited, n2 negative and zero planes as proved. Source already proves negative unboundedness; new positive witness yields +∞ in all n≥3. In n=2 sup0 exact. For α=β, both deformations coincide, normalized pullback Euclidean ⇒ flat (including log when α=β=0). For α=−β≠0 coordinate q=−1 gives w(x)=−x^{-1}; G(A)=U^{-1} A U^{-1}, h standard affine-invariant, g=h/α². Known bound h sectional [−1/2,0], giving original [−α²/2,0] (source figure caption), all n≥2. n1 has no two-dimensional tangent planes.

The full matrix-size dependence thus corrects no published error: source Fig.2 specifically used n=3, so its generic positive sign prediction is proved in actual tested dimension and extended to all n≥3. Demonstrating all n2 nonpositivity identifies an important exceptional dimension, not a contradiction of any literal claim about n2. No arbitrary mixed-Euclidean deformations, no matrix field beyond real SPD, no curvature implication for statistical estimator performance.

Independent cold audits required. No public edits.
