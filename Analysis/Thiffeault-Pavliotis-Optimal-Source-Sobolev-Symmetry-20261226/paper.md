# Optimal source mixing: exact reversed-flow spectral duality, universal midpoint minimum and a certified counterexample to same-flow symmetry

Mathematical manuscript independently cold-audited twice internally on December 26, 2026, with an independently regenerated exact integer certificate. No external peer review, priority certification, or engineering/device claim. Statements concern the steady prescribed-flow scalar PDE only.

## 1. Exact published open question

Jean-Luc Thiffeault and G. A. Pavliotis, "Optimizing the source distribution in fluid mixing," Physica D 237 (2008) 918–929, DOI10.1016/j.physd.2007.11.013, author preprint https://arxiv.org/pdf/physics/0703135v2. Section IV.C p16, Fig8 and Discussion p18 report numerical symmetry of optimal Sobolev mixing enhancement about exponent p=1, with a minimum there, and expressly leave the general truth unknown. Discussion additionally refers to the full eigenvalue spectrum. Appendix A attempts a large-diffusivity parity argument. The actual cellular test is sign-reversible by translation, a special symmetry we explain exactly at every diffusivity.

Thiffeault's review "Using multiscale norms to quantify mixing and transport," Nonlinearity 25 (2012) R1–R44, https://arxiv.org/pdf/1105.1101, §10.1, Eq10.1–10.6, §10.1.2 printed p42 / PDF p42, Fig16, repeats the open general symmetry and minimum question. Its example Eq10.7 has streamfunction sqrt(2) sin x sin y. We use q for p. The two source statements are the same program, not independent named conjectures.

Result: the midpoint minimum survives for every smooth steady incompressible flow, indeed the optimum is log-convex in q. The unrestricted same-flow reflection symmetry is false, even at small Péclet number, by an exact finite Fourier certificate with rigorous infinite-dimensional tail. The correct universal full-spectral identity reflects q and reverses the flow. In particular any flow conjugate to its reversal by a Laplacian-preserving spatial symmetry obeys the source observed reflection at all Péclet numbers. The paper's concrete cellular numerical observation is true, not contradicted.

## 2. Operator formulation on the correct spaces

Let Ω be a fixed flat rectangular torus (dimension d≥1), H the real or complex mean-zero L² space, A=−Δ positive self-adjoint there, and B=u·∇ for a real smooth periodic divergence-free u. Let κ>0. The source steady equation is

    L θ := (κA+B) θ=s,  ∫s=∫θ=0.

The purely diffusive solution is θ_diff=κ^-1 A^-1 s. On the mean-zero Sobolev scale, L:H^{r+2}_0→H^r_0 is a bounded invertible elliptic operator for every real r: standard elliptic Fredholm theory (principal symbol κ|ξ|²), zero kernel by integration of κ||∇θ||² from skew-adjoint advection on H¹, zero adjoint kernel by the same argument and elliptic regularity, thus surjectivity and bounded inverse. Alternatively use mean-zero coercive form initially then elliptic bootstrapping and duality. The mean-zero constraint is preserved by B because divergence-free. Smooth input/output are both smooth. No unbounded operator is treated as bounded without specifying its Sobolev conjugation.

For smooth nonzero sources define the source optimum

    E_q(u,κ)=sup_s [ ||A^{q/2}θ_diff||₂ / ||A^{q/2}θ||₂ ].

Set f=A^{q/2}θ. As s runs over all smooth mean-zero functions, f does also, by the preceding bijection. Consequently

    E_q(u,κ)=||T_q(u)||_{H→H},   T_q(u)=I+κ^-1 K_q(u),
    K_q=A^{q/2−1} B A^(−q/2).

Precisely, κ^-1 A^{q/2−1}L A^(−q/2) is the conjugated solution-to-source operator; the above follows by expanding the diffusion part. Each K_q is bounded H→H¹_0 and compact H→H because A^(−q/2) maps H→H^q, B maps H^q→H^{q−1}, A^{q/2−1} maps H^{q−1}→H¹. This holds for every real q for smooth u. T_q is bounded invertible on H by elliptic isomorphism L:H^q→H^{q−2}. Real and complex norms agree: for real operator T, a complex input f+ig has norm squared and image norm squared equal to corresponding sums for f,g. Thus complex Fourier or interpolation is legitimate for the real source optimum.

The source Eq10.6 self-adjoint eigenoperator is exactly T_q T_q*:

    κ^-2 A^{q/2−1} L A^(−q) L* A^{q/2−1}

