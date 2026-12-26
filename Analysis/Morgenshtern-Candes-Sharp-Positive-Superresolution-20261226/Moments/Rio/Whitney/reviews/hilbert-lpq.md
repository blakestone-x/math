# A further consequence of logarithmic projection weights

For \(2<q<\infty\) one can realize the whole prescribed scalar \(C^2\) Whitney jet on \(\ell_q(\Gamma)\) for an arbitrary index set \(\Gamma\). Moreover the constant \(C_0\) in the local \(C^2\)-approximation lemma can be taken to be one when the gradient Lipschitz bound is one and an arbitrarily small additive tolerance is allowed. Here dual derivatives replace gradients. This note does not address general nonseparable \(L_q\) spaces without coordinate decomposition.

## The order-two approximation

Use the notation of cardinal.tex. In the uncountable step an increasing chain of coordinate subspaces \(E_\xi=\ell_q(S_\xi)\) with \(\operatorname{supp} Df(x)\subset S_\xi\) whenever \(x\in E_\xi\) can be constructed exactly as there. At successor stages adjoin the next coordinate and iteratively adjoin supports of the derivatives at dense sets of points in the current ball, taking unions of the coordinate sets after countably many stages and at limits. Each derivative lies in \(\ell_{q/(q-1)}(\Gamma)\) and has countable support. Normalize the affine part at zero first. The spaces at all earlier stages have smaller density. The projections are coordinate projections, hence contractive.

For the separable base take finite coordinate projections \(P_j\), \(j\ge0\), increasing to the identity, \(P_0=0\). Arrange, by compactness of the projected closed balls within the larger-radius domain, that
\[
           \|Q_{j+1}^*Df(P_j x)\|\le\tau\quad(\|x\|\le r).
\]
The projections can include the first \(j\) coordinates as well. For finite dimension, mollification alone suffices.

