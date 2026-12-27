# Douglas–Rachford with a positive duality gap: exact all-power phase diagram

Internally independently audited mathematical result. This is a prior-aware extension of the December 3, 2026 counterexample of Zixuan He, not a first refutation of the Ryu–Liu–Yin conjecture.

## 1. Source and exact priority

E. K. Ryu, Y. Liu and W. Yin, *Douglas–Rachford Splitting and ADMM for Pathological Convex Optimization*, Computational Optimization and Applications 74(3) (2019), 747–778, DOI 10.1007/s10589-019-00130-9, current arXiv:1801.06618v3 (September 9, 2019), direct https://arxiv.org/html/1801.06618v3 and https://arxiv.org/pdf/1801.06618v3. Section 2.2 Eq.(2) defines the ordered proximal iteration used below. Section 6, printed p.25, unnumbered conjecture (HTML lines865–875) states that whenever the Fenchel dual optimal value is strictly below the primal value, the limit inferior of the split shadow objective is strictly below the primal value. This is about objective values and approximate feasibility, not boundedness or strong convergence of iterates. Their next numerical example (HTML lines896–899) has exp(−sqrt(x₁x₂)) on the nonnegative quadrant and indicator x₁=0; primal 1, dual0, empirical intermediate limiting value at every γ and initialization. The last paragraph of §6 (lines914–916) reports a step-size threshold phenomenon in several other examples without explanation. We prove exact limit for their own symmetric exponential example, and characterize such a threshold for a broader convex profile family; no theorem about their other SDP examples is claimed.

CRUCIAL EARLIER DIRECT PRIOR: Zixuan He, *Positive finite duality gap with Douglas–Rachford shadow objective converging to the primal value*, WRS-P001707-v1, December 3, 2026, https://worldresearchstate.com/research/papers/WRS-P001707/v/1/. Direct public full HTML retrieved via ordinary curl (the indexed web tool returned inaccessible). Theorem1 p.2, proof pp.3–5, uses exp(−x^(1/3)y^(2/3)) on the nonnegative quadrant and g indicator y=0, and proves primal 1, dual0 both attained, shadow objective →1 at every γ>0 and every start (x₀,−u₀) with x₀>0,u₀≥0. This is EXACTLY the power α=2/3 after coordinate swap in our notation. He already has the same asymmetric weighted geometric mean idea and analogous proximal recurrences, and explicitly refutes the original conjecture. He ends by noting scope limited to this fixed pair, order and specified initial iterates. We independently reconstructed the mechanism before finding his exact prior; no new named conjecture-solve claim. The distinct extension here is all α∈(0,1), all finite closed convex nonincreasing profiles h, arbitrary start, complete three-phase diagram, exact original symmetric example and step-size threshold mechanism for plateau profiles, and quantitative escape law. That broader statement is not in He Theorem1 or full proof as checked. Further current direct title/ID searches did not reveal a matching all-family theorem; priority remains provisional. Live repo searches exact source ID, author title and DRS duality gap returned no hits. Source's geometric-mean gap example itself comes from Bertsekas Example5.3.2, credited by He.

## 2. Theorem and notation

Let 0<α<1, β=1−α. Let h:[0,∞)→R be finite, lower semicontinuous, convex, nonincreasing and nonconstant. On R² let
$$f(x,y)=h(x^\alpha y^\beta)\quad(x,y\ge0),\qquad f(x,y)=+\infty\quad\text{otherwise},\qquad g=\delta_{\{x=0\}}.$$
Use $0^\alpha=0$ and $0^\beta=0$ (both exponents strictly positive). For any fixed γ>0 and any initial z₀∈R², the exact unrelaxed ordered Douglas–Rachford iteration of the source is
$$u_k=\operatorname{prox}_{\gamma f}(z_k),\quad v_k=\operatorname{prox}_{\gamma g}(2u_k-z_k),\quad z_{k+1}=z_k+v_k-u_k.$$
Write $u_k=(x_k,y_k)$ and $r_k=x_k^\alpha y_k^\beta$. Then primal and dual values are
$$p^*=h(0),\qquad d^*=\inf_{r\ge0}h(r)<h(0),$$
with primal attained and dual attained whenever d* finite. In all three regimes the iterates diverge in norm but the shadow separation $\|u_k-v_k\|\to0$ and distances to the feasible set tend to zero. The full, non-Cesàro split shadow objective limit is
$$\lim_{k\to\infty}[f(u_k)+g(v_k)]=
\begin{cases}
d^*,&0<\alpha<1/2,\\
h(r_\gamma),&\alpha=1/2,\\
p^*,&1/2<\alpha<1,
\end{cases}$$
where $r_\gamma>0$ uniquely minimizes $h(r)+r^2/\gamma$ on [0,∞). In the symmetric case the value is strictly below p*, and equals d* precisely under the threshold criterion in Section 6. If inf h=−∞ the first limit is −∞.

