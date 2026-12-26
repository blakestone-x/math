# Review of the finite-height response estimate

26 December 2026

I checked the proposition in the first subsection of Multiplier/sharp.tex, including its uniformity over the additional deduction law and the choice of the truncation height. I found no mathematical gap. The conclusions below concern this quantitative response estimate. They do not by themselves verify the separate genericity argument.

## Derivatives in logarithmic coordinates

Write \(a=m-1,\ s=e^\ell\). The first updated conditional mean satisfies \(s_1\ge d+(m_--1)b_-p_-\), and later ones are at least as large. Thus the argument is strictly inside the analytic domain even for the allowed starting value \(s_0=d\). Direct differentiation gives
\[
 \partial_\ell r_d(e^\ell)=-\frac1{s-d},\qquad
 \partial_\ell^2 r_d(e^\ell)=\frac{s}{(s-d)^2}.
\]
Both are bounded in absolute value by \(C r_d(s)\) on this range, by \(r_d(s)\ge1/s\). For \(x=z r_d(s)\), the first and second differentiated kernels are bounded by \(C(x+x^2)e^{-x}\). Thus integration against arbitrary finite signed directions is controlled by their total variation, independently of the support. The strictly positive lower bound on \(Q\) comes from the base contribution, uniformly on the whole segment of mixtures for large \(n\).

Here are the variation recurrences I used to check the argument. For a segment law \(\mu\), let \(g(\ell)=\log Q_\mu(r_d(e^\ell))\) and \(q_D(\ell)=Q_D(r_d(e^\ell))/Q_\mu(r_d(e^\ell))\) for a signed direction \(D\). Use subscripts minus for the previous step and set \(\theta=s_-/s\). The first variation \((x_D,y_D)\) in \((\ell,v)\) satisfies
\[
 x_D=\theta x_{D,-}+(1-\theta)y_{D,-},\qquad
 y_D=y_{D,-}+g' x_D+q_D.
\]
For two directions \(D,E\), the mixed variation \((X,Y)\) satisfies
\[
\begin{aligned}
 X={}&\theta X_-+(1-\theta)Y_-+
       \theta(1-\theta)(x_{D,-}-y_{D,-})(x_{E,-}-y_{E,-}),\\
 Y={}&Y_-+g'X+g''x_Dx_E+q_D'x_E+q_E'x_D-q_Dq_E .
\end{aligned}
\]
All coefficients, including the two mixed law-state terms and the pure second law derivative, are uniformly bounded for total variations at most two by the kernel estimates. The signed identities are derivatives of the finite recursive formulas. They require no positivity of nearby signed measures. A neighborhood of the evaluation point for each finite composition exists by continuity of the positive transform values and the strict domain inequalities. No bound on the radius of that neighborhood is used.

## Height and mixture estimates

A uniform bound \(e^{C_0 n}\) through \(4n\) follows by iterating the bounded linear part first for \((x_D,y_D)\), then for \((X,Y)\) with quadratic forcing. Increase \(C_0\) once to absorb both bounds. Along the segment \(\nu+\zeta(\rho-\nu)\), \(0\le\zeta\le\epsilon\), the resulting log displacement at \(4n\) is at most \(\epsilon e^{C_0 n}\). At the base \(u_{4n}\ge m^{4n}F_0\ge m_-^n\). Consequently the segment has \(u_{4n}\ge m_-^n/2\) for large \(n\) if \(A_0>C_0+1\).

All laws along this real segment are probabilities and \(s_j\ge u_j\) there. The base has bounded support, so \(1-Q_\mu\le C/s+\epsilon\) and \(0\le g'\le C(1/s+\epsilon)\) at large \(s\). For the second bound the additional law contributes only \(O(\epsilon)\) by the uniform differentiated kernel bound. The lower growth factor \((1+m_-)/2>1\) for the ordinary means follows inductively. The two absolute row sums of the linear part are \(1\) and \(1+g'\), hence every late product through \(T=\lceil tn\rceil\) is bounded by
\[
 \exp\big(C m_-^{-n}+C T\epsilon\big).
\]
For each fixed \(t\) this is eventually bounded by two. The first and mixed variations are then bounded respectively by \(O((1+T)e^{C_0 n})\) and \(O((1+T)^3e^{2C_0 n})\). In particular \(C_1=2C_0+1\) suffices in the exponential estimate with a prefactor depending on \(t\). Integration in \(\zeta\) gives the asserted errors in \(v_T\) and \(Dv_T\) once \(A_0>C_1+E+1\), where \(E\) now denotes the requested error exponent. This choice is independent of \(t\). There is no uniform claim over a truncation factor growing with \(n\).

## Computing the derivative at the base

Each discounted future loss is bounded by the corresponding discounted maximum base cost, giving
\[
 0\le u_j-m^j F_0\le\frac{\max\operatorname{supp}\nu}{m-1}.
\]
Summing the update of \(s_j\) therefore gives \(s_j=m^{j-K}+O(j+1)\). Independently \(s_j\le b_+m^j\) since \(u_j\le s_j\). For \(j\le Hn/2\) the product \(Lr_d(s_j)\) is at least a fixed positive constant times \(m_-^{Hn/2}\) for large \(n\). This ensures that all the early forcing and its amplified contributions are doubly exponentially small. Both integer costs are admissible on every allowed grid.

For \(j>Hn/2\), \(H>8\), one has \(r_d(s_j)=m^{K-j}(1+O((j+1)m^{K-j}))\) uniformly. Replacing the floored cost by its real value costs at most \(r_d(s_j)\) in each exponential. For the remaining relative perturbation \(u=O((j+1)m^{K-j})\) in the exponent, the estimate
\[
 |e^{-x(1+u)}-e^{-x}|\le |u|\, x e^{-x/2},\qquad |u|\le1/2,\quad x\ge0,
\]
is uniform even at the much larger cost scales. Replacing the denominator by one costs \(O(m^{K-j})\). The first variations from this specific forcing are \(O_t(n)\) because they are negligible before \(Hn/2\) and all subsequent linear products are bounded. The feedback term \(g'x_D\) at the base is therefore \(O_t(nm^{K-j})\).

The total of these late errors is \(O_{H,t}(n m_-^{-(H/2-3)n})\). For example, choosing \(H>8\) with \((H/2-3)\log m_->E+1\) suffices. The missing left tail of the ideal infinite sum is doubly exponentially small. The right tail is \(O(m_-^{-(t-U-3)n})\) for \(t>U+3\), so it suffices to take \((t-U-3)\log m_->E+1\). This gives the limiting expression \(R_{m,c}(w+K)\) for \(D v_T\) with the stated exponential error. The periodic sum is uniformly bounded on the given compact mean range, including the zero direction at \(c=1\).

Finally \(F_T(\nu)/F_0=1+O(m^{3n-T})\), and integration of the log displacement gives the same ratio at the perturbed law up to an additional \(O_t(e^{-(E+1)n})\). Since the specific log derivative is bounded by the response computation, multiplication using \(D F_T=F_T Dv_T\) gives exactly the claimed normalization by \(F_0\). No passage to the infinite-height derivative of a perturbed law occurs. This is essential for the uniformity over \(\rho\).
