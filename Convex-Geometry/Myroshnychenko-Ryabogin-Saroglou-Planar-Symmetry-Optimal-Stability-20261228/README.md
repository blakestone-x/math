# Planar rotationally symmetric projections: exact exceptional family and optimal stability

28 December 2026. Two independent cold internal mathematical/source audits passed; historical priority remains provisional. Primary S. Myroshnychenko, D. Ryabogin, C. Saroglou (MRS), *On convex bodies with rotationally symmetric planar projections*, arXiv:2609.27192v1 https://arxiv.org/html/2609.27192. Their Theorems 1.2–1.4 prove the ball rigidity if each plane has some q≥4 symmetry and give an individual q=3 nonball example (Prop5.1, Thm5.4). Their irreducible harmonic decomposition and fixed circle coefficient detection already give the qualitative mechanism. We give exact fixed-q=3 classification as a direct extension, and a sharp quantitative stability theorem for their general q≥4 rigidity. No claim of solving their broader Q1.1 for j≥3 (which also has a separate direct recent solution at https://itsdavis.com/solved-conjectures/results/symmetric-projections/) in this original manuscript. The audited mixed-order extension below removes the regularity assumption entirely.

## 1. Results

Let n≥3, sphere S^{n−1} with normalized measure σ, and oriented orthonormal frame (a,b) uniformly sampled from the Stiefel space V_{n,2} (equivalently Haar SO(n) applied to first two axes). For f∈L²(σ) define, almost every frame,
[
 (F_mf)(a,b)=(2π)^{-1}\int_0^{2π} f(a\cos t+b\sin t)e^{-imt}dt.
]
Let H_l denote degree-l spherical harmonics with orthogonal projection Π_l. For every integer m (use |m| below), F_m^*F_m acts on H_l by the scalar
[
 \lambda_{l,m}=
 \begin{cases}
 \dfrac{(\nu)_j(\nu)_k}{j!k!}\dfrac{l!}{(2\nu)_l},&
 l\ge |m|,\quad l\equiv m\pmod 2,\quad j=(l+|m|)/2,\ k=(l-|m|)/2,\\
 0,&\text{otherwise},
 \end{cases}
 \qquad \nu=(n-2)/2.
]
Here (a)_j is rising factorial, all measures normalized. For each fixed m, along its nonzero parity degrees, λ_{l,m}∼c_n/l with c_n=2^{2−2ν}Γ(2ν)/Γ(ν)². Thus for any finite set M of measured frequencies, the exact squared data norm is
[
 E_M(f)^2=\sum_{m\in M}\|F_mf\|_2²
       =\sum_{l\ge0} (\sum_{m\in M}\lambda_{l,m})\|\Pi_lf\|_2².
]
Only the minimal measured index for each parity determines the invisible degrees. If M has a minimal even m_e and odd m_o, E_M is equivalent to the H^{-1/2} norm of f after discarding even degrees below m_e and odd degrees below m_o. Constants may depend on n and M, and Sobolev norm is taken with spectral weights (1+l(l+n−2))^{-1/2} in its square. This half-derivative inverse loss is sharp even on single high-degree harmonics.

**Exceptional triangular classification.** A continuous f whose every planar-circle restriction is invariant under 120° rotation up to adding first harmonic is exactly f=c+linear+H_3, where H_3 is the restriction of an arbitrary harmonic homogeneous cubic. Equivalently, every convex body with all its planar projections 3-fold symmetric up to translation has support function
[
 h_K(u)=r+s\cdot u+H_3(u),
]
provided the smooth matrix ∇²_S h_K+h_K I is positive semidefinite at all u. This condition is necessary and sufficient for such functions to be support functions (and r>0 implies nonempty interior in this family), and every small enough cubic perturbation of a positive-radius ball satisfies it. Every such body has constant width 2r. It is a genuine ball iff H_3=0. This classification is a direct extension of MRS's method, not novelty in the cubic example itself.

Furthermore for **real-analytic f**, if every plane has a rotational symmetry of some integer order q(P)≥3 up to first harmonic, then exactly the same family occurs. No real-analyticity claim is made for arbitrary convex support functions; variable-order general continuous case remains unspecified.

