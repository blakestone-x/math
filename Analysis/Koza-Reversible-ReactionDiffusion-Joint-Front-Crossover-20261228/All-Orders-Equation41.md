# Koza's Equation (41): all orders, exact singular coefficient signs and uniform PDE asymptotics

Internally audited companion to [the joint crossover theorem](README.md). This companion addresses a separate explicit formal-coefficient extrapolation; do not count as an unrelated question or claim a first crossover exponent. Pure deterministic mathematical PDE.

## 1. Primary source, priority, and normalization

Z. Koza, *Asymptotic expansion for reversible A+B↔C reaction-diffusion process*, PRE66 (2002) 011103, DOI https://doi.org/10.1103/PhysRevE.66.011103, latest https://arxiv.org/abs/cond-mat/0206152 (v1), exact https://arxiv.org/pdf/cond-mat/0206152v1. Equations11–13 posit series in t^-1; equal-diffusivity coefficient recurrence Eq39 is already explicit, using C coefficients. Section III B3 Eq41 reports finite symbolic checks for a0=b0=1 and extrapolates singular powers \(A_n(\xi_f)\propto (-1)^n g^{(1-3n)/2}\) beyond n≤5. We prove nonzero exact leading coefficients for all orders, with signs given precisely below; if the printed symbol \(\propto(-1)^n\) is intended as a positive proportionality constant for each n, its sign is opposite for every n≥1. Already n=1 shows this from the source Eq39 and A1=−C1. Because \(\propto\) can be used without sign convention, we do not assert a formal publisher erratum. The exponent assertion is true exactly for all orders. We also justify the actual series as an all-order uniform asymptotic expansion, not necessarily convergent, in the full regime \(t g^{3/2}\gg1\), and prove factorial divergence of the universal crossover-profile formal series.

Prior: original source recurrence Eq39 and leading functions fully credited; Koza 2003 follow-up arXiv:cond-mat/0303387; Sinder–Pelleg 2000 DOI 10.1103/PhysRevE.61.4935, quasistatic derivation; Shipilevsky PRE79 (2009) DOI 10.1103/PhysRevE.79.021117, §III B–C Eqs31–47, reversible shape and first correction under QSA (extends explicitly to sea–sea expansion in t*/t after Eq47). No novelty for recurrence, leading crossover scale, or existing finite coefficients. Parent manuscript also credits Schenkel–Wittwer–Stubbe rigorously for irreversible endpoint. Direct conventional exact Eq41/title/all-orders and later papers search, exact live source ID repo check and direct Diderot search Koza/0206152/reversible reaction/reaction front for parent found no matching all-order rigorous result; specialty indexed exact source check likewise none. Provisional finite search, not priority certification.