Use the same geometric parameters \(M,A,B\) and the same density \(\rho\) and function \(\Phi\) as in cardinal.tex. For \(x\) in the input ball, \(v\) any norm-one direction, use these scalar sequences instead:
\[
 a_\xi=\sum_{\gamma\notin S_\xi}|x_\gamma|^q,\quad
 b_\xi=\sum_{\gamma\notin S_\xi}|x_\gamma|^{q-2}x_\gamma v_\gamma,\quad
 c_\xi=\sum_{\gamma\notin S_\xi}|x_\gamma|^{q-2}v_\gamma^2.
\]
In the countable base use the identical notation with \(S_j\) the coordinates of \(P_j\). The sums defining \(b,c\) are absolutely convergent by Hölder. Since \(q>2\), the coefficient \(|x_\gamma|^{q-2}\) vanishes at zero. For each step \(i\) with interval \((a_i^-,a_i^+)\), including the initial half-infinite interval, take \(w_i=\Phi(a_i^-)-\Phi(a_i^+)\). Its derivatives are
\[
 D_v w_i=q\,\delta_i(\rho b),\qquad
 D_v^2 w_i=q^2\,\delta_i(\rho'b^2)+q(q-1)\,\delta_i(\rho c).
\]
The weights are nonnegative with sum one.

On each nonempty bounded interval put \(z=\delta_i b/\delta_i a\), \(y=\delta_i c/\delta_i a\). Extend by zero elsewhere. By Hölder on the disjoint coordinate blocks,
\[
             \int_0^\infty |z|^q\le1,\qquad
             \int_0^\infty |y|^{q/2}\le1.
\]
Empty intervals have no \(b,c\) jumps since \(q>2\). The primitives \(b(s),c(s)\) starting at zero therefore interpolate all endpoint data. The Hardy estimates
\(\|b(s)/s\|_{L^q}\le q/(q-1)\) and \(\|c(s)/s\|_{L^{q/2}}\le q/(q-2)\) follow directly by writing the averages as \(\int_0^1 z(ts)\,dt,\int_0^1 y(ts)\,dt\) and using Minkowski. On the support \([A,B]\), the weight derivatives have the same bounds as in cardinal.tex. Therefore
\[
 \begin{aligned}
 \sum_i (a_i^-)^{1/q}|D_v w_i|
 &\le \frac{C_q}M\int_A^B s^{1/q-1}(|b|/s+|z|)\,ds
       \le C_q M^{-1/q},\\
 \sum_i (a_i^-)^{2/q}|D_v^2w_i|
 &\le \frac{C_q}M\int_A^B s^{2/q-1}
 \big((b/s)^2+|bz|/s+|c|/s+|y|\big)\,ds
       \le C_q M^{-2/q}.
 \end{aligned} \tag{1}
\]
These follow by integrating the derivative of each displayed endpoint difference and applying Hölder, using \(\log(B/A)=M\). The same bounds without weights are at most \(C_q A^{-j/q}\) at derivative order \(j=1,2\). In contrast with the Hilbert endpoint \(q=2\), both weighted estimates tend to zero as \(M\to\infty\). This is precisely where the strict inequality \(q>2\) simplifies the argument.

In the uncountable case approximate the restriction of \(f\) to the lower-endpoint space \(E_i^-\), then pull back by \(P_i^-\), using (1) of hilbert-cardinal.md with constant one, tolerance \(\tau\), and dual derivative in place of gradient. Write \(g_i\) for the result. Each has Hessian operator norm at most \(1+\tau\), and
\[
        |g_i-f|\le (a_i^-)^{2/q}/2+\tau,\qquad
        \|Dg_i-Df\|\le(a_i^-)^{1/q}+\tau
\]
by (2) there in its support form. The initial option uses zero. For the countable base, if the lower endpoint is \(a_j\), approximate on \(P_{j+1}\), one step later, by centered convolution and compose with \(P_{j+1}\). The Hessian operator norm is then at most one. Taylor expansion and the choice of \(P_{j+1}\) give
\[
 |g_i-f|\le C (a_i^-)^{2/q}+(1+r)\tau,\qquad
 \|Dg_i-Df\|\le C (a_i^-)^{1/q}+2\tau .
\]
Indeed \(\|Q_{j+1}^*Df(x)\|\le\tau+\|x-P_jx\|\), and the discarded vector has norm at most \(\|x-P_jx\|\). As for the initial projection, the same estimate applies with \(j=0\).

Put \(g=\sum_i w_i g_i\). The estimates above give \(C^1\) errors bounded by \(C_q B^{1/q}+C_{q,r}\tau/A^{1/q}\), since active weights have \(a_i^-\le B\). In the Hessian, its main part \(\sum_i w_iD^2g_i\) has full operator norm at most \(1+\tau\) by convexity and contractivity. Each error term, in a fixed diagonal unit direction, is bounded via (1) by \(C_q M^{-1/q}+C_{q,r}\tau/A^{2/q}\). Polarization costs a factor at most two on the **errors alone**. Thus the Hessian norm is at most
\[
                 1+\tau+C_q M^{-1/q}+C_{q,r}\tau/A^{2/q}.
\]
The parameters can be taken in the order \(M,B,A,\tau\) as before, proving the local approximation with unchanged sharp constant throughout the induction.

For the differentiability justification factor \(w_i=\|B_\xi x\|^q h_i(x)\) as in cardinal.tex, where \(h_i\) uses the integral of \(\rho\) along the corresponding interval, and \(B_\xi\) is the coordinate block. At fixed parameter values \(h_i g_i\) have uniform bounds through derivative order two. Away from the single initial option, the derivative series have tails in full operator norm bounded by
\[
 C\left(D^q+D^{q-1}+D^{q-2}\right),
 \qquad D=\left(\sum_{\xi\ \mathrm{in\ tail}}\|B_\xi x\|^q\right)^{1/q},
\]
by the derivative formulas for the \(q\)-power and Hölder on the blocks. This tends to zero for a suitable finite truncation at any fixed \(x\) and remains small nearby, giving continuity. Restriction to finite-dimensional slices, followed by line integration, proves the asserted Fréchet derivatives as in the Hilbert argument. There is no nonconvergent diagonal series in this case.

## Completing the extension

The norm power is \(C^2\) and the squared norm has the required quadratic centered-difference bound, as in lp.tex. Apply that section's cutoff argument combined with the new approximation lemma. On all balls the estimates match the separable case. The well-ordered partition procedure from cardinal.tex uses only these cutoffs and the metric. For global cutoffs choose concentric radial shells as there using the smooth-away-from-zero \(C^2\) norm. All polynomial comparisons and local residual gluing in the Whitney construction now apply. This proves the \(C^2\) assertion for \(\ell_q(\Gamma)\) regardless of density.