**Optimal quantitative ball stability.** For an arbitrary full-dimensional compact convex body K, write r=∫h_K dσ>0 (half mean width), s=n∫u h_K(u)dσ(u) (Steiner point), E=E_{\{2,3\}}(h_K). Then
[
 d_H(K,s+rB_n) \le C_n r^{n/(n+4)} E^{4/(n+4)}.        (S)
]
The exponent 4/(n+4) is optimal, even when r tends to 1 and the body tends to the unit ball. Here E measures averaged forbidden coefficients, not full projection distance. If every projection is within Hausdorff ε(P) of some rotational q(P)≥4 symmetric planar body (up to arbitrary translation), then E≤√2 (∫ ε(P)² dP)^{1/2}; hence (S) gives the same power bound in RMS approximate symmetry. No fixed center or fixed q(P) is needed. The support-function coefficient norm is translation invariant for m≥2. The sharpness assertion is specifically for E; we do not assert the exponent is sharp for the stronger RMS full-symmetry-distance data.

The purely functional analogue is: if g=f−Π_0f−Π_1f in C(S^{n−1}) is L-Lipschitz (geodesic metric), then
[
 \|g\|_∞\le C_n L^{n/(n+2)} E_{\{2,3\}}(f)^{2/(n+2)}.
]
This exponent is optimal for general Lipschitz functions with bounded L, using localized tent bumps.

## 2. Exact spectrum

Jensen, followed by Haar uniformity of the point a cos t+b sin t, gives ∥F_mf∥²≤∥f∥²; in particular well-defined through Fubini for L². Its normal operator commutes with SO(n). Standard irreducibility of complex spherical harmonics and inequivalence across degrees imply normal operator scalar on each H_l and no cross-degree terms. These are the same classical representation principles used in MRS §4 (with their reduction to S²), not new. Alternatively the normal bilinear form is rotationally zonal and the same eigenspaces follow from Funk–Hecke.

Fix an orthonormal basis {Y_i}_{i=1}^{d_l} of H_l for σ. The addition theorem states Σ_i Y_i(u) overline{Y_i(v)}=d_l P_l(u·v), where P_l(t)=C_l^ν(t)/C_l^ν(1), ν=(n−2)/2. Since trace F_m^*F_m on H_l is d_l λ_{l,m}, evaluate by integration over a frame and two angles t,s. On any such frame u(t)·u(s)=cos(t−s). Thus
[
 \lambda_{l,m}=(2π)^{-1}\int_0^{2π} P_l(\cos t)e^{-imt}dt.
]
The classical generating series of Gegenbauer polynomials
[
 \sum_l C_l^\nu(\cos t) z^l=(1-ze^{it})^{-\nu}(1-ze^{-it})^{-\nu}
]
has product coefficients (ν)_j(ν)_k/(j!k!), l=j+k and frequency j−k. At t=0, denominator C_l^ν(1)=(2ν)_l/l!. This gives the stated formula. Gamma quotient asymptotics yield
[
 (\nu)_j/j!\sim j^{\nu-1}/\Gamma(\nu),\qquad
 (2\nu)_l/l!\sim l^{2\nu-1}/\Gamma(2\nu),
]
with j,k∼l/2, proving λ∼c_n/l. Each finite set's visible degrees have positive finite eigenvalues; together with high-degree asymptotic this gives exact Sobolev equivalence and sharpness (on normalized H_l, E∼l^-1/2). All continuous zero-data identities hold on every frame by continuity and full support of Haar.

## 3. Triangular family and analytic variable-order

Fixed q=3 implies absent positive frequencies all except 1 and multiples of 3 (and constant permitted). In particular m=2 and5 are absent. Formula of §2 leaves H0,H1,H3 and eliminates all other harmonics, including infinitely many higher multiples of 3 because their ambient degree would detect a nonzero m=2 or5 on some plane. Conversely any homogeneous cubic when restricted to a great circle has modes ±1,±3, by elementary cubic trigonometric identities already used MRS Prop5.1. Constants and linear terms cause no obstruction. Thus exact classification. For support functions, smooth obtained expansion, the standard spherical curvature matrix condition characterizes support functions by convexity of positive homogeneous extension (Hessian on tangential directions at radius ρ equals ρ^−1(∇²h+h I); across origin convexity follows from h(u)+h(−u)=2r≥0). For r>0, width is 2r in every direction, so full-dimensional. H3 cannot be absorbed by a translation since spherical harmonics orthogonal. Small cubic in C² yields positive curvature matrix. This includes the MRS example as a special case.

