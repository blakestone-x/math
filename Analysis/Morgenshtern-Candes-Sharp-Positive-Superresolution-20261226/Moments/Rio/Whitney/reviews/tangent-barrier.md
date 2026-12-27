# Limitations of the Hilbert lift and attempts to improve it

The Hilbert lift gives a square-root logarithmic bound on arbitrary-rank families under the directional Hilbert–Schmidt factorization. A decomposition by elementary global lifts and low-rank errors cannot cover all data at this cost. This obstruction applies also to convex combinations and to the new compound theorem in tangent-upgrade.tex. It concerns the proof, not the unrestricted extension theorem.

## A simultaneous obstruction

Use the orthogonal basis \(U_1,\ldots,U_n\) of real symmetric orthogonal matrices, normalized to Hilbert–Schmidt norm \(\sqrt d\), from the tensor products in cubic-strategy.md, where \(d=2^k,\ n=d(d+1)/2\). Use the same sites \(0,e_j,(e_j+e_k)/\sqrt2\), and Hessian data \(A_i=\beta U_i\) with \(\beta=\sqrt{2-\sqrt2}/4\) and zero values and gradients, which satisfy the normalized cubic inequalities. The site at zero has zero jet. For any factorization
\[
     A_i=R_i+\langle c_i,\Phi\rangle,\qquad
     |c_i|\le C,\quad \|\Phi\|_{\rm op}\le1,\quad
     \mathrm{rank}(R_i)\le r ,
\]
the residuals have operator norm at most \(\beta+C\). The coefficient vectors represent pair differences against the zero site. Testing the i-th matrix against \(U_i\), summing and applying Cauchy–Schwarz gives
\[
  \beta nd\le(\beta+C)n\min(r,d)+ C\sqrt n\,d D_\Phi .
\]
Indeed the vector-valued Parseval identity gives
\(\sum_i|\sum_{j,k}(U_i)_{jk}\Phi(e_j,e_k)|^2=d\sum_{j,k}|\Phi(e_j,e_k)|^2\le d^2D_\Phi^2\).
In particular when \(r\le c d\), \(D_\Phi\gtrsim d\). The weaker consequence
\[
                 \sqrt r+D_\Phi\ \gtrsim\ \sqrt d
\]
survives summation over convex combinations with a uniform coefficient bound, by \(\min(r,d)\le\sqrt{rd}\) and \(\sqrt n\asymp d\). More generally, allowing arbitrary linear combinations costs at least \(\sqrt d\) in the sum of absolute multipliers times \(\sqrt r+D_\Phi\), under uniform bounds on residual operators. Thus neither width nor lift nor simultaneous factorization nor averaging can prove the unrestricted claim without a new step. These particular jets extend at constant cost by disjoint smooth bumps.

## Why direct Gaussian shearing requires such a hypothesis

In lifted coordinates \(Y=x+Z,\ U=\Phi(x,x)/2+\Phi(x,Z)+W\), the vertical derivative of the logarithmic density at fixed Y,U equals \(L^2\langle W,\Phi(h,Z)\rangle\). Its squared second moment is exactly \(\sum_j|\Phi(h,e_j)|^2\) with the covariance choice \(L^{-2}I\). Thus the use of \(D_\Phi\) for this scalar score has no loose dimension factor. Changing the vertical covariance is equivalent to changing the Hilbert metric on the target and the coefficient lengths in the opposite direction. Replacing it by an arbitrary centered vertical law of the same covariance and smooth density cannot reduce this score variance. In any fixed shift direction the score has covariance one with the normalized coordinate in that direction by integration by parts, and Cauchy–Schwarz gives the Gaussian lower bound (first truncate the linear test if needed).

An apparent alternative is to set U as a smooth function of Y alone, by choosing a nearby site b and taking the affine Taylor model of the lift at b. This leaves the score only in Y but loses reproduction of common Hessian terms. More precisely a lift which is a bounded scalar residual function of Y alone has smoothed Hessian of Hilbert–Schmidt norm \(O(L^2)\) by projection onto second Gaussian chaos. It cannot carry common high-rank quadratic variation. Other attempts using fixed tilted noise or a Moreau envelope of a soft minimum encountered this same issue or an extra factor \(\sqrt{\log N}\) from the rare large gradient deviations of near competitors. A promising remaining route is to couple different Gaussians only locally across the sites needed at a given scale, retaining a common affine-canceling reference on overlap regions.
