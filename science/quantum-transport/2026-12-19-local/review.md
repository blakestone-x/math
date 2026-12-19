---
title: "A larger neighborhood from joint curvature"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

This supplement uses the notation of *Strict local optimality at matched heat with two balanced probes*. At external temperatures 2 and 1 with one mode per terminal and two floating Fermi probes, the reference heat is the hot heat at the one-mode direct power maximum. In the five coordinates $y=(v,a,b,d,e)$ of that paper we verify the same stationary design and a larger neighborhood of strict optimality. The conclusion holds for all measurable reciprocal transmissions in the stated model.

# Stronger local estimates

Let $y_0$ and $P_0$ be the exact state and power defined by the root construction in the first paper. The following are proposed computer-assisted bounds at the same heat cap.

| Radius in $\lVert y-y_0\rVert_\infty$ | Penalty $c$ in $P\le P_0-c\lVert y-y_0\rVert_2^2$ |
|---:|---:|
| $3\cdot10^{-6}$ | 0.0395 |
| $3\cdot10^{-5}$ | 0.0200 |

Both inequalities are strict away from $y_0$. They use the original affine price matrix. The proof below differentiates the joint function of states and cuts, and uses a direct line segment to the maximizing cuts. No derivative of the optimizing cut functions is required.

Run `python3 independent.py` with assertions enabled. The only inputs are the decimal root and price matrix. The optional argument specifies another directory containing both files. The script uses the standard library and imports no code from the primary checker. The diagnostics in `independent.log` are rounded. The tests use interval endpoints directly.

# Price and equality checks

The Lagrange reward is $P+\lambda(Q_*-Q)$ at a feasible routing. Subtracting the power from its integrated pointwise upper bound gives two nonnegative terms, the heat slack multiplied by $\lambda$ and the integral of the pointwise reward shortfall. At equality the strictly positive multiplier forces heat equality. The integrand of the other term vanishes almost everywhere.

For an alternative pointwise argument, maximize over the compact polytope of nonnegative off-diagonal transmissions with incident sums at most one. Removing negative-reward edges strictly improves a candidate. Zero-reward edges may be deleted without loss. Orient each remaining edge from higher to lower occupation. Prices strictly decrease along these edges. If $i\to j\to k$ occurs, subtract the same sufficiently small positive transmission from both edges and add it to $ik$. Feasibility is preserved, and the reward increases strictly since

$$
 g_{ik}-g_{ij}-g_{jk}
 =(p_i-p_j)(f_j-f_k)+(p_j-p_k)(f_i-f_j)>0.
$$

Thus every maximizer after zero-edge deletion is supported on a bipartite graph of sources and sinks. Its fractional matching decomposes into ordinary matchings. This follows, for example, by signing rows of the incidence matrix on one side to obtain a directed incidence matrix, which is totally unimodular by expansion along any column of weight one and row dependence otherwise. Hence the pointwise maximum is the best matching reward. Whenever the occupations are pairwise distinct and the prices are pairwise distinct, all six gains are nonzero. A strict best matching then forces the original routing to coincide with it. This confirms the path-compression proof by a separate optimization argument. Unused capacity is reflected. Uniqueness refers to off-diagonal transmission probabilities, allowing arbitrary compatible scattering phases.

The crossing tests exclude persistent ties. Both positive-tail pairs have disjoint negative gaps at $x<0$. All other gains are then negative. On the interior, strict comparisons of the three pairing rewards suffice because each positive edge in the winning pairing must be taken fully and each negative edge omitted. The only possible exceptions are zeros of individual gains and the two changes in the best pairing. This finite set has zero measure.

# Audit of the primary implementation

* The centered primitive at $-\infty$ is $(\alpha/\beta,-(\alpha^2/2+\pi^2/6)/\beta^2)$. The listed derivative moments follow by integration by parts before step subtraction. All differentiations are valid on a compact positive-slope neighborhood by exponential tails times polynomials. The $v,\lambda$ price derivative is $-2$ and the code includes the two symmetric entries. The logit $v$ at both external leads is differentiated at fixed $x$ consistently with the unit-Jacobian translation.
* A moving simple zero contributes a positive semidefinite outer product at either end of a positive interval. The reduced occupation and price versions cancel the proper factors. The $z,t$ equations give $R(z),-R(t)$ and zero mixed derivative. The first derivatives in the price variables enforce the two balances at each probe and heat equality. Thus the stationary value indeed equals power.
* The primary checker uses outward integer operations even on intervals with negative denominators. Both reciprocal endpoints are correctly ordered. The reflected dilogarithm and Machin formulas, Taylor remainders, coefficient scales and root enclosure check out. Its rational inverse is enclosed after elimination. A row norm below one ensures the preconditioner is nonsingular. Its small center displacement and Lipschitz bound place the fixed point in the stated cube.
* The original enlarged price widths are row sums of $|K|$ times the state radius. Both cut widths are multiplied by that same radius. All estimates for the cuts hold uniformly over the independently expanded state and price boxes. The exact zero of the $HC$ occupation difference is structural. In the transition gaps positivity of $HB,AC,HC$ follows from the verified root ordering. The original 139 cells replayed successfully. The first two displayed Schur subtractions have the correct sign because maximizing a cut adds a positive semidefinite term. The five lower pivot diagnostics for $-U''-0.02I$ were approximately $4.3971,0.11857,0.09112,0.03686,0.05101$.

