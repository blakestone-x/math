# An odd-period dichotomy for a global proper fence successor

December 19, 2026. Independently internally audited.

Under the hypotheses of the [global chord successor theorem, 3686](../continuous-fence-successor-rigidity-3686/theorem.md), fix an odd positive integer \(q\) and an integer winding \(p\). The set
\[
 \{\theta\bmod 2\pi:f^q(\theta)=\theta+2\pi p\}
\]
is either finite (possibly empty) or the full circle. More precisely, at each marked return either the return defect is identically zero on a neighborhood or it has the asymptotic \(c(\theta-\theta_0)^m+O(|\theta-\theta_0|^{m+1})\) for a nonzero real \(c\) and positive integer \(m\). In particular, for rotation number \(1/5\) or \(2/5\), either the wall is a disk or there are finitely many five-cycles, all isolated. This does not exclude the finite-cycle case. No claim for general even period is made.

Let \(X\) be the \(C^{1,1}\) normal-angle support-point parametrization with positive radius \(R=X'\cdot T\). The lift \(f\) is increasing, with \(0<f(\theta)-\theta<\pi\), and satisfies the proper fixed-length chord law everywhere. By 3686, \(f\) is \(C^1\) with positive derivative (and \(R\) is Lipschitz). Put \(\theta_i=f^i(t)\), \(u_i=\theta_{i+1}-\theta_i\), \(b_i=\theta_i'(t)>0\), \(x_i=R(\theta_i)b_i\). Differentiating the globally valid chord law gives
\[
 x_i=C(u_i)b_i+D(u_i)b_{i+1},\qquad
 x_{i+1}=D(u_i)b_i+C(u_i)b_{i+1},
\]
where \(C,D\) are real analytic on \(0<u<\pi\) with \(D>0\), as in 3686/3752/3966. Thus the state \(s_i=(b_i,x_i)^\mathsf{T}\) is transferred by
\[
 T_u=\begin{pmatrix}-C/D&1/D\\ D-C^2/D & C/D\end{pmatrix},
 \qquad \det T_u=-1 .
\]