because its diffusion comparison operator is κ² A^{2−q}. The bounded products are I plus compact operators, with essential spectrum {1}; eigenvalues outside 1 are ordinary finite-multiplicity positive eigenvalues. No claim of an ordered infinite eigenvalue list avoiding the essential limit is needed. The top source optimum squared is the spectral maximum. For u≠0, §4 proves E_q>1, hence the supremum is attained; eigenvector regularity follows by repeatedly using that T_q*T_q−I maps H^r→H^{r+1} for all r, so any eigenvector with eigenvalue ≠1 is smooth. This gives genuinely smooth optimizing source via the above bijection.

## 3. Exact full-spectrum reversed-flow duality

On smooth mean-zero tests B* = −B by divergence-free integration by parts; the conjugated bounded operators therefore satisfy

    K_q(u)* = −A^(−q/2) B A^{q/2−1}
              =K_{2−q}(−u).
    T_q(u)*=T_{2−q}(−u).

These identities extend to H by density/boundedness. Let polar decomposition of the bounded invertible T_q be T_q=U|T_q|, with U unitary. Then T_q T_q*=U(T_q* T_q)U*, and the latter positive product is exactly T_{2−q}(−u) T_{2−q}(−u)*. Hence the full bounded self-adjoint source spectra (and multiplicities) agree under

    (q,u) ↔ (2−q,−u).

In particular E_q(u,κ)=E_{2−q}(−u,κ). This is the exact universal reflection law; it does not assert same-flow symmetry without an additional property.

If a unitary spatial pullback R commutes with A and conjugates B to −B, then it conjugates T_q(u) to T_q(−u) at the same q, so the observed same-flow spectral symmetry holds exactly. For example on the source 2π-square with streamfunction ψ=sqrt(2) sin x sin y, translation by (π,0) sends ψ and u to minus themselves. Translation commutes with A. Thus source Fig8 / review Fig16 cellular reflection is correct, exactly at arbitrary κ, no asymptotic limitation of Appendix A. For a constant nonzero flow, spatial inversion also reverses the advection operator, and the same conclusion holds. More generally any spatial isometry carrying a given velocity vector field to its reversal works. No necessity of such a geometric isometry is claimed.

## 4. Universal midpoint minimum and log-convexity

At q=1, C=K_1=A^(-1/2) B A^(-1/2) is compact skew-adjoint. Thus T_1=I+κ^-1 C is normal and

    E_1(u,κ)=sqrt(1+κ^-2 ||C||²).

Indeed T_1*T_1=I+κ^-2 C*C. If u=0 all optima are 1. If u≠0, then B≠0 on smooth mean-zero functions (test periodic coordinate sin and cos, whose gradients cannot both vanish for that component), hence C≠0. Compact normal spectral theorem gives some eigenvector v with C v=iγ v, |γ|=||C||>0. The eigenvector is smooth because C gains one Sobolev derivative and γ≠0, by repeated bootstrapping.

On smooth functions there is exact relation

    T_q=A^((q−1)/2) T_1 A^(-(q−1)/2).

We do NOT infer a bounded similarity on H from this formula, since these fractional powers need not be bounded. Instead use the smooth v: w=A^((q−1)/2)v is a nonzero smooth eigenvector of T_q with eigenvalue 1+iγ/κ. Consequently

    E_q(u,κ)≥|1+iγ/κ|=E_1(u,κ)>1

for every q. This proves the source midpoint minimum for every smooth incompressible flow at every κ. Equality may hold; no strictness generalization is asserted.

Additionally q↦log E_q(u,κ) is convex. Fix q_0<q_1 and finite Fourier test f,g. For complex z on closed strip 0≤Re z≤1 set q(z)=q_0+z(q_1−q_0). The scalar matrix element

    F(z)=<g, A^((q(z)−1)/2) T_1 A^(-(q(z)−1)/2) f>

(where inner product is linear in second variable) is a finite sum of exponentials of z since both f,g have finite Fourier support. It is analytic and bounded on the strip (imaginary powers have modulus 1). On the two vertical boundary lines the operator expression on smooth tests is a unitary conjugation of T_{q_j} by A^(i Im(z)(q_1−q_0)/2). Thus |F(j+it)|≤E_{q_j}||f||||g||. The classical Hadamard three-lines theorem yields

    |F(α)|≤E_{q_0}^{1−α} E_{q_1}^α ||f||||g||, 0≤α≤1.

Taking supremum over finite Fourier tests by density, using bounded T_{q(α)}, gives log-convexity. Combined with global minimum at1, the optimum is nonincreasing toward1 from below and nondecreasing thereafter, even when not symmetric. No prior novelty claimed for the interpolation theorem itself.

