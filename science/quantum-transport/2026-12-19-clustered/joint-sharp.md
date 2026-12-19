# A matching joint pole budget

Assume the clustered synthesis theorem (1) of closure.md together with its local $C^2$ tail control, the lower pole bound, and the second-order power theorem. Then the sharp expansion

$$
 \frac{P_{\max}(\delta)}{K_*\delta^2}
 =3-\mathcal C\sqrt\delta+o(\sqrt\delta)
$$

is achievable by symmetric rational inner four-ports with determinant degree at most

$$
 \left(\frac{11}{32\pi^2}+o(1)\right)\log^2(1/\delta).
$$

The lower bound already applies to any devices with bounded loss at this scale. The key additional freedom is to dilate the three main windows together to compensate their first-order moment errors. The signed gain, which is stationary at each ideal interval, only pays second-order errors.

## Parameters

Use the notation of second-order.md, including $z=c(E-U)$, $\eta\asymp\delta$, $v=v_*$, $g_0=g(v_*)$, $h=\beta_H/c$, and choose the hot group with $0=H$, $o=C$. Fix an admissible $r$ and $f>0$ in (9) and put $F=f/h$. Fix $0<\rho<1/4$, and set

$$
 A=\log(1/\eta),\quad L=(1/2+\rho)A,\quad
 h_* = e^{-L/4},\quad d=1+h_*,\quad w=e^{-L/2}.
$$

Take the main matrix $S_L(y)$ from the clustered synthesis theorem, with intervals $J_B,J_0,J_A$ of length one starting at $p_B=-d,p_0=0,p_A=d$. The symbol $h_*$ here denotes the synthesis gap. Use the physical coordinate $y=z/(\eta s)$ with $s$ adjustable near one. Adopt group logits

$$
 x_i=v+h z+\eta(a_i z+b_i),\quad
 (a_0,a_A,a_B)=(0,-d(1+r)/F,-d(1-r)/F),\quad
 (b_0,b_A,b_B)=(0,d,b).
$$

The parameter $b$ is adjustable near $-d$. The common lead logit is $v+(h+1)z$. Write $Z_l=-(b_j-b_i)/(a_j-a_i)$ for the crossings of the three internal edges $l=0A,0B,AB$. As in the second-order proof, all stay a fixed positive distance apart and away from zero. Use signed return parameters $q_l$ near $1+r,1-r,r$, respectively. The five unknowns are $q_{0A},q_{0B},q_{AB},b,s$. All estimates below are uniform on a small fixed neighborhood of their indicated values.

## Return synthesis and accuracy

Use the congruence $P S_L P^t$ of closure.md on the three internal edges, with the order-$m$ factors of the six-filter paper, where $m=\lceil A\rceil$. For clarity each embedded two-by-two block is

$$
 \frac{1}{D_m(\xi_l)}
 \begin{pmatrix}
  \xi_l^m+i/\sqrt2 & 1/\sqrt2\\
  -1/\sqrt2 & \xi_l^m-i/\sqrt2
 \end{pmatrix},\quad
 \xi_l=\frac{z-Z_l}{\sqrt\eta\,H_l}-\nu_l b_m,\quad
 \nu_l=\operatorname{sign}(q_l/(a_j-a_i)),
$$

where $D_m$ is the monic lower-root factor of $1+\xi^{2m}$. Put $W_m=(1+\xi^{2m})^{-2}$, $M_k=\int \xi^k W_m\,d\xi$ for $k=0,2$, and

$$
 b_m=\sqrt{3M_2/M_0},\qquad
 H_l=\sqrt{\frac{g_0|q_l|}
 {2 g(v_*+h Z_l)|a_j-a_i|\, b_m M_0}} .
$$

The congruence adds at most $6m=o(A^2)$ determinant poles. The profiles $W_m$ converge to $\mathbf1_{[-1,1]}$ in all fixed moments by domination for sufficiently large $m$. In particular $b_m\to1$ and all widths stay bounded above and below in units $\sqrt\eta$. The choice using the actual $b_m M_0$ exactly normalizes the linearized charge for each finite $m$.

We give the moment estimates used in solving the equations. For external edges let $T_i=|(P S_L P^t)_{iC}|^2$ and use the reduced charge $J_i$ and entropy $D_i$ with respective normalizations $g_0\eta^2$ and $g_0\eta^3$ in $dz$ units. Thus $J_i=\int T_i(f_i-f_C)\,dz/(g_0\eta^2)$ and $D_i$ inserts the logit gap and divides by an extra $\eta$. Define

