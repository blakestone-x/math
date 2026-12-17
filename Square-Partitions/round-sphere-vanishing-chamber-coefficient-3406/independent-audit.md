# Independent audit: round-sphere curvature coefficient

**December 17, 2026. Internal analytic review: PASS.**

Reviewed SHA-256:
`8a885267de19fee9fec0668fce99b83275366a83cacc9e07600384222086f63b`.

The all-tension assertion is an upper comparison for the minimum;
the actual expansion and analytic derivative are claimed only for
unit tensions. I checked the following independently.

1. **Chart and volumes.** Substituting \(y=2we_n+(1+w^2)x\)
   into stereographic projection gives the pullback length factor
   \((1+wz+(1+w^2)|x|^2/4)^{-1}\). The lower half corresponds to
   a cap with \(\cos R=-w/\sqrt{1+w^2}\); hence
   \(b'(w)=|S^{n-1}|\sin^{n-1}R/(1+w^2)>0\) and
   \(J'(b(w))=-(n-1)w\). The omitted pole carries no volume or
   surface measure for \(n\ge2\). The exact volume map has diagonal
   nonzero Jacobian at \(\lambda=0\), so analytic inversion applies
   uniformly on compact interior ranges by finite covering and
   uniqueness of the local germs. For \(w>0\) the lower lens
   half is heavier: \(Q=(n/2)wM_1\lambda+O(\lambda^3)\).
   Thus \(b(w)-c=\lambda^n Q\) and the sign in (7) is negative:
   the correction is \(-sn(n-1)w^2M_1\lambda^{n+1}\).
   The quadratic remainder \(O(\lambda^{2n+2})\) is within
   \(O(\lambda^{n+3})\).
2. **Surface and moment terms.** On the caps
   \(x\cdot\nu=1-s|\nu_n|\).
   Divergence of \(z|z|e_n\) gives
   \(\int_{\partial L}z^2|\nu_n|=2M_1\); the tangential second
   moment with the same weight projects twice to the footprint.
   These yield (8) on applying divergence to the radial fields.
   Integrating \(z(\rho^{n+1})'\) on the positive half gives
   \(M_2-Z=(n-1)(Z+sM_1)\) with both boundary terms zero.
   Expanding the conformal area factor and subtracting
   \(nV^{1/n}\lambda^{n-1}U^\alpha\), then adding the bulk
   correction, I get
   \[
     (n-1)[-2d(M_2+sM_1)+(n/2)w^2Z]
      =-\tfrac12 n(n-1)[Z+s(1+w^2)M_1]
   \]
   at order \(\lambda^{n+1}\). The bracket is strictly positive.
   Converting to \(r=v^{1/n}\) multiplies by \(V^{-(n+1)/n}\)
   and \(1+w_c^2=\csc^2R_c\), giving exactly (1)–(2).
   The even area and total-volume integrands after integration,
   odd half-imbalance, and \(w-w_c=O(r^{n+1})\) account for
   the \(O(r^{n+3})\) remainder. The analytic Taylor factorization
   allows differentiation in \(c\) at fixed \(r\). A negative
   coefficient in an upper competitor alone suffices to rule out
   a little-oh error of that order for the minimum.
3. **Equal-tension identification.** I checked the primary
   [Milman–Neeman preprint](https://arxiv.org/pdf/2205.09102),
   Definition 1.4, Proposition 10.10, Corollary 10.12 and
   Theorem 1.13. The three polynomial costs have the stated strict
   minimizing cells: for \(E\) the inequality is
   \(|x|^2+\lambda|z|<3\lambda^2/4\), and outside it the sign
   of \(z\) selects the other two labels. The common affine
   substitution with prefactor \(H\) preserves the discriminant
   \(|h|^2-4uk\); the stereographic denominator converts it to
   \(|c_p|^2-k_p^2\). All three pair differences have invariant
   one. Their outward normals \(c_{ij}+k_{ij}X\) have length one
   on the respective spheres, with curvature \(k_{ij}\) and
   quasi-center \(c_{ij}\). Subtracting the average affine cost
   changes no comparisons. This verifies both defining conditions,
   not merely the junction angles. All three interfaces are present,
   so Proposition 10.10(ii) implies standardness. Corollary 10.12
   supplies congruence for prescribed volumes and Theorem 1.13
   includes \(q=3\) in every \(n\ge2\). Constant probability
   normalization changes no minimizing geometry. This justifies
   identifying the computed area with the profile for \(t=1\).

No gap found in the stated scope. This check is not external peer
review, formal verification or a novelty determination.
