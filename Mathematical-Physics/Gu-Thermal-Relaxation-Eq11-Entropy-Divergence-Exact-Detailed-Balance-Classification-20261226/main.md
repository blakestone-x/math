# The nonadiabatic entropy divergence bound characterizes detailed balance

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `e9d76020dbd5c369b2947a90aad425741457e490bca98f287e5df84375d2a8de`. No external review or settled priority.

Independent internal mathematical reviews passed; no priority or external peer review claim.

Jie Gu, *Speed limit, dissipation bound, and dissipation-time trade-off in thermal relaxation processes*, Phys Rev E108:L052103 (2023), DOI10.1103/PhysRevE.108.L052103, arXiv:2304.08752v2, Eq(11) p3 conjectures that nonadiabatic entropy production Σ_na from p to q over time t is at least D(p||q). Explicitly detailed balance not assumed (p2 lines123–129); Eq(7) defines Σ_na=D(p||π)−D(q||π) for stationary distribution π, Eq(5) finite time-independent transition-rate matrix. Fig1(a) suggests even stronger Eq(11) with Σ_na(t/2) instead of Σ_na(t). We give the exact generator classification: universal Eq(11) holds for all strictly positive p and all t>0 iff detailed balance. Every nonreversible finite irreducible chain therefore violates the conjecture at some time and for arbitrarily small perturbations of its stationary law. Indeed counterexample times can be arbitrarily late. We give an exact positive-rate 3-state counterexample, no numerical error. Reversible sufficiency (including stronger half-time statement) is classical; novelty sought only for converse/full classification. The independent Eq(13) pseudo-coarse-graining conjecture was already refuted by TrueTuring and is not claimed here.

## 1. Conventions and theorem

Let W be finite column generator: W_ij≥0 for i≠j, sum_i W_ij=0. Assume irreducible, unique π_i>0, Wπ=0. Evolution q=e^{tW}p. Set Π=diag π and L=Π^-1 WΠ, acting on density relative to π. L1=0, π^T L=0. T_t=e^{tL} is row-stochastic, positive and preserves π. Real Hilbert inner product ⟨f,g⟩=Σπ_i f_i g_i. For p=Π f, density f>0, ⟨1,f⟩=1. Then q=Π T_t f, and
    D(p||π) = ⟨f,log f⟩,
    D(p||q) = ⟨f,log f−log T_t f⟩.
The gap in conjecture is exactly
    G_t(f)=Σ_na−D(p||q)
          =⟨f−T_t f, log(T_t f)⟩.                  (1)
We prove equivalence:
(a) W satisfies detailed balance W_ij π_j=W_ji π_i.
(b) for all p>0,t>0, Σ_na(t/2)≥D(p||q_t).
(c) for all p>0,t>0, G_t(f)≥0.
(d) for all t>0, all real x orthogonal to 1, ⟨x,T_t x⟩≥0.
Moreover (c) for just all p in any neighborhood of π and arbitrarily all sufficiently large t already implies (a). Here "all sufficiently large t" means a common time threshold for all p, or weaker: for each t in that tail the inequality holds in some possibly shrinking neighborhood. We do not claim each individual nonreversible chain violates at every sufficiently large time.

## 2. Classical reversible sufficiency and universal time-reversed repair

For any row-stochastic K preserving π, its L²(π) adjoint K* is row-stochastic (reverse kernel) and preserves π. Concavity of log applied to positive Kf yields log(K*K f)≥K* log(Kf) pointwise. Multiply by f and integrate:
    ⟨f,log(K*Kf)⟩≥⟨Kf,log(Kf)⟩.
Consequently
    D(Πf || Π K*Kf)≤D(Πf||π)−D(ΠKf||π).          (2)
For K=T_(t/2) reversible selfadjoint, K*K=T_t, proving (a)⇒(b). Entropy monotonicity from Jensen for x log x and π stationarity proves (b)⇒(c). For arbitrary generator, (2) is a corrected universal half-time divergence inequality with endpoint given by forward half-time then stationary adjoint half-time evolution, not forward full-time. This is the classical data-processing/recovery form, not new. It explains exactly why dropping detailed balance in the forward endpoint is problematic.

## 3. Necessary near-stationary quadratic condition

Fix t and real x with ⟨1,x⟩=0. For small real ε set f=1+εx>0, T_tf=1+εT_tx. Finite dimension Taylor expansion in (1) gives
    G_t(1+εx)
      = ε² [⟨x,T_tx⟩−||T_tx||²] + O_(t,x)(|ε|³).    (3)
Thus if (c) holds near π it forces ⟨x,T_tx⟩≥||T_tx||²≥0. In fact if the latter scalar is negative, any sufficiently small nonzero ε gives strict violation by (3). This uses exactly nonadiabatic entropy, not total entropy; total entropy including housekeeping need not have same behavior.

## 4. Linear algebra lemma: all-time quadratic positivity forces selfadjointness