Use parent's source normalization and notation. Initial concentrations 1 and b_*>0 on opposite sides, common diffusivity D=1 and k=1. Heat invariants \(d=a-b=d(\xi)\), \(S=a+b+2c=S(\xi)\) with F, ξ_f=ξ_* and positive κ=d'(ξ_*), \(S_*>0\) as parent. Here \(\xi=x/\sqrt t\), \(S=(b_*+(1-b_*) F(\xi))\), d=(1+b_*)F−b_*, \(F=(1+\operatorname{erf}(\xi/2))/2\). Let w=a+b, exact scalar equation
\[
w_t-w_{xx}=-(w^2-d^2)/2+g(S-w),\quad |d|\le w\le S.
\]
For fixed g>0 define \(Q_g=\sqrt{g^2+d^2+2gS}-g,\ \sigma_g=Q_g+g\). Let \(q_{0,g}=Q_g\) and for n≥0 recursively
\[
q_{n+1,g}=
[n q_{n,g}+\tfrac12\xi q_{n,g}'+q_{n,g}''-\tfrac12\sum_{i=1}^n q_{i,g}q_{n+1-i,g}]/\sigma_g.
\tag{1}
\]
Then \(A_0=(Q_g+d)/2,\ B_0=(Q_g-d)/2,\ C_0=(S-Q_g)/2\) and for n≥1,
\(A_n=B_n=q_{n,g}/2,\ C_n=-q_{n,g}/2\). This is exactly Koza Eq39 rewritten in w. Indeed \(L(t^{-n}q(\xi))=t^{-n-1}(-nq-\xi q'/2-q'')\), and expansion of reaction around Q gives \(-\sigma_g (w-Q_g)-(w-Q_g)^2/2\).

## 2. Actual uniform all-order expansions

Theorem: for every integer N≥0 and fixed b_*>0, there exist C_N,L_N finite positive, independent of 0<g≤1,t, such that
\[
\sup_{x\in\mathbb R}\left|w_g(x,t)-\sum_{n=0}^N t^{-n}q_{n,g}(x/\sqrt t)\right|
\le C_N\sqrt g\,(t g^{3/2})^{-N-1},\qquad t g^{3/2}\ge L_N.
\tag{2}
\]
The corresponding a,b,c expansions are exact by the heat invariants. For arbitrary fixed g>1, the uniform-in-x remainder is \(O_{N,g}(t^{-N-1})\) as t→∞. No convergence of the infinite series inferred.

Proof: let \(e_n=(1-3n)/2\). Write \(Q_g=\sqrt g(\sqrt{g+(d/\sqrt g)^2+2S}-\sqrt g)\). As S ranges over a fixed positive compact interval, every positive-order derivative of the bracket in its d/√g and S arguments is bounded uniformly over d/√g∈R and 0<g≤1. The same boundedness holds for the reciprocal square root, also at order zero. Direct differentiation proves: denominators bounded away from zero and all resulting rational expressions bounded as |d|/√g→∞. Heat profile derivatives of all positive orders decay as polynomial times Gaussian, hence all polynomially weighted bounds finite. The chain rule gives, for r≥1 and any integer k≥0,
\[
\sup_\xi (1+|\xi|)^k |\partial_\xi^r Q_g|\le C_{r,k}g^{(1-r)/2},
\quad \sup_\xi |\partial_\xi^r(1/\sigma_g)|\le C_rg^{-(1+r)/2}\quad(r\ge0).
\]
Q_g itself only O(1) globally; this exception causes no problem because (1) for n=0 contains no q0 zeroth-order term. By induction in (1), for n≥1 all r,k≥0,
\[
\sup_\xi (1+|\xi|)^k |\partial_\xi^r q_{n,g}|\le C_{n,r,k} g^{e_n-r/2}. \tag{3}
\]
For q1 use derivative bounds above; derivative term ξq0' costs one spatial derivative and one polynomial weight, whereas q0'' costs two and dominates for g≤1. For later q_n, the same derivatives and multiplication by ξ cost at most a derivative order and polynomial weight. Product \(q_i q_{n+1-i}\) has exponent \(e_i+e_{n+1-i}=e_n-1\), same as two derivatives of q_n. Division by σ adds g^-1/2 plus extra derivative costs g^-r/2, proving induction. Polynomial weights can always be placed on a q factor or derivative of q0, with reciprocal derivatives bounded unweighted. In particular all q_n n≥1 bounded and tending zero at infinity.

Write \(W_N(x,t)=\sum_{n=0}^N t^{-n}q_{n,g}(\xi)\). Residual \(\mathcal R_N=(\partial_t-\partial_{xx})W_N+(W_N^2-d^2)/2-g(S-W_N)\). By (1) powers 0 through N cancel. First uncanceled derivative term \(t^{-N-1}[-Nq_N-\xi q_N'/2-q_N'']\), with N=0 case interpreted without q0 zeroth term; other terms are quadratic products t^{-(i+j)}q_iq_j with i,j≥1, i+j≥N+1. Using (3) gives
\[
\|\mathcal R_N(\cdot,s)\|_\infty\le C_N s^{-N-1}g^{e_N-1}
=C_N g(sg^{3/2})^{-N-1}\quad (sg^{3/2}\ge1).
\]
For quadratic term total order l≥N+1, its bound \(s^{-l}g^{1-3l/2}=g(sg^{3/2})^{-l}\) is no larger than stated. This proves the residual estimate for every N, including N=0.

Since \(Q_g\ge c\sqrt g\) uniformly by S_min>0, (3) implies W_N≥c√g/2 once sg^{3/2} is sufficiently large; uniform positiveness follows from \(\sum_{n=1}^N |s^{-n}q_n|\le C_N\sqrt g\sum_{n=1}^N(sg^{3/2})^{-n}\). Compare actual w≥0 with W_N on [t/2,t], choosing L_N enough. Difference e satisfies
\[
e_t-e_{xx}=-[(w+W_N)/2+g]e-\mathcal R_N
\]
with killing ≥c'√g and uniformly bounded initial e(t/2) by bounds on w,W_N. Maximum principle over full line yields
\[
\|e(t)\|_\infty \le C_N e^{-c'\sqrt g t/2}
 + C_N \sqrt g (t g^{3/2})^{-N-1}.
\]
The exponential is absorbed uniformly: let H=t g^{3/2}≥L_N, x=H/g≥H, then dividing the exponential term by √g H^{-N-1} multiplies it by \(g^{-1/2}H^{N+1}=x^{1/2}H^{N+1/2}\le x^{N+1}\). This is bounded against exponential e^{-cx}. Equation (2) follows. For fixed g>1, identical residual with g-dependent bounds and W_N eventually positive, killing≥g, gives ordinary uniform expansion. This establishes the actual long-time asymptotic nature of the formal recurrence, globally in x and jointly for 0<g≤1.

## 3. Exact singular limits of every coefficient

For every n≥0, set
\[
u_{n,g}(z)=g^{-e_n}q_{n,g}(\xi_*+\sqrt g z),\quad
f_0(z)=\sqrt{A+\kappa^2 z^2},\quad A=2S_*>0.
\]
Then as g→0, \(u_{n,g}\to f_n\) locally in every C^r norm on real z, where
\[
 f_{n+1}=[f_n''-\tfrac12\sum_{i=1}^n f_i f_{n+1-i}]/f_0 .
\tag{4}
\]
Proof: n=0 explicit heat profile gives d(ξ_*+√g z)/√g→κz, S→S_* with all local z derivatives (Taylor expansion including derivatives), and Q_g/√g→f0. Also σ_g/√g→f0 bounded away from zero on compact sets. In recurrence (1), after substituting scaled coefficients and dividing by expected power \(g^{e_{n+1}}\), n q_n term suppressed by g, ξq_n' term suppressed by √g (ξ_*+√g z bounded locally), while q_n'' and quadratic product exactly have common power \(g^{e_n-1}\) before dividing σ_g. Thus (4) follows by induction in all local C^r classes, because each next coefficient requires finitely more derivatives of previous ones. No exchange of the n→∞ and g→0 limits; each coefficient fixed individually.

At center n=0, \(A_0(\xi_*)\sim \sqrt{gA}/2\). For n≥1,
\[
A_n(\xi_*)=B_n(\xi_*)\sim \tfrac12 f_n(0)\,g^{(1-3n)/2},
\qquad C_n=-A_n.
\tag{5}
\]
We now prove \(f_n(0)\ne0\) for every n≥1, indeed sign exactly (-1)^{n−1}.

## 4. Alternating signs and factorial divergence

All f_n even analytic near zero, by (4) with chosen analytic positive branch f0. Put \(h_n(x)=(-1)^{n-1}f_n(ix)\) for n≥1, on small complex neighborhood of 0. Then by direct differentiation \(h_1=f_1(ix)=\kappa² A/(A-\kappa²x²)^2\). For n≥1, differentiation with z=ix gives \((f_n''(ix))=-(-1)^{n-1}h_n''(x)\), and product sign for f_i(ix)f_{n+1-i}(ix) is (-1)^{n-1}. Thus exact recurrence
\[
h_{n+1}(x)=[h_n''(x)+\tfrac12\sum_{i=1}^n h_i(x)h_{n+1-i}(x)]/\sqrt{A-\kappa^2x^2}.
\tag{6}
\]
h1 has strictly positive coefficients at every even power (other coefficients zero). The reciprocal square-root series also has positive coefficients at all even powers; differentiation twice and multiplication preserve this cone. Induction shows all h_n have positive Taylor coefficients at every even power and h_n(0)>0. This yields exact sign in (5). In symmetric source b_*=1, ξ_f=0, κ=1/√π and S_*=1, A=2. Direct exact first coefficient is
\[
A_1(0)=\frac{\kappa^2}{2(g^2+2g)}\sim\frac1{4\pi g}>0
\]
since d=0, d''=0, S=1, Q_g''=κ²/σ_g and recurrence divides σ_g again. Thus n0 positive, n1 positive, n≥1 alternating thereafter. Source sign convention Eq41 is clarified, and its proposed all-n singular exponent proved with exact constants for arbitrary fixed positive b_*, not merely symmetric case.

Moreover coefficientwise \(h_{n+1}\succeq A^{-1/2}h_n''\). Iterating yields
\[
|f_n(0)|=h_n(0)\ge A^{-(n-1)/2}h_1^{(2n-2)}(0)
=n(2n-2)!\,\frac{\kappa^{2n}}{A^{(3n-1)/2}},\qquad n\ge1 .
\]
Indeed h1=κ²/A (1−κ²x²/A)^−2 has coefficient n κ^{2n}/A^n at power 2n−2. Hence the universal formal series \(\sum_{n\ge0}\varepsilon^n f_n(0)\) has radius zero, factorial divergence for any nonzero ε. This does NOT by itself establish divergence of the unscaled fixed-g source series for every fixed g; estimates are ordered fixed-n singular limits. It explains why the correct statement about t≫t* is asymptotic truncation, not series convergence.

## 5. The actual universal stationary crossover profile has this asymptotic series

Parent proof constructs Wγ for every finite γ≥0. For γ>0 let \(\Psi_\varepsilon(z)=\gamma^{-1/2}W_\gamma(\sqrt\gamma z)\), \(\varepsilon=\gamma^{-3/2}\). It obeys
\[
-\varepsilon\Psi_\varepsilon''+(\Psi_\varepsilon^2-f_0^2)/2=0,\qquad
\Psi_\varepsilon\ge f_0,\quad \Psi_\varepsilon-f_0\text{ bounded on }\mathbb R,
\]
by parent profile properties (indeed O(ε) bound). Recurrence (4) exactly cancels powers of ε in this scaled ODE. For fixed N write \(P_N=f_0+\sum_{n=1}^N\varepsilon^n f_n\). f_n n≥1, and all derivatives, are bounded on real line: f0'' and all higher derivatives bounded, and (4) uses only two derivatives, bounded products and reciprocal f0, whose derivatives are bounded; induction proves. Thus residual is uniformly O_N(ε^{N+1}) on entire line. For ε small, \(P_N\ge(\min f_0)/2\), and \(\Psi_\varepsilon-P_N\) bounded solves
\[
-\varepsilon(\Psi_\varepsilon-P_N)''+
(\Psi_\varepsilon+P_N)(\Psi_\varepsilon-P_N)/2=-\operatorname{Res}(P_N).
\]
Coefficient bounded below by positive constant. Global bounded comparison gives sup norm O_N(ε^{N+1}); can justify by stationary Feynman–Kac with generator ε∂² and sending past duration to infinity, or cutoff on finite intervals using decaying boundary barrier. Thus the entire universal profile has rigorous asymptotic expansion to every order uniformly in z as γ→∞, with the factorial-divergent center formal series just proved. This does not claim Borel summation, exact remainder at optimally chosen N, or graph/hardware interpretation.

Two independent cold mathematical/source audits passed the exact source sign and definition, uniform weighted derivative induction, stable remainder and analytic coefficient positivity. External review and priority remain provisional.