# Endpoint-regular operator-Fenchel generators: all singular states, all dimensions

28 December 2026. Two independent cold internal mathematical/source audits passed. This is a positive subclass of Salazar's Question 12.2, not a claimed first resolution of that general question. The unrestricted answer is already negative in Zixuan He, WRS-P002782-v1 (December 3, 2026), directly checked at https://worldresearchstate.com/research/papers/WRS-P002782/v/1/. The new claim here is a sufficient endpoint condition that identifies a large positive subclass, in particular the entire singular-state binary accessible-information landscape in arbitrary finite dimension.

## 1. Exact statement

Let f be smoothly operator-Fenchel liftable in Salazar's Definition 2.2 (strictly convex C² on (0,∞), f''>0, and score coordinate ψ:J→range(f') a C² diffeomorphism with ψ operator concave and g=f*∘ψ operator convex). Assume f(0):=lim_{t↓0}f(t) and f∞:=lim_{t→∞}f(t)/t are both finite, with the continuous endpoint convention used for the classical perspective. Define f∨(t)=t f(1/t), extending f∨(0)=f∞. Assume
  f(t)-f(0)=o(sqrt(t)),  f∨(t)-f∨(0)=o(sqrt(t))  as t↓0.         (ER)
Any affine change to the generator preserves this condition.

For arbitrary finite-dimensional PSD matrices A,B, not necessarily invertible, define H(p,q)=q f(p/q) when p,q>0, H(0,q)=q f(0), H(p,0)=p f∞, H(0,0)=0. Optimize F(P)=Σ_i H(<i|A|i>,<i|B|i>) over rank-one PVMs (orthonormal bases). The corresponding full measured optimum is the supremum over all finite POVMs of Σ_j H(Tr A M_j,Tr B M_j). All statements below are valid even with common kernel, independent trace normalization and zero matrices.

**Theorem.** At every rank-one PVM either it attains the full measured optimum, or there is a phase-adjusted two-vector rotation yielding a strictly larger value for arbitrarily small angles of a fixed sign. More precisely the improving rotation has either a nonzero two-sided first derivative at zero (possibly opening a zero-probability outcome), or strictly positive second derivative at zero with every involved probability positive and their common initial ratio unchanged as a block label. Thus every projective local maximum is global over all POVMs. Every nonglobal PVM critical along all two-vector paths is exposed by a smooth second-order ascent within its original probability stratum. No global C² assumption is imposed at a boundary PVM.

This answers the positive endpoint-regular subclass of Question 12.2. The little-o hypothesis cannot be weakened to a one-sided square-root endpoint bound with a faithful opposite state by He’s prior example. The [simultaneous square-root cusp refinement](Simultaneous-SquareRoot-Sharpness.md) shows that O(√t) at both endpoints also fails uniformly over this class; this is not a necessary condition for each individual generator. In particular ordinary Hellinger is not settled by the theorem. Nor does this cover infinite-recession-slope divergences (including ordinary relative entropy), whose objectives may be infinite on the flag manifold.

## 2. Endpoint continuity and differentiability along rotations

By positive homogeneity and finite endpoint limits, H is continuous on the closed positive quadrant: on p+q=1 it is continuous including endpoints and bounded; homogeneity then implies continuity at the origin and |H(p,q)|≤C(p+q). It is convex, hence subadditive. If A or B is zero, all objective values are constant for every POVM by linearity; assume both nonzero.

At the fixed basis let p_i=<i|A|i>, q_i=<i|B|i>. Partition indices into Z=(p=q=0), L=(p=0<q), R=(q=0<p), and I=(p,q>0). For any PSD A, p_i=0 implies A|i>=0 since ||sqrt(A)|i>||²=0; analogously for B. Consequently each common null row vanishes for both matrices, and between L and R both cross entries vanish. For the rotation of i,j given by |iθ>=cosθ|i>+e^{iφ}sinθ|j>, |jθ>=cosθ|j>−e^{-iφ}sinθ|i>, diagonal derivatives are p_i'=2 Re(e^{iφ} A_ij), p_j'=-p_i', and similarly for q. Whenever p_i=0, p_i(θ)=O(θ²); likewise for q.

For an L outcome q_i(θ)>0 near zero. By (ER),
 H(p_i(θ),q_i(θ))=q_i(θ) f(0)+o(|θ|).
Indeed the ratio is O(θ²) and q_i bounded; the assertion holds also if the probability stays identically zero. At R the dual perspective gives H=p_i(θ) f∞+o(|θ|). At Z both probabilities O(θ²), so H=O(θ²). These formulas establish all first derivatives along two-vector curves, even if they cross strata. Interior derivative is
 dH = f'(t) dp + [f(t)-t f'(t)] dq.

