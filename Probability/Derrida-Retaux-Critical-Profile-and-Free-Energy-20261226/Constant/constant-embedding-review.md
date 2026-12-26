# Independent audit of the invariant graph, transit and arbitrary means

I checked the argument in `embedding.tex`, including the asymptotic prefactor and error, and the argument in `allmeans.tex` with the adjacent coefficient and pole sections. I found no blocking gap. The transit estimate can be strengthened by an elementary second-order cancellation, given below.

## Invariant graph and monotonicity

For a positive geometric number of children with mean \(m\), thinning with probability \(u/s\) produces a positive geometric count of mean \(1+(m-1)u/s\) conditional on nonzero count. The residual after the common deduction has the stated parameters by memorylessness. The lattice calculation uses that \(Z/d\) is a positive integer. For positive inputs crossing \(s=\sigma\), the increments from the first subsequent step grow at least geometrically. The lower product bound from \(\mathbb E\log(1+Z)<\infty\) then proves positivity. The uniform derivative estimate follows directly from \(s\omega'(s)/m\le C\mathbb E\min(1,Z/s)\) at large \(s\), since in the lattice case the derivative summand is \((Z/s)(1-d/s)^{Z/d-1}\). On a compact positive escaping set both coordinates have uniform lower bounds by fixed positive multiples of \(m^j\), so the products of relative differential bounds are uniformly bounded. This proves the stated local Lipschitz control of the energy, including on a compact neighborhood of the outgoing graph used at the terminal step.

The graph \(a u=H(s)\) is invariant by the displayed embedding identity. An initial ordinate below it stays below the bounded orbit, and a larger ordinate has a strictly positive gap in the conditional means after one step, which stays positive with that lower bound. This proves exact criticality, including equality \(H(s_0)=a s_0\), which is the endpoint \(p=1\). The comparison with a graph ordinate larger than an admissible ordinary mean uses only the recurrence on positive parameters. At \(s=d\) the next coordinate on the graph is strictly larger than \(d\), so all transverse expansions use \(\omega\) inside its domain of analyticity.

## The transverse cancellation

Put \(E=(a u-H(s))/K(s)\), \(K=H/W\), \(A=\omega/K\) and use a tilde for the next step. Then
\[
 \widetilde E=A(T(s)+K(s)E)
      [T^{-1}(T(s)+K(s)E)-s].
\]
Indeed \(H(T(v))=\omega(T(v))H(v)\) cancels the graph exactly. The coefficient of \(E\) is one since \(A(T(s))=T'(s)/K(s)\). The quadratic Taylor coefficient is
\[
 [E^2]\widetilde E=\frac{K}{T'}
       \left(\frac{T''}{2T'}-\frac{K'}{K}\right).
\]
To check this, differentiate \(A(T)=T'/K\) and expand the inverse to second order. The flow gives
\[
 \psi_t(\sigma+x)=\sigma+x+ct x^2+(bt+c^2t^2)x^3+O(x^4),\qquad
 K=\int_0^1\psi_t'\,dt=1+cx+(3b/2+c^2)x^2+O(x^3).
\]
The integral identity follows from \(W(\psi_t)=\psi_t' W\). Thus \(K=\sqrt{T'}+O(x^3)\). Analyticity gives a quadratic coefficient \(O(x^2)\), strengthening the original bound \(O(|x|)\). Uniformly across the whole compact interval,
\[
                  \widetilde E=E+O(E^2(x^2+|E|)).
\]
At fixed \(s_0<\sigma\) one therefore has \(E_j=\epsilon+O(\epsilon^2)\) until the terminal step. During the bootstrap \(E_j\in[\epsilon/2,2\epsilon]\), the sum of \(x_j^2+\epsilon\) is bounded by a constant times the total conditional mean displacement. The last step has a bounded endpoint, which is enough to obtain the stated sum uniformly. This closes the bootstrap with the improved estimate. The weaker logarithmic estimate in the initial draft also follows as written by integrating \(1/\sqrt{x^2+\epsilon}\).

## Passage integral and constants

The true increment is comparable to \(x_j^2+\epsilon\). Near zero the same quantity at each point of the step is comparable by the size bound, for example by applying the triangle inequality to \(\sqrt{x^2+\epsilon}\). Away from zero the limiting time-one map respects each side of the fixed point, giving a uniform margin on compact sets. Consequently the number of steps is \(O(1/\sqrt\epsilon)\). For the time-one map of \(W+\epsilon\), the derivative with respect to \(\epsilon\) at zero is the variation-of-constants integral in the paper, with expansion \(1+cx+O(x^2)\). With the cancellation above the endpoint error is \(O(\epsilon x_j^2+\epsilon^2)\), hence the per-step time error is \(O(\epsilon)\). This gives
\[
 n=\int_{s_0}^{s_n}\frac{ds}{W(s)+\epsilon}+O(\sqrt\epsilon).
\]
Without the improved cancellation one gets the claimed \(O(\sqrt\epsilon\,|\log\epsilon|)\) by the same calculation.

The normalization of the primitives is consistent. In the variable \(v=x\sqrt{W(\sigma+x)/(cx^2)}\), one has \(x=v-bv^2/(2c)+O(v^3)\). Thus the transformed primitives each have constant shift \(-b/(2c^2)\) in their singular part. These shifts cancel. On a symmetric \(v\)-interval the linear Jacobian term integrates to zero even with \(\epsilon>0\). The constant term contributes the arctangent with leading \(\pi/\sqrt{c\epsilon}\), and integrating the Jacobian remainder against the difference of kernels costs \(O(\sqrt\epsilon)\). Uniformity in the terminal point holds since \(s_n\) lies in a compact interval strictly above \(\sigma\).

At infinity, \(1/W(s)-1/(s\log m)=O(s^{-1-\nu})\), so \(b_\infty=\lim s m^{-\tau_+(s)}\) exists and is positive finite. The conditional means on the outgoing graph satisfy \(\lim m^{-j}s_j=b_\infty m^{\tau_+(s)}\). Their forward differences divided by \(a=m-1\) give the same limit for ordinary means, with no additional factor. Inserting the exact time identity yields the plus sign in \(A_0=b_\infty m^{\tau_-(s_0)}\). The initial defect \(\epsilon=a s_0(p-p_c)/K(s_0)\) gives exactly \(C=\pi\sqrt{K(s_0)/(ca s_0)}\). The improved argument above thus permits a relative \(O(\sqrt{p-p_c})\) error. No assumption of finite ordinary deduction mean was used.

## Arbitrary \(m\) by a range of scales

* The dyadic sum \(D(R)\) has order \(P^{-1}\min(1,(2^P/R)^\alpha)\) for \(R\ge1\), by taking scales adjacent to \(R\) when available and the largest otherwise. On the sector, \(|z+a_i|\) is uniformly comparable to \(|z|+a_i\). The complex derivative bounds and the logarithmic comparison therefore hold with constants independent of \(P,R\). Integrating \(vL'(v)\) along a radius and an arc to \(z\) gives the claimed \(O(|z|/P)\), since \(|z|\) is bounded below on the working sector. The sector exit bootstrap for \(\log z_t\) has strict margins for \(P\) large depending on the fixed \(M\). The time integrals \(I_\pm\) have uniformly positive real parts. The Stieltjes representation for \((1-L_i(z))/(z-2)\) has the correct sign, and its integrated version takes values in a cone of width strictly less than \(\pi\), precluding additional zeros.
* At any scale \(R\), flow and derivative ratios differ from their \(e^{\lambda t}\) comparisons by \(O(\Delta/P)\). This estimate remains valid when \(\Delta/P\) is large because the real parts of the logarithms are uniformly bounded. The comparison in logarithmic coordinates uses a path within the wider sector, so the derivative estimate for \(L'\) is uniform. Differentiating \(I_+/I_-\) gives the stated signs, including the positive weight \(K_R\) on negative times, because the inner integration there is reversed and the two logarithmic derivatives are subtracted. Its total mass is \(M\) by translation of the probability measures.
* In the transfer step \(r=-1/4+t e^{\pm2\pi i/3}\), the translated endpoint \(h+1/2+r\) has argument bounded by \(2\pi/3\). The arc from the positive real axis to this endpoint stays in the sector of the flow. The variable \(1+h+r\) on the arc has modulus comparable to \(1+|r|\), including \(t=0\). Integrating the derivative error first along the real axis and then this arc gives the two logarithms and the factor \(\max(1,(R/\rho)^\alpha)\) stated in the proof. The coefficient contour kernel on the rays may use \(e^{-c n\delta/\rho}\) in place of \(e^{-c(n-1)\delta/\rho}\) by a bounded factor. Substitution \(u=R/\rho\) then gives \(C\delta D(R)/(PR)\). For \(R<2\) the actual range is \(u<2\) and only integrability at zero is needed.
* Choosing \(B_0=1\) and scale \(\delta/b_i\) in the positive comparison gives precisely \(\delta b_i^\alpha(b_i+n\delta)^{-1-\alpha}\) up to fixed constants. Its average is comparable to \(\delta D(R)/R\), since \(b_i\asymp a_i\) uniformly in \(u,P,R\). In particular the local derivative error is a vanishing fraction of the comparison for each coefficient, even when \(R\gg 2^P\). The choice of \(P\) precedes choosing the pole parameter and requires only fixed \(M,\alpha\).
* The pole factorization and coefficient tail argument are compatible with these bounds. The translated sector has a positive uniform buffer in the original flow sector. Possible zeros of \(A,B\) are controlled by uniqueness of the finite trajectories, and at infinity their ratios to the initial state are uniformly bounded away from zero. The second coefficient contour, at \(-3\delta/4\), also satisfies the required strict kernel bound because \(-2\Re r-\delta=\delta/2+t\). The expansion of the flow quotient gives \(\kappa_M\) with the claimed numerator, and the pole factor contributes \(O(1/r)\), negligible for \(0<\alpha<1\).
