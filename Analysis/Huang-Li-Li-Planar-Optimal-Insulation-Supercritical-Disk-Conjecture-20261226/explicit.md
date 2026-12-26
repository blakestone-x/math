# Explicit universal ellipse and mass: elementary certificate for the planar insulation counterexample

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [explicit-geometry-audit.md](explicit-geometry-audit.md), [explicit-independent-audit.md](explicit-independent-audit.md). Frozen pre-status SHA-256 f25405218610bb850e2fa03576948df8fe2244592f0e635d5d61332088d23e37. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). Private working paths replaced with descriptive manuscript references; no mathematical edits.

Separate candidate addendum to the flagship frozen manuscript Huang-Li-Li-Bucur-Buttazzo-Nitsch-Planar-Optimal-Insulation-Disk-Conjecture-Critical-Elliptic-Deformation-Strict-Supercritical-Counterexample-Review-20261226.md (12722 bytes). No separate named count; no change to that frozen original. Source literal global disk conjecture for m>m0 in Huang–Li–Li arXiv2011.00291 p4 after Theorem1.4, published DOI10.1016/j.matpur.2022.11.003. This addendum eliminates existential small t and η and gives one universal algebraic axis ratio and rational mass offset valid for every disk radius, even with a strictly positive transported temperature trace.

## Theorem

Let B_R⊂R², μ its first nonzero Neumann eigenvalue, m0=2π/μ (prior HLL Eq1.9). Set
m=(1001/1000)m0,
t=(1/2)artanh(1/22),
E=diag(e^t,e^-t)B_R.
The ellipse has exactly area πR² and semiaxis ratio e^{2t}=√(23/21). Then
Λ_m(E)<Λ_m(B_R),
where Λ is precisely the classical optimal insulation energy in the flagship. Moreover the explicit transported test below has a strictly positive trace, so its optimized coating h=m u/∫u is strictly positive all around E. This compares smooth bodies with smooth positive admissible insulation, stronger than merely a weak admissibility example. The actual global ellipse eigenfunction or optimum shape is not claimed.

## 1. Bessel constants 

Write L=R²μ=k²R², k=√μ, so kR is first positive root of J_1'. It satisfies J_0(kR)=J_2(kR)=J_1(kR)/(kR) by J_1'=J_0−J_1/z=J_1/z−J_2. The radial normalized first Robin r(ρ)=C_0 J_0(kρ) at coefficient β_*=Rμ has positive trace U. The first nonzero Neumann normalized angular v(ρ,θ)=F(ρ)cosθ, F=C_1 J_1(kρ), has positive trace amplitude V=F(R) and F'(R)=0. The standard Bessel identity
∫₀^R ρ J_j(kρ)^2 dρ=(R²/2)[J_j(kR)^2−J_(j−1)(kR)J_(j+1)(kR)]
follows by differentiating the right-hand expression with variable R and using the Bessel recurrences (zero lower endpoint for j=0,1), with J_-1=−J_1.

Since J_1(kR)=(kR)J_0(kR), L²(B)-normalization of r (angular factor 2π) gives
U²=1/[πR²(1+L)].
For v angular factor π, and J_0 J_2=J_1²/L, normalization yields
V²=2/[πR²(1−1/L)]=2L/[πR²(L−1)].
In particular L>1 since the Bessel integral is positive and V≠0. Also L<4: the zero-mean coordinate trial x₁ has Neumann Rayleigh quotient |B|/∫x₁²=4/R², and cannot attain equality because x₁ is not a nonconstant Neumann eigenfunction (its normal derivative is nonzero). We need no numerical location of J_1' root.

Put q_∞²=U²/V²=(L−1)/(2L(1+L)), and choose the normalized critical mixture u=a r+b v with a>0, b/a=(9/10)q_∞, a²+b²=1. Hence bV=(9/10)aU, so min boundary trace=aU/10>0. The critical mixture has normalized classical Rayleigh value μ at m0 by flagship §2, with −Δu=μu and nonnegative interior via negative-part Dirichlet argument. Thus u_t on E remains positive on the boundary. The squared mixing ratio is C q_∞² with C=81/100.

