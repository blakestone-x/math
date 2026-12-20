# Sharp positive interpolation cost and shared controls

Use the [Gaussian interpolation proof](compact.md), in particular its equation (1) and the extended Chebyshev property of Section 2. Fix the temperature scale $s>0$ and all distinct finite centers $t_j$.

**Sharpness in the interpolation problem.** For every sufficiently small perturbation of $a=0$, $q_j=1$, $\sigma_j=0$ the least number of positive nodes in the four simultaneous moment equations per center is exactly $2m$. The $2m$-point rule is unique up to ordering. Both conclusions persist if the right sides of the moment equations are also perturbed sufficiently little. This includes a uniform positive residual obstruction for $2m-1$ nodes, even allowing unbounded weights and nodes anywhere on the real line.

**Simple resonances.** In the physical problem the $2m+4$ simple determinant poles of [that construction](compact.md) already suffice for independent local adjustment of all $6m$ state and output observables of [the prescribed-state result](linear.md), with arbitrarily weak uniform transmission. Add at most one optional direct pole as before. This upper bound applies at nonzero bias with interior target centers. Its open set of powers and heats may be at very small scale.

The first assertion is a lower bound for the specific moment interpolation stage. It does not give a $2m$ lower bound on the determinant degree of arbitrary devices.

## 1. Compactness including nodes escaping to either end

Write $v_{a,q}(z)$ for the $4m$ functions $(X_j,zX_j,Y_j,zY_j)_j$ of equation (1) of the Gaussian proof. Write $v_0$ for the unperturbed vector. The target $b_0=5\int_{\mathbb R}v_0(z)\,dz$ is finite. Put
$$
                u_{a,q}(z)=(1+|z|)X_1(z)>0,
        \qquad w_{a,q}(z)=v_{a,q}(z)/u_{a,q}(z).
$$
These last normalized columns extend continuously to both ends of the extended real line, jointly in the parameters near their initial values. Indeed for $g=F(1-F)$,
$$
 X_j(z)=\frac{q_j}{2s}\int_{-1}^1
       g((z-t_j+a q_j y)/s)\,dy,\qquad Y_j=-\partial_z X_j .
$$
At either end $X_j e^{|z|/s}$ has a strictly positive continuous limit and $Y_j/X_j\to\pm1/s$ at $\pm\infty$, uniformly on a small compact parameter neighborhood. This follows from $g(x)\sim e^{-|x|}$ and $g'(x)/g(x)\to\mp1$.

Suppose positive rules with at most $2m$ nodes have parameters tending to the initial ones and represented vectors tending to $b_0$. Absorb $u_{a,q}$ into each weight. The resulting total masses are bounded. In fact
$$
                (1+|z|)X_1\le C X_1+2s zY_1
$$
with fixed $C$ from the uniform tail estimate and continuity on the remaining compact interval. Thus both tails are controlled by the same signed moment. Passing to a subsequence of the normalized weights and extended nodes, we obtain a positive formula for $b_0$ in the normalized columns $w_0$ on $[-\infty,\infty]$. Discard vanishing weights and merge collisions.

Count each surviving finite point twice and each infinite endpoint once. We claim the count is at least $4m$. Otherwise, for large $R$, replace the infinite endpoints by the corresponding endpoints of $[-R,R]$. Choose a unit coefficient vector $c_R$ such that $c_R\cdot v_0$ vanishes doubly at all the finite points and simply at the chosen endpoints. Raise an endpoint multiplicity, starting from zero if necessary, to make $4m-1$ homogeneous conditions. Such a vector exists by dimension. By the extended Chebyshev property the indicated zeros have exactly those multiplicities and there are no others. Hence we may choose the sign to give $c_R\cdot v_0\ge0$ throughout $[-R,R]$.

Along a subsequence $c_R\to c$ with $\|c\|=1$. Now $c\cdot v_0\ge0$ on the entire line and the function is nonzero by linear independence. Yet $c\cdot w_0$ vanishes at every support point, including the infinite ones by continuity of the normalized columns. This contradicts
$$
                  c\cdot b_0=5\int_{\mathbb R}c\cdot v_0\,dz>0 .
$$

Consequently all $2m$ nodes survive, are distinct and finite, and have positive weights. The unperturbed rule is unique since the difference of two such rules would be supported on at most $4m$ points with independent columns, by extending to $4m$ distinct evaluations if necessary. Thus every sequence of such nearby formulas, in increasing node order, converges to that unique rule. On finite compact sets normalization and its inverse are continuous, so the conclusion holds for the original weights too.

