# Exact joint reversible–irreversible reaction-front crossover for equal diffusivities

Internally audited theorem. Pure deterministic reaction–diffusion PDE result, no experiment, stochastic microscopic chemistry or device claim.

## 1. Primary model and priority

Zbigniew Koza, *Asymptotic expansion for reversible A+B↔C reaction-diffusion process*, Phys. Rev. E 66 (2002) 011103, DOI https://doi.org/10.1103/PhysRevE.66.011103, latest arXiv source https://arxiv.org/abs/cond-mat/0206152 (v1), direct https://arxiv.org/pdf/cond-mat/0206152v1. Equations (1)–(5) specify constant diffusivities, forward mass-action k, backward g, separated step reactants and zero product. Equation (6) sets diffusivity of A, a0 and k to 1 by choice of units. Section III B considers all three diffusivities equal, develops formal long-time series (11)–(13), explicit leading concentrations (25)–(28), recurrence (39), and crossover prediction (40), t* proportional to g^{-3/2}, from the first two terms. Equation (41) reports finite-order asymptotic checks at the front. Section IV explicitly pursues a unified theory of reversible and irreversible systems. The actual asymptotic leading crossover exponent and much of the formal quasistatic mechanism are prior; this candidate proves a full joint-limit local profile theorem, including every finite crossover parameter and its supercritical endpoint, without a quasistatic assumption or exchange of limits.

Prior must prominently include Gálfi–Rácz 1988, DOI 10.1103/PhysRevA.38.3151, irreversible deterministic scaling prediction, and Schenkel–Wittwer–Stubbe, Physica D 69 (1993) 135–147, DOI https://doi.org/10.1016/0167-2789(93)90185-4 (Koza's [15]), rigorous uniform asymptotic treatment for symmetric irreversible equal-diffusivity problem. The latter abstract and bibliographic source are verified but full text not inspected; no novelty asserted for the irreversible endpoint alone. Chopard–Droz–Karapiperis–Rácz, Phys Rev E 47 R40 (1993), DOI 10.1103/PhysRevE.47.R40, different immobile-product setting and crossover scale; Sinder–Pelleg PRE 61 (2000) 4935–4942 DOI 10.1103/PhysRevE.61.4935, arbitrary diffusion quasistatic equations; and Sinder–Pelleg PRE60 R6259 DOI 10.1103/PhysRevE.60.R6259 for mobile product. Sinder–Pelleg PRE62, 3340 (2000), [DOI10.1103/PhysRevE.62.3340](https://doi.org/10.1103/PhysRevE.62.3340), is Koza’s reference [29], explicitly credited by the source conclusion as agreeing with its crossover scale; this exponent is not part of our novelty. Koza's own 2003 numerical follow-up arXiv:cond-mat/0303387 also explicitly acknowledges earlier equal-diffusion formulas. Most importantly, B. M. Shipilevsky, PRE79 (2009) 021117, https://doi.org/10.1103/PhysRevE.79.021117, direct full PDF at https://electronicsandbooks.com/edt/manual/Magazine/J/Physical%20Review%20E/2009%20Volume%2079/2/PhysRevE.79.021117.pdf, §III B–C Eqs31–46, gives the same crossover parameter current∝t^-1/2 with g^-3/2 time, and the reversible sqrt(1+z²) and (1+z²)^-3/2 profiles under quasistatic assumption; paper explicitly extends these results back to the sea–sea step problem in §III C following Eq47. Thus neither supercritical shape nor exponents alone are new. Here the distinction is a rigorous all-joint-sequences actual PDE limit, including full intermediate ODE family and direct dynamical attraction proof, with quantitative equilibrium error bounds for large crossover parameter. Full Sinder–Pelleg text not accessible in this check, so even the intermediate formal quasi-static equation is not claimed new.

Direct live user repo query for arXiv source ID 0206152 returned none. Current conventional searches by title, authors, crossover, rigorous PDE and specialty exact source searches (WRS, Hexagon, AI Proof Watch, certXiv, Left to Solve etc.) yielded no matching full rigorous joint statement. Direct Project Diderot registry (325 papers) searches Koza, reversible reaction, reaction front and 0206152 all zero. Finite priority screen only; external acceptance not asserted.

## 2. Exact theorem and scaling

