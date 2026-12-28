# Final review of the two Schatten ranges

**Internal adversarial review, 28 December 2026.** I checked the assembled statements and deductions in `paper.tex`, `scales.tex`, `schatten.tex`, `trace-lower.tex` and `rotating.tex`, taking the finite operator theorem and the individual CSZ multiplier estimate as inputs. The initial draft of the polar calculation had a factor error. The revision corrects it and supports the stronger constant in (15). I found no remaining substantive error in these deductions.

## Polar identity

Fix the isometry $V$ blockwise at the end of the window. The block-diagonal pairing $\operatorname{Tr}|C_0|^{p-1}V^*C$ equals $\operatorname{Tr}|C_0|^p$. At $p=1$ the zeroth power is the identity. After padding by zero columns and extending both polar factors to unitaries this identity still holds, since the added columns of $C$ vanish. The padding supplies the missing left singular vectors when using Parseval.

The initial calculation called the sum over the two singular bases $\epsilon$. The sum equals
$$
\|C\|_p^p/p+\|C_0\|_p^p/p'-\|C_0\|_p^p=\epsilon/p.
$$
Writing $A=z^p/p+b^p/p'$ and $D=zb^{p-1}$, the coefficients of $|\alpha+\beta|^2$ and $|\alpha-\beta|^2$ are $(A-D)/4$ and $(A+D)/4$. Young's inequality bounds the first below by zero. The second is at least $z^p/(4p)$. This includes $b=0$ at $p=1$ under the stated convention. Summing $|\alpha-\beta|^2$ over the second basis yields $\|(V-U)x_s\|^2$. The revised bound $\|(V-U)R^{p/2}\|_2^2\le4\epsilon$ follows. The second factor in $F=(V-U)R^{p/2}R^{1-p/2}$ has $S_{2p/(2-p)}$ norm at most one by normalization, with the identity at $p=2$.

I ran a supplementary NumPy check with seed 28122026 on 900 combinations of complex rectangular columns and exponents, including $p=1,1.0001,1.1,1.5,1.95,2$, rank-deficient columns, zero pinching and already pinched examples. The maximum absolute error in the corrected sum was $6.66\cdot10^{-16}$. The lower bound on each summand and the final estimate on $F$ passed at tolerance $10^{-12}$. These finite checks do not replace the argument above.

## Window estimates

The same $V,R,F$ serve the entire window. The depth-$b$ block algebra lies inside both prefix algebras defining each $D_i$. Thus $D_i$ commutes with multiplication on either side by $W_i^j$ and its adjoint. Ordered words in the components of $V$ form an isometric column by summing the first letter first. The tensor projection keeps every order of the noncommuting factors. The Gaussian estimate for the Gram matrix follows from $1-\langle u,v\rangle=|u-v|^2/2$ on the small patch and distinct grid offsets in each window.

Estimate (17) uses the factors $U_T|T|^{p/2}$ and $|T|^{1-p/2}$. Estimate (18) needs only left powers on a fixed list of scalar components of $F$ and their adjoints. The right row in the recovery step is a coisometry, hence preserves singular values. The second telescoping sum uses the indices $k$ through $2k-1$, each once. The positive matrix $R$ gives
$$
\operatorname{Tr}[(TRT^*)^p]\le\operatorname{Tr}(TR^pT^*).
$$
For a unit eigenvector $w$ on the left, the squared components of $T^*w$ in an eigenbasis of $R$ sum to at most one. Add the missing mass at zero and apply scalar Jensen. Summing over $w$, then over $i$, gives the claimed $2m^{1/p'}s_k^{1/p}$ estimate.

For $p'\ge h/m$, the factor $m^{1/p'}$ is bounded because $m\le C_d h^{1/3}$. The conditions $m\alpha_m^2\lesssim_d h$ amount to controlling the quantities $m^6,m^4,m^{10/3},m^3\log^2(2m),m^3$ by $C_d h$ in the five dimension ranges. The ceilings are harmless. The losses telescope over $q=\lceil h/m\rceil$ windows, and $q+\alpha_m\sqrt q\lesssim_d h/m$. For $p'<h/m$ the existing exponent bound applies directly.

## Geometry and shared witnesses

The tail error in the coordinate column has relative bound $4dh\rho/(1-\rho)<1/2$ by $D_i C_*=u_i\otimes B_i$. Prefix constants commute with the corresponding $D_iK$. These arguments work with empty leaves and arbitrary complex Lipschitz functions. The span of spectral projections of the range of a finite-rank skew generator reduces the tuple and contains the range of both the generator and its adjoint. This covers infinite multiplicities.

The cone orders and truncation in `trace-lower.tex` give a projection separated by at least $h_j/\sqrt2$ and the needed transverse loss $O((1+\log b_j)/L_j)$. The rank-one pairing has the stated sign. Fourier division gives $\|K\|_1\lesssim_d1/h_j$, so later clamping costs $O_d(1)$ on the trace output. Alternating stages reduces the logarithmic gain by at most four for the upper range, and $4^{1/d}$ for the lower range. Finite-dimensional norm comparisons precede transfer to the prescribed tuple. At fixed $K$ the transferred errors are bounded by $2\epsilon\|K\|_p$.

In the special family the first-bit halves have diameter at most $\delta=\rho/(1-\rho)$ and distance at least $1-\delta$. The cross gaps lie in $[1/2-2\delta,1/2+2\delta]\subset[1/4,1-\delta]$. The zero half uses $h-1\ge h/2$ for $h\ge2$. On the other half $l=\lfloor h/m\rfloor-\mathbf1_{m=1}\ge h/(2m)$ including $m=1,h$. All active directions coincide, so the line input denominator is multiplied by $\|u_m\|_\infty\in[1/\sqrt d,1]$. Extending generators by zero preserves rank. At small perturbation budgets the full packing number is at most twice the zero-half packing number. Above the half diameter it is at most two, and a cross rotation gives the required order since the full diameter is at most $1+\delta$. For $h=1$ the two-point test suffices.

The two formulas at $p=2$ are comparable even if their numerical right sides differ. For a fixed $p>1$ the finite exponent cap is bounded. Separation in the open lower range uses exponents tending to one. The planar minimization gap between $\sqrt{\log n}$ and $(\log n)^{5/6}$ remains.