If i∈L and j∈I, p_i'=p_j'=0, while the total derivative of the pair is
  2 Re(e^{iφ} B_ij) [ f(0)-f(t_j)+t_j f'(t_j) ].
The bracket is strictly positive: strict convexity yields f(0)>f(t)-t f'(t) for t>0 (e.g. integrate f'' on a compact subinterval of (0,t), or compare the tangent at t and the secant from t/2). Thus unless B_ij=0, an appropriate phase and positive small angle give ascent. Similarly i∈R,j∈I yields derivative
  2 Re(e^{iφ} A_ij) [f∞-f'(t_j)].
This bracket is strictly positive because f' increases strictly and f∞=lim f' by finite-slope convexity (or compare f'(2t)>f'(t) and the asymptotic slope). Thus stationarity implies A_ij=0. The other cross entry is already zero by PSD. If all such derivatives vanish, A and B are simultaneously block diagonal on the four subspaces L,R,I,Z; A_L=0, B_R=0, both vanish on Z.

## 3. Interior block: self-contained finite-dimensional proof retaining singular PSD

On I every displayed p_i,q_i positive, although the restricted A_I and B_I may themselves be singular. If I empty skip this section. Put t_i=p_i/q_i, s_i=ψ^{-1}(f'(t_i)), Γ=Σ s_i P_i on I. Let ℒ(T)=Tr A_I ψ(T)−Tr B_I g(T) on Hermitian matrices with spectra in J. It is concave by PSD weights and operator concavity/convexity, regardless of singularity. Scalar Fenchel gives F_I(P)=ℒ(Γ). For a different basis P' scalar optimization gives F_I(P')≥ℒ(UΓU*) when P'=UPU*. The two functions agree at zero along the rotating curve, and are differentiable, so their first derivatives agree there. If every two-vector rotation inside I has zero derivative, then [Γ,G]=0, where G=Dψ_Γ(A_I)−Dg_Γ(B_I) is the matrix gradient; two-vector generators span offdiagonal skew-Hermitian matrices, and commutator diagonal zero. Hence G has no entries between distinct s blocks.

Within a common ratio block t, direct scalar first/second differentiation of H gives:
  Hess H_{p,q}[(u,v),(u,v)]= f''(t)(u−t v)²/q.
First derivatives of H in the block equal the same two constants, so for any pair rotation the sum of the linear second-derivative terms vanishes (traces of the two probabilities fixed). If the compressed matrix A_I−t B_I has nonzero offdiagonal entry a_ij, choose phase aligning it. The pair curvature is exactly
  4 f''(t)|a_ij|²(1/q_i+1/q_j)>0.
It follows that either we have the claimed smooth ascent, or every equal-score block residual vanishes entrywise (diagonals already zero). In the latter case, the divided-difference Fréchet derivative formulas give G within this block as ψ'(s) A_block−g'(s) B_block=ψ'(s)(A_block−t B_block)=0, using g'(s)=t ψ'(s). Thus G=0 globally on I.

Concavity yields ℒ(T)≤ℒ(Γ)=F_I(P) on the entire open spectral domain. To compare arbitrary finite POVMs M_y on I, first assume every displayed p_y,q_y positive and set s_y=ψ^{-1}(f'(p_y/q_y)). The matrix T=Σ s_y M_y has spectrum in J (convex combination bounded between finitely many s_y in J). Operator Jensen gives
 Σ M_y ψ(s_y) ≤ ψ(T),   Σ M_y g(s_y) ≥ g(T).
Tracing with PSD A_I,B_I and using scalar Fenchel gives the POVM objective ≤ℒ(T)≤F_I(P). For a POVM with zero probabilities, replace M_y by (1−ε)M_y+ε Id/m for m outcomes. Since A_I,B_I have positive traces all probabilities now positive. The objective converges by continuity of H, completing the comparison without any assumption of faithfulness or full-domain score optimizers at the boundary. This is the operator-Jensen method of Fang–Fawzi–Fawzi and Salazar's Theorems 2.3/4.5, extended by an explicit endpoint regularization.

## 4. From reducing blocks to all POVMs on the entire space

For arbitrary finite POVM M, the block diagonal decomposition gives p_y=Σ_C Tr A_C P_C M_y P_C and the analogous q_y. By convex homogeneity of H, refining the outcome by C cannot decrease the objective, so the original objective is at most the sum of blockwise measured objectives for the POVMs (P_C M_y P_C)_y on their corresponding subspaces. On L this is always f(0) Tr B_L; on R always f∞ Tr A_R; Z contributes zero; I at most F_I(P) by §3. The sum is exactly the original fixed PVM objective, attaining the full measured optimum. This closes all cases. The proof also bounds arbitrary countable POVMs by approximation/merging (continuity plus bounded perspective), if included in a convention; no countable POVM hypothesis is needed for the source's finite outcome formulation.

## 5. Weighted Jensen–Shannon and endpoint significance

For priors a,b>0, a+b=1, the weighted Jensen–Shannon scalar generator from Salazar Eq.111 is
 f(t)=a t log t−(a t+b) log(a t+b).
Its endpoint values are f(0)=−b log b, f∞=−a log a. Expansion at zero gives f(t)-f(0)=a t log t+O(t). Its dual swaps a,b, so the same estimate holds. Both are o(sqrt(t)). Proposition 7.1 / Eq.114 supplies the OFL score ψ(s)=a log s on 0<s<1/a, g(s)=b log[b/(1−a s)]. Here ψ operator concave and g operator convex by log calculus. Thus the theorem covers every binary ensemble, both states arbitrarily singular, all prior weights and common nullspace dimensions. It strengthens Salazar's Theorem 8.2 (faithful), Corollary 8.3 (arbitrary PSD only if at the PVM all probabilities are positive), and §9 singular qubit special case, without claiming new projective sufficiency or intrinsic score-lift mechanism. In particular it rules out any spurious projective local optimum for binary information even when some outcome detects one letter exclusively.

The known negative unrestricted case by He WRS-P002782-v1 constructs an OFL generator with f(t)=c−inf_{s>0}(t/s+s+s²), normalized by c from t=1. The lower bound t/s+s≥2sqrt(t), and evaluation at s=sqrt(t) gives 2sqrt(t)+t, so f(0)=c and f(t)-f(0)=−2sqrt(t)+O(t); at large t, choosing s=t^{1/3} gives inf O(t^{2/3}), so f∞=0. That example shows why the little-o condition cannot broadly be changed to O(sqrt(t)) at a singular endpoint; the penalty is first order in |θ|, competing with linear ascent. This is credit to He, not a new counterexample. The dual endpoint of this example is order t^{1/3}, not necessarily O(sqrt(t)); hence the example only proves that *erasing the relevant endpoint condition or permitting an order-sqrt(t) cusp with no restriction at the opposite endpoint* is not universally safe. No sharp iff assertion under a simultaneous O(sqrt(t)) assumption at both endpoints is made. The opposite endpoint condition can be dropped in the our theorem when B is faithful (no R outcomes), or the analogous condition dropped when A is faithful (no L outcomes); the He example has faithful B, so precisely the one-sided little-o criterion is sharp as a uniform order in this setting.

## 6. Source and provisional priority

- Primary direct current source: Domingos S.P. Salazar, Benign Projective Landscapes for Measured Quantum Divergences, arXiv:2609.27767v1, https://arxiv.org/html/2609.27767v1. Definition 2.2 lines 247–281; Theorem 2.3 and Remark 2.4 lines 282–292; Theorem 4.1 and Eq.43 lines 369–384; Theorem 4.5 lines 455–485; weighted JS Eqs.111–116 and Theorem 8.2, Corollary 8.3 lines 930–960; exact Question 12.2 lines 1416–1421 explicitly asks nonglobal critical point ascent within or leaving zero-probability stratum. Source already resolves Keil and Thai–Dall'Arno qubit conjectures, not novelty here.
- Hamza Fawzi, Omar Fawzi, and Fang, projective measured f-divergences variational theorem, arXiv:2502.07745 (author names/order to copy exactly from source bibliography before release), Theorem 2, foundational operator Jensen.
- He WRS-P002782-v1 direct page broad general negative, December 3, credited above. He WRS-P006857-v1 December 10 already general robust Q12.3 positive and score collisions, not this singular subclass. Direct broad WRS search Salazar/projective divergence uncovered both; exact source-ID matched zero and was not sufficient. WRS search broad accessible information also returned adaptive decision work. 
- Direct live Diderot 330-paper catalog terms Salazar, measured divergence, Jensen Shannon, operator Fenchel each show no matches; earlier direct Luminary accessible information/Keil zero, targeted singular search still recommended before publication. Current repo exact GitHub code search Salazar 2609.27767 zero (search limitations apply; root should check path aliases). Primary conventional search singular OFL projective landscape returned source and irrelevant material, no precise positive extension found. Provisional distinct endpoint-regular subclass only; two independent cold reviews before release. 


Bibliographic precision: Kun Fang, Hamza Fawzi, Omar Fawzi, arXiv:2502.07745v2, IEEE Transactions on Information Theory 72(3), 1751–1760 (2026), credited for the measured-divergence variational principle. No novel generic variational mechanism claimed.


## Prescribed Rényi orders

   [All finite positive measured Rényi orders, including KL and Hellinger](Quantum-Information/Salazar-Singular-Measured-Divergence-Endpoint-Regular-Landscape-20261228/All-Finite-Renyi-Orders.md): strict improving two-vector rotation at every nonglobal projective PVM of arbitrary singular or faithful finite-dimensional density matrices; exact support compression treats difficult cusp, including extended-real infinite optima. Two cold audits; no α=0 or ∞ claim.