Use the source normalization k=D_A=D_B=D_C=a0=1; let b0=b_*>0 fixed. For each fixed g≥0, let (a_g,b_g,c_g) be the unique nonnegative bounded mild solution, smooth at positive times, of
\[
a_t-a_{xx}=-R,\quad b_t-b_{xx}=-R,\quad c_t-c_{xx}=R,\quad R=ab-gc,
\quad a(0,x)=1_{x>0},\ b(0,x)=b_*1_{x<0},\ c(0,x)=0.
\]
Reflection of x exchanges source orientation conventions; Eq5 as displayed is used. Arbitrary equal positive diffusivity and forward rate follow by source units and do not invoke unequal diffusivities.

Define heat invariants U=a+c, V=b+c:
\[
U(x,t)=F(\xi),\quad V(x,t)=b_*[1-F(\xi)],\quad
F(\xi)=\tfrac12(1+\operatorname{erf}(\xi/2)),\quad \xi=x/\sqrt t.
\]
Set d=U−V, S=U+V and w=a+b. The unique root d(x_f(t),t)=0 has \(x_f(t)=\xi_*\sqrt t\) with \(F(\xi_*)=b_* /(1+b_*)\). Put
\[
\kappa=(1+b_*)F'(\xi_*)>0,\qquad S_*=2b_* /(1+b_*).
\]
The coordinate \(x_f\) is the equality point a=b, not asserted to be the exact maximum of the finite-time net reaction rate.

**Finite crossover.** For every sequence t→∞, g=g_t≥0 with \(\gamma_t=g_t t^{2/3}\to\gamma\in[0,\infty)\), locally uniformly in y:
\[
t^{1/3}w_{g_t}(x_f(t)+t^{1/6}y,t)\to W_\gamma(y),\quad
t^{1/3}a_{g_t}\to(W_\gamma+\kappa y)/2,\quad
t^{1/3}b_{g_t}\to(W_\gamma-\kappa y)/2,
\]
\[
t^{2/3}R_{g_t}(x_f(t)+t^{1/6}y,t)\to W_\gamma''(y)/2.
\]
The same coordinates in the last two concentration limits are understood. Product c tends locally to S_*/2; its first correction follows exactly from c=(S−w)/2. Here \(W_\gamma\) is the unique smooth global solution in the class
\[
|\kappa y|\le W_\gamma(y)\le \sqrt{\kappa^2 y^2+C_\gamma^2},\quad C_\gamma<\infty,
\quad W_\gamma''=(W_\gamma^2-\kappa^2y^2)/2-\gamma S_* .
\]
For existence one can choose \(C_\gamma=C(1+\sqrt\gamma)\) with C depending only on b_*. This stationary profile is even, strictly larger than \(\sqrt{\kappa^2y^2+2\gamma S_*}\) everywhere for γ>0, and W₀(0)>0. It strictly increases with γ at every fixed y. Its net reaction profile W''/2 is nonnegative, positive at the center, and integrates to κ over the full real line.

**Supercritical endpoint.** For every joint sequence t→∞, 0<g=g_t→0, \(g_t t^{2/3}\to\infty\), set \(x=x_f(t)+\sqrt{g_t t}\,y\) and \(Q_\infty(y)=\sqrt{\kappa^2y^2+2S_*}\). Then locally uniformly in y,
\[
\frac{w_g(x,t)}{\sqrt g}\to Q_\infty,\quad
\frac{a_g(x,t)}{\sqrt g}\to(Q_\infty+\kappa y)/2,\quad
\frac{b_g(x,t)}{\sqrt g}\to(Q_\infty-\kappa y)/2,
\]
\[
t\sqrt g\,R_g(x,t)\to\frac{S_*\kappa^2}{(\kappa^2y^2+2S_*)^{3/2}}
=\tfrac12 Q_\infty''(y).
\]
The rigorous crossover is thus at \(g t^{2/3}\) order one, i.e. \(t\asymp g^{-3/2}\), measured by concentration and local reaction profiles in the equal-positive-diffusivity continuum PDE. The prior reversible algebraic tails are confirmed as local-scaling-limit tails, not global moment convergence. In particular the limiting reversible profile has infinite second moment in y, so a second-moment definition of finite-time front width is NOT asserted asymptotic to this coordinate scale. No claim of total finite-time signed reaction measure convergence or microscopic low-dimensional fluctuation exponents.

## 3. Heat invariant scalar reduction and uniform comparison barrier

Classical local bounded mild existence for polynomial reactions, invariant nonnegative cone (each reaction at a vanishing component points inward), and U,V heat bounds imply a,b,c≥0 and each bounded by max(1,b_*), giving global continuation. Equivalently the scalar equation below with interval barriers provides bounded global solution and reconstruction.

