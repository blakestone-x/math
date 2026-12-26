# Exact sharp Levin–Cochran–Lee constants on homogeneous Lie groups

**Research manuscript — December 2026**

## Abstract

The sharp constant in the Levin–Cochran–Lee inequality on a homogeneous Lie group is determined for the complete balanced power-weight regime $0<p<q<\infty$. A normalized polar decomposition in the ball-volume coordinate reduces the problem exactly to a one-dimensional geometric mean; angular Jensen reduction is sharp because radial inputs realize equality. The sharp constant is an explicit gamma-function expression, independent of the particular homogeneous group and quasi-norm. We also derive an exact reduction for general anisotropic weights satisfying sufficient logarithmic integrability assumptions, yielding explicit sharp constants and equality examples for arbitrary anisotropic families whose effective scalar output weight is a balanced power.

## 1. Primary source and exact target

Michael Ruzhansky and Markos Fisseha Yimer, Levin–Cochran–Lee inequalities and best constants on homogeneous groups, Aequationes Mathematicae 99 (2025), 1603–1623, DOI 10.1007/s00010-024-01143-4, arXiv:2501.04433, https://arxiv.org/pdf/2501.04433. Direct primary text §3 Example 3.3 Eq(3.16)–(3.18), printed p9, gives the boundedness condition for general powers with 0<p≤q and lower/upper estimates of the sharp constant. Theorem 3.5 and Corollary 3.9 establish exact constants at p=q=1, not the full range p<q. We obtain the exact constant for every parameter satisfying the stated balanced condition, on every homogeneous group and quasi-norm in that source. This extends the sharp one-dimensional calibration established in the companion manuscript, *Sharp multidimensional Cochran–Lee inequalities for every balanced power pair p<q*. The standard homogeneous polar decomposition and input-weight conjugation already occur in the 2025 source; we do not claim novelty for those ingredients. The contribution here is the exact gamma-function value replacing the earlier two-sided bounds.

## 2. Main theorem

Let G be a nontrivial homogeneous Lie group with homogeneous dimension Q>0, a homogeneous quasi-norm |x| and Haar measure dx as in the source. Let s(x)=|B(0,|x|)| denote ball volume. For β>0 define

  M_β f(x)=exp[(β/s(x)^β)∫_{|y|<|x|} s(y)^{β−1} log f(y)dy].

Fix 0<p<q<∞ and real input/output weight powers b,a, not necessarily greater than −1. The sharp constant C in

  (∫_G [M_β f(x)]^q s(x)^a dx)^{1/q}
    ≤ C (∫_G f(x)^p s(x)^b dx)^{1/p}

is finite if and only if (a+1)/q=(b+1)/p, as in the prior source. In that balanced case let r=q/p, α=1/(r−1), and let

  A(β,r)=exp(α+1) Γ(α+1)/[β(α+1)^α],
  S(β,r)=r^(−1/r) A(β,r)^(1/r−1).

Then the exact sharp constant, independent of group, homogeneous dimension and quasi-norm, is

  C=exp[(b+1)/(pβ)] S(β,r)^(1/p).

It is attained by the radial positive inputs

  f(x)^p = c s(x)^(β−b−1)
               exp[−(α+1)(s(x)/d)^(β(r−1))],

where c,d>0. Pointwise value at group identity is irrelevant. All real balanced powers are included; integer or fractional homogeneous dimensions require no separate argument. This sharp value strictly replaces the two-sided bounds in the p<q case of source Example 3.3. It does not claim first priority on the earlier p=q results.

## 3. Exact polar reduction

The homogeneous polar decomposition is recalled in the source §2. If Σ={|ω|=1} and D_t denotes the group dilation of ratio t, then

  ∫_G ψ(x)dx = ∫_0∞ t^(Q−1)∫_Σ ψ(D_t ω) dσ(ω)dt.

Write c_B=|B(0,1)|>0, so |B(0,t)|=c_B t^Q by Haar dilation scaling and σ(Σ)=Qc_B by integrating the unit ball. Put ν=dσ/(Qc_B), a probability measure on Σ, and change variables s=c_B t^Q. Then for x=D_{(s/c_B)^(1/Q)}ω one has the exact integration formula

  dx = ds dν(ω).

We will write f(s,ω) for f in these coordinates; s(x)=s. Positive measure-zero exceptions in the polar representation do not affect integrals. The mean M_β is independent of angular coordinate and equals

  exp[β s^(−β)∫_0^s t^(β−1)∫_Σ log f(t,ω)dν(ω)dt].

Define F(t)=(∫_Σ f(t,ω)^p dν)^(1/p). Weighted right norms are then equal,

  ∫_G f^p s^b dx = ∫_0∞ F(t)^p t^b dt.

By concavity of log, equivalently geometric mean ≤ p-mean,

  ∫_Σ log f(t,ω)dν ≤ log F(t).

