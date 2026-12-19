# Enlarged exact local rigidity boxes for the five-mark family

For either endpoint representative \(B_i=A_i/10\) of 3941, suppose a \(K_s\)-admissible lattice has a physical basis \(B=A/10\) with
\[
 \|A-A_i\|_\infty\le 11/80,\qquad 0\le t=2s\le1/12 .
\]
Then \(|\det B|\ge 7/25\), strictly for \(t>0\). Thus the physical entry radius is \(11/800\), larger than \(1/200\) by a factor \(11/4\). This is still a local result conditional on having a basis in one of the boxes (after continuing reflections and lattice basis change); it does **not** furnish global localization or exclude any entire positive shape interval.

Use the six selected contact rows \(L_0\) and their parameter derivative \(L_1\), the multiplier \(\mu=(4,4,3,3,4,3)\), right inverse \(J\) and tangent basis \(T\) of the preceding effective local proof. With \(E=A-A_i\), let \(h=L_0E+tL_1(A_i+E)\), \(u=L_0E\), and \(E_T=T d\) for \(d\) the free entries of \(E\). Then \(E=E_T+Ju\). The accompanying exact checker stands alone: it repeats the identities from that proof (including Hessian corner tests), and checks the sharpened bounds below. Let \(D(A)=\pm\det A\) orient the sign as at the class center, and write \(D(A_i+E)=280+\mu\cdot u+P_2(E)+P_3(E)\).

Each previously selected form remains the unique maximizing form throughout the enlarged box. For a contact \(m\) compare its selected form with a competitor, writing their signed row difference on the nine basis entries as \(a+tb\). Their value difference is at least
\[
 a\cdot A_i-r\|a\|_1-\tfrac1{12}(|b\cdot A_i|+r\|b\|_1),\qquad r=11/80.
\]
The minimum across both classes, all six contacts and seventeen competitors is \(4951/960>0\). Since \(A/10\) is admissible, each \(h_j\ge0\). Each nonzero row of \(L_1\) is strictly negative on \(A_i+E\): at \(A_i\) the nonzero values are \(-6,-8\) in class 1 and \(-4,-8\) in class 2, with perturbation at most \(3r\). Consequently \(u=h-tL_1(A_i+E)\ge0\) entrywise, and some \(u_j>0\) if \(t>0\).

For the tangent part, let \(H(d)\) be the Hessian of the cubic \(D(A_i+Td)\). The tangent linear term vanishes. By homogeneity of its quadratic and cubic pieces,
\[
 P_2(Td)+P_3(Td)=\tfrac12 d^\top H(d/3)d .
\]
Indeed the contribution of the affine part of \(H\) scales by \(1/3\), leaving \(6P_3/3\) before the factor \(1/2\). The exact original corner checks show \(H\) positive definite on \(\|d\|_\infty\le1/20\). Since \(r/3=11/240<1/20\), the tangent part is nonnegative throughout the enlarged box. This avoids requiring the full Hessian to stay positive out to radius \(r\), which need not be true.

Write \(\mathcal T\) for the six-term determinant polarization and \(J_j\) for the \(j\)-th column of \(J\). The exact quadratic difference is \(\pm\mathcal T(A_i,Ju,E+E_T)/2\); for each \(u_j\) its linear coefficient as a function of the original nine entries of \(E\) has coefficient norm at most \(660/32\). The exact cubic difference is
\[
 \pm\frac{\mathcal T(Ju,E,E)+\mathcal T(Ju,E,E_T)+\mathcal T(Ju,E_T,E_T)}6.
\]
For each \(u_j\), form this quadratic polynomial in the original nine entries of \(E\) by substituting \(E_T=T d\) and collecting off-diagonal pairs into a single coefficient. The coefficient norm is at most \(1384/192\). The checker verifies both values by explicit enumeration of entries and pairs, using doubled \(T\) and eightfold \(J\); the denominator in the cubic is \(6\cdot8\cdot4=192\). Therefore
\[
 D(A)\ge280+\sum_j\bigl(\mu_j-C\bigr)u_j,\qquad
 C=(660/32)r+(1384/192)r^2=3652264/1228800<3 .
\]
The determinant is positive in the chosen orientation, and some residual is strictly positive when \(t>0\), proving the claimed local result after dividing by \(1000\).

Run the standalone JavaScript checker with Node. It uses integer arithmetic for the active facet margins, residual signs, polarization, and Hessian tests. No global extension, independent peer review, or formal verification is asserted.