For analytic f, each frame Fourier coefficient is real analytic in the frame (locally analytic integrand on compact angle circle and uniform analytic neighborhoods). V_{n,2} is connected because SO(n) connected and acts transitively, including n=3. Every admissible q≥3 eliminates m=2 on every circle. If F3f identically zero, the (2,3) zero-data theorem gives affine. Otherwise its nonzero locus is dense open (identity theorem for real analytic functions on connected real analytic frame manifold; use real and imaginary parts). On that locus q must divide 3, so q=3, and F5f=0. By continuity F5=0 everywhere; (2,5) kernel gives exact triangular family. Converse holds using q=3 universally. No argument that nonanalytic support functions automatically become analytic; this is a genuine scope limit.

## 4. Sharp ball stability proof

Set g=h_K−r−s·u and M=∥g∥∞. Integral defining s is exactly Π1 coefficient since ∫u_i u_j dσ=δij/n. It is the classical Steiner point and belongs to K, so translate by −s and write h≥0. Then h≤R=max|x| over translated K, and choosing a maximizer x0=Rv gives h(u)≥max(0,R v·u). Integrate to get R≤C_n r; hence M≤C_n r, and h is R-Lipschitz geodesically.

By spectrum, E≥c_n ∥g∥_{H^{-1/2}}. For every angular cap with radius δ≤δ0, a nonnegative smooth bump η supported there and equal1 on the concentric half cap can be chosen with ∫η dσ≥cδ^{n−1}, ∥η∥_2≤Cδ^{(n−1)/2}, ∥η∥_{H¹}≤Cδ^{(n−3)/2}. These follow directly from normal coordinate volume/metric comparability and gradient O(1/δ). Spectral Cauchy–Schwarz gives ∥η∥_{H^{1/2}}≤∥η∥_2^{1/2}∥η∥_{H¹}^{1/2}≤Cδ^{(n−2)/2}. If |g|≥M/2 with constant sign on that cap, duality gives
[
 E\ge c_n \frac{|\int g\eta dσ|}{\|\eta\|_{H^{1/2}}}
 \ge c_n M\delta^{n/2}.                    (D)
]
No need to project η: g has already removed invisible harmonics.

When 0<M<r/2, every supporting point x at direction u has |x|≤r+M and radial component x·u=h(u)≥r−M. Thus its tangential component has norm≤[(r+M)²−(r−M)²]^{1/2}=2√(rM). At differentiability points of h this component is spherical gradient. More directly along any great circle its Lipschitz one-dimensional restriction is a.e. differentiable, and each active support point gives its derivative, by envelope one-sided derivatives; the same bound holds a.e. along the circle even if h is not globally differentiable there. Integrate along the circle arc to get global geodesic Lipschitz constant 2√(rM). At a point attaining absolute M, g has fixed sign and magnitude≥M/2 on cap δ=c√(M/r), choosing c≤1/4 and δ≤δ0. By (D), E≥c_n M^{1+n/4}r^{-n/4}. Rearranging gives (S). If M≥r/2, R≤C_n r≤2C_n M implies same fixed sign on some radius δ(n)>0 cap, hence E≥c_n M; this also implies (S) since M≤C_n r. M=0 trivial. Hausdorff distance equals sup support difference for compact convex bodies, completing the proof.

For arbitrary L-Lipschitz residual g, zero mean implies M≤πL. A cap radius δ=c M/L always yields constant sign |g|≥M/2; if necessary choose fixed small c. Equation (D) proves the functional bound.

Approximate projection symmetry: in any oriented frame, exact symmetry order q≥4 modulo translation makes F2,F3 zero on that planar body's support function. Uniform Hausdorff ε on the plane bounds the corresponding two coefficient differences by ε separately; squaring, integrating frames proves E≤√2 (∫ ε²)^{1/2}. This covers arbitrary measurable approximation error upper bound without choosing measurable best comparison bodies.

## 5. Sharpness