Let D=∫_B[(∂₁u)^2−(∂₂u)^2]. The radial and mixed angular components cancel as in flagship. For v, polar derivative algebra yields
D_v=(π/2)∫₀^R ρ(F'+F/ρ)^2 dρ
=μ/2+(π/2)V²,
because μ=π∫ρ[(F')²+F²/ρ²] and ∫₂F'F=V²−F(0)²=V². Thus D=b²D_v, and
q:=D/μ = C (L+1)/[2(2L(1+L)+C(L−1))].
For all L>1, q≥ C q_max(L) where q_max(L)=(L+1)/[2(2L(1+L)+L−1)], since C≤1 and denominator with C is smaller. Its derivative has negative numerator: differentiating (L+1)/(2L²+3L−1) gives (2L²+3L−1)−(L+1)(4L+3)=−2L²−4L−4<0. Using L<4,
q>C (5/86)=405/8600>1/22
(the last rational inequality is 8910>8600). Also q<1 because D≤∫|∇u|²<μ (positive boundary energy). All constants are exact.

## 2. Global exact ellipse upper bound and disk lower bound

For A_t=diag(e^t,e^-t), transport u_t(A_t x)=u(x); norm denominator stays1 because det A_t=1. Let I0=∫_B|∇u|². Exact bulk integral is
I(t)=e^-2t∫u_x²+e^2t∫u_y²=I0 cosh(2t)−D sinh(2t).
On ∂B the boundary trace is aU+bV cosθ. The surface Jacobian is j_t(θ)=√(e^-2t cos²θ+e^2t sin²θ), an even π-periodic function. Therefore the odd first harmonic integrates to zero and J_t=∫_∂E u_t=aU S_t where S_t=∫ j_t ds. By Cauchy–Schwarz (or Jensen),
S_t²≤S∫_∂B j_t² ds=S² cosh(2t).
At the critical mass m0, since I0+J_0²/m0=μ, the transported energy satisfies the exact all-t upper estimate
Q_t(m0):=I(t)+J_t²/m0 ≤ μ cosh(2t)−D sinh(2t).

Let q0=1/22 and choose 2t=artanh(q0). Since q=D/μ>q0 and sinh(2t)>0,
Q_t(m0)<μ[cosh(2t)−q0 sinh(2t)]=μ√(1−q0²)=μ√(483/484).
The same test at larger mass m satisfies Q_t(m)≤Q_t(m0). Independently, for any normalized disk trial the Dirichlet integral is nonnegative, so its energy at m≥m0 is at least m0/m times its energy at m0. Taking infima yields Λ_m(B)≥(m0/m)μ=(1000/1001)μ for chosen m.

Finally √(483/484)<1000/1001 exactly: multiply squared inequality to obtain 483·1001²=483,966,483 < 484,000,000=484·1000². Thus
Λ_m(E) ≤ Q_t(m)<μ√(483/484)< (1000/1001)μ≤Λ_m(B).
The axis ratio e^{2t}=exp(artanh(1/22))=√(23/21), all algebraic. This is a universal strict counterexample 0.1 percent above the critical mass with a small fully admissible ellipse deformation, no floating-point witness and no reliance on unquantified continuity.

One can instead take the extremal critical mixture bV=aU in the classical model, for which trace zero occurs at only one point and is allowed: q=q_max(L)>5/86, choose 2t=artanh(5/86), get stronger guaranteed interval m0<m<m0/√(1−25/7396) and axis ratio √91/9. The main explicit theorem deliberately uses the strictly positive 9/10-amplitude version to remove any zero-trace concern; no finite-β assertion with maximal classical mixture is made.

## Prior/editorial notes

Original BBN arXiv1601.02146 proves nonstationarity below critical, and HLL explicitly computes m0 but conjectures global optimality above. Bartels–Buttazzo arXiv1708.03762 p2 intro says nonradial eigenfunctions exist iff 0<m<m0; their formal Theorem2.1 p6 only treats strict m on either side. The critical mixture here corrects that introductory boundary omission, not their strict theorem. Bartels–Buttazzo–Keller arXiv2410.16050 §6.2 three-dimensional numerical shape experiments report asymmetry above threshold (not analytic planar proof). Exact author/title/source ID queries for planar supercritical ellipse disproof and recent corrections, plus site-limited TrueTuring/aiXiv/arXiv searches, did not surface an exact matching proof; still provisional. Live repo exact HLL arXiv ID and DOI both zero just prior to freeze, with source exact as cited. Do not claim accepted correction or first-priority outside independent review. No full large-m disk optimality resolution or physical performance claim.