In particular h(r)=e^(−r) and ANY α>1/2 give a literal counterexample to the published strict inequality, with finite dual gap1 and both optima attained, all starts and all γ. The particular α=2/3 instance (coordinate-swapped) is He’s earlier proof, credited above. The source’s own symmetric α=1/2 case has exact split objective $e^{-W(\gamma/2)}$ with W the positive real Lambert W branch, hence genuinely strictly between 0 and1 for every finite positive γ.

## 3. Convexity and exact primal/dual values

The weighted geometric mean is concave on the quadrant: on its interior its Hessian is
$$-\alpha\beta x^\alpha y^\beta(1/x,-1/y)^\mathsf T(1/x,-1/y),$$
negative semidefinite, with concavity extended by continuity to the boundary. Since h is convex and nonincreasing, their composition is convex. Finite convex lsc h on the closed half-line is continuous there: interior standard; at0 convexity gives limsup ≤h(0) and lower semicontinuity gives reverse liminf. Thus f is closed proper convex extended by +∞ off the closed quadrant; g is likewise CPC. Every proximal minimization is coercive and strictly convex due the quadratic plus an affine lower bound for f, and attains unique minimum.

The feasible set is the half-line x=0,y≥0, on which f+g=h(0). For the Fenchel dual use $g^*(-\nu)=0$ iff ν_y=0, +∞ otherwise, because g is the indicator of the entire vertical line. For ν=(a,0), a≤0,
$$f^*(a,0)=\sup_{x,y\ge0}[a x-h(x^\alpha y^\beta)]=-\inf h.$$
Indeed ≤ follows from ax≤0, and ≥ follows fixing any r≥0 and taking x↓0, y=(r/x^\alpha)^(1/β), making ax→0. At a>0 take y=0 and x→∞ to get +∞. Thus dual value is inf h and every a≤0 attains it when finite; if inf h=−∞ the dual value is −∞, i.e. no finite dual point. Since h nonconstant and nonincreasing, inf h<h(0). In particular for h=e^(−r) both optima finite and attained.

## 4. Proximal dynamics and robust entrance from every start

Write current z=(a,b), first shadow (x,y), and next z'=(a',b'). Projection onto x=0 gives second shadow (0,2y−b), hence exactly
$$a'=a-x,\qquad b'=y.$$
There are numbers c₀,δ>0 with h(r)≤h(0)−c₀r for 0≤r≤δ: choose a t>0 with h(t)<h(0) and use the chord convexity inequality. Consequently no proximal minimizer can lie on an open quadrant axis. At x=0,y>0, perturb x=ε keeping y fixed: f decreases at least by c₀ y^β ε^α for small ε, dominating any O(ε) quadratic change because α<1. Similarly at y=0,x>0 use β<1. The only possible boundary minimizer is the origin.

If the first shadow is the origin, the next state is (a,0). At any state (a,0), the origin cannot minimize: choose a fixed positive ratio v/u sufficiently large that γc₀u^αv^β>a negative or positive linear penalty |a|u, then take small t>0 and (x,y)=t(u,v). Relative change in the proximal objective multiplied by γ has upper bound
$$t[-a u-\gamma c_0 u^\alpha v^\beta]+t^2(u^2+v^2)/2<0.$$
Thus within one further step the shadow is strictly interior. 

At an interior shadow define r=x^αy^β>0. The first-order conditions hold for some c∈−∂h(r), c≥0:
$$x-a=\gamma c\alpha r/x,\qquad y-b=\gamma c\beta r/y.$$
For clarity, h may be nonsmooth: since r(x,y) is smooth in the interior, its directional derivative chain gives the convex directional derivative $h'(r;\nabla r\cdot d)$. This is the support function of $\{s\nabla r:s\in\partial h(r)\}$, so the subdifferential of the convex composition is exactly that closed interval of vectors. Hence the displayed necessary/sufficient first-order conditions are valid even at kinks.

