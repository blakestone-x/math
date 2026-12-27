# Exact critical cluster law for Douglas–Rachford with regularly varying concave means

Internally independently audited mathematical result. This broadens the previous power-mean theorem to all specified regularly varying concave perspectives and, strikingly, constructs a fixed finite duality-gap convex problem whose split shadow objective has the entire closed primal–dual interval as its cluster set, despite vanishing shadow separation. No new named-count or first refutation claim.

## 1. Source and prior

Ryu–Liu–Yin, Computational Optimization and Applications 74(3) (2019) 747–778, DOI 10.1007/s10589-019-00130-9, arXiv1801.06618v3 direct https://arxiv.org/html/1801.06618v3 §2.2 Eq.(2) ordered iteration and §6 conjectured strict liminf below primal under positive gap; their numerical symmetric exp(−sqrt(xy)) example has intermediate limit and they report unexplained step thresholds elsewhere. He, *Positive finite duality gap with Douglas–Rachford shadow objective converging to the primal value*, WRS-P001707-v1 (December 3, 2026) direct full text https://worldresearchstate.com/research/papers/WRS-P001707/v/1/, already refutes literal conjecture for one asymmetric weighted geometric mean exp(−x^(1/3)y^(2/3)) with horizontal constraint and specified half-quadrant starts. This is EXACTLY one instance of the prior-aware preceding power companion (after swapping coordinates), and earlier first counterexample credit belongs to He. His theorem/proof concerns that fixed pair, no regular variation or oscillatory profile. The previous 15,228-byte companion derives exact all-power/all-convex-profile phase and original symmetric LambertW limit, fully crediting He. Here the contribution is a strictly broader concave-mean theorem including critical slow variation and exact entire-interval nonconvergence.