Let A be any finite-dimensional real linear operator on a real inner-product space E. If ⟨x,e^{tA}x⟩≥0 for every x in E and all t sufficiently large, then A is selfadjoint. Conversely for selfadjoint A the exponential is positive definite all real t. Proof of necessity in three exhaustive cases:

(i) A has nonreal eigenvalue a+ib, b≠0. Let real and imaginary parts of its complex eigenvector span real invariant plane E_0 (independent because eigenvalue nonreal). On this plane A=aI+bJ with J²=−I, so e^{tA}=e^{at}(cos(bt)I+sin(bt)J). At positive times t=(2m+1)π/|b|, e^{tA}=−e^{at}I on E_0. Any nonzero real x there violates, at arbitrarily large times.

(ii) A has only real spectrum but is not diagonalizable. There exists real Jordan chain u,v with Au=a u, Av=a v+u, u≠0, u,v independent. On their plane e^{tA}=e^{at}(I+tN), Nu=0,Nv=u. Since N≠0 nilpotent, choose fixed x=v−C u with C>⟨v,u⟩/||u||²; then ⟨x,Nx⟩=⟨v−Cu,u⟩<0. Thus ⟨x,e^{tA}x⟩=e^{at}(||x||²+t⟨x,Nx⟩)<0 for all large t.

(iii) A real diagonalizable with real spectrum. If different eigenspaces are not mutually orthogonal, take unit eigenvectors u,v with eigenvalues a≠b and inner product c≠0. On x=αu+βv the quadratic divided by no scale is
    α² e^{at}+β² e^{bt}+αβ c(e^{at}+e^{bt}).
This symmetric binary form has determinant e^{(a+b)t}−c²(e^{at}+e^{bt})²/4. Divide by e^{(a+b)t}; result 1−c² cosh²((a−b)t/2) tends −∞. For all sufficiently large t choose α,β (may depend t) giving negative form. If instead every different eigenvalue eigenspace is orthogonal, they form an orthogonal decomposition of E, on each A real scalar, so A selfadjoint. Every failure of selfadjointness is covered, proving lemma.

Apply lemma to invariant E={x:⟨1,x⟩=0} and A=L|E. Since L1=0 and π^T L=0, ⟨1⟩ and E are an orthogonal invariant direct sum and L acts zero on constants. Thus selfadjointness on E implies selfadjointness on entire space. L selfadjoint iff π_i L_ij=π_j L_ji iff W_ijπ_j=W_jiπ_i. Hence (d)⇒(a), also if positivity assumed only for tail t. The case splits produce arbitrarily late counterexample times, each admitting arbitrarily small positive probability perturbations by (3). This proves exact classification.

## 5. Explicit all-positive-rate three-state counterexample

Take cycle indices modulo3. W_{j+1,j}=2, W_{j−1,j}=1, W_jj=−3. Every offdiagonal rate positive; π uniform. On mean-zero plane W has eigenvalues −9/2±i√3/2 (Fourier eigenvalues of circulant: −3+2ω+ω²). At t*=2π/√3, T_t* acts on mean-zero plane as −aI, a=exp(−9π/√3)∈(0,1). Choose x=(1,−1,0), f=(1+ε,1−ε,1), 0<ε<1. Then q density=(1−aε,1+aε,1). Exactly from (1)
    G_t*(f)=(1+a)ε/3 · log((1−aε)/(1+aε))<0.
No tolerance, no limiting rate or impossible transition. Every initial perturbation of this form, not merely sufficiently small, strictly violates Eq(11) and a fortiori stronger half-time claim because Σ_na(t/2)≤Σ_na(t). Scaling both rates by C>0 changes violation time to t*/C (all dimensionless dynamics unchanged), so can put violation in any prescribed positive time interval if rates unrestricted. Source numerical experiment uses uniformly random rates [0,1] and t∈[0,1]; this restricted ensemble need not see a large phase reversal. Their theorem conjecture has no such rate/time product restriction. We do not allege an error in the code itself.

## 6. Prior and limits

Primary exact arXiv2304.08752v2 p2–3 directly checked Eq(5),(7),(11), absence detailed balance; source Eq(4) for detailed balance credited to its Ref45 (positive sufficiency prior), source Refs57–58 concern excess entropy, distinct from nonadiabatic. Eq(2) above follows from elementary Jensen/time reversal, not novelty. Modern Gu et al arXiv2605.03757 *Information-Geometric Signatures of Nonconservative Driving* directly inspected Eq(10) near-stationarity Fisher acceleration gap and Eq(11) steady-state entropy-production lower bound; distinct curvature signature, does not state this all-time KL forward endpoint equivalence. TrueTuring https://www.trureturing.org/research/gu-2023-pseudo-coarse-grained-tradeoff/ explicitly refutes source Eq(13), credit and no duplicate claim. Direct exact repo ID search empty; conventional Eq(11)/KL divergence/author and indexed aiXiv/TrueTuring/WRS search located no exact classification, but specialist priority incomplete. No quantum, continuous-space, time-dependent generator, total entropy, or universal Eq(13) novelty claimed. No external edits/contact.