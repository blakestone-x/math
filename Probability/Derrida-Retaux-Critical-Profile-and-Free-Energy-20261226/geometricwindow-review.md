# Internal checks of the bounded-offset and geometric laws

26 December 2026. I first derived the geometric integer case by tilting the finite population \(Z_i\), then read the separate proofs in boundedwindow.tex and geometricwindow.tex. I subsequently extended the geometric calculation to positive lattice steps \(1/b\) and the exponential case. The extension is my contribution. The checks below distinguish the independent calculation from that extension. No formal verification or priority claim is implied.

## Bounded offsets

* The activation coupling gives continuity and convexity of the free energy, by finite-tree supermodularity and passage to the mean limit. At positive energies the function is strictly increasing because \(F(0)=0\). Thus the chosen parameters realizing \(m^{-n} f\) exist uniquely for sufficiently large \(n\), locally uniformly over \(f>0\).
* Fourth moments propagate through a fixed number of steps forward by the full sum. In the reverse direction, a parent dominates \((X_{\rm first}-1)_+\) when the arity is positive. This suffices even with a positive extinction probability. Joint compactness in \(W_2\) uses the fixed square-integrable second component and uniform integrability of the squared outputs. Determination of the joint law by its marginal orbit follows from approximating \(W\) by the population martingale at a fixed earlier level. This does not imply independence of the limiting root from \(W\).
* If one marginal had finite transform at an argument strictly beyond \(m\), backward comparison using any possible arity of at least two would bound the same transform uniformly on the entire past. The resulting first tilted moment tends to zero by pretransition extinction. This contradicts positive free energy by the small-moment argument, which only needs its hypothesis at the current restart.
* In the transmission estimate the path law is size biased only in the arity, with independent ordinary sibling laws. The second-moment upper bound and lower mean give a fixed positive probability of a sufficiently large sibling at each late step by Paley–Zygmund. An initial reserve with a uniform positive probability follows from compactness and unbounded support of every limiting marginal. The independent positive-drift comparison has finite infimum almost surely, giving a uniform success probability for the marked path. Supermodularity permits summing increases from individual leaf changes under a simultaneous monotone coupling. This proves the lower transmission bound, with constants allowed to depend on a compact energy range and fixed offset.
* The monotone coupling attains the ordinary \(W_1\) distance and keeps \(W\) common. Interpolation with the fourth moment gives the \(L^2\) estimate with exponent \(1/3\). For the variance, the replacement of \(F Z_{n+i}\) by \(f_iW\) after division by \(\sqrt{f_i}\) costs \(O(\sqrt F)\) in \(L^2\). The other error is \(O(f_i^{-1/2})\) from centered blocks. Comparing two parameters at offset \(i\), the squared norm of the propagated difference is bounded by \(C(m^i |f-g|^{2/3}+m^{2i}|f-g|^2)\) by conditioning on \(Z_i\). Choosing \(m^i\) comparable to \(1/|f-g|\) gives the stated Hölder estimate.

## Independent finite-population calculation for step one

Write \(x_i\) for the ordinary mean, \(a_i\) for the positive conditional mean and \(b_i=a_i-x_i\). The geometric update of Li and Zhang gives \(a_{i+1}=b_i+m x_i\), \(x_{i+1}=m x_i-\ell_i\) and \(b_{i+1}=b_i+\ell_i\), with \(\ell_i=m x_i/a_{i+1}\). For the tilted law proportional to \(z^{Z_i}\), the next arity is geometric with mean \(m/(m-(m-1)\mathbb E z^{Z_i})\), whose derivative at one is \(m(m-1)m^i\). Differentiating from the left, set \(u_i=m^{-i}x_i'\), \(w_i=m^{-i}b_i'\), \(h_i=m^{-i-1}\ell_i'\). Then
\[
 h_i=\frac{(m-1)x_i b_i+b_i u_i-x_i w_i}{a_{i+1}^2},
 \qquad u_{i+1}=u_i+(m-1)x_i-h_i,\qquad
 w_{i+1}=w_i/m+h_i.
\]
Both derivatives are nonnegative by this update, and their sum is bounded by \(a_i-a_0\). Also \(w_i\le2m/(m-1)\), so \(|h_i|\le(2b_i+2/(m-1))/a_{i+1}\). Since \(x_i'=\operatorname{Cov}(X_i,Z_i)\), direct variance expansion gives the exact identity
\[
               v/F=2(a_n-u_n)-1-F+2\sum_{i\ge n}h_i .
\]
For fixed \(F>0\) the tail is summable because \(a_{i+1}\ge Fm^{i+1}\) and \(b_i\le b_0+i\). It is uniformly summable in the shifted indices with \(Fm^n\) in a compact positive range and \(b_n\) bounded.

The backward update \(x_{i-1}=x_i a_i/(m(a_i-1))\), \(a_{i-1}=a_i-(m-1)x_{i-1}\) separates any pair with opposite orderings, contradicting a common backward limit. For two strictly ordered pairs, the forward ratio of means cannot decrease. Thus the asymptotic energy uniquely identifies the two-sided orbit. The derivative recurrence for differences has limiting coefficient matrix with diagonal \(1/m\), upper-right entry zero and lower-left entry \((m-1)/m\) at the past endpoint. A weighted norm \(|u|+\epsilon|w|\) is strictly contractive there, giving uniqueness for bounded derivative orbits. The limiting transformation \(C_i=a_i-u_i,\ E_i=a_i-u_i-w_i\) gives precisely the derivative equations of the proof with the \(W\)-tilt, including the amplitude \(2C_\infty-1\).

## Extension to all the indicated steps

The second moment in the conditional geometric or exponential mixture is \((2S_i-d)U_i\). This identifies its conditional parameter from the two ordinary moments under a fixed \(W\)-tilt, including the continuous case where convergence of the mass at zero alone cannot be assumed from weak convergence. For the derivative, the change \(m\mapsto(m+r)/(1+r)\) is exact because \(W\) is mean-one exponential. The child tilt parameter is \(r/m\) under the original branching decomposition. The update gives the amplitude \(2C_\infty-d\). The term at \(+\infty\) involving \(U_i-f_i\) vanishes after division by \(f_i\) because \(S_i-U_i\) grows at most linearly in \(i\).

The large-\(m\) separation uses the compact family \(d\in\{0,1,1/2,\ldots\}\). Along \(d\to\bar d\), \(\sigma\to\bar d\) uniformly by \(\sigma-d\le1/\log m\). The area lower bound forces \(S_{-1}\to\bar d\) and hence vanishing coefficients in the past derivative recurrence. The derivative \(\psi'\) is uniformly bounded on \(s>d\), using the explicit exponential bound for \(d\le1/2\) and the elementary \(d=1\) formula. At fixed \(f>0\) the limit \(y=\lim mU_{-1}\) solves \(y\psi_{\bar d}(\bar d+y)=f\). At \(f=m^{-1/2}\) it is zero. The later correction is \(O(1/(mf))\) in both cases. For \(d=1\), the first limit reduces to \(1+2y/(1+y)^2\), in agreement with the independent finite-tilt proof. The gap from the second phase equals \(2y[1-(1+1/(d+y))\psi_d(d+y)]\) and stays positive over the compact parameter set at fixed positive \(f\).

No mathematical gap was found in the two original proofs. The extension to all steps should be cross-checked by a different reviewer.
