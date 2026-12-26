# Independent review of late pole encounters and their weight dependence

26 December 2026. I first worked from the two-cycle and moving-weight results, before reading pole-depth.tex. I recovered the same positive correction \((7+10j)/(3\sqrt3)\) in units with \(d=1\). My checks include the signs of both terms, the uniformity in the depth, and the minimization over all competing trajectories.

## Independent calculation

Use the rescaling \(d=1\), set \(t=1/m\) for this calculation, and write \(w_n=z(t_\infty+n)\), \(\delta_n=w_n-\zeta_n\), \(D_n=\zeta_n-\zeta_{n-1}\). Derivatives of the forward map at the cycle give
\[
 \delta_{n+1}=(1/r_n-\bar r_n)\delta_n+\delta_{n-1}
        +O(m|\delta_n|(|\delta_n|+|\delta_{n-1}|)).
\]
All the \(\delta_n\) are \(O(t)\). Bounding \(|\delta_n|\) in terms of the neighboring errors using the large coefficient, and taking a supremum over later indices, gives \(\sup_{k\ge n}|\delta_k|\le Ct|\delta_{n-1}|\). With \(d_n=\delta_n+r_n\delta_{n-1}\) the recurrence becomes \(d_{n+1}=d_n/r_n+O(m|\delta_n|(|\delta_n|+|\delta_{n-1}|))\). Iteration toward the bounded future gives \(d_n=O(t|\delta_{n-1}|^2)\). Consequently the true center discrepancies obey \(\delta_n=-r_n\delta_{n-1}(1+O(|\delta_{n-1}|))\). The relative error is summable over all depths. In particular \(\delta_{2j}=\delta_0 r^{2j}(1+O(t))\), and the initial leading constant \(m\delta_0\) tends to \(E=2\chi/3\).