Related classical prior: firmly nonexpansive DRS and vanishing consecutive increments when zero is in closure of displacement range are well-known (Ryu et al §2.2; more general Bauschke et al range/displacement literature, e.g. https://www.sciencedirect.com/science/article/pii/S0167637721000043). We give a short elementary proof of the only residual fact needed. Regular variation and monotone density asymptotics classical; derivative ratio and sampling proof supplied directly. Exact searches for DRS shadow objective oscillation with positive duality gap, regularly varying geometric/perspective means, recent arXiv and earlier source-specific priority found He and general displacement/weak-convergence literature, not this interval theorem. No exhaustive priority assertion. No public edits.

## 2. The exact family and theorem

Let m:[0,∞)→[0,∞) be a finite continuous concave function, with m(0)=0, m(t)>0 and m'(t)>0 for t>0, C¹ on (0,∞), $m(t)/t\to0$ as t→∞, and regularly varying at zero with some index α∈(0,1):
$$m(dt)/m(t)\to d^\alpha\qquad(t\downarrow0)\quad\text{for every }d>0.$$
Let the nonnegative homogeneous concave perspective be $M(x,y)=y m(x/y)$ for x,y>0, extended to zero on either axis. Let h:[0,∞)→R be finite lower semicontinuous convex nonincreasing and nonconstant. Define CPC functions on R²
$$f(x,y)=h(M(x,y))\quad(x,y\ge0),\quad f=+\infty\text{ otherwise},\quad g=\delta_{\{x=0\}}.$$
For fixed γ>0, start z₀ arbitrary finite. Use ordered DRS of source as in previous companion:
$$u_k=\operatorname{prox}_{\gamma f}(z_k),\quad v_k=\operatorname{prox}_{\gamma g}(2u_k-z_k),\quad z_{k+1}=z_k+v_k-u_k.$$
Both primal and Fenchel dual values are as before: $p^*=h(0)>d^*=\inf h$, primal attained, dual attained if finite. All starts and γ have $\|z_k\|\to\infty$, $\|u_k-v_k\|\to0$, both shadows' distances to feasible half-line tending to0.

Define the continuous monotone extended scalar function
$$H(\eta)=h\!\left(\arg\min_{r\ge0}[h(r)+\eta r^2]\right),\quad0<\eta<\infty,\qquad H(0)=\inf h,\quad H(\infty)=h(0).$$
Then:

* α<1/2: split objective →d*.
* α>1/2: split objective →p* (He's earlier counterexample is one particular power profile).
* α=1/2: set $\ell(t)=m(t)/\sqrt t$, slowly varying at0. The entire extended-real cluster set of split objectives is exactly the closed interval
$$[H((\limsup_{t\downarrow0}\ell(t))^{-2}/\gamma),\ H((\liminf_{t\downarrow0}\ell(t))^{-2}/\gamma)]$$
with the usual extended conventions $0^{-2}=+\infty$, $\infty^{-2}=0$. In particular finite positive limit ℓ gives H(1/(γℓ²)), ℓ→∞ gives d*, ℓ→0 gives p*, and when liminf ℓ=0 and limsup ℓ=∞ the entire interval [d*,p*] is attained as subsequential objective limits. If d*=−∞ use extended real intervals.

The theorem gives cluster sets for the fixed problem and every start/step, not joint finite-time tuning or claim that all CPC objectives behave this way.

## 3. Convexity, endpoints and duality

Concavity of the perspective $y m(x/y)$ on positive quadrant follows by writing the ratio of a convex combination as the convex combination of ratios with weights proportional to y. It extends continuously to both axes because m(0)=0 and m(t)/t→0 at∞. At origin, the bound $M(x,y)\le m(1)\max(x,y)$ follows from monotonicity for t≤1 and concavity (m(t)/t nonincreasing) for t≥1. Thus the zero extension is concave/continuous on closed quadrant, and h∘M is convex/continuous there. As h finite convex lsc on half-line, its right continuity at0 and interior continuity hold. Extension +∞ off quadrant closed proper convex; g likewise. All prox exist uniquely by strong quadratic plus affine lower bound.

The primal feasible half-line has M=0, objective h(0). For dual, $g^*(-\nu)=0$ iff ν_y=0. At ν=(a,0),a≤0, one has $f^*(\nu)=-\inf h$: upper follows ax≤0, lower by fixing any r>0 and choosing t↓0, y=r/m(t), x=rt/m(t)→0, so M=r. Here m(t)/t→∞ from regular variation with α<1 (also follows from derivative argument below). At a>0 take y=0,x→∞ giving +∞. Thus claimed dual value and attainment, exactly as power case. Nonconstant h ⇒ inf h<h(0).

## 4. Elementary regular variation and vanishing displacement

We will use two derivative properties, with elementary derivation. For d>1 concavity gives
$$\frac{m(dt)-m(t)}{(d-1)t}\le m'(t)\le \frac{m(t)-m(t/d)}{(1-1/d)t}.$$
Divide by m(t)/t and take liminf/sup as t↓0, then d↓1; regular variation gives $tm'(t)/m(t)\to\alpha$. In particular m'(t) is regularly varying at0 with exponent α−1, and $m(t)/t\to\infty$, m'(t)→∞. For example the last divergence can be seen by integrating the derivative of log(m(t)/t) with respect to log t, which tends to α−1<0. Also $m(t)-tm'(t)>0$ for every positive t: concavity makes it nonnegative, and equality would force m linear on [0,t], contradicting α<1. 

Write f shadow (x,y), current z=(a,b), next z'=(a−x,y), and let r=M(x,y), t=x/y whenever interior. At any interior point, for c∈−∂h(r), the subgradient of f there contains
$$-c\,[m'(t),m(t)-tm'(t)].$$
In fact these vectors form the entire subdifferential, by directional-derivative chain rule for smooth M and finite convex h, as in the preceding companion. For fixed r₀>0 choose finite c₀∈−∂h(r₀) (exists at all positive r₀). Take t↓0, x=r₀t/m(t), y=r₀/m(t), and choose
$$z=(x-\gamma c_0m'(t),\ y-\gamma c_0[m(t)-tm'(t)]).$$
Then (x,y)=prox_{γ f}(z) exactly via optimality. DRS displacement z'−z=(-x,γc₀[m(t)−tm'(t)]) tends to0 since x→0 and 0≤m−tm'≤m→0. Therefore inf over z of displacement norm is zero.

For completeness prove actual consecutive increments vanish from this property. DRS T equals average of identity with composition of two nonexpansive reflected proximal maps, so firmly nonexpansive:
$$\|Tu-Tv\|^2+\|(I-T)u-(I-T)v\|^2\le\|u-v\|^2.$$
For trajectories a_k=T^k(a₀), b_k=T^k(b₀), sum this inequality in k to see that difference of their displacement vectors tends to0 (squares summable). Also ∥b_{k+1}−b_k∥ is nonincreasing by nonexpansiveness, at most ∥Tb₀−b₀∥. Choose b₀ from the approximate fixed states above with arbitrarily small latter norm. Hence every actual orbit has ∥z_{k+1}−z_k∥→0. In coordinates, x→0 and y−b→0. These are exactly the two shadow separation components. This proof does not assume strong duality, boundedness, or existence of a fixed point.

## 5. Entrance, monotone variables, divergence and exact ratio

