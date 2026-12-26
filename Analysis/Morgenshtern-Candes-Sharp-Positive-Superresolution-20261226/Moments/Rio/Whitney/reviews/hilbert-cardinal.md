# Removing separability in the scalar C² Whitney theorem

This is an independent proposed supplement. The same local Whitney condition implies realization of the entire real jet by a Fréchet \(C^2\) function on a Hilbert space of **arbitrary density**. Smoothness of all orders off the set is not asserted in this supplement. The key point is to avoid a multiplicative loss in the Hessian bound across a transfinite induction. A logarithmic interpolation over projection tails, a Hardy estimate, and the curvature budget left by the discarded coordinates give this. I include a separate optional refinement of the approximation constant at the end. The main extension does not require that refinement. Independent adversarial review is warranted.

## The approximation step

For a real Hilbert space \(H\), finite radii \(0<r<R\), and scalar \(f\in C^{1,1}(B(0,R))\) with \(\operatorname{Lip}(Df)\le1\), the following suffices. There is an absolute \(C_0\ge1\) such that for every \(\epsilon>0\) we can find \(g\in C^2(B(0,r))\) with
\[
 |g-f|+\|Dg-Df\|\le\epsilon,\qquad
                      \|D^2 g\|\le C_0+\epsilon. \tag{1}
\]
Here and below comparisons hold everywhere on the smaller open ball. The radius margin can be arbitrarily small. The separable result of approximation.tex gives the base, with some \(C_0\): the proof only needs a convolution radius less than \(R-r\), and compactness of each finite-dimensional projected closed radius \(r\) ball in the input domain. In finite dimensions use ordinary centered convolution. Subtract and later reattach the affine Taylor polynomial at zero, so that \(f(0)=0,\ \nabla f(0)=0\).

Assume (1) for spaces of density below an uncountable cardinal \(\kappa\). Choose an orthonormal basis of \(H\) indexed by the initial ordinal of \(\kappa\). There is an increasing continuous chain of closed subspaces \(E_\xi\), \(0\le\xi\le\kappa\), with \(E_0=0,\ E_\kappa=H\), density less than \(\kappa\) for \(\xi<\kappa\), such that
\[
             \nabla f(E_\xi\cap B(0,R))\subseteq E_\xi. \tag{2}
\]
At successors, append the next basis vector, and repeatedly adjoin gradients at points in the open ball of the current closed span, taking the closed span after each such step. Take the closed union after countably many steps. At limits take the closed union. Continuity of the gradient gives (2), and continuity of the image of a dense set in each subspace bounds the density at stage \(\xi\) by \(\max(\aleph_0,|\xi|)\). This also works at singular \(\kappa\); no cofinality assumption is used.

Use \(P_\xi\) for orthogonal projections onto \(E_\xi\), \(Q_\xi=I-P_\xi\), \(B_\xi=P_{\xi+1}-P_\xi\) for \(\xi<\kappa\). For each \(x\in B(0,r)\) and unit \(v\) put
\[
 a_\xi=\|Q_\xi x\|^2,\quad b_\xi=\langle Q_\xi x,Q_\xi v\rangle,\quad
 c_\xi=\|Q_\xi v\|^2 .
\]
The projection differences \(B_\xi\) are mutually orthogonal and sum strongly to \(I\). In particular \(a_\xi-a_{\xi+1}=\|B_\xi x\|^2,\ c_\xi-c_{\xi+1}=\|B_\xi v\|^2\), with these summing to \(\|x\|^2,1\). The mixed differences are inner products of the corresponding two blocks. At all limit ordinals the projections converge strongly from below. At fixed \(x,v\), only countably many nonzero blocks occur.

## Weights and the three estimates