Every interior step has a'≤0,b'>0 by these conditions. From any such state, the origin is not a minimizer (the boundary point (0,b) has the same f-value h(0) and a lower quadratic cost). Therefore next shadow interior, and c>0 since x-a>0. Thus after at most three updates the state has strictly negative first and strictly positive second coordinates; all subsequent steps stay there. We may ignore this finite prefix in all limits.

From that point set A=−a>0, B=b>0, A'=−a'=A+x, B'=b'=y. Then
$$A'=\gamma c\alpha r/x,\qquad B'-B=\gamma c\beta r/B'.$$
In particular both A and B strictly increase. Set κ=β/α>0 and C=B/\sqrt\kappa. The exact elimination is
$$C'-C=x A'/C',\qquad A'-A=x.$$
Subtract to get
$$(C'-A')(1+x/C')=C-A.$$
Hence C−A keeps its sign and is bounded in magnitude by its initial value in this positive regime.

Both A and B must tend to +∞. Otherwise boundedness of one and bounded C−A force both bounded. Then x=A'−A→0 and B'≥B_initial>0, r=x^α B'^β→0. Near0, every c∈−∂h(r) is bounded below by a positive constant: choose t with h(t)<h(0), then for small r the subgradient s≤[h(t)−h(r)]/(t−r)≤−c₁<0. But $\gamma c\alpha r/x=\gamma c\alpha x^{\alpha-1}B'^\beta\to+\infty$, contradicting bounded A'. Consequently
$$C,A,B\to\infty,\qquad A'/B'\to1/\sqrt\kappa.$$

## 5. Exact scalar minimization, three phases and vanishing residual

Since $r=x^\alpha B'^\beta$, we have $x=r^{1/\alpha}B'^{-\beta/\alpha}$. Substitute in A' relation to obtain
$$c=\frac{1}{\gamma\alpha}\frac{A'}{B'}\,B'^{(2\alpha-1)/\alpha}\,r^{(1-\alpha)/\alpha}.$$
Thus at every positive-state iteration the geometric-mean value r is EXACTLY the unique minimizer
$$r=r(\eta):=\arg\min_{s\ge0}[h(s)+\eta s^{1/\alpha}],\qquad
\eta=\frac{A'}{\gamma B'} B'^{(2\alpha-1)/\alpha}.$$
The first-order condition is exactly $0\in\partial h(r)+(\eta/\alpha)r^{1/\alpha-1}$; the objective is strictly convex, coercive (h has affine lower bound and exponent 1/α>1), and minimizer positive by chord bound near zero as penalty is o(s).

If α>1/2 then η→∞; the minimizer tends to0. One proof: if r≥δ>0, c≤constant depending δ by local finite subgradient at δ/2 and monotonic subgradients; but displayed c=(η/α)r^(1/α−1)→∞ contradiction. Thus h(r)→h(0).

If α<1/2 then η→0. For any fixed s≥0, minimizing inequality implies h(r)≤h(s)+η s^(1/α); taking limsup and infimum over s gives h(r)→inf h, including −∞.

If α=1/2 then η→1/γ. Uniform coercivity for η bounded away0 yields bounded minimizers; continuity of h and uniqueness identify every subsequential limit as rγ minimizing h(r)+r²/γ. Thus r→rγ and h(r)→h(rγ). Since near 0 the linear decrease in h dominates penalty, minimum value <h(0), so h(rγ)<p*.

In all cases the second shadow belongs to dom g, so its g-value is zero, and split objective equals h(r). The shadow separation is the vector between (x,B') and (0,2B'−B), with coordinates x and −(B'−B). We show x→0 in all cases. If r is bounded along a subsequence, $x=r^{1/\alpha}B'^{-\beta/\alpha}\to0$. Otherwise consider a subsequence r→∞. This can only occur when α<1/2. For r≥1, c is uniformly bounded above by finite negative-left-slope magnitude of h at a positive point less than1, by convexity. Since A'/B' tends positive constant, the c equation gives
$$r^{(1-\alpha)/\alpha}\le K B'^{(1-2\alpha)/\alpha},\qquad
r\le K' B'^{(1-2\alpha)/(1-\alpha)}.$$
Consequently $x\le K''B'^{-\alpha/(1-\alpha)}\to0$. This covers all sequences. Also $(B'-B)/x=\kappa A'/B'\to\sqrt\kappa$, hence B'−B→0. Therefore ∥u−v∥→0. The first shadow distance to feasible half-line is x→0; the second shadow has y-coordinate B'+(B'−B)>0 in positive regime, so is itself in the feasible set. The z state diverges because A,B→∞. Thus original conjecture fails even in its intended approximate-feasibility interpretation, not just through an objective artifact. Source/He order maintained throughout; no reversed proximal step claim.

## 6. Exact step-size threshold and the source’s symmetric exponential example

For α=1/2, $r_\gamma$ minimizes h(r)+r²/γ and is positive. If h never attains its infimum on [0,∞), no finite γ yields h(rγ)=inf h. If h attains its infimum, let R>0 be its smallest minimizer (h nonconstant, closed and nonincreasing so the minimizer set is [R,∞)). Define $c_R=-h'_-(R)\ge0$, finite because R>0 and h finite. For r>R penalty strictly increases while h constant, so rγ≤R. At R, ∂h(R)=[−c_R,0]. Hence
$$h(r_\gamma)=d^*\quad\Longleftrightarrow\quad
r_\gamma=R\quad\Longleftrightarrow\quad 2R/\gamma\le c_R.$$
Thus finite threshold γ_min=2R/c_R if c_R>0; if c_R=0 then no finite threshold. Below threshold the objective is strictly between d* and p*. Above and including it, exactly d*. Example h(r)=(1−r)_+ gives R=1,c_R=1, rγ=min(γ/2,1), and split limit max(1−γ/2,0). This is an exact convex gap family with threshold phenomenon, not proof of the authors' particular SDP threshold constants. For h(r)=e^(−r), the first-order condition is $2r/\gamma=e^{-r}$, i.e. $r e^r=\gamma/2$. The exact source α=1/2 exponential example therefore converges to $e^{-W(\gamma/2)}\in(0,1)$ for every γ>0 and every initial state, resolving its numerical limit claim explicitly.

## 7. Additional escape asymptotics

The recurrence also gives exact symmetric-case escape scale, all h allowed. For α=1/2, r→rγ>0, B'/A'→1, x=r²/B', and $(B'-B)/x=A'/B'\to1$. Then
$$B'^2-B^2=r^2(A'/B')(1+B/B')\longrightarrow2r_\gamma^2.$$
Hence B_k∼A_k∼rγ sqrt(2k), x_k∼rγ/sqrt(2k), and shadow separation ∼rγ/sqrt(k). In general let S=C+A, D=C−A. The same equations yield $S'(1-x/C')=S$. Since S,S'>0, x/C'<1 on the positive regime; hence
$$D'S'=DS/[1-(x/C')^2].$$
For the symmetric case x/C'=x/B'∼1/(2k), so the product converges, meaning B²−A² converges to a finite real constant (possibly zero) and D=O(k^(-1/2)). The identity itself holds for all α; no rate for general h beyond the proved limit is claimed here.

For h(r)=e^(−r) and α>1/2 one can also extract the sharp slow power. Define $L=\sqrt{\alpha(1-\alpha)}$, $s=\alpha/(1-\alpha)>1$. Since r→0 and c=e^-r→1, the display in Section5 gives
$$r\sim(\gamma L)^{\alpha/(1-\alpha)}B'^{-(2\alpha-1)/(1-\alpha)},\qquad
x\sim(\gamma L)^{1/(1-\alpha)}B'^{-s}.$$
Then B'−B∼sqrt(κ)x. Since B'−B=o(1), apply mean-value theorem to B^(s+1): its increments tend to $(s+1)\sqrt\kappa(\gamma L)^{1/(1-\alpha)}$, yielding
$$B_k\sim \gamma L^\alpha k^{1-\alpha},\qquad
r_k\sim\gamma L^{2\alpha}k^{1-2\alpha},\qquad
x_k\sim\gamma L^{1+\alpha}k^{-\alpha}.$$
Thus $1-f(u_k)\sim\gamma L^{2\alpha}k^{-(2\alpha-1)}$ and ∥u_k−v_k∥∼x_k/sqrt(α). The preceding finite entrance prefix does not change these equivalents. These rates include He’s α=2/3 example but were not provided by that paper. No claim of first counterexample; the all-profile phase result and exact original symmetric limit are the substantive distinct extension. No public edits.