$$
 j_i=\int_{sJ_i^{\rm win}} (u-b_i)\,du,\qquad
 e_i=\int_{sJ_i^{\rm win}} (u-b_i)^2\,du,
$$

where $J_i^{\rm win}=[p_i,p_i+1]$ denotes the geometric interval and $u=z/\eta$. Then

$$
 \begin{aligned}
 J_i&=j_i+O(\eta+w e^{o(L)}),\qquad
 D_i=e_i+O(\eta+w e^{o(L)}),\\
 J_i-D_i&=j_i-e_i+
 O\left(\eta+w^2 e^{o(L)}
       +( |s-1|+|b+d| ) w e^{o(L)}\right).
 \end{aligned} \tag{1}
$$

Indeed on $|z|\le M\eta$ for large fixed $M$ the return matrices have off-diagonal entries smaller than every power of $\eta$ because $|\xi_l|\gtrsim1/\sqrt\eta$. Their diagonal phases preserve all transmission powers to that accuracy. Linearize the Fermi difference there with scaled error $O(\eta)$ and use the raw moment bound of the synthesis theorem. In the difference of the moments the polynomial multiplier in $y$ is $s(s y-b_i)(1-s y+b_i)$, equal at the reference to the endpoint weight with the appropriate sign. The weighted defect gives the improved bound by subtracting that reference polynomial. Outside this region, the total common-lead probability is unchanged by the congruence, and the synthesis tail gives $O(w^2 e^{o(L)}(1+|y|)^{-4})$. Both the occupation and logit differences are bounded by $C\eta(1+|y|)$, so these tails cost $O(w^2 e^{o(L)})$. The external first moments in units $g_0\eta^2$ are $O(\eta)$ as well.

For the internal edges we claim charge and first moments in units $g_0\eta^2/2$ of

$$
 (q_l,Z_l q_l) + O(\sqrt\eta\, e^{o(L)}+w^2 e^{o(L)}),
 \tag{2}
$$

and entropy in units $\eta^{7/2}$ of

$$
 \frac{g_0^{3/2}}{3}
 \frac{|q_l|^{3/2}\sqrt{|a_j-a_i|}}{\sqrt{g(v_*+h Z_l)}}+o(1).
 \tag{3}
$$

Here is a verification of (2) and (3). Near each return crossing on a fixed small neighborhood, $S_L=I+O(\eta e^{o(L)})$ by its tail regularity and normalization at infinity. The other return matrices have diagonal entries $1+O(m\sqrt\eta)$ and off-diagonal amplitudes smaller than every power of $\eta$. The diagonal estimate follows directly from $D_m(\xi)/\xi^m=\prod_k(1-\zeta_k/\xi)$ with $|\zeta_k|=1$. The active off-diagonal amplitude therefore differs from the isolated one by at most

$$
 C(m\sqrt\eta+\eta e^{o(L)})(1+|\xi_l|^4)^{-1}
 +O(w\eta^2 e^{o(L)})+O(\eta^{10}).
$$

Indeed diagonal perturbations of the inner matrix in a two-by-two congruence need at least one off-diagonal entry of the active block to reach an off-diagonal amplitude. This entry is $O((1+|\xi_l|^4)^{-1})$ for $m\ge4$. The off-diagonal perturbation from $S_L$ uses its stronger squared-decay tail. All other internal off-diagonals are bounded by the last two errors. Thus after rescaling, the amplitude comparison costs $O(\sqrt\eta\,e^{o(L)})$ in (2) and $o(1)$ in (3), by integration with weights up to quadratic in $1+|\xi_l|$. For the isolated profile linearize about $Z_l$. Inside the neighborhood,

$$
 f_i-f_j=\eta(a_j-a_i)(z-Z_l)
 \left[g(v_*+h Z_l)+O(|z-Z_l|+\eta)\right].
$$

The leading charge after rescaling is exactly $q_l$ by the choice of $H_l$. In multiplying by $z$, replacing $z$ by $Z_l$ costs $O(\sqrt\eta)$ in the same units by uniform moment bounds. In the entropy, the factor from integrating the square is $M_2+b_m^2 M_0\to 8/3$, while $H_l\to\sqrt{g_0|q_l|/(4 g(v_*+h Z_l)|a_j-a_i|)}$ in the sense of difference tending to zero uniformly. This yields (3).

