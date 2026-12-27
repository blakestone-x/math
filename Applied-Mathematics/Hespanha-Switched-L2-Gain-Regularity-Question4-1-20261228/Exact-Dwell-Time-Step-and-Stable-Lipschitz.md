# Exact discontinuous dwell-time gain and local Lipschitz regularity on uniformly stable regions

Independently internally audited mathematical theorem. Source J. P. Hespanha, *L2-induced gains of switched linear systems*, Problem4.1 in Blondel–Megretski, Unsolved Problems in Mathematical Systems and Control Theory (2004), printed pp131–133, https://dcn.nat.fau.eu/wp-content/uploads/UnsolvedProblems_-BlondelMegretski_2004.pdf physical pp147–149. All mode A_p Hurwitz, finite modes allowed, inputs zero initial condition, piecewise constant signal consecutive discontinuities separated by ≥τ_D. Explicitly g:[0,∞)→[0,∞] and Q3 asks convex, smooth, even continuous. Prior Y. Chitour, P. Mason, M. Sigalotti, A characterization of switched linear control systems with finite L2-gain, IEEE TAC62,1825–1837 (2017), DOI10.1109/TAC.2016.2593678, https://liberzon.csl.illinois.edu/teaching/gains-of-switched-systems.pdf and arXiv1509.03818, Proposition32 proves right-continuity on extended domain; Theorem25 gives finite-gain/stability under uniform observability; Example31 already shows this correspondence can fail without uniform observability, with silent or partly observed modes; §V explicitly leaves continuity and general critical-time characterization open. No novelty claim for their prior observation or for uniform stability criteria. Targeted current exact title/author + left-continuity/discontinuity/dwell-time gain searches and indexed specialist sites gave no exact two-dimensional gain-step example; current repo exact source query empty. Priority provisional. This resolves negative **literal extended-real continuity** question in general. It does not disprove continuity interior of the finite-gain region (our finite branch constant), nor theorem with uniform mode observability. A separate finite-valued nonconvexity companion is independent.

## 1. Three-mode exact gain step

Fix real a>0, b>2a. In dimension n=m=p=2 choose three modes with no direct feedthrough:
 A1=−aI+b E12, A2=A1^T=−aI+bE21, B1=B2=C1=C2=0;
 A3=−I, B3=C3=I.
All A_i Hurwitz (eigenvalues −a,−a for silent, −1,−1 active). Modes1,2 silent (input ignored, output identically0); mode3 active. The entire switched system is minimal-dimensional: constant mode3 transfer (s+1)^−1 I_2 has rank2 for every s and McMillan degree2 (residue rank2), so no state dimension<2 with same input/output map for that constant signal. Also mode3 itself provides full reachability/observability. Uniform per-mode observability fails as allowed.

Let τ_c>0 be unique positive solution
 arsinh(bτ_c/2)=a τ_c.
Indeed f(t)=arsinh(bt/2)−at has f(0)=0, f'(0)=b/2−a>0; strictly concave for t>0 and tends−∞, hence exactly one positive crossing, positive before and negative after. For any desired positive boundary τ_c choose a>0 and b=2 sinh(aτ_c)/τ_c>2a; e.g. rational a=1,b=4 yields an exact implicit fixed τ_c. The theorem:
  g(τ)=∞ for 0≤τ<τ_c,
  g(τ)=1 for every τ≥τ_c, including equality.
This is a discontinuity as map into [0,∞] in its extended topology (and no vertical asymptotic divergence from the finite side). It obeys prior right-continuity.

### Silent flow norm and transition

For t≥0
 M(t)=e^{A1 t}=e^{-at}[[1,bt],[0,1]], e^{A2 t}=M(t)^T.
Direct largest singular value of [[1,x],[0,1]] for x≥0 is (sqrt(x²+4)+x)/2=exp(arsinh(x/2)); square the expression or use eigenvalues of M^TM. Hence ||M(t)||_2=exp(f(t)), at most1 for t≥τ_c and larger than1 for 0<t<τ_c. For any full silent dwell interval at τ≥τ_c this is a Euclidean contraction. A silent partial interval might amplify, but cannot occur between two active times as partial: all intervening silent intervals complete. This distinction handles zero initial state and terminal truncation conventions.

### Upper bound at τ≥τ_c

For any admissible piecewise constant switching signal let A be time set of mode3, and define active clock h(t)=Leb(A∩[0,t]). For almost every s≤t with s,t in A, transition Φ(t,s) factors active scalar exponentials whose total duration is h(t)−h(s), interleaved with complete silent dwell intervals. Each intervening silent factor contraction, hence
 ||Φ(t,s)||≤exp[−(h(t)−h(s))].
If active times in same interval this equality trivial. If initial interval is silent of length<τ (source may only bound consecutive discontinuities), it precedes all relevant input and initial state zero; if final interval is silent, no measured output there. Partial active intervals at start/end simply governed by scalar exponential, no lower duration needed. Merging adjacent equal modes or zero-measure switch endpoints does not affect estimates.

Input/output occur only on A, so variation of constants for x(0)=0 and t∈A gives
 |y(t)|≤∫_{s∈A,s≤t}exp[−(h(t)−h(s))]|u(s)|ds.
Map active times to cumulative active time via translation of consecutive active intervals; it preserves Lebesgue measure, identifies A with [0,H) up to endpoints, H=h(∞) possibly 0 or finite. Therefore if f(v)=|u(s(v))| for active v, extended by0 to whole real line,
 |y(s(v))|≤∫_0^v e^{−(v−w)}f(w)dw.