Choose c₁,δ>0 with h(r)≤h(0)−c₁r for 0≤r≤δ, using a negative chord slope as before. At a putative boundary prox x=0,y>0, increasing x small improves f at least by c₁ y m(x/y), dominating O(x) quadratic cost because m(t)/t→∞. Thus no such shadow. A boundary shadow must have y=0, and then x=max(a,0) because f=h(0) on that axis. The next state is (min(a,0),0). At any state (a,0) with a≤0, origin cannot be optimal: for fixed t>0 sufficiently small that γc₁ m(t)>|a|t, use (x,y)=ε(t,1) with ε↓0; linear objective improvement over origin dominates quadratic. At that state no x>0,y=0 boundary optimal either (best such x=0), nor x=0,y>0. Hence after a boundary step next shadow interior. 

For any interior shadow the exact optimality equations are
$$x-a=\gamma c m'(t),\qquad y-b=\gamma c[m(t)-tm'(t)],\quad c\in-\partial h(r),\ c\ge0.$$
Thus next a'≤0,b'>0. At such a state no y=0 boundary shadow is possible: its best x=0, and (0,b) has the same h(0) and lower quadratic cost; we already ruled out x=0,y>0 as optimum. Interior next has c>0 because x−a>0. Therefore after at most three updates enter strictly a<0,b>0, staying there. Define A=−a>0,B=b>0, A'=A+x, B'=y. Now A,B strictly increase, and
$$A'=\gamma c m'(t),\quad B'-B=\gamma c[m(t)-tm'(t)],\quad
B'(B'-B)=\kappa(t) A'x,\quad \kappa(t)=\frac{m(t)}{tm'(t)}-1.$$
As x→0 and B'>positive lower bound, t=x/B'→0, so κ(t)→κ=(1−α)/α>0. If both A,B bounded, then r=B'm(t)→0 and c bounded below by positive constant via the same chord bound/subgradient inequality as preceding companion. But m'(t)→∞ would force A'→∞, contradiction. At least one diverges.

By the exact increment identity,
$$\frac{B'^2-B^2}{A'^2-A^2}=\kappa(t)\frac{1+B/B'}{1+A/A'}\longrightarrow\kappa.$$
Indeed increments x,B'−B→0 while A,B are bounded below positive. Summing positive increments gives both A and B diverging and B²/A²→κ: if one square sum diverges, the other comparable tail also diverges, then asymptotic ratio follows by splitting a finite head. Thus $A'/B'\to\rho=\kappa^{-1/2}=\sqrt{\alpha/(1-\alpha)}$. This also shows z diverges. Shadows both approach feasible half-line in distance: x→0 and second shadow has positive y=2B'−B in positive regime, so is itself feasible.

## 6. Exact all-phase scalar reduction