## 5. Explicit torus flow counterexample to same-flow symmetry

The preceding law does not imply E_q(u)=E_{2−q}(u). We give a rigorously certified counterexample to that general symmetry, including its small-Pe interpretation, at q=0 versus2 for one fixed smooth divergence-free flow.

Take Ω=(R/(2π Z))², normalized L² Fourier basis e^{ik·x}, k∈Z²\{0}. Set

    ψ(x,y)=2cos(x+y)+4cos(y)+cos(x+2y),
    u=(∂_yψ, −∂_xψ), κ=2000.

This is real smooth mean-zero incompressible flow on the exact source type of domain. No unphysical complex source or finite-mode model substituted. Its sup norm is bounded by 2sqrt2+4+sqrt5<10. Choosing a different velocity normalization merely scales κ by the same factor; the finite fixed ratio is all that matters.

Write K=K_0=A^-1 B and S=K+K*=A^-1 B−B A^-1. Then

    E_0²=||I+κ^-1 K||²,
    E_2²=||I−κ^-1 K||²

where second equality uses exact adjoint reversed-flow identity (T_2(u)=(I−κ^-1 K)*). We will prove

    sup spectrum(S) <21/10=2.1,  inf spectrum(S)<−11/5=−2.2.

This implies
    E_0²≤1+(21/10)κ^-1+100κ^-2,
    E_2²>1+(11/5)κ^-1,

since ||K||=||K*||=||B A^-1||≤||u||∞ ||∇A^-1|| <10; the last Fourier multiplier norm is1 on 2π mean-zero torus. For κ=2000, 0.1/κ−100/κ²=1/40000>0. Thus E_2>E_0. The proof also works for every κ>1000, so this is a small-Pe counterexample rather than a failure only far from the source large-κ asymptotic. Because the top spectral eigenvalues differ, the full same-flow spectrum cannot be symmetric either. The statement is exact, not a numerically computed efficiency.

### 5.1 Fourier matrix and two exact finite signs

Here ψ has wavevectors m_1=(1,1),m_2=(0,1),m_3=(1,2), with real amplitudes c=(2,4,1). For k,l≠0 and m=k−l in ±{m_1,m_2,m_3}, Fourier advection entry is

    B_{kl}= (c_j/2)(m_x l_y−m_y l_x),  m=±m_j.

Indeed ψ_m=c_j/2 and u_m=i(m_y,−m_x)ψ_m, and differentiating the l mode gives the displayed real matrix coefficient. All other entries vanish. B_{lk}=−B_{kl}; hence

    S_{kl}=B_{kl}(1/|k|²−1/|l|²)

is real symmetric with zero diagonal, the exact infinite operator. Let P be Fourier projection onto nonzero k with ||k||∞≤4 (80 modes), set S_R=PSP and D diagonal |k|² on this finite set.

The attached exact BigInt certificate verifies
    (101/50)I−S_R positive definite;
    (11/5)I+S_R not positive semidefinite.

The verification is reproducible using only integer arithmetic, with no floating eigenvalues. For rational t=num/den and sign ε=±1, congruence 2 den D(tI+εS_R)D is integer symmetric; diagonal is 2 num |k|^4 and off-diagonal is
    ε den (2 B_{kl})(|l|²−|k|²).
Order modes lexicographically x then y, excluding origin. Perform fraction-free symmetric Bareiss elimination without permutations. At each pivot the current leading diagonal entry equals the corresponding leading principal determinant (Sylvester determinant identity). If pivot positive divide updates (a_ij*pivot−a_ik*a_kj) by previous pivot, initially 1; all divisions exact. Sylvester criterion verifies positive definiteness if all 80 leading minors positive. For first matrix exact code gives 80 positive pivots, 85,320 exact divisions. For second, all previous pivots positive and pivot index41 (zero-based, i.e. determinant of the leading 42×42 principal block) strictly negative, with 75,440 exact divisions before discovery. A PSD matrix has nonnegative every principal minor, so the finite second sign is rigorous. Thus λmax S_R<101/50 and λmin S_R<−11/5. No numerical sign of a determinant or approximate pivot employed.

### 5.2 Explicit certified infinite tail and cross bounds

Let Q=I−P. Each row has at most six possible nonzero entries from these shifts. The exact certificate scans all nonzero k with ||k||∞≤16, 1088 rows. It sums nonnegative rational entry magnitudes separately for same-tail rows, core-to-tail rows, and tail-to-core rows, checking bounds 1/3,1/4,1/4 respectively. Rational magnitudes use numerator |(2B_{kl})(|l|²−|k|²)| and denominator 2|k|²|l|², both integers, cross multiply without floating point.