I used the logarithmic second derivative \(\psi_n''/\psi_n'\) of the time chart, subtracting the corresponding quantity for the stationary chart. The leading contribution of each new inverse branch, divided by the center discrepancy, is
\[
 C_n=\frac1{D_n}\left(\frac{A''(\zeta_n)}{A'(\zeta_n)}
                                      +\frac2{D_n}\right).
\]
In deriving this expression the graph difference at \(\zeta_n\) has first derivative equal to its own value times \(1/D_n+O(t)\). This is why the terms from the denominator in the branch variation cancel to the needed order. The previous curvature changes sign after normalization by the next center discrepancy. Thus each pair adds \(C_2-C_1\), tending to \(2i\,\Im C_*\). It would be incorrect to discard these terms as uniformly small merely because each unnormalized branch has small second derivative.

At \(p=1/2\) the exact constants I obtain are
\[
 A_*'(\xi_0)=3\chi/2,\quad A_*''(\xi_0)/A_*'(\xi_0)=-5+i\sqrt3,
 \quad C_*=\tfrac13+5i/\sqrt3,\quad
 (J_0-J_*)/E=-\tfrac53+2i\sqrt3 .
\]
Here \(\xi_0=\chi^2\), \(\xi_1=\overline{\xi_0}\). Using \(D=\xi_0-\xi_1=i\sqrt3\), \(s=-1-\xi_1=-\bar\chi\), my initial and per-pair terms in the normalized displacement are, respectively,
\[
 \chi E\left(\frac{s}{D}+\frac{s^2}{2}\frac{J_0-J_*}{E}\right)
       =-\frac89+\frac{7\sqrt3}{9}i,\qquad
        i\chi E s^2\Im C_*=\frac{10\sqrt3}{9}i.
\]
Their imaginary parts give the coefficient in the manuscript, with the same sign for both contributions.

## Checks of pole-depth.tex

* All nonselected targets except the odd-stage pole have a fixed positive projection gap as \(p\to1/2\). Shrinking the disks by fixed amounts therefore places all such departures strictly above the vertex. In a pole disk the predecessor is separated from every possible current value, and the multiplier is uniformly large off the pole, forcing escape. Every finite winning candidate is thus an exact pole hit with no prior event. A sequence departing later and later converges only to the vertex by the shrinking chart diameters. The closure argument correctly accounts for all possible boundary points there.
* The stationary two-chart contraction preserves value and first derivative at the cycle. The inverse-branch third derivative is \(O(m^{-3})\) by the inverse derivative formula. Its contribution after division by \(r_n\) is \(O(m^{-2})\). The quadratic term from the outer stationary chart costs \(O(m^{-2})\) as well, since its quadratic coefficient is \(O(1/m)\) and the inner displacement is \(O(1/m)\). This proves the stated curvature formula on any fixed target disk lying inside the chosen larger disk.
* The graph variation is exactly \(f_t'(w)(w-z)E_n(z)/(z-g(z))\), with positive sign. The large fixed disk in the induction can be kept the same at every index since \(z\) remains near the appropriate cycle center. The bound \(\|E_n\|\le C_0 |e_n|\) closes because evaluation at the next center has affine coefficient \(-1\), so the denominator never develops cancellation. At that center the propagated perturbation is \(O(|r_n e_n|)\). The sharper relative error \(O(|e_n|)\) is needed for the infinite product, and follows from the derivative comparison there. The result \(e_{2j+1}=r^{2j}e_1(1+O(1/m))\) holds uniformly for unbounded \(j\).
* In the evolution for \(Y_t\), the logarithmic derivatives of \(E_n\) and \(z-g(z)\) at \(\zeta_n\) agree up to \(O(1/m)\). The ratio of their normalized values at \(z=\zeta_n+O(1/m)\) therefore has relative error \(O(m^{-2})\), uniformly even at very small \(e_n\). Inserting the stationary chart and its inverse gives
\[
 (w-z)\varphi_{n+1}'(w)
   =-D_n+(1-r_n-k_{n+1}D_n)s+\tfrac12 k_{n+1}s^2+O(m^{-2}).
\]
The initial derivative estimate \(Y_t'=1+t e_n/D_n+O(|e_n|/m)\) bounds the next two derivatives by \(O(|e_n|/m)\) by Cauchy on smaller fixed disks. Thus the extra products in the second derivative of the evolution cost \(O(|e_n|^2/m)=O(|e_n|/m^2)\). This proves the required precision in the curvature.
* The recurrence for \(Q_n=P_n''/P_n'\) and division by \(e_{n+1}\) give a multiplicative bound \(1+O(|e_n|)\) and bounded forcing, hence \(\|Q_n\|=O(n|e_n|)\). At the center the change of argument is \(O(|e_n|/m)\); after division the error from this change is \(O(n|e_n|/m)\). The multiplicative correction costs \(O(n|e_n|)=O(1/m)\). The additive term is \(-k_{n+1}/(r_nD_n)+O(1/m)\). At other points the argument is \(O(1/m)\) and the corresponding bound is \(O(n/m)\). This last bound compares a general point with the center in a single step, so it is not summed \(n\) times.
* Differentiating the centered charts gives \(a_{n+1}^0/(r_n a_n^0)=1+e_n/D_n+O(|e_n|/m)\). The product defining \(\Lambda\) converges to a nonzero factor, and all terms after the first omitted one cost \(O(|e_n|/m)\). The preimage discrepancy at the limiting time is \(O(|e_{n+1}|)=O(|e_n|/m)\) by inverse contraction. The quadratic error on exponentiation is \(O(n^2 |e_n|^2)\), negligible relative to \(n|e_n|\) uniformly in \(n\). My calculation above agrees with the resulting normalized heights.
* The original existence proof needs only continuity. The functions \(H+2\Delta_j\) change sign successively to the left of the first zero of \(H\). At the chosen \(p_j\), earlier candidates lie above the vertex since successive \(\Delta\)'s decrease by factors \(O(m^{-2})\). Later candidates lie closer to the vertex by the additional \(r^{2j}\) scale in the unnormalized heights. At an adjacent equality \(H=(r^2 c_{j+1}-c_j)/(1-r^2)\), the range \([-2\Delta_j,-0.8\Delta_j]\) and the stated separation from both earlier and later candidates follow for all sufficiently large \(m\). The two pole times are distinct, as they have different indices for the first event. This proves the existence statements without requiring uniqueness of the weights.

## Parameter dependence and uniqueness in cascade.tex

Before reading the extension I obtained a monotonicity argument using a positive analytic normalizing factor
\[
 b_0(p)=V'(M)/(3m p h^2),\qquad x=r_1r_2,\qquad
 Z_j=(T_j-t_\infty)/(b_0 x^j)
\]
in the rescaled coordinates. The initial chart and the summable derivative errors give, uniformly on a fixed small complex disk in \(p\),
\[
 Z_j=\chi(-1-\xi^-)+O(1/M),\qquad
 \xi^-=\frac{h\bar\chi}{1-h\bar\chi}.
\]
Here \(\xi^-\) is the holomorphic continuation of the lower target. Cauchy thus gives derivative \(2/\sqrt3+O(1/M)\) for \(\Im(Z_j-x Z_{j+1})\) on the shrinking real weight interval. This yields strict monotonicity of every normalized adjacent difference independently of the depth. The manuscript achieves this with the more precise normalization by \(|\Lambda|\) and controls the residual derivatives as well.

1. On a sufficiently small fixed complex disk about \(1/2\), the branches of \(h\) and \(\beta\) are regular and nonzero, and all target separations persist. The shift \(\lfloor V(M)\rfloor\) works for the whole disk even as the real fractional phase wraps through zero. The margin in the comparison of the preceding limiting abscissa with \(m\) is uniform because its exponent is half the exponent at the crossing, up to \(O(1)\) in the logarithm. At any fixed shifted index the trial construction is holomorphic also in the weight, since the local factor \(B\) at the origin has \(B(0)=p/d\ne0\) in original units. The logarithmic inversion near the first root uses a common branch and \(V'\) of order \(1/M\). The inverse-branch maps on large fixed disks, and the chart contractions on those disks, continue by the same modulus inequalities. Reflection of the two labels gives \(x^\#=x\). Equality of the moduli of \(r_1,r_2\) off the real axis is unnecessary.
2. I flagged the change of coordinate in the leading coefficient. The revised formula correctly uses
\[
 \Lambda=\frac{d\,V'(\log\lambda+\log\xi)}{m A'(\xi)\xi^2}
                            (1+O(m^{-\epsilon}))
\]
with \(\lambda,A,\xi\) in original units, since the inverse time derivative in \(z/d\) is \(d\) times the derivative in \(z\). The real phase is unaffected. The factor \(d/(m A'(\xi)\xi^2)\) is exactly \(\chi/(3m p h^2)\), so normalization by the analytic square root of \(\Lambda\Lambda^\#\) gives \(\chi+O(1/M)\) on the fixed complex disk. There is no branch ambiguity after choosing the positive real normalization.
3. The limit \(t_\infty\) is holomorphic by contraction of the nested inverse charts, uniformly on smaller parameter disks. The quotient by \(\Lambda x^j\) is bounded after cancellation of the exact paired factors. The estimates on \(e_n,Q_n,a_n^0\) require only modulus bounds and the initial nonzero coefficient on the complex disk. In particular \(c_j/x^j=O((1+j)/m)\) there. Taking the reflected imaginary part preserves this bound because \(x^\#=x\). Cauchy yields the same estimate on the derivative of the quotient. Thus \(c_j'=O((1+j)^2 |x|^j/m)\) on the real interval, uniformly small for all depths, and tending uniformly to zero as \(j\to\infty\) with \(m\) fixed.
4. The leading real expression for \(H\) has derivative \(\sqrt3 h'(1/2)/2=2/\sqrt3\) at \(1/2\). Its holomorphic error of size \(O(1/M)\) has the same derivative bound on a smaller disk. This proves \(H'>0\) throughout the real window and the same for \(H+d_j\) at every depth, where \(d_j=(c_j-xc_{j+1})/(1-x)\). The inequalities for \(c_j\) imply \(d_j>0\) and \(d_{j+1}/d_j=O(m^{-2})\). Their endpoint signs and strict ordering force unique increasing zeros tending to the zero of \(H\). Before the first crossing heights increase with the index, and between crossings they first decrease and then increase. At or above the accumulation weight they decrease to the vertex. Thus the adjacent comparisons exhaust the full minimization. At equality the derivative of the actual difference is \(|\Lambda| x^j(1-x)(H'+d_j')>0\), so every crossing is transverse.

## Large depth at fixed mean and the envelope

* Dividing the graph difference by \(e_n\) removes its shrinking overall scale. For a bounded graph variation \(U\) with center value one, the first variation of the denominator at zero is \(-r_n\), so the normalized limiting operator is the one displayed in cascade.tex. The candidate \(U_n^*=(w-H_n(w))\varphi_n'(w)/D_n\) has value one at the center. Substitution gives \(U_{n+1}^*\) by differentiation of the stationary identity and \(D_{n+1}=-D_n\). The difference operator contracts at order \(1/m\) since its argument is within \(O(1/m)\) of the center and the difference vanishes there. The analytic Taylor remainder of the normalized transition is \(O_m(|e_n|)\). Both estimates are uniform over the closed real window at fixed large \(m\), giving geometric convergence.
* The limiting first variation \(W_n\) in the stationary coordinate follows from the derivative identity \(\varphi_n'(z)H_{n+1}'(w)/r_n=\varphi_{n+1}'(w)\). The normalized logarithmic derivative \(L_n=Q_n/e_n\) then obeys
\[
 L_{n+1}(s)=-L_n(r_ns)-W_n''(s)/r_n+O_m(\eta^n)
\]
for some \(\eta<1\), since \(n|e_n|\) decays geometrically. The sign of the paired contribution to \(L_{2j+1}(0)\) is \(W_1''(0)/r_1-W_2''(0)/r_2\). On differences \(L_n(s)-L_n(0)\), Schwarz's lemma bounds the composed term by \(|r_n|\) times the preceding sup norm. This gives the uniform \(O_m(1)\) deviation needed to isolate the term linear in \(j\).
* The product for \(e_{2j+1}/x^j\) has tail error \(O_m(x^j)\). Integration of the derivative using the new bound gives \(c_j=x^j(j b(p)+O_m(1))\). The term from exponentiating the logarithmic derivative is controlled by boundedness of \(j^2 x^j\). The expression for \(b(p)\) is continuous by uniform convergence, and the estimate in pole-depth.tex implies \(m b(p)\to10/(3\sqrt3)\) uniformly by dividing by \(j\) and sending \(j\to\infty\) at fixed \(m\).
* At the accumulation weight the asymptotic for \(d_j\) has factor \((1-x_*^2)/(1-x_*)=1+x_*\). The derivative of \(H+d_j\) tends to \(H'_*\) between its root and the limiting root. This proves the fixed-\(m\) spacing. For \(m\to\infty\) the same mean-value argument uses the uniform height formula at \(p_\infty\), \(1/(1-x_*)=1+O(m^{-2})\) and \(H'=2/\sqrt3+o(1)\). The resulting coefficient is \((7+10j)/(6m)\) for all \(j\) simultaneously. Evaluation at the limiting weight avoids replacing a depth-dependent power by an uncontrolled factor.
* Let \(a=-H(p)\) and \(u\) be the large solution of \(b_*u x_*^u=a\). For \(j-u\) bounded one has \(j/u\to1\) and \((x/x_*)^j=1+o(1)\) since \(x/x_*=1+O_m(a)\). The normalized summand in the maximum tends to \(x_*^{j-u}(1-x_*^{j-u})\) with uniform additive error on each bounded range. Taking \(1\le j-u<2\) gives a positive fixed lower bound. For \(j-u\) large positive, use \(x^j/x_*^u=(x/x_*)^u x^{j-u}\), which is uniformly small. For \(j-u\) large negative the monotone \(c_j\) exceed \(a\). This proves the reduction to bounded offsets. The maximum is continuous and periodic with a positive minimum, attaining \(1/4\) only when \(x_*^{k-u}=1/2\). The deficit is therefore comparable at fixed \(m\) to \((p_\infty-p)^2/\log(1/(p_\infty-p))\) on the left and vanishes on the right. This gives the asserted second-order Peano expansion despite the accumulating corners and rules out a third-order expansion.

No unresolved gap remains in the reviewed statements. The argument is analytic and has not been formally verified.