# Independent root and all-energy proof

The alternative checker uses 54 significant decimal digits with floor and ceiling arithmetic. The standard-library correctly rounded exponential and logarithm are enlarged by one representable neighbor on each side. For $q\in[0,1/2]$ the positive dilogarithm series through term 190 has tail at most $2^{-190}<10^{-56}$. It also supplies $\pi^2/6=2\operatorname{Li}_2(1/2)+(\log 2)^2$. The direct benchmark uses 126 sign bisections from $[1,2]$.

For $u=\alpha+\beta x$, put $L=\log(1+e^{-u})$. The raw primitives for a single occupation and its first moment are

$$
 J=-L/\beta,\qquad
 R=xJ+\operatorname{Li}_2(-e^{-u})/\beta^2 .
$$

Subtract $\min(x,0)$ and $\min(x,0)^2/2$ respectively before differencing the two terminals. The code propagates the value, gradient and symmetric second derivatives through these primitives and all moving endpoints directly. For $L$ the first two derivatives are $-F,F(1-F)$ and for $\operatorname{Li}_2(-e^{-u})$ they are $L,-F$. Thus this root test is independent of the integration-by-parts Hessian formulas. The approximate inverse is a fixed decimal matrix. The two outward tests on its product with the full interval Hessian and its action on the center gradient yield row norm below $3.5\cdot10^{-10}$ and displacement below $4.7\cdot10^{-34}$. The same contraction argument proves existence and uniqueness in the specified $10^{-19}$ cube. Both requested numerical enclosures of power and gain pass directly.

For each radius the checker first orders all twelve individual crossing roots, treating the $HC$ occupation intersection as exactly zero. The exterior signs settle both infinite tails. On $[0,23]$ it checks 2,388 fixed closed cells. It compares pairing scores on the three regions outside the transition neighborhoods. Within each transition it checks the signs of all six gains and the strict derivative sign of the difference of the leading two pairing scores. Uniform strict sign checks also bracket each moving cut within $30\rho$ or $1200\rho$ of its root value, including the entire root enclosure. The larger box hence preserves the exact band structure.

# Joint curvature proof

Let $V(y,z,t)=L(y,k_0+K(y-y_0),z,t)$. Use the expanded parameter box from the main proof at the chosen radius. Let $H$ denote the seven-dimensional Hessian of $V$. Each price variable has the corresponding row of $K$ as its first derivative and vanishing second derivatives. The term $\lambda Q_*$ therefore contributes zero curvature.

For an endpoint $b$ with range $B$, take the fixed decimal midpoint $m\in B$. The Hessian of the primitive at fixed $x=b$ is enclosed by its value at $m$ plus the interval

$$
 (B-m)\,\nabla^2 g(B),
$$

where the gradient acts on parameters holding $x$ fixed. This follows entrywise by integration. It avoids artificial variation from differentiating the value of a primitive over a whole endpoint interval. For a moving endpoint add the chain-rule terms

$$
 \nabla g\,(\nabla b)^\top +\nabla b\,(\nabla g)^\top
 +g_x\nabla b\,(\nabla b)^\top +g\nabla^2 b .
$$

Use the negative of the whole contribution at a lower endpoint. For $z,t$ the last term vanishes. At a moving zero the expression reduces to $-g_x\nabla b\,(\nabla b)^\top$ because $g=0$ and $\nabla g=-g_x\nabla b$. At a price zero the difference of occupations is evaluated using $F(u)-F(v)=F(u)(1-F(v))(1-e^{u-v})$ to retain the common dependence on energy.

The checker verifies

$$
 -H-2c\,\operatorname{diag}(1,1,1,1,1,0,0)\succ0.
$$

For each choice of coordinate signs in a test vector $w$, form a real symmetric matrix from the interval enclosure of $H$ by taking the upper endpoint when $w_iw_j\ge0$ and the lower endpoint otherwise. The resulting quadratic form dominates $w^\top H w$. Overall sign reversal leaves products unchanged, so 64 endpoint matrices suffice. The checker proves strict positive definiteness of the negative of each of these matrices minus the displayed diagonal penalty by outward Schur pivots. This separates interval dependence in the curvature calculation from the definiteness test.

For a feasible state $y$ take the two maximizing cuts supplied by the all-energy proof. The line segment in seven coordinates from $(y_0,z_0,t_0)$ to $(y,z(y),t(y))$ stays in the enlarged box, as do its affine prices. Along this segment $V$ remains smooth whether or not the intermediate cuts are maximizing. Its first derivative vanishes at the initial point and its second derivative is strictly less than $-2c\lVert y-y_0\rVert_2^2$ for a nonzero displacement. The initial value is $P_0$ and the final value bounds the feasible power above. Integration proves the stronger estimates. At the center the preceding pointwise argument gives equality only for the stated routing almost everywhere.

The improved constants are sufficient bounds for this neighborhood. The optimal constants and the global optimum over all probe states remain open.