Thus M_β f(s) ≤ G_β F(s), where the one-dimensional weighted geometric mean is

  G_β F(s)=exp[β s^(−β)∫_0^s t^(β−1)log F(t)dt].

Integrate in s with output weight s^a, as normalized angular measure has total one. This bounds the best group constant by the one-dimensional constant. Conversely any one-dimensional positive input F has the radial representative f(s,ω)=F(s); this has equal norms and exact equality of means in the reduction. So the constants are identical, even if infinite.

The logarithms are well-defined for all nonnegative measurable inputs of finite right norm, with exp(−∞)=0. Here is a precise justification rather than assuming the positive log averages finite. Set g(t,ω)=f(t,ω)^p t^b, integrable against ds dν. On each (0,s) the log-positive part obeys

  log^+ f ≤ (log^+ g+|b| |log t|)/p,
  log^+ g ≤ log^+(g t^(1−β)) + |1−β| |log t|.

The weighted integrals of the first term in the second bound satisfy t^(β−1) log^+(g t^(1−β)) ≤ g, using log^+ z≤z for z≥0. The remaining t^(β−1)|log t| terms are integrable on (0,s) for β>0. Hence all positive parts are integrable on weighted balls. F has the same right norm and obeys the same estimate. Tonelli and Fubini separately on positive and extended negative logarithmic parts justify the angular Jensen and the radial integration even when zeros occur. This argument also covers b<−1, because the input measure remains sigma-finite on (0,∞); no local integrability of raw f^p at t=0 is required.

## 4. The exact constant and scaling necessity

The one-dimensional calibration theorem of the companion study applies without any restriction on real a,b beyond balance: its logarithmic conjugation uses only the integrability of weighted inputs and the equality (a+1)=r(b+1). In detail let y=log t and g(y)=F(e^y)^p exp[(b+1)y], so ||g||_1 exactly equals the input integral. The β-kernel mean becomes the backward exponential log convolution T_β g, with

  [G_β F(e^y)]^p
    = T_β g(y) exp[−(b+1)y+(b+1)/β].

The weighted output integral in y therefore equals exp[r(b+1)/β] ∫ (T_βg)^r exp[(a+1−r(b+1))y]dy. Under balance the extra y-factor is identically one. By the calibration theorem the sharp L¹→L^r norm of T_β is S(β,r), so taking the p-th root yields the displayed group value. Its equality profile is g(y)=exp[α+1+βy−(α+1)exp(β(r−1)y)], translated by log d and rescaled; undoing the conjugation gives exactly the stated radial f.

For completeness if balance fails, translating the same nonzero profile in y moves the output integral by the factor exp[(a+1−r(b+1))L], while leaving the input integral invariant. This profile remains integrable in the weighted output on a sufficiently bounded local window around its translated peak, independently of tail finiteness. Translate in the sign of the exponent to make this window's contribution arbitrarily large. Thus no finite constant exists, with no additional assumption on exponents. This is also obtainable by radial scaling in the original variables and recovers the known necessity.

## 5. Exact reduction for general anisotropic weights; explicit infinite families

For general measurable weights u(x)>0,v(x)>0 finite almost everywhere, assume the weighted-log integral of |log v| over each finite ball is finite, i.e.

  ∫_0^s t^(β−1)∫_Σ |log v(t,ω)| dν dt <∞ for each s>0,

and U(s)=∫_Σ u(s,ω)dν is finite and positive almost everywhere. Define

  V_β(s)=exp[β s^(−β)∫_0^s t^(β−1)∫_Σ log v(t,ω)dν dt],
  W(s)=U(s) V_β(s)^(−q/p).

These hypotheses are sufficient; no assertion of necessity for defining more general weights. For f of finite weighted input norm, let g=f v^(1/p), so input norm is ||g||_p in ds dν. The averaging operator is multiplicative with this weight factor:

  M_β f(s)=M_β g(s) V_β(s)^(−1/p).

The log integrability assumption on v and the argument from Section 3 for the unweighted g make the identity valid even with zeros and extended negative log means. By angular Jensen with P(s)=(∫ g(s,ω)^p dν)^(1/p),

  ∫_G f^p v dx = ∫ P^p ds,
  ∫_G (M_β f)^q u dx ≤ ∫ (G_β P(s))^q W(s)ds.

Conversely for any P≥0 set f(s,ω)=P(s) v(s,ω)^(−1/p). Then g=P radial, and both displays are equalities. Therefore the best constant for these arbitrary anisotropic weights equals exactly the scalar one-dimensional sharp constant from unweighted L^p(ds) to L^q(W(s)ds). This is an exact norm reduction, not merely a sufficient bound. It is consistent with, and uses the standard input-weight conjugation already present in the source Theorem 3.1 and Corollary 3.9; novelty is not claimed for the conjugation or angular Jensen independently.

In particular for any such u,v with

  W(s)=λ s^(r−1) almost everywhere, λ>0,

