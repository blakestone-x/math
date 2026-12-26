# Independent audit of smooth-tail.tex

I checked the 442-line draft in smooth-tail.tex, including the approach with a fixed vector field and varying coordinate, on 26 December 2026. I found no substantive gap. One convenient explicit choice of the sectors and some ways to simplify the construction are recorded below.

## Initial law and common domains

The starting correction at exponent two guarantees exactly the first logarithmic term of the bare integral, even if the coefficient of the pure second inverse power changes. To see the claimed remainder order, the dyadic part at infinity has an ordinary Laurent expansion, and the exponent-two Pareto part is a rational combination of powers and \(\log(1+w/R)\). Its primitive and the order-two correction also have expansions to arbitrarily many orders with log-polynomial coefficients. The finite ODE calculation for each order works with these terms, with an angular margin. A shift of size \(O(1)\) or the factor \(1+\delta/r\) changes a term \((\log r)/r^2\) only beyond second order. This gives exactly \(C=2\epsilon R^2>0\) in front of \(I_2\).

* Choose \(\tau<\min(h/8,\delta_{\rm old}/8,\nu/4)\) sufficiently small. The old pole is then exterior, and the denominators \(e^t r+y\), \(y\ge1\), stay away from zero with angular margin in the entire sector needed for the new integral \(I_j\). This last choice can be made explicit because the inequality \(\delta<e^{-M}/2\) by itself only constrains the coefficient substitution.
* The quantity \(g_0\) is meromorphic on the larger sector, and its perturbation is bounded holomorphic there. For the inverse use fixed small disks at infinity and the implicit function theorem on a compact remainder. At the old divided differences the denominator divided by \(w-B(w)\) has a simple pole at \(r=0\), since the residue of the pole in \(g_0\) is nonzero, \(B'(h)>0\), \(h>0\), and \(g'(h)>0\). Multiplication by \(r\) near zero thus gives the claimed stability. Elsewhere the denominator stays away from zero on compact sets, and at infinity the divided differences tend to one uniformly. No convexity of the large sector is required.
* The reduction from \(\delta_{\rm old}\) to \(\delta=p\delta_{\rm old}\) is exact since \(z'=pz/(1-(1-p)z)\) has \(z'/(1-z')=pz/(1-z)\). The new coefficients are strictly positive for \(0<p<1\).

## Matching moments and constructing the coordinate

The Gram matrix on \([1,2]\) is positive definite because the finitely many distinct powers of \(u\) are linearly independent. The omitted tail moments are \(O(1/L)\) with largest exponent \(-2\). Hence the bounded correction produces \(1/2\le f\le2\) there. Each scale contributes
\[
   [z^n]\big[-1/(y+\ell z/(1-z))\big]
       =\ell y^{-2}(1-\ell/y)^{n-1}.
\]
The interval \([n,2n]\) supplies the lower bound uniformly. For the upper bound rescale \(y=nv\) and use \(\min(1,N/(nv))\le\max(1,1/v)\min(1,N/n)\). Both estimates include \(n=1\).

The moment at \(j=-1\) removes the singularity of \(\Phi(x)/x\) at \(x=0\). The remaining moments remove exactly the first \(k-1\) inverse powers of \(\Phi\). The residual integral
\[
   C(-1)^{k-1}x^{1-k}\int_1^\infty
            (1-f(u))/(u(x+u))\,du
\]
has its first term at order \(k\), linear in \(\log x\). Integrating twice from infinity is valid also for \(k=2\). The vanishing constants are independent of the ray, by the arc bound for \(F_*''\) and then for \(F_*'\). The slit plane is simply connected, so these primitives extend to the entire stated domain. The scaled arguments \(\mathcal U/N\) remain uniformly separated from the slit and have an angular margin at infinity for large \(N\). Thus \(v_N\) and its derivative bounds follow by scaling and Cauchy.

The signs in \(\mathcal D\) can be checked from the positive and negative normalized integrals of \(v'(e^t r)\). Their difference is \(\int K_1(t)e^t r v''(e^t r)\,dt\). Also \(w v_N''(w)=N^{-k}\Phi(w/N)\). After \(y=Nu\) the lower limit of the transform difference is \(1/N\), and the integrand vanishes for \(u<1\). This proves the exact linear identity.

## Taylor estimate and cancellation

At fixed \(w\), write \(D=g(w)-g(B(w))\) and \(U=g(A(w))-g(w)\). The first variation of \(U/(mD)\) is the one displayed in the draft. Since \(D\asymp u\) in modulus and the increments in \(U,D\) are \(O(u^{1-k}\ell^D)\) in the draft's log-power notation, the quadratic remainder has order \(u^{-2k}\) times logs. The coefficients of the first variation have expansions through \(r^{-2}\) with polynomial log coefficients. In the substitution of \(v(X_i)\), the derivative times the error in \(X_i=m^i r+p_i(\log r)+O(u^{-1}\ell^D)\), and the second derivative times the squared displacement, are both \(O(u^{-k-1}\ell^{D'})\). Multiplication by the leading \(1/r\) gives the required order \(u^{-k-2}\).

At fixed \(r\), the new inverse \(w'\) has \(g(w')=r-v(r)+O(u^{-k}\ell^D)\). Multiplication by \(\mathcal L_g'(r)=\text{const}\,r^{-2}+O(u^{-3}\ell^D)\) gives exactly another term in \(v(r)/r^2\) plus admissible remainders. Evaluating the first variation at this displaced argument costs \(O(u^{-2k}\ell^{D'})\) by differentiating that variation. The endpoint \(k=2\) uses equality \(2k=k+2\), sufficient with the adjustable power of \(\ell\). I see no dependence of the fixed polynomials in the Taylor estimate on \(N\).