Take K_t=conv(B_n,(1+t)e1), 0<t<1/4. Then h_t(u)=max(1,(1+t)u·e1); f_t=h_t−1 has height t and is supported on cap of angular radius δ=arccos(1/(1+t)) comparable to √t. A great circle meeting this cap does so in arc length≤2δ: parametrize cosine dot product A cos(t−t0) with A≤1; condition A cos≥cosδ can only shrink the interval from |t−t0|≤δ. Consequently each forbidden Fourier mode has magnitude≤C tδ and is zero for circles missing cap.

The Haar probability of hitting this cap is O(δ^{n−2}). Indeed for uniformly random plane P this event is |Proj_P e1|≥cosδ, equivalently squared norm of transverse (n−2) coordinates of a uniform point on S^{n−1}≤sin²δ. This squared norm has Beta((n−2)/2,1) law by normalized independent Gaussian squares, giving probability (sinδ)^{n−2}. Thus E≤C_n tδ^{n/2}=C_n t^{(n+4)/4}. Meanwhile width along e1 equals 2+t and along e2 equals 2. Any ball, arbitrary center and radius, has constant width; if Hausdorff distance d then width difference ≤2d in each direction, so t≤4d. In particular d_H(K_t,s_t+r_tB_n)≥t/4, while r_t→1. No bound with larger E-power can hold uniformly. Combined (S) also gives lower corresponding E order for this family.

For Lipschitz sharpness take tent bump f_t(u)=max(0,t−d_S(u,e1)) supported on radius t, height t and Lipschitz1. Same random-plane argument gives E≤C_n t^{1+n/2}; projections Π0,Π1 have sup size O(t^n) by their explicit bounded kernels and cap area O(t^{n−1}), so residual g_t has height ≥t−O(t^n), bounded Lipschitz and zero mean. No larger E exponent possible for arbitrary Lipschitz residuals. This is not a convexity claim for tent bumps.

## 6. Prior and scope

Direct latest arXiv:2609.27192v1 Theorem1.4, Lemma4.12, §5.1, Theorem5.4 inspected: their harmonic separation already gives qualitative fixed-frequency rigidity and cubic example; our exact fixed-q classification is an immediate strengthening by changing frequency3 to5. Classical addition theorem, Funk–Hecke, Gegenbauer generating expansion, circle restriction spectral machinery are prior; see also M. Quellmalz *Reconstructing Functions on the Sphere from Circular Means*, dissertation https://page.math.tu-berlin.de/~quellm/paper/Dissertation_Quellmalz_Michael.pdf, circle harmonic/SVD work, and MRS references Groemer and Schneider. We make no priority claim for general circle Fourier spectral techniques or a first derivation of the normal eigenvalue in the integral geometry literature. The proposed new geometric result is sharp Hausdorff stability for MRS forbidden-mode data with optimal power 4/(n+4), supported by an explicit convex hull witness; full fixed-q=3 family and analytic variable-q≥3 included as precise companion classifications.

Exact source live GitHub main 21cf4e4f80904ba9b69d5c699504dad2c9cf9720 search 2609.27192 zero. Direct WRS text 13,837 PDF versions: exact source ID and "rotationally symmetric planar projections" both zero; direct Diderot catalog330 exact ID, "rotationally symmetric", "Saroglou" zero, planar projections one unrelated Kalmanovich–Nivasch Talia paper; direct Luminary exact ID, full title phrase, Saroglou zero. Indexed exact quantitative projection symmetry and circle Fourier spectral searches found source and classical transform literature, not sharp stability. Independent prior registry review remains needed (including broader similar transform estimates, not merely source id), external priority provisional. No public edits.
## Full mixed-order classification

For every continuous function on the sphere in dimension at least three, planar rotational symmetry up to a linear term, with an arbitrarily plane-dependent integer order at least three, characterizes the sum of constant, linear and harmonic cubic terms. This also classifies all full-dimensional convex bodies satisfying the premise. [Continuous maximum-principle proof](Mixed-All-Continuous.md) and [independent Sobolev-half angular-momentum proof](Mixed-Sobolev-Alternative.md) establish the same result. Three mathematical audits passed ([geometry](Mixed-Audit-Geometry.md), [independent review](Mixed-Audit-Hypercube.md), [formal-methods prose audit](Mixed-Audit-Formal.md)); no Lean or independent scholarly acceptance is claimed for this theorem. MRS's order ≥4 rigidity and cubic example are prior; the mixed-order classification is the extension.