Fix a smooth nonnegative function \(\psi\) supported in \((0,1)\) with integral one. Take \(M>1\), \(0<A<B<1,\ B/A=e^M\). Define
\[
 \rho(s)=\frac{1}{Ms}\psi\!\left(\frac{\log(s/A)}{M}\right),\qquad
 \Phi(s)=\int_s^\infty \rho(u)\,du\qquad(s\ge0),
\]
extending \(\rho\) by zero. Then \(0\le\rho\le C/(Ms)\), \(|\rho'|\le C/(Ms^2)\), \(|\rho''|\le C/(Ms^3)\), and
\[
 s|\rho'(s)|\le \rho(s)+\frac{C}{M^2s}\mathbf1_{[A,B]}(s).
 \tag{3}
\]
For each \(\xi<\kappa\) let \(w_\xi=\Phi(a_{\xi+1})-\Phi(a_\xi)\), and include an initial option of weight \(\Phi(a_0)\). For uniform notation call each interval \((a_{\xi+1},a_\xi)\) a step \(i\), with lower endpoint \(a_i^-=a_{\xi+1}\), upper \(a_i^+=a_\xi\) and analogous \(b_i^\pm,c_i^\pm\). For the extra initial option take lower endpoint corresponding to \(P_0\), upper endpoint \(+\infty\), with products containing \(\rho,\rho'\) at infinity zero. Write \(\delta_i h=h_i^+-h_i^-\). Each \(w_i=\int_{a_i^-}^{a_i^+}\rho\). The intervals are disjoint and cover the positive axis up to a null set, since the finite lengths sum to \(\|x\|^2\). Thus weights are nonnegative and sum to one. For the corresponding lower projection \(P_i^-\) the tail norm squared is \(a_i^-\), and \(c_i^-=1-\|P_i^-v\|^2\).

For fixed \(x,v\), the derivatives satisfy
\[
 D_v w_i=2\delta_i(\rho b),\qquad
 D_v^2 w_i=4\delta_i(\rho'b^2)+2\delta_i(\rho c).
\]
The essential bounds are
\[
 \begin{split}
 \sum_i\sqrt{a_i^-}\,|\delta_i(\rho b)|&\le C/\sqrt M,\\
 \sum_i a_i^-\,|\delta_i(\rho'b^2)|&\le C/M,\\
 \sum_i a_i^-\,|\delta_i(\rho c)|&\le\sum_i w_i c_i^-+C/M. \tag{4}
 \end{split}
\]
For the first two define \(z\) on each nonempty bounded interval by \(\langle B_\xi x,B_\xi v\rangle/\|B_\xi x\|^2\) and zero elsewhere. Then \(\int_0^\infty |z|^2\le1\), and \(b(s)=\int_0^s z\) interpolates all \(b_\xi\) at \(a_\xi\) by the orthogonal block sum. It remains constant for \(s>\|x\|^2\). By Hardy's inequality \(\int_0^\infty b(s)^2/s^2\,ds\le4\). For example integrate by parts on finite intervals and use \(b(s)^2/s\le\int_0^s z^2\to0\) at zero. Thus the first sum is bounded by
\[
 \int_A^B \sqrt{s}\,|(\rho b)'(s)|ds
 \le \frac C M\int_A^B (|b|/s^{3/2}+|z|/\sqrt{s})\,ds
 \le C/\sqrt M.
\]
The second is bounded by
\[
 \int_A^B s\,|(\rho'b^2)'(s)|ds
 \le \frac C M\int_A^B (b^2/s^2+|bz|/s)\,ds \le C/M.
\]
For the last bound in (4), split
\[
 \delta_i(\rho c)=\rho(a_i^+)(c_i^+-c_i^-)+c_i^-\delta_i\rho .
\]
The first contribution after multiplying by \(a_i^-\) is at most \(C/M\) in total by telescoping \(c\), including steps with \(a_i^+=a_i^-\). The initial option has zero such contribution. For the second part integrate \(s|\rho'(s)|\) on each step and use (3). This proves (4), in particular the exact coefficient one on the weighted \(c_i^-\). The same calculations omitting the weights \(\sqrt{a_i^-}\) and \(a_i^-\), using \(s\ge A\) on the logarithmic band, give
\[
             \sum_i |D_v w_i|\le C/\sqrt A,\qquad
             \sum_i |D_v^2w_i|\le C/A. \tag{5}
\]
Nonzero weights or derivatives require \(a_i^-\le B\).

## Gluing the projected functions

Choose \(\tau>0\) small after \(A,B,M\) are fixed. Use (1) with accuracy \(\tau\) on \(E_{\xi+1}\) for \(f\) restricted to that space, pulled back by \(P_i^-=P_{\xi+1}\), to get functions \(g_i\). For the initial option use \(g_i=0\). By (2), Taylor expansion at the projected point, and (1),
\[
 |g_i(x)-f(x)|\le\tfrac12 a_i^-+\tau,\quad
 \|Dg_i(x)-Df(x)\|\le\sqrt{a_i^-}+\tau,\quad
 |D_v^2g_i(x)|\le(C_0+\tau)(1-c_i^-). \tag{6}
\]
The factor \(1/2\) is important: \(\nabla f(P_i^-x)\) belongs to \(E_{\xi+1}\), so the first-order term in the discarded coordinates vanishes exactly. The functions, their first derivatives and their second derivatives are uniformly bounded over \(i\) on the ball by (1) and normalization at zero.

Set \(g=\sum_i w_i g_i\). The justification that this is \(C^2\) and may be twice differentiated is given below. By the value bound in (6), \(|g-f|\le B/2+\tau\). Subtracting the common \(f\) in the weight derivative terms shows that the gradient difference is bounded by
\[
 \sqrt B+\tau+C\sqrt B/\sqrt M+C\tau/\sqrt A,
\]
using \(\sum_i a_i^- |D_vw_i|\le C\sqrt B/\sqrt M\). In the Hessian, subtract \(f,Df\) against the derivatives of the weights:
\[
 D_v^2g=\sum_i w_i D_v^2 g_i
       +2\sum_i D_vw_i(D_vg_i-D_v f)
       +\sum_i D_v^2w_i(g_i-f).
\]
Combining (4)–(6) gives
\[
 |D_v^2g|
 \le(C_0+\tau)\sum_i w_i(1-c_i^-)
         +\sum_i w_i c_i^-+C/\sqrt M+C\tau/A
 \le C_0+\tau+C/\sqrt M+C\tau/A.
\]
Without the \(1-c_i^-\) in the first sum, a loss of order one per cardinal step would remain. Since \(C_0\ge1\), the inequality closes with exactly the same \(C_0\) at every cardinal. First take \(M\) large in terms of \(\epsilon\), then \(B\) small and \(A=B e^{-M}\), and finally \(\tau\) small to obtain (1).

## Fréchet regularity of the uncountable sum

For completeness, derivatives here are in operator norm, even when the local formula is not a locally finite sum. Treat the initial option separately. For the other steps write
\[
 w_\xi(x)=\|B_\xi x\|^2 h_\xi(x),\qquad
 h_\xi(x)=\int_0^1\rho\big(\|Q_{\xi+1}x\|^2+s\|B_\xi x\|^2\big)\,ds .
\]
For fixed \(A,B,M,r\), the \(h_\xi\) have uniformly bounded derivatives through order two on the ball. Thus \(k_\xi=h_\xi g_\xi\) are \(C^2\) functions with common bounds through order two. More generally a sum \(\sum_\xi\|B_\xi x\|^2 k_\xi(x)\) with such coefficients is \(C^2\). Its formal gradient terms depend on \(\|B_\xi x\|^2\) or \(B_\xi x\). Its formal Hessian consists of
\[
 2\sum_\xi k_\xi(x)\langle B_\xi v,B_\xi w\rangle
\]
and terms carrying at least one factor \(B_\xi x\). The displayed block-diagonal bilinear form is bounded by \(2\sup|k_\xi|\|v\|\|w\|\) and continuous in \(x\) in operator norm by the common Lipschitz bound on \(k_\xi\). Every other series defines a norm-continuous form: for a fixed reference point \(x\) remove finitely many blocks leaving \(\sum_{\rm tail}\|B_\xi x\|^2<\eta^2\). For nearby \(y\), the square root of the analogous tail is at most \(\eta+\|y-x\|\). Cauchy–Schwarz gives operator norm bounds on the omitted series by \(C(\eta+\|y-x\|+(\eta+\|y-x\|)^2)\), using orthogonality also for \(v,w\). The retained finite terms are continuous. This proves operator norm continuity of the formal first two derivatives, without claiming norm convergence of the diagonal block series.

To identify these derivatives, restrict to any finite-dimensional affine subspace. Only countably many \(B_\xi\) act nontrivially there, and on compact subsets the function and derivative series through order two converge uniformly in the restricted norms. This follows by taking a basis of the directions and an anchor, then discarding a common finite subset leaving all their squared tails small. In particular the block-diagonal tails converge in these restricted norms. Thus the formal derivatives agree on every finite-dimensional restriction. Integrate along lines to obtain the Fréchet derivatives on the full space, using operator norm continuity proved above. Applied to \(k_\xi=h_\xi\) alone, this also justifies twice differentiating the weight identity. This closes the transfinite induction.

## Passing to all Hilbert spaces in the Whitney problem

The iteration, anchor weights, and planar \(C^{1,1}\) test in the manuscript use no separability. For the smoothing replace Lemma smoothH by (1), rescaling the function by its Lipschitz constant first. Choose errors arbitrarily small, retaining a fixed absolute multiple of the Lipschitz constant for the Hessian bound. The analogous cutoff on any bounded ball follows by the same sup-convolution, applying (1) and composing with the fixed scalar cutoff. These functions now have class \(C^2\). If desired, the cutoff lemma holds on the entire space for width one: construct on successively larger balls, and combine by a smooth nonnegative sum-one partition in concentric shells of width one, with uniformly bounded derivatives through order two and bounded overlap. For instance take \(Y_j(x)=\chi(\|x\|-j)\), \(j\ge1\), for a fixed nonincreasing smooth \(\chi\) equal to one on \((-\infty,0]\) and zero on \([1,\infty)\), and use \(Y_1,Y_j-Y_{j-1}\) on the ball of radius \(j+2\). The norm is smooth off zero and every \(Y_j\) constant near zero. Rescale to arbitrary widths. Products with weights produce global \(C^2\) cutoffs with the expected derivative bounds.

Here is a partition procedure for arbitrary open covers \((U_\gamma)\), indexed by a well-order. For \(n\ge1\) use the sets
\[
 D_{\gamma,n}=
 \{x:\operatorname{dist}(x,H\setminus U_\gamma)\ge3/n,\
           \operatorname{dist}(x,H\setminus U_\beta)\le1/n
                       \text{ for all }\beta<\gamma\}.
\]
The distance to the empty set is infinite. They cover \(H\), by taking the least index containing \(x\) then choosing \(n\) large. For each fixed \(n\) distinct sets are separated by \(2/n\), by the distance function for the earlier index. The same argument works for a cover of an open subset, taking all complements in \(H\) and covering just that open subset.

Take \(C^2\) cutoff functions \(\chi_{\gamma,n}\) equal to one in a neighborhood of \(D_{\gamma,n}\) and supported in its closed \(1/(2n)\)-neighborhood. Such a plateau neighborhood is provided by the clipping margin, or first thicken by \(1/(8n)\) and apply the cutoff at width \(1/(4n)\). At fixed \(n\), the supports are \(1/n\)-separated, hence every point has a neighborhood meeting at most one. Set \(Z_n=\sum_\gamma\chi_{\gamma,n}\), and \(\psi_{\gamma,n}=\chi_{\gamma,n}\prod_{j<n}(1-Z_j)\). This is a locally finite \(C^2\) partition of unity on the covered open set, subordinate to the original cover with supports separated from the respective boundaries. Indeed some factor \(Z_n\) equals one on a neighborhood, killing all later levels. Each bump at level \(n\) has derivatives bounded by \(C n^j\) for \(j=1,2\). Thus \(\|D^j\psi_{\gamma,n}\|\le C n^{2j}\) by the product rule. At each point at most one index contributes in any level, even for derivative supports.

To smooth the residuals in endpoint.tex take the cover of \(\Omega_t\) by the open sets \(\Omega_t\cap B(a,6t)\), \(a\in E\). Apply this partition, and on a level-\(n\) support use the corresponding approximation to \(F_t-P_a\) with the true \(P_a\) reattached. One can approximate on \(B(a,8t)\) as in the original proof. Request errors \(2^{-n}t^{3-j}\) for orders \(j=0,1\), possible by (1), with Hessian error \(C u_t(a)\) as before. All derivative-of-weight terms are summable because \(\sum n^4 2^{-n}<\infty\), with \(t\le1\). The smoothness is now \(C^2\); every remaining estimate in endpoint.tex is unchanged. For final localization use the partition for the original cover of all of \(H\). The full scalar jet is realized at every site. The construction does not contradict the failures of a uniformly continuous Hessian or of the vector-valued statement in Johanis.

## Optional sharpening of (1) to \(C_0=1\)

This paragraph is unnecessary for the all-density Whitney conclusion. It gives an almost contractive Hessian estimate already at the separable stage, after which the transfinite proof preserves it. Normalize at zero as before. Choose a finite-dimensional increasing sequence of subspaces with dense union, \(P_0=0\), such that
\[
          \|Q_{j+1}\nabla f(P_j x)\|\le\tau\qquad(\|x\|\le r).
\]
This is possible by compactness of the projected closed balls at each step, including a new basis vector at every step. Use the same logarithmic weights, labeling them by the lower-endpoint projection \(P_j\), \(j=0,1,\ldots\), so \(w_0=\Phi(a_0)\), \(w_j=\Phi(a_j)-\Phi(a_{j-1})\) for \(j\ge1\). Instead of the approximation at \(P_j\), let \(g_j\) be an equal average over \(l=j+1,\ldots,j+J\) of the finite-dimensional approximations pulled back by \(P_l\). Here \(J\ge1\) is an integer. Ordinary centered convolution achieves errors \(\tau\) in value and gradient and Hessian norm \(\le1\) on each projected ball. For each \(l\) the tail gradient at \(P_lx\) is bounded by \(\tau+\sqrt{a_{l-1}-a_l}\). Consequently
\[
 \begin{split}
 |g_j-f|&\le(\tfrac12+J^{-1/2})a_j+\tau(1+r),\\
 \|Dg_j-Df\|&\le2\sqrt{a_j}+2\tau,\\
 |D_v^2g_j|&\le1-c_j+d_j,\qquad
              d_j=c_j-\frac1J\sum_{l=j+1}^{j+J} c_l .
 \end{split} \tag{7}
\]
For the first estimate Taylor-expand at the projected point, use \(\sqrt{a_l}\le\sqrt{a_j}\) and the average of \(\sqrt{a_{l-1}-a_l}\) bounded by \(\sqrt{a_j/J}\) by telescoping and Cauchy–Schwarz. The gradient and Hessian estimates follow by projection. We have \(0\le d_j\le1,\ \sum_jd_j\le J\).

In the third estimate of (4), keep the bound on each interval's second contribution in the slightly stronger form
\[
 a_j|\delta_j\rho|
 \le \min\{w_j,C/M\}+e_j,\qquad
                    e_j\ge0,\ \sum e_j\le C/M .
\]
Indeed the weighted integrated bound gives \(w_j+e_j\), while \(a_j\max(\rho(a_j),\rho(a_{j-1}))\le C/M\) gives the other bound directly, including \(j=0\). Repeating the Hessian proof with (7) leaves the extra term
\[
 \sum_j\big(w_j(1-c_j+d_j)+\min(w_j,C/M)c_j\big)-1
             \le (C/M)\sum_j d_j \le C J/M ,
\]
because \(0\le d_j\le c_j\). Other errors are \(O(J^{-1/2}+M^{-1/2}+\tau(1+r)/A)\). Choose \(J\) large, \(M\) much larger, \(B\) small and \(\tau\) last. This yields (1) with \(C_0=1\) and on the separable space the approximation is smooth since the weights vanish locally eventually. The normalization \(\nabla f(0)=0\) covers the first projection. Thus no extra constant is necessary even through the nonseparable transfinite induction, should the sharper statement be desired.