Away from all return neighborhoods the return matrices have superpolynomially small off-diagonal entries. Their diagonal factors preserve the underlying probabilities up to such errors. Each internal probability of $S_L$ integrates against $1+y^2$ to at most $w^2 e^{o(L)}$ by synthesis. Since the logit and occupation differences are bounded by $C\eta(1+|z|)$, these probabilities give $O(w^2 e^{o(L)})$ in (2) and $O(w^2 e^{o(L)}/\sqrt\eta)=o(1)$ in (3). The superpolynomial errors are harmless also on the unbounded tails because the Fermi difference has an additional uniform exponential bound there. This completes the estimates.

## Five exact equations

Solve the four probe equations and the efficiency equation $D=\frac23 J$, where $D$ includes all entropies in units $g_0\eta^3$ and $J=\sum_i J_i$ uses the common lead. Take $\lambda=\eta^\alpha$ with $1/4<\alpha<1/4+\rho/2$. By (1)–(3), normalized residuals of the five exact equations, using signs as convenient, differ uniformly by $o(\lambda)$ from

$$
 \begin{pmatrix}
  q_{0A}-q_{AB}-2j_A\\
  q_{0B}+q_{AB}-2j_B\\
  q_{0A} Z_{0A}-q_{AB} Z_{AB}\\
  q_{0B} Z_{0B}+q_{AB} Z_{AB}\\
  \sum_i ( e_i-\tfrac23 j_i )
 \end{pmatrix}. \tag{4}
$$

The vector in (4) vanishes at $(1+r,1-r,r,-d,1)$. Its derivative is uniformly invertible there as $d\to1$. Indeed eliminate $q_{0A},q_{0B}$ by the first two equations. The third then solves for $q_{AB}$ because $Z_{0A}-Z_{AB}=-F/((1+r)r)\ne0$. In the fourth, an equivalent residual after elimination is

$$
 d j_A+b j_B .
$$

To see the equivalence, multiply the third and fourth by $a_A,a_B$ respectively and add, using $(a_B-a_A)Z_{AB}=d-b$. The sum is $-2(d j_A+b j_B)$. Since $a_B\ne0$, this replacement is nonsingular. The derivatives of this compatibility condition and of the last equation in $(s,b)$ at reference are

$$
 \begin{pmatrix}
  2d^2&1/2+d\\
  1&-1/3
 \end{pmatrix}.
$$

In fact $\partial_s j_i=\partial_s e_i=p_i+1$ there, and $\partial_b j_B=\partial_b e_B=-1$. The determinant is bounded away from zero.

The normalized exact equations are continuous because $S_L$ is fixed for each $\eta$ and all remaining parameter dependence is through the displayed coordinate change, rational congruences and Fermi states, with integrable tails. On a ball of radius $\lambda$ around reference subtract the exact residual times the inverse reference derivative from the identity map. The uniform $o(\lambda)$ perturbation and uniform second derivative bounds on (4) show that the image lies inside this ball for small $\eta$. Brouwer gives an exact zero. In particular all parameter errors are $O(\lambda)=o(\eta^{1/4})$.

## Gain and pole count

At the exact zero the sums of the ideal differences satisfy

$$
 \sum_i(j_i-e_i)=1/2+O(\lambda^2)=1/2+o(\sqrt\eta)
$$

by the derivatives just calculated. Formula (1) has $o(\sqrt\eta)$ error in its last line. Let $B$ denote the limiting quantity in (7) of the second-order paper at $d=1$ and $T_0=T_H$ for the chosen $f,r$. Equations (2)–(3) then give

$$
 J-D=1/2-(B/g_0)\sqrt\eta+o(\sqrt\eta).
$$

At the exact efficiency equality, $J=3(J-D)$. Thus actual power satisfies

$$
 \frac{P}{K_*\delta^2}
 =\frac{2J}{(1-\delta)^2}
 =3-6(B/g_0)\sqrt\eta+o(\sqrt\eta).
$$

The heat is positive for all sufficiently small $\eta$ by positivity of $J$. Optimize $f,r$ as in the second-order theorem to obtain the claimed coefficient. The determinant degree is at most $(11/(8\pi^2)+o(1))(1/2+\rho)^2 A^2$. Letting $\rho\downarrow0$ by diagonal selection proves the upper budget, since $A=\log(1/\delta)+O(1)$ and the power coefficient is independent of $\rho$.