* When \(u\ge N\), the argument \(m^{-1}r/N\) can still have modulus below one. It stays above \(1/m\). This is a fixed compact transition range where the remainder estimates follow by enlarging the constants, as noted in the draft. Expanding the next Taylor terms produces one polynomial \(Q_N\) with coefficients bounded by fixed powers of \(1+\log N\).
* Applying \(\mathcal D\) to \(w^{-k}p(\log w)\) gives diagonal \(k(k+1)\int K_1(t)e^{-(k+1)t}dt>0\). The sign in removing \(Q_N\) is correct. For \(u\le N\) the polynomial growth \( (1+\log N)^D \) is absorbed since \((u/N)^{k+1}(1+\log(N/u))^D\) is bounded. For \(u\ge N\) the correction differs from its homogeneous leading term by \(O(Nu^{-k-1}\ell^D)\) before division by \(r\). Its lower-order impact on the nonlinear variation is \(O(u^{-k-2}\ell^D)\). The anchoring term at \(h\) contributes still less. Hence the error retains the uniform factor \(\min(1,N/u)\) even across \(u=N\).
* At fixed \(N\) the compact \(y\)-range discrepancy between \(I_{k,N}\) and \(LN I_{k+1}\) is analytic at infinity with zero constant limit. Thus the induction to order \(k+1\) has a positive main coefficient \(CLN\). The pure inverse powers may change and have no coefficient effect in the contour estimate.

## Limit and lower envelope

On the two rays \(u=|r|\ge \tau/2\) and the exponential contour bound holds for the fixed \(\delta\). The subtraction of inverse powers inside the integral contributes zero since the resulting rational terms have no residue at zero. Scaling \(u=nv\) leaves an integrable factor \(e^{-c/v}v^{-k-3}(1+|\log v|)^D\max(1,1/v)\). Consequently the error is smaller than the positive linear integral by \(O((1+\log n)^D/n)\) uniformly in \(N\). Dominated convergence in the norm with weight \(n^{k-1}\) follows from the summable \(n^{-2}\) envelope. The lower bound by any prescribed positive superpolynomially decreasing sequence times a constant survives each step by finite-index continuity and the independent large-index margin. Its product of factors is positive. The limit \(g_\infty\) has the needed derivative at infinity from the uniform bound on its perturbation and Cauchy, and the exact field and both cost conversions meet the embedding hypotheses.

## Simplification options

The direct alternative in primitive/allfinite.tex starts at \(q=5/4\) and raises the tail by less than one at a time. It treats arbitrary prescribed final exponents and the single law with all moments in the same induction, without the earlier complex-amplitude contraction. Its primitive corrections decay at infinity, so the polynomial equations for logarithmic cancellation are triangular exactly. This obviates both all-moments.tex and smooth-tail.tex if a single proof is desired. The coordinate proof here has the separate virtue that the vector field remains fixed for the entire limiting argument. The initial \(q=2\) only needs a ratio expansion with the correct sign of its first logarithm. If this coordinate method is retained separately, a proof of positivity at \(q=2\) could use a direct contour subtraction of the first log's constant part at the coefficient scale, leaving \(\log(r/(1+n\delta))\) in the integrable estimate. The full higher-order finite correction would then be unnecessary for this special starting exponent.
