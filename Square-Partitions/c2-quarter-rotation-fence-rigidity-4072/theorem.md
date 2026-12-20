# A period-four proper fence successor forces a disk on a C² oval

**Theorem.** Let \(X(s)\) be a positively oriented unit-speed \(C^2\) parametrization of a strictly convex oval, with arclength period \(P\). Suppose a continuous degree-one lift \(f\) is a proper fixed-length chord successor: the forward normal turn \(u=\theta(f(s))-\theta(s)\) is in \((0,\pi)\) and
\[
 X(f(s))-X(s)=A(u)\,[n(f(s))-n(s)],\qquad A(u)=\frac{L\cot(u/2)}{\pi-u},\quad L>0.
\]
If it has a period-four orbit (equivalently for this implication, rotation \(1/4\) suffices), the oval is a disk. No positivity assumption on curvature, quasianalyticity, or Lipschitz assumption on the curvature is needed. Existence of a global successor is an assumption.

### Exact identities and the marked orbit

With \(\kappa=\theta'\ge0\), strict convexity makes the normal lift strictly increasing, including through its possible zero-curvature points. Put \(D(u)=-A'(u)\tan(u/2)\), \(C=A-D\). Then \(A,C,D\) are positive and strictly decreasing on the proper range. For the latter two, writing \(x=(\pi-u)/2\) gives
\(C=L[1-2x\cot(2x)]/(4x^2)\), \(D=L[2x\csc(2x)-1]/(4x^2)\); positivity and strict decrease in \(u\) follow from the positive even series for these numerators (after dividing by \(x^2\) there is a strictly positive \(x^2\) term; cf. 3686).
The chord residual's partial derivative in either arclength endpoint is nonzero: its tangent coefficient is (up to sign) \(1-A\kappa\), its independent midpoint-tangent coefficient is a nonzero factor times \(A'\kappa\). Thus some scalar component gives a local \(C^1\) implicit chart, which agrees with the continuous successor. The other nonzero partial and the chain rule imply \(f'\ne0\), so the lift is an increasing \(C^1\) diffeomorphism by degree one.

For centered marked iterates write \(s_i(y)=f^i(s_*+y)\), \(\alpha_i(y)=\theta(s_i(y))-\theta(s_i(0))\), and \(u_i(y)=\theta(s_{i+1}(y))-\theta(s_i(y))\). The endpoint tangent vectors are independent, and \(n_{i+1}-n_i=\tan(u_i/2)(T_{i+1}+T_i)\). Differentiating the chord equation therefore gives
\[
 s_i'=C(u_i)\alpha_i'+D(u_i)\alpha_{i+1}'
      =D(u_{i-1})\alpha_{i-1}'+C(u_{i-1})\alpha_i'.
\]
The following marked arguments are from the zero-curvature-safe part of 3702, reproduced to clarify they require only \(C^1\) angular germs, which we have.

A four-return winds once since the four turns are in \((0,\pi)\). Sum the chords around it. The unique affine dependence on four strictly cyclic normals alternates in sign (intersect the two diagonals). Thus the four turns are equal, or their successive differences strictly alternate in sign, by strict decrease of \(A\). Write \(b_i=\alpha_i'(0)\ge0\); two adjacent ones cannot both vanish since \(s_i'>0\). At an up-turn \(u_i>u_{i-1}\), the derivative identity forces \(b_{i+1}>b_{i-1}\): if \(b_{i-1}>0\), use \(D_i<D_{i-1}\), and otherwise \(b_i>0\) makes the \(C\)-difference strict. The reverse holds at any down-turn. An alternating pattern would make one parity chain strictly increase and the other decrease, contradicting \(b_{i+4}=g'(0)b_i\) with one multiplier, for \(g(y)=s_4(y)-s_4(0)\). Hence all turns are \(U=\pi/2\).

Now the identity gives \(b_{i+1}=b_{i-1}\). If the parity values differ, at each \(i\) Taylor expansion of \(C,D\) and continuity of the marked derivatives give
\[
 D_*(\alpha_{i+1}'-\alpha_{i-1}')
  =2(b_i-b_{i+1})(C'_*b_i+D'_*b_{i+1})y+o(|y|).
\]
After integration, summing the even and odd differences separately gives opposite strictly nonzero signs for \(\alpha_3(y)-\alpha_{-1}(y)\) and \(\alpha_4(y)-\alpha_0(y)\), for every small nonzero \(y\). But \(\alpha_{-1}=\alpha_3\circ g^{-1}\), \(\alpha_4=\alpha_0\circ g\), so both differences have the sign of \(g(y)-y\) by strict increase, a contradiction. All \(b_i\) are equal and positive. Normal angle is therefore a \(C^1\) coordinate at all four orbit points, and the angular successor derivative there is \(1\), by \(b_{i+1}/b_i=1\). The radius of curvature at these points is \(A_*\), from the identity above.

### Removing the Lipschitz-radius assumption: defect and drift

Near one orbit point, use angular coordinate \(t\), arclength \(s(t)\), and angular successor \(F\), all on the four corresponding positive-curvature neighborhoods. Put \(t_i=F^i(t)\), \(v_i=t_{i+1}-t_i-U\) for \(0\le i\le3\), \(q=F^4(t)-t-2\pi=\sum_i v_i\), and \(M=\max_i|v_i|\). Write \(\rho=s'\) and \(k_i=F'(t_i)\). The same derivative identities give \(\rho(t_i)=C_i+D_i k_i\) and \(\rho(t_{i+1})=C_i+D_i/k_i\). Let \(B'\!=C-D=A-2D\). Subtraction shows exactly \(s(F(t))-s(t)=B(F(t)-t)+\text{constant}\) on each source neighborhood; constants may differ, but summing and subtracting at the marked orbit cancels them. Thus \(s(t+q)-s(t)=\sum_i(B(U+v_i)-B(U))\). Since \(\rho(t_*)=A_*\) and \(A_*-B'_*=2D_*>0\), this gives \(|q|\le K M^2\) near the orbit by Taylor expansion in \(v_i\) and continuity of \(\rho\).

Write \(e_i=n(t_{i+1})-n(t_i)\); summing the chord equations after subtracting \(A_*\sum_i e_i\) gives \(\sum_i(A(U+v_i)-A_*)e_i=\int_t^{t+q}(\rho-A_*)T\,d\tau=o(|q|)\). Compare \(e_i\) with the sides of the square of normals starting at the moving angle \(t\); the differences are \(O(M)\), since \(t_i=t+iU+\sum_{j<i}v_j\). Thus the square residual matrix with columns \((A'_*e_i^{\rm square},1)\) applied to \(v\) is \(O(M^2)\) (bottom row is \(q\)). Its rank is three, with sole kernel \((1,-1,1,-1)\) and uniform inverse on its orthogonal complement by rotation. For \(a=(v_0-v_1+v_2-v_3)/4\) we obtain \(v_i=(-1)^i a+O(M^2)\), so \(M\le2|a|\) nearby and \(|q|\le K' a^2\).

At vertex \(i+1\) equate the two radius formulas: \(k_i k_{i+1}-1=[D_i-D_{i+1}+(C_i-C_{i+1})k_i]/D_{i+1}\). For \(i=0,2\), use \(k_i\to1\) and \(v_i-v_{i+1}=2a+O(a^2)\): each product difference is \(2(A'_*/D_*)a+o(|a|)=-2a+o(|a|)\). Multiplying gives \(q'=-4a+o(|a|)\).

Suppose a nonzero value of \(q\) occurs arbitrarily close to the marked zero. Choose its connected nonzero interval on that side, with an endpoint \(t_0\) between it and the marked zero. Throughout the intervening interval \(a\ne0\), and for a small enough chart its sign equals the opposite of \(q'\). Hence \(\sqrt{|q|}\) has derivative of fixed sign and magnitude bounded below by a positive constant (use \(|q|\le K'a^2\)). Integrating from its zero boundary gives \(\sqrt{|q(t)|}\ge c|t-t_0|\). But the boundary is a four-return, so there \(v_i=0\), all \(k_i=1\), and \(a'(t_0)=0\). The bound \(\sqrt{|q|}\le\sqrt{K'}|a|=o(|t-t_0|)\) is contradictory. Thus every four-return is interior to the return set. The set is closed as well, hence the whole circle. All its angular turns are \(U\), and \(\rho=A_*\) everywhere, proving circularity. Rotation \(1/4\) supplies a four-return: otherwise the displacement of the lift \(f^4-P\) has a fixed sign bounded away from zero, contradicting its zero translation number.

**Scope.** 3686 required a Lipschitz radius; 3702 allowed curvature zeros but needed \(C^{2,1}\) for its final local rigidity, or a quasianalytic setup for successor existence. The new step is the quadratic return defect and signed drift, lifting the last Lipschitz restriction for the period-four case. The \(C^2\) period-three result is 4061. [Wang–Wang](https://arxiv.org/abs/2104.04954) prove symmetric/perturbative comparison results, not this successor rigidity. An independent internal audit reconstructed the marked parity identities, the square defect kernel, and the signed square-root drift contradiction without differentiating the curvature radius. No global-successor existence, general fence conjecture, or priority claim.