Fix any marked return \(t=t_0\). Let \(y(t)=(\theta_1(t),\ldots,\theta_{q-1}(t))\) and \(\delta(t)=\theta_q(t)-t-2\pi p\). In a neighborhood of \((t_0,y(t_0))\), define the *forced* closing angle \(\theta_q^*=t+2\pi p\), and form the analytic matrix \(M(t,y)\) as the product \(T_{u_{q-1}^*}\dots T_{u_0}\), with the first \(q-1\) turns defined by the angle variables and final turn \(u_{q-1}^*=\theta_q^*-\theta_{q-1}\). All these turns stay in \((0,\pi)\) upon shrinking. The actual product differs from \(M\) by \(O(|\delta|)\). At the marked return, \(M\) has the state \((1,R(t_0))\) as an eigenvector of positive eigenvalue \(f^q{}'(t_0)\). For odd \(q\), \(\det M=-1\), so near the marked return it has two simple real analytic eigenvalues \(\lambda_+>0>\lambda_-\); the positive eigenline has an analytic vector \(e_+(t,y)\) normalized to first component 1. For example, apply the analytic projector \((M-\lambda_- I)/(\lambda_+-\lambda_-)\) to the marked state and divide by its first component, which is nonzero near the mark.

Since \(R\) is \(2\pi\)-periodic and Lipschitz and \(f^q{}'\) is locally bounded above and below by positive constants, the actual final state is
\[
 s_q=(1+\delta')(1,R(t+\delta))^\mathsf{T}
     =(1+\delta')s_0+O(|\delta|),\qquad s_0=(1,R(t))^\mathsf{T}.
\]
Together with the product comparison this gives \(M s_0=(1+\delta')s_0+O(|\delta|)\). On applying the negative eigenprojector, the factor \(1+\delta'-\lambda_-\) is bounded below by a positive constant, so the negative component is \(O(|\delta|)\). The first-component normalization gives \(s_0=e_+(t,y)+O(|\delta|)\); applying the first component to the approximate eigenrelation then gives
\[
 \delta'=\lambda_+(t,y)-1+O(|\delta|).
\]
Propagate \(e_+\) along the first \(q-1\) transfers to obtain an analytic vector \(F(t,y)\) of predicted first components. These are predicted angular derivatives, so the same error bound gives \(y'=F(t,y)+O(|\delta|)\).

Solve the analytic initial-value problem \(y_*'=F(t,y_*)\), \(y_*(t_0)=y(t_0)\). Set \(d_*'= \lambda_+(t,y_*)-1\) and \(d_*(t_0)=0\); this too is real analytic. On either side of the marked return let \(\int_{[t_0,t]}\) denote unsigned integration over the interval. Lipschitz continuity of the analytic functions on a smaller compact neighborhood and Gronwall prove
\[
 \|y(t)-y_*(t)\|\le C\int_{[t_0,t]}|\delta(s)|\,ds,\qquad
 |\delta(t)-d_*(t)|\le C'\int_{[t_0,t]}|\delta(s)|\,ds .
\]
Indeed the first estimate follows from the integral equation for the difference, and integrating the derivative difference for the second estimate adds one iterated integral over a bounded interval. This argument applies also after reversing the direction of the independent variable. If \(d_*\equiv0\), the second inequality forces \(\delta\equiv0\). Otherwise \(d_*(t)=c(t-t_0)^m+O(|t-t_0|^{m+1})\), \(c\ne0\). Applying Gronwall to \(|\delta(t)|\le |d_*(t)|+C'\int_{[t_0,t]}|\delta|\) gives \(|\delta(t)|=O(|t-t_0|^m)\). The displayed estimates then yield the asserted leading term of \(\delta\), with no additional zero on either side sufficiently close to the mark.

The return set is closed. Each nonisolated marked return lies in its interior by the local result. If the interior is nonempty and not the entire circle, a boundary point of that interior is a nonisolated marked return, hence lies in the interior, a contradiction. If the interior is empty the closed set is discrete and therefore finite. For rotation number \(p/5\) with \(p=1\) or \(2\), a marked return exists by the usual increasing circle lift translation-number argument (a missing zero would give a uniform sign gap for \(f^5-t-2\pi p\) and the wrong rotation number). In the full-circle case the analytic regularity proved below permits applying [3966](../global-exact-five-fence-rigidity-3966/theorem.md); in the other case the period is exactly five and the finitely many marked points give finitely many cycles. No area-minimality is separately required beyond this proper globally valid chord law.

If the return set is full for an odd period, the same analytic ODE shows locally \(y=y_*\) and \(R(t)\) equals the second component of \(e_+(t,y_*(t))\); thus \(f\) and the wall are actually real analytic in normal angle. This observation does not itself rule out finite periodic sets. At even \(q\) the return matrix has determinant \(+1\), and a neutral marked return can have coincident eigenvalues; the negative spectral gap used above is absent.

## Isolated palindromic returns do not cross

A further consequence is that an isolated odd-period marked return with a palindromic turn word has even vanishing order. Precisely, suppose \(u_i=u_{\ell-i}\) with cyclic indices for some integer \(\ell\). The positive multiplier is 1: each \(T_u\) is an involution, reversing the turn word replaces its transfer product by the inverse, and cyclically rotating the word gives a similar product. The palindromic product is therefore similar to its inverse, so its unique positive eigenvalue equals its reciprocal. The finite order \(m\) from the local result is at least 2.

Set \(j=\ell+1\). At the marked orbit, angular lifts satisfy \(\theta_i+\theta_{j-i}=2a\) for a constant \(a\), since the difference between consecutive such sums is \(u_i-u_{\ell-i}=0\). Reflect the whole wall in a line directed by the normal angle \(a\), and reverse the original successor in forming the successor of the reflected wall. Its lift is \(\widetilde f(t)=2a-f^{-1}(2a-t)\), which has proper positive advances and satisfies the reflected chord law. At \(t_0\), the original and reflected successors have identical marked lifted orbit angles. Thus their local analytic comparison functions are identical, since the equations for \(y_*\) and \(d_*\) use only the length, the winding, and those angles. In particular their return defects have the same leading coefficient \(c\) and order \(m\).

Write \(g=f^q-2\pi p\), so the reflected defect is
\[
 -[g^{-1}(2a-t)-(2a-t)].
\]
At the partnered point \(t_j=2a-t_0=f^j(t_0)\), the defect \(g-\mathrm{id}\) has order \(m\) and the same leading sign as at \(t_0\): \(f^j\) conjugates \(g\) to itself and has positive derivative. Since \(g'(t_j)=1\) and \(m\ge2\), the inverse defect \(g^{-1}-\mathrm{id}\) has opposite leading sign, at the same order, by the inverse identity \(g^{-1}(s)-s=-(g-\mathrm{id})(g^{-1}(s))\). The outer negation flips this sign back; the input \(2a-t=t_j-(t-t_0)\) acquires an additional factor \((-1)^m\). Equality of the original and reflected leading signs forces \(m\) even, so the defect does not change sign locally. Consequently an odd-period return defect that changes sign somewhere cannot do so at a palindromic isolated mark. This neither forces sign change nor classifies nonpalindromic periodic words.

The independent reconstruction checked the analytic spectral projection, two-sided Gronwall, and compact return-set argument. The palindrome refinement uses the lifted reflection and inverse formulas above. The result is not a disk-rigidity theorem for arbitrary rational rotation number.