At every positive iteration r>0,c>0. Define
$$\eta_k=\frac{c}{2r}=\frac{A'}{2\gamma B'\,m(t)m'(t)}.$$
The positive r is EXACTLY the unique minimizer of $h(s)+\eta_k s^2$: optimality follows from c∈−∂h(r). Uniform scalar coercivity and strict convexity give existence/uniqueness; near0 the linear decrease of h dominates penalty so r>0. Thus split shadow objective equals H(η_k) exactly, since g shadow value zero. From derivative ratio and A'/B' we obtain
$$\eta_k\sim\frac{\rho}{2\gamma\alpha}\frac{t}{m(t)^2}\qquad(k\to\infty).$$
The function Λ(t)=t/m(t)^2 has regular variation exponent 1−2α. More explicitly its logarithmic derivative with respect to log t tends to 1−2α, so if α<1/2 it tends to0, and if α>1/2 it tends to∞ by integrating this derivative.

The scalar function H is nondecreasing because minimizers r_η are nonincreasing (add their two minimizing inequalities for η1<η2), and h is nonincreasing. It is continuous for η∈(0,∞): minimizers on compact η ranges are bounded by uniform quadratic coercivity; any subsequential limit minimizes limiting objective by continuity, uniqueness gives convergence. At η→∞ minimizer tends0 (otherwise c uniformly bounded on r≥δ but c=2ηr→∞). At η→0, comparing arbitrary fixed s gives $h(r_\eta)\le h(s)+\eta s^2$, whence limit inf h including −∞. Thus H is continuous on extended nonnegative parameter interval, with stated endpoints. This proves all α unequal cases immediately.

At α=1/2, ρ=1 and η_k∼Λ(t_k)/γ, Λ=ℓ^{-2}. To characterize complete cluster set, it remains to show the actual t-sequence does not skip any asymptotic slow-variation values.

## 7. Consecutive-ratio regularity and exact critical cluster interval

We prove, in fact for all α∈(0,1), that $t_{k+1}/t_k\to1$. Consecutive A' ratios and B' ratios tend1, since A,B diverge and increments vanish. Suppose some fixed d<1 has $t_{k+1}\le d t_k$ along a subsequence. Since m nondecreasing and RV, 
$$r_{k+1}/r_k=\frac{B'_{k+1}}{B'_k}\frac{m(t_{k+1})}{m(t_k)}
\le(1+o(1))\frac{m(dt_k)}{m(t_k)}\to d^\alpha<1.$$
Thus eventually r_{k+1}<r_k, and convexity implies $c_{k+1}\ge c_k$ for any chosen negative subgradients. Since m' nonincreasing and RV exponent α−1, the equation for A' gives
$$A'_{k+1}/A'_k=(c_{k+1}/c_k)(m'(t_{k+1})/m'(t_k))
\ge m'(dt_k)/m'(t_k)\to d^{\alpha-1}>1,$$
contradiction. Conversely along a ratio ≥d>1, r_{k+1}>r_k, c_{k+1}≤c_k and m' ratio ≤d^{α−1}+o(1)<1, contrary to monotone A'. This proves consecutive-ratio convergence.

Now any sequence s_j↓0 along which Λ(s_j) tends an extended limit is sampled by the actual t-values. Since t_k→0 and stays positive, for each small s_j let k_j be the first index after the fixed positive entrance prefix with t_{k_j}≤s_j. Then k_j→∞, t_{k_j−1}>s_j≥t_{k_j}, so t_{k_j}/s_j→1 by consecutive-ratio property. Monotonicity of m and fixed-ratio RV squeeze imply $m(t_{k_j})/m(s_j)\to1$: compare t_{k_j} to (1−ε)s_j and s_j then ε↓0. Consequently Λ(t_{k_j})/Λ(s_j)→1. This proves every extended accumulation value of Λ(t) at zero is also realized along the orbit, and converse trivial. Λ is continuous positive on (0,∞), so its extended cluster set is the full interval between liminf and limsup: for any intermediate finite value use continuity on arbitrarily small intervals with values on either side; endpoints realized by sequences from defining liminf/sup. Since at α=1/2 η_k/Λ(t_k)→1/γ and H extended continuous nondecreasing, applying H gives exactly the interval in theorem (reverse endpoint correspondence ℓ^{-2}). No subsequence omission or global monotonicity of t required.

## 8. A concrete fixed convex problem with complete objective nonconvergence

For large u=log(1/t), let
$$\psi(u)=\sqrt u\,\sin(\log u),\qquad m(t)=\sqrt t\,e^{\psi(\log(1/t))}\quad(0<t\le t_0),$$
where t₀=e^-U sufficiently small/ U sufficiently large. Then $\psi'(u)=O(u^{-1/2})$, $\psi''(u)=O(u^{-3/2})$ and m is RV index1/2 (for any fixed d, ψ(u−log d)−ψ(u)→0 by mean-value theorem). It tends0 at t↓0. Write q(u)=1/2−ψ'(u)>0 for large u. Then
$$m'(t)=q(u)m(t)/t>0,\qquad
\frac{d}{du}\log m'(e^{-u})=1/2+\psi'(u)+q'(u)/q(u)>0$$
for large U (q stays bounded below). Since du/dt=−1/t, this gives m''(t)<0 on (0,t₀]. Extend to t≥t₀ by
$$m(t)=m(t_0)+m'(t_0)t_0\log(1+(t-t_0)/t_0).$$
This matches value and slope, is positive strictly increasing strictly concave, C¹ across junction, and m(t)/t→0 at∞. Extend m(0)=0. It satisfies all assumptions. Its slow factor $\ell(t)=e^{\psi(u)}$ has liminf0 and limsup∞: along u=exp(3π/2+2πj) and u=exp(π/2+2πj) respectively. Now take h(r)=e^-r. Then p*=1,d*=0, both attained. For every fixed γ>0 and every start, split shadow objective cluster set is exactly [0,1], despite ∥u−v∥→0 and both shadows arbitrarily close to the feasible set. Sums/liminf are not a substitute for genuine objective convergence in this class.

This is strictly beyond the previously known He constant-power counterexample and beyond the preceding exact power phase theorem. No claim that He did not independently investigate other profiles privately, and no claim of first refutation of the original conjecture. No new named solve count or public edits.