All cross rows lie in ||k||∞≤6 because max shift infinity norm2. For the remaining far rows ||k||∞>16, put r=|k|≥16. Using l=k−m, |m×l|=|m×k|≤|m|r, |l|≥r−|m|, and ||k|²−|l|²|≤|m|(2r+|m|), each absolute entry satisfies

    |S_{kl}| ≤ (c_j/2) |m|² (2+|m|/r)/(r−|m|)².

Sum the two signs for each m_j. Since max |m_j|<3 and Σ c_j |m_j|²=13, full far row sum≤13(2+3/16)/(16−3)²=455/2704<1/3. This is an analytic estimate for all unscanned rows, not an assumed truncation convergence rate.

Symmetry and Schur test now give ||QSQ||≤1/3 and ||PSQ||≤sqrt((1/4)(1/4))=1/4. For any unit-space decomposition f=f_P+f_Q,

    <f,Sf> ≤ (101/50)||f_P||² + (1/2)||f_P||||f_Q|| +(1/3)||f_Q||².

The 2×2 comparison matrix has off-diagonal1/4 and diagonals101/50,1/3. Its maximum eigenvalue is strictly smaller than21/10 because the difference matrix has positive diagonals and determinant
    (21/10−101/50)(21/10−1/3)−(1/4)²
      = (4/50)(53/30)−1/16 >0.
Thus full λmax S<2.1. Conversely a finite-box test from the strictly negative minor above gives full Rayleigh quotient<−2.2, so full inf S<−2.2. This establishes both required inequalities on the actual torus operator, including coupling to all omitted Fourier modes.

Exact checker frozen separately:
    checker.js
    3075 B, executed in a JavaScript runtime, output upper sign +1 index79 exact85320; lower sign −1 index41 exact75440; scans1088. It also checks analytic tail rational bound and Schur determinant. The numerical exploratory search was used only to select this sparse flow; proof uses exclusively exact certificates and the analytic tail. Two independent audits reproduced the certificate.

## 6. Source interpretation and prior gate

Both direct primary sources explicitly report the same-flow q↔2−q symmetry and minimum as numerical observations of unknown general validity. We disprove only unrestricted same-flow symmetry (also full spectrum, because their top eigenvalues differ), affirm the universal midpoint minimum by a separate exact proof, and give the correct reversed-flow version with exact all-κ restoration for their cellular example. We do not say that source's special cellular computations were wrong. The parity identity in Appendix A has a missing minus sign: for parity P, P(u·∇)P=−u(−x)·∇. Appendix A's parity motivation cannot establish generic small-Pe same-flow symmetry in view of the certified small-Pe example; no accepted erratum or priority assertion.

Direct primary original arXiv physics/0703135v2 §IV.C, p18 discussion and AppendixA, plus published author PDF https://www.ma.ic.ac.uk/~pavl/srcopt.pdf p9 etc and DOI10.1016/j.physd.2007.11.013 checked. Direct review arXiv1105.1101 §10.1 Eq10.1–10.6 and §10.1.2 Fig16 checked. Credit their exact source optimization/eigenoperator formulation, their numerical midpoint examples, and their partial large-κ parity attempt. Classical Sobolev elliptic regularity, polar decomposition, compact normal spectral theorem, and Hadamard three-lines used directly; no novelty claimed for these tools themselves.

Live default-branch repo exact source IDs 0703135 and 1105.1101 both returned zero files before investment. Exact-title query broad unrelated hits, no match to source. Targeted conventional searches for author/title + optimal enhancement-factor symmetry/minimum/counterexample (including current 2024–2026) gave original and later related mixing papers, not an exact solution or counterexample. Earlier papers Doering–Thiffeault and Shaw–Thiffeault–Doering on rough-source bounds, and Thiffeault–Doering on open flows, concern distinct efficiency bounds; no overlap claimed solely by bibliographic proximity. Specialist indexed gates inconclusive and direct specialty search access unavailable earlier; no first-priority certification.

Scope: steady prescribed velocity field, smooth periodic sources unconstrained except nonzero mean-zero, fixed κ. No coupled Navier–Stokes, time-dependent velocity/source, real apparatus or optimal source geometry restrictions. The full spectrum assertion is for the actual bounded self-adjoint conjugated eigenoperator, not an invalid similarity of unbounded differential operators. 
