# Independent check of the two strict tests for the critical parameter

26 December 2026. I checked both tests, including the real-valued clipping correction and the finite generating-function radius. The root is supermodular as a function of the activation set by convexity of positive-part clipping and monotonicity. Deleting an active leaf decreases the root by exactly the minimum realized value along its path. For any inherited cutoff at a vertex, the sum of the clipped child values is at least the clipped vertex value, proving monotonicity of the sensitivity sums. The dyadic bound has failure probability $O(i^{-1/2})$ at depth $i$ after the union bound over expected population. It is summable on dyadic depths. The largest-child ray argument then forces a finite sum of sibling values, contradicting those depth bounds. The strict radius condition on the preceding iterates in the small-moment test is essential. The example in the section on limiting moments illustrates this point.

## An independent proof of the vanishing step

For $0<p<q\le p_c$ put $Y_i(p)(dx)=m^x\mathbb P_p(X_i>x)\,dx$ on $x\ge0$ and $Z_i=Y_i(q)-Y_i(p)$. Write $f_i(p)(dx)=m^x\mathbb P_p(X_i\in dx)$ including zero. The recursions for $Y_i(p)$ and $Z_i$ are convolution with the respective kernels
\[
 B_i(p,0),\quad B_i(q,p),\qquad
 B_i(b,c)=\frac1m\sum_{d\ge1}\mathbb P(D=d)
            \sum_{r=0}^{d-1}f_i(b)^{*r}*f_i(c)^{*(d-1-r)}
\]
followed by a left shift by one killing negative positions. This follows by telescoping the difference of the two product laws at a fixed threshold. The kernels are finite because the tilted first moments at the next step are finite.

Compare measures against nonnegative nondecreasing tests. The order is preserved by convolution with positive measures and by the killed shift. By ordinary stochastic order $f_i(q)$ dominates $f_i(p)$ in this sense. Thus $B_i(q,p)$ dominates
$\sum_d d\mathbb P(D=d) f_i(p)^{*(d-1)}/m$. For $g=g_i(p)$ each term in $B_i(p,0)$ with exponent $r$ is bounded in this order by $g^{r-d+1} f_i(p)^{*(d-1)}$, since adding positive increments and integrating costs at least their total mass. For $d\ge2$ the average of $1,g^{-1},\ldots,g^{1-d}$ is at most $(1+g^{-1})/2$. The $d=1$ contribution is controlled by the terms $d\ge2$, which dominate a fixed positive multiple of the unit point mass at zero. Hence $B_i(q,p)$ dominates $(1+c h_i(p))B_i(p,0)$ for a uniform $c>0$ by boundedness of $g$. As $Z_0=(q-p)Y_0(p)/p$, iteration gives
\[
 \int(1+x)\,Y_n(p)(dx)\le
 \frac{p\int(1+x)Z_n(dx)}
 {(q-p)\prod_{i<n}(1+c h_i(p))}.
\]
The numerator is bounded by the uniform tilted first moment. If $\sum h_i(p)=\infty$ this would imply $M_{1,n}(p)\to0$ by integration by parts, contradicting divergence by the small-moment estimate. Therefore the sum is finite and the uniform integrability argument in the paper applies. This confirms the strict-subcritical conclusion by a second method.