Young's L2 convolution bound by kernel e^{-r}1_{r≥0} of L1 norm1 gives ||y||₂ over full physical time ≤||u 1_A||₂≤||u||₂. This holds all infinite signals by pointwise integral estimate; no hidden observability assumption. Lower bound1 from constant mode3, standard transfer H∞ norm1 or take constant unit-vector input on [0,T] and let T→∞. Thus exact g=1.

### Lower bound at τ<τ_c

Choose any duration d∈(0,τ_c) with d≥τ (if τ=0 any). Then ||M(d)||>1 and product e^{A2 d}e^{A1 d}=M(d)^TM(d) symmetric positive definite with largest eigenvalue λ=||M(d)||²>1 and unit real eigenvector v. Start with mode3 for fixed T≥max(1,τ), input u(t)=v/(1−e^{−T}) on that interval, zero later. Then x(T)=v, input norm sqrt(T)/(1−e^{−T}) finite fixed independent future. Alternate silent modes1,2 each duration d for n pairs, producing x=λ^n v. Then switch to mode3 forever, input still zero; output e^{−t}λ^n v on final active elapsed t, L² norm λ^n/√2. Every signal valid (including any convention requiring initial complete dwell interval), so gain arbitrarily large. No approximation, unstable product explicit.

Uniform internal exponential stability holds for each τ>τ_c because strict concavity f(t)/t decreasing gives full silent factor norm ≤e^{-ηt} for η=−f(τ)/τ>0, active mode norm e^{-t}, and at most two partial silent endpoint factors bounded after multiplying e^{η t} for t in [0,τ] (or deeper intervals ≥τ use same exponential bound). At equality alternating silent maps preserve v, hence not asymptotically stable even though finite I/O gain; related prior nonobservability obstruction in CMS Example31 credited.

## 2. Positive local Lipschitz regularity under uniform exponential stability

General finite modes A_i,B_i,C_i,D_i arbitrary fixed bounded matrices, τ0>0. Suppose homogeneous switched dynamics at minimum dwell τ0 is uniformly exponentially stable, i.e.
 ||Φ_σ(t,s)||≤M exp[−λ(t−s)] for every σ∈Σ_{τ0}, t≥s≥0, M,λ>0 independent of σ. Then g(τ) is finite and **locally Lipschitz at τ0**, in fact Lipschitz on some neighborhood. This is a straightforward time scaling and uniform input-state perturbation estimate, not claiming the general finite-region regularity without stability.

Let α=τ/τ0>0. For a signal σ∈Στ define scaled signal σ̃(s)=σ(αs), then σ̃∈Στ0, bijective under inverse scaling. With ũ(s)=√α u(αs), x̃(s)=√α x(αs), ỹ(s)=√α y(αs), the transformed equation is
 x̃'=α A_{σ̃} x̃+α B_{σ̃}ũ,
 ỹ=C_{σ̃}x̃+D_{σ̃}ũ.
Input/output L² norms preserved. This remains exact whether first dwell duration constrained or not as both conventions scale. Therefore g(τ;A,B,C,D)=g(τ0;αA,αB,C,D).

For each σ̃ let G be causal inhomogeneous solver for baseline A, x'=A_σ x+f, x0=0. Uniform bound on L² state norm ||G f||≤K||f||, K=M/λ from convolution. Also valid on finite horizons with same bound by zero extension. Put A_max=max||A_i||, B_max=max||B_i||, C_max analogous. For α near1,
 x_α=G[(α−1)A_σ x_α+α B_σ u].
Choose neighborhood |α−1| K A_max≤1/2 and 0<α≤2. On finite horizons inequality yields ||x_α||₂≤2K α B_max||u||₂, uniform; horizon→∞ gives global bound even without assuming a priori xα∈L². For two nearby α,β, xα−xβ=G[(α−1)A_σ(xα−xβ)+(α−β)(A_σ xβ+B_σu)], so 
 ||xα−xβ||₂≤2K |α−β| (A_max·4K B_max+B_max)||u||₂.
Thus ||yα−yβ||₂ bounded by same times C_max (direct feedthrough cancels), uniform in switching and input. Reverse triangle for operator norms and sup over common Στ0 gives difference of gains bounded by constant|α−β|=constant|τ−τ'|/τ0. If A_max=0 use any neighborhood; exponential stability actually forces nonzero unless trivial dimension. Uniform bound on state transitions for all t≥s is explicit assumption, not inferred from finite L² gain alone.

Known CMS right continuity covers τ0=0 (this proof makes no Lipschitz claim there). At positive τ0 where CMS uniform observability/stability equivalence applies and yields uniform exponential stability of minimal homogeneous realization, this supplies local Lipschitz wherever finite under that criterion; no theorem beyond verified stability hypotheses. The three-mode step example fails stability at τ_c and uniform observability, so no contradiction.

## Scope

Exact step resolves literal Problem4.1 Q3 continuity negatively on extended domain, even all matrices Hurwitz and overall minimal system. It does not alone show finite-to-finite jump or decide continuity on finite-gain interior. Uniformly stable positive dwell regions locally Lipschitz by general proof. Source prior Example31 already establishes silent-mode hidden instability/finite I/O separation, but not this exact gain step. No practical device or control hardware claims, no external edits.