Both d,S solve heat equation, with explicit smooth profiles after positive time. Then
\[
a=(w+d)/2,\quad b=(w-d)/2,\quad c=(S-w)/2,\quad |d|\le w\le S,
\]
\[
w_t-w_{xx}=-(w^2-d^2)/2+g(S-w).
\]
In particular \(S\in[\min(1,b_*),\max(1,b_*)]\), \(|d_x|\le C_b/\sqrt t\). All constants below can depend on b_* but not on g∈[0,1] or t≥1.

Let \(A(t)=K(t^{-1/3}+\sqrt g)\), \(\bar w=\sqrt{d^2+A^2}\). Since d solves heat equation, direct differentiation gives
\[
(\partial_t-\partial_{xx})\bar w
=AA'/\bar w-A^2 d_x^2/\bar w^3
\ge -|A'|-d_x^2/A.
\]
At \(\bar w\), scalar RHS is \(-A^2/2+g(S-\bar w)\le-A^2/2+gS_{\max}\). For t≥1, \(|A'|\le(K/3)t^{-2/3}\), \(d_x^2/A\le (C_b^2/K)t^{-2/3}\), while \(A²/2\ge K²(t^{-2/3}+g)/2\). Fix K sufficiently large to dominate both errors plus \(gS_{\max}\), also ensuring \(\bar w(x,1)\ge S_{\max}\). Hence \(\bar w\) is a global supersolution over t≥1. Comparison on the full line (bounded on every such finite time strip, locally Lipschitz scalar nonlinearity) yields the single uniform estimate
\[
 |d(x,t)|\le w_g(x,t)\le\sqrt{d(x,t)^2+K^2(t^{-1/3}+\sqrt g)^2}. \tag{B}
\]
No g-dependent initial layer assumption.

## 4. Finite crossover via ancient limit and killed-heat rigidity

For a sequence t_j→∞ and g_j t_j^{2/3}→γ<∞, put \(x_j=x_f(t_j)\) and introduce time-window s and position y:
\[
Z_j(y,s)=t_j^{1/3} w_{g_j}(x_j+t_j^{1/6}y,t_j+t_j^{1/3}s),\quad
D_j=t_j^{1/3}d(x_j+t_j^{1/6}y,t_j+t_j^{1/3}s),\quad
S_j=S(x_j+t_j^{1/6}y,t_j+t_j^{1/3}s).
\]
Explicit heat profiles show locally smoothly in (y,s) that \(D_j\to\kappa y,\ S_j\to S_*\): their similarity coordinate is \(\xi_*+t_j^{-1/3}y+O(t_j^{-2/3})\) on compact windows. The time windows exhaust all real s. Exact scaled equation
\[
(Z_j)_s-(Z_j)_{yy}=-(Z_j^2-D_j^2)/2+
 (g_jt_j^{2/3})(S_j-t_j^{-1/3} Z_j).
\]
Bound (B) ensures local uniform boundedness and, on every fixed (y,s), limit bounds \(|\kappa y|\le Z\le\sqrt{\kappa^2y^2+K^2(1+\sqrt\gamma)^2}\). Standard interior parabolic regularity gives subsequential local uniform (indeed C^{2,1} on smaller compact cylinders): use local L^p parabolic estimates with bounded RHS, parabolic Sobolev embedding for p large and then Schauder because scaled coefficients are uniformly smooth and nonlinearity polynomial. Diagonal extraction provides a classical solution globally on \(\mathbb R_y\times\mathbb R_s\):
\[
Z_s-Z_{yy}=-(Z^2-\kappa^2 y^2)/2+\gamma S_* .
\]
The bounds hold for all y,s with fixed constants since compact sets arbitrary.

Liouville argument: for two such entire solutions Z₁,Z₂, their difference H is bounded on full space-time (each differs from |κy| by at most its bound constant), and
\[
H_s-H_{yy}=-(Z_1+Z_2)H/2,\quad (Z_1+Z_2)/2\ge\kappa|y|.
\]
For any past interval length T, Feynman–Kac yields
\[
|H(y,s)|\le\|H\|_\infty \mathbb E_y[\exp(-\int_0^T\kappa|B_r|\,dr)]
\]
where B has generator ∂², and coefficient can depend on time. This bound follows first on killed finite intervals, then exhaustion; exit error at most bounded H times probability of exit tending zero, since time interval finite and killing nonnegative. Define \(q=\sup_y\mathbb E_y e^{-\int_0^1\kappa|B_r|dr}<1\): for each y integral strictly positive almost surely, expectation continuous in y by coupling and dominated convergence; as |y|→∞ expectation tends 0 by same coupling. Supremum attained in compact set and strictly less than 1. Markov property gives expectation ≤q^{floor T}. Let T→∞ to get H=0.

Thus all ancient limits coincide for each γ; every time-translate of any ancient limit also satisfies bounds and equation, hence it is stationary Wγ. Reflection supplies evenness. This argument includes γ=0 and rules out nonstationary crossover-window limits. Existence from the original sequence (e.g. g_j=γt_j^-2/3), uniqueness in the class by considering stationary solutions as ancient solutions. Every subsequence has a further one with same limit; thus original full sequence converges. No quasistatic assumption used.

Since \(t^{2/3}R=(Z_j²-D_j²)/4-(g_jt^{2/3})(S_j-t_j^{-1/3}Z_j)/2\), the net rate convergence is algebraic, equals Wγ''/2. The concentrations follow via heat identities.

## 5. Profile properties and limiting mass

For γ=0, W₀≥|κy| implies W₀(0)>0: otherwise smoothness would require left derivative ≤−κ and right derivative ≥κ simultaneously. For γ>0 let \(P_\gamma=\sqrt{\kappa² y²+2\gamma S_*}\). P solves algebraic equilibrium and has \(P_\gamma''>0\). Difference h=Wγ−Pγ is bounded and solves
\[
-h''+(W_\gamma+P_\gamma)h/2=P_\gamma''.
\]
Killing ≥κ|y|; the same time-evolution Feynman–Kac representation applied to stationary h on time interval [0,T] and bounded forcing gives, on sending T→∞,
\(h(y)=\mathbb E_y\int_0^\infty e^{-\int_0^s (W_\gamma+P_\gamma)(B_r)/2\,dr}P_\gamma''(B_s)ds>0\).
All integrals finite by q bound. Therefore Wγ''>0 for γ>0, and W₀''≥0 by W₀≥|κy|, positive at 0. For γ₂>γ₁ the same bounded-difference equation with constant positive forcing \((\gamma_2-\gamma_1)S_*\) and killing ≥κ|y| proves strict ordering at every y. In the γ=0 case convexity, and in γ>0 strict convexity, together with \(W_\gamma(y)=|\kappa y|+O((1+|y|)^{-1})\) as |y|→∞ imply derivative limits ±κ. Thus ∫ Wγ''/2 = κ, as claimed about the limit profile only.

For γ→∞, above difference equation and killing ≥Pγ(0)/2 give \(0<h\le2\sup P_\gamma''/P_\gamma(0)=\kappa²/(\gamma S_*)\). Thus Wγ(0)∼√(2γ S_*), and on scale y=√γ z, Wγ/√γ tends to Q∞(z). Finite-γ crossover can also be made dimensionless by W=A Y(b y), \(A=(2\kappa²)^{1/3}, b=\kappa/A\): Y obeys \(Y''=Y²-z²-2\gamma S_*/A²\). No closed elementary formula claimed through the intermediate regime.

## 6. Supercritical regime: uniform adiabatic estimate sufficient for net rate

For 0<g≤1, algebraic equilibrium root
\[
Q(d,S)=\sqrt{g²+d²+2gS}-g,\qquad \sigma=Q+g=\sqrt{g²+d²+2gS}.
\]
Since S bounded below by s_min>0 and g≤1, \(Q\ge c_b\sqrt g,\ \sigma\ge c_b\sqrt g\); Q is bounded above globally uniformly, and \(Q\ge|d|\) from S≥|d|. Let \(L=\partial_t-\partial_{xx}\), \(E=w-Q\) using the heat profiles. Then
\[
L E=-\sigma E-E²/2+F,\qquad
F=-LQ=Q_{dd}d_x²+2Q_{dS}d_xS_x+Q_{SS}S_x².
\]
Exact net rate \(R=\sigma E/2+E²/4\) since Q is root of scalar reaction. No approximation has been made yet.

Here and below partial derivatives of Q evaluated on d,S. Uniform derivative bookkeeping: write \(Q=\sqrt g(\sqrt{g+(d/\sqrt g)^2+2S}-\sqrt g)\). On S in its fixed positive compact interval, every derivative of the bracket of positive total order through 4 is bounded uniformly in \(d/\sqrt g\in\mathbb R\), 0<g≤1. Explicit rational derivatives of square root prove this, with denominator bounded below and numerator at most matching degree at infinity. Consequently for j+l≥1, j+l≤4,
\[
|\partial_d^j\partial_S^l Q|\le C g^{(1-j)/2},\qquad
|\partial_d^j\partial_S^l(1/\sigma)|\le C g^{-(1+j)/2}
\]
(the reciprocal estimate also holds at order zero). Heat profiles satisfy uniformly \(|\partial_x^r d|+|\partial_x^r S|\le C_r t^{-r/2}\) for r=1,2,3 and \(\partial_t d=d_{xx}\), \(\partial_t d_x=d_{xxx}\) and analogues.

Thus \(F=O(g^{-1/2}t^{-1})\), and the first corrector \(E_*=F/\sigma\) obeys \(|E_*|\le C/(g t)\), \(|LE_*|\le C/(g²t²)\). Last estimate in detail: coefficients Q_{ij}/σ have derivatives of d-order r, total order ≤2, bounded by C g^{-1-r/2} (worst case i,j=d). Each spatial derivative of a coefficient costs at most g^-1/2 t^-1/2; two derivatives cost at most g^-1 t^-1. Time derivative costs at most g^-1/2 t^-1. Differentiating either heat gradient factor in E_* adds t^-1/2 per x derivative and t^-1 per time derivative. Product rule yields asserted bound because g≤1.

If \(g^{3/2}t\to\infty\), then on interval [t/2,t], \(|E_*|/\sqrt g\le 2C/(g^{3/2}t)\to0\). Set H=E−E_*. It solves
\[
LH= -[\sigma+(E+E_*)/2]H-LE_*-E_*²/2 .
\]
Coefficient \(\sigma+(E+E_*)/2=(w+Q+E_*)/2+g\ge c'_b\sqrt g\) throughout the interval for t large, by nonnegative w, lower Q and small E*. Forcing bounded by C/(g²t²) there. Uniform sup norm of H at t/2 is bounded independently (w,Q bounded and E_* small). Comparison with scalar ODE or bounded-coefficient Feynman–Kac yields
\[
\|E(\cdot,t)-E_*(\cdot,t)\|_\infty
\le C e^{-c\sqrt g\,t/2}+ C/(g^{5/2}t²).
\tag{A}
\]
In particular w−Q=O(1/(g t))+O(e^-...) = o(√g). Exponential negligible after any needed factor here: regime g^{3/2}t≫1 implies g≥t^-2/3 eventually and √g t≥t^{2/3}.

At \(x=x_f(t)+\sqrt{g t}y\), for compact y and g→0, explicit heat profiles give \(d/\sqrt g\to\kappa y,\ S\to S_*,\ \sqrt t\,d_x\to\kappa,\ \sqrt t\,S_x\) bounded. Hence Q/√g→Q∞, σ/√g→Q∞, and
\[
\sqrt g\,Q_{dd}=
 (g+2S)/(g+(d/\sqrt g)^2+2S)^{3/2}
\to 2S_* / Q_\infty^3 .
\]
Cross and S-derivative terms vanish in t√g F because \(Q_{dS}=O(1)\), \(Q_{SS}=O(\sqrt g)\). Therefore \(t\sqrt g F \to 2S_*\kappa²/Q_\infty^3\) locally uniformly. Using R=σE/2+E²/4 and E_*=F/σ, (A), and locally σ=O(√g), we have
\[
R=F/2+O(1/(g²t²))+O(\sqrt g\,e^{-c\sqrt g t/2})
\]
locally uniformly on these spatial coordinates. E² term is O(1/(g²t²)) by E bound. Multiplying by t√g, errors vanish because g^{3/2}t→∞. This proves precise net reaction limit, not merely equilibrium concentrations. All concentration limits follow similarly.

The theorem in the three joint regimes γ=0, γ finite positive, γ→∞ is now complete for local profiles. The supercritical result is rigorous confirmation of previously derived quasistatic profile; novelty is uniform joint limit and error mechanism, not first calculation of its shape.

## Review limits

No claim for unequal diffusivity, immobile product, microscopic particles, global signed reaction moments, exact finite-time maximizing point, physical measurements, or priority beyond current finite search. Two independent cold mathematical/source audits passed the global barrier, ancient uniqueness, scaling and last corrector residual/order estimates. The source explicitly credits earlier crossover exponent results; external review and priority remain provisional. No experimental validation or outside peer review is asserted.