the exact constant equals λ^(1/q) exp[1/(pβ)] S(β,r)^(1/p), by Section 4 with b=0,a=r−1. The anisotropic family is arbitrarily large: choose any v meeting the logarithmic condition, and any positive angular profile A(s,ω) with angular mean one; put u(s,ω)=λ s^(r−1) V_β(s)^(q/p) A(s,ω). Explicit extremizers are obtained by choosing the unweighted radial equality profile P(s)^p=c s^(β−1) exp[−(α+1)(s/d)^(β(r−1))] and f=P v^(−1/p). Thus the anisotropic input/output need not themselves be radial or power weights.

## 6. References, limitations and verification

[1] M. Ruzhansky, M. F. Yimer, Levin–Cochran–Lee inequalities and best constants on homogeneous groups, Aequationes Mathematicae 99 (2025), 1603–1623. https://doi.org/10.1007/s00010-024-01143-4. https://arxiv.org/abs/2501.04433. Example 3.3 and Eq. (3.16)–(3.18), Theorem 3.5, Corollary 3.9.

[2] M. F. Yimer, L. E. Persson, T. G. Ayele, Some new multidimensional Cochran–Lee and Hardy type inequalities, Mathematical Inequalities & Applications 26 (2023), 887–903. https://doi.org/10.7153/mia-2023-26-54.

[3] Companion manuscript, *Sharp multidimensional Cochran–Lee inequalities for every balanced power pair p<q* (December 2026), Sections 2–4: one-dimensional calibration and exact sharp norm. The short calibration proof is reproduced in the Appendix for self-containment.

Example 3.3 of [1] gives bounds, not an exact p<q value. The known p=q results are credited. Arbitrary effective scalar weights W(s) lie outside the exact-value theorem; Section 5 is an exact reduction and provides explicit sharp values only when W is the stated balanced power. The mathematical argument has undergone independent internal review but not formal verification or external peer review. Conventional literature search on December 26, 2026 did not establish priority for the claimed exact p<q constant. No first-priority claim is made.

## Appendix. Sharp one-dimensional calibration

For completeness let r>1 and T_βg(x)=exp[∫_0∞βe^(−βu)log g(x−u)du] on R. Its sharp L¹→L^r norm is S(β,r) from Section 2. To verify the needed result briefly, first suppose g≥εe^(−|x|), with finite integral. Then h=T_βg is positive locally absolutely continuous, and g=h exp(h'/(βh)) almost everywhere: the derivative of the exponential-kernel average of log g is β(log g−log h). By Jensen h≤K_βg, where K_β is the linear exponential convolution. Since g is integrable, K_βg is bounded, integrable, and tends to zero at both infinities. Thus h has an attained positive maximum M=h(x0) and h∈L^r.

For z∈[0,1] let b_−(z)∈[0,1] and b_+(z)∈[1,e] solve b(1−log b)=z, using the continuous zero convention. For either branch e^v≥z+bv by a tangent line to the exponential. At z=(h/M)^(r−1) choose b_+ on x≤x0 and b_− on x≥x0; no monotonicity is assumed. Multiplying the tangent inequality by h gives

  g≥M^(1−r) h^r+(1/β)b_±((h/M)^(r−1))h'.

Integrating on both sides of x0 via primitives and using h→0 at infinity yields

  ∫g≥M^(1−r)∫h^r+(M/β)B_r,
  B_r=∫_0^1[b_+(w^(r−1))−b_−(w^(r−1))]dw.

Set α=1/(r−1), k=β(r−1). The explicit functions

  h_*(x)=exp[α+βx−αe^(kx)],
  g_*(x)=exp[α+1+βx−(α+1)e^(kx)]

satisfy T_βg_*=h_* by direct averaging of their linear and exponential logarithmic terms. Their tangent inequalities are identities since h_*^(r−1)=exp(v)(1−v) with v=h_*'/(βh_*)=1−e^(kx), selecting the positive branch to the left of zero and negative to the right. Their maxima and endpoint conditions are verified directly. Substitution t=e^(kx) gives ∫g_*=A(β,r) and H_*=∫h_*^r=A(β,r)/r. The calibration equality at M=1 shows B_r/β=(r−1)H_*.

For general h, writing L=∫h^r, minimize L M^(1−r)+(r−1)H_*M over M>0. The minimum occurs at M=(L/H_*)^(1/r) and is r H_*^(1−1/r)L^(1/r). Thus

  ||T_βg||_r ≤ r^(−1/r) A(β,r)^(1/r−1)||g||_1,

with equality for g_*. For arbitrary nonnegative integrable g use g+εe^(−|x|), then ε↓0; monotone convergence of the difference of logarithms gives pointwise convergence of geometric means (allowing zero), and Fatou gives the inequality. This proves the exact one-dimensional norm used in Section 4 without invoking any additional unproved result.