The $4m$-variable derivative in weights and positions is invertible at this rule by the double-zero argument in the Gaussian proof. The implicit function theorem gives a unique nearby positive solution for all sufficiently small parameter and target perturbations. The sequence argument excludes any further formula with at most $2m$ nodes and proves the asserted uniform obstruction.

## 2. Weights alone control the two balance rows

At the initial parameters the $2m$ functions $X_j,zX_j$ form an extended Chebyshev system as well. In the notation of [Section 1 of the interpolation proof](compact.md), let $r=e^{-z/s}$ and $p_j=e^{-t_j/s}$. After division by $r$ the functions span
$$
          (r+p_j)^{-2},\qquad (r+p_j)^{-2}\log r,
                    \qquad 1\le j\le m .
$$
Apply the [shifted-power theorem](cauchy.md) with $\alpha=2$ and $h_j=1$ for each $j$. Undoing the positive factor and the smooth coordinate diffeomorphism preserves all zero multiplicities.

In particular the weight derivative on these rows is invertible at the $2m$ unperturbed Gaussian nodes. It remains so under sufficiently small parameter changes. Use just those $2m$ weight variables as the minor for $U,W$ in [Section 3 of the prescribed-state proof](linear.md). Keep the positions fixed throughout those further continuations. At fixed sufficiently small positive pinning separation, denote the $2m$ internal physical energies by $E_l$. The vectors
$$
             v_l=\big((1,E_l)[f_{A,j}(E_l)-f_{B,j}(E_l)]\big)_{j=1}^m
                 \in\mathbb R^{2m}                               \tag{1}
$$
are independent in the point-mass model. They are exactly the columns for the $A$ moment derivative in these weights.

## 3. Using each internal pole for three controls

Use the simple-pole realization of [Section 7](linear.md). Its limiting point model has one row $X$ per center producing weights $2X_iX_j/\sum_k X_k$ on the port pairs. Keep the four shared external rows and optional direct compensation row as there. At internal center $E_l$ with prescribed weight $w_l>0$, use
$$
 X_A=\frac{w_l}{2(1-p)},\qquad X_B=\frac{w_l}{2p},\qquad
 X_H=h_l,\qquad X_C=c_l.
$$
Initially $h_l=c_l=0$. The original internal weight is then exactly $w_l$, with fraction $p$ on $A$. Choose $p\in(0,1)$ sufficiently close to one for the strict weak-transmission bound at each internal row.

At fixed states use these three groups of moment rows in order. First take the two outgoing hot currents at all states, then the sums of the $A$ and $B$ currents, then the $A$ currents alone. Always take moments $1,E$. With column groups $h_l,c_l,w_l$ the derivative at zero lead weights is block lower triangular. Indeed the direct lead weight has zero first derivative at these settings, and the internal $AB$ weight does not affect the first two row groups. The third diagonal block consists of (1). Up to sign, the first two diagonal blocks have columns
$$
 2\big((1,E_l)[p f_{A,j}(E_l)+(1-p)f_{B,j}(E_l)-f_J(E_l)]\big)_{j=1}^m,
 \qquad J=H,C
$$
respectively. This follows by differentiating the row weights, which gives $2p$ and $2(1-p)$ for the two new contacts with the chosen lead.

Each of the first two block determinants is a polynomial in the **same** scalar $p$ with leading coefficient $2^{2m}\det[v_1\ \cdots\ v_{2m}]$ up to sign. This is nonzero by (1). Consequently we can choose $p$ arbitrarily close to one avoiding all exceptional roots. The full $6m$ derivative is invertible.

Give all $h_l,c_l$ small strictly positive values. Adjust the $w_l$ and intercepts as in the constrained implicit function argument of [Section 3](linear.md) to keep the target chemical potentials exact in the point model. The required constrained derivative at zero lead weights is unchanged. All strict tests persist, including the fixed-state derivative above. The dominant fraction at each internal row remains sufficiently close to one. Thus the uniform transmission estimate in [the weak-coupling proof](../2026-12-20-multistability/poles.md) still holds since it uses only that dominant fraction and the complementary total.

The two hot currents can be replaced by power and heat by an invertible linear recombination. Thus the full-rank point controls yield an open set of the $6m$ observables by the implicit function theorem. Transfer these data exactly to the rational realization by the uniform convergence and Brouwer argument in [Section 7](linear.md), using a common sufficiently small positive output scaling. The required compact parameter ball has strictly positive weights on the active entries, separated centers, and strict slack in the stability and leakage bounds. No new poles are used for these controls.
