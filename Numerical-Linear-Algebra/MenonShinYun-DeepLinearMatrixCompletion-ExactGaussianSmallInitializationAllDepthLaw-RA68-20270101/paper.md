# Exact small-Gaussian-initialization selection in the two-by-two deep linear completion flow

## Abstract

We resolve the Gaussian small-initialization law of the diagonal two-by-two completion problem posed by Menon (2024), developed as Problem 1(b) in the Math for AI Safety issue 32 (2026), and recorded as RA-68. For the direct end-to-end initialization \(W(0)=\delta G\), where \(G\) has independent standard real Gaussian entries, we prove an almost-sure limit as \(\delta\downarrow0\) of the terminal completion, for every fixed integer depth \(N\ge2\). At depth two and positive determinant, the limiting completion is \(\left(\begin{smallmatrix}1&C\\C&1\end{smallmatrix}\right)\), with the exact density \(1/[\sqrt2(1+c^2)^{3/2}]\) on \((-1,1)\). At depth two and negative determinant, and at every larger depth with either determinant sign, the two symmetric rank-one completions with off-diagonal entries \(+1\) or \(-1\) occur equiprobably. We also give almost-sure leading asymptotics for the smaller terminal singular value: order \(\delta^2\) at depth two with negative determinant; order \(\delta\) at every larger depth with either sign, with explicit strictly positive coefficients. The main proof is a signed singular-value analysis of the trace-driven small-scale flow, its controlled perturbation to a fixed small radius, and a rank-one completion analysis with a conserved asymmetry. Local loss coercivity then justifies passing to terminal completions rather than merely to finite-time solutions. We also classify all rank-one initial basins at arbitrary scale and show that no fixed full-rank initial point can converge exactly to a rank-one zero-loss completion. We credit prior deterministic initialization results, including Treviño’s exact restricted-family depth laws, and the explicit numerical conjectures of issue 32.

## 1. Flow and statements

Let \(N\ge2\) be the fixed depth (not the matrix dimension, which is two). Put \(p=2-2/N\), \(E(W)=\tfrac12\sum_{i=1}^2(W_{ii}-1)^2\), \(D(W)=\operatorname{diag}(1-W_{11},1-W_{22})\). The flow is
\[
 \dot W=\mathcal A_W(D(W)),\qquad
 \mathcal A_W(Z)=\sum_{k=1}^N(WW^T)^{(N-k)/N} Z(W^TW)^{(k-1)/N}.
 \tag{1}
\]
A zeroth power denotes the identity, including at singular matrices. This is Menon's [1, §14.1, (14.1),(14.5)] exactly. The initialization in this paper is the end-to-end matrix itself, \(W(0)=\delta G\) with independent real standard normal entries, not a product of independently Gaussian factors. It is exactly the specialization RA-68 [2] and the more detailed Problem 1(b) of [3]. The latter explicitly predicts the determinant-conditioned depth transition and asks for smaller-singular-value exponents. We prove both of these assertions, with the complete depth-two continuous density and higher-depth leading coefficients.

Write \(J_\epsilon=\left(\begin{smallmatrix}1&\epsilon\\\epsilon&1\end{smallmatrix}\right)\), \(\epsilon=\pm1\). For a fixed \(G\) denote the terminal limit by \(W_\infty(\delta,G)\) when it exists. Singular values without signs are denoted \(s_1(G)\ge s_2(G)>0\). Let \(d=\operatorname{sgn}\det G\).

**Theorem 1.** For almost every \(G\), for all sufficiently small positive \(\delta\), the flow exists globally, has a limit \(W_\infty(\delta,G)\), and that limit satisfies \(W_{\infty,ii}=1\). For almost every such \(G\) the limit \(W_*=\lim_{\delta\downarrow0}W_\infty(\delta,G)\) exists. Its conditional laws are:
* \(N=2,d=+1\): \(W_*=\left(\begin{smallmatrix}1&C\\C&1\end{smallmatrix}\right)\), where
\[
 \Pr(C\in dc\mid d=+1)=\frac{\mathbf1_{\{|c|<1\}}}{\sqrt2(1+c^2)^{3/2}}\,dc.
 \tag{2}
\]
* \(N=2,d=-1\), or \(N>2\) with either \(d\): \(W_*=J_+\) or \(J_-\), each with conditional probability \(1/2\).

**Theorem 2.** Almost surely, in the \(N=2,d=+1\) case \(\sigma_2(W_\infty)\to1-|C|>0\). In the \(N=2,d=-1\) case, fix any SVD \(G=U\Sigma V^T\) with positive singular values. The rank-one matrices \(X=(U+V)\Sigma^{1/2}/2\) and \(Y=(U-V)\Sigma^{1/2}/2\) can be written \(X=a x^T,Y=b y^T\), with \(a,b\) perpendicular unit two-vectors. Then
\[
 \lim_{\delta\downarrow0}\delta^{-2}\sigma_2(W_\infty)
 =2a_1^2a_2^2s_1(G)s_2(G)>0.
 \tag{3}
\]
For \(N>2\), put \(h=p-1=1-2/N>0\). For either determinant sign,
\[
 \lim_{\delta\downarrow0}\delta^{-1}\sigma_2(W_\infty)
 =\left(s_2(G)^{-h}-d\,s_1(G)^{-h}\right)^{-1/h}>0.
 \tag{4}
\]
Thus the exponent is zero in the nondegenerate depth-two positive-determinant case, two at depth two with negative determinant, and one at all higher depths. These are the precise almost-sure assertions for the random initialization and order of limits in [3, Problem 1(b)]; Section 8 additionally resolves the rank-one basins and fixed-full-rank hyperbola obstruction in [3, part (a)]; no claim about all basins among arbitrary full-rank initial matrices or about the free-energy question [3, part (c)] is made.

## 2. Exact depth-two dynamics and distribution

Choose any real SVD of \(G\) with positive singular values, and start the balanced factor flow \(W=P Q^T\) with \(P(0)=\sqrt\delta U\Sigma^{1/2}\), \(Q(0)=\sqrt\delta V\Sigma^{1/2}\).
\[
 P'=DQ,\qquad Q'=DP .
\]
The difference \(P^TP-Q^TQ\) is constant (zero), because its derivative is zero. On this balanced manifold \(PP^T=(WW^T)^{1/2}\) and \(QQ^T=(W^TW)^{1/2}\); for example \(WW^T=P(P^TP)P^T=(PP^T)^2\). Hence the product satisfies precisely (1) for \(N=2\). No independent randomness has been inserted in the factors. All row equations decouple. Set \(X_i=(P_i+Q_i)/2,Y_i=(P_i-Q_i)/2\), now row vectors of the factors along the flow. Then
\[
 X_i'=(1-d_i)X_i,\quad Y_i'=-(1-d_i)Y_i,\quad
 d_i=W_{ii}=\|X_i\|^2-\|Y_i\|^2.
 \tag{5}
\]
Their directions are fixed and the product of their squared norms is constant. Also \(d_i'=2(1-d_i)(\|X_i\|^2+\|Y_i\|^2)\). For nonzero initial \(X_i\), these equations imply global boundedness, \(d_i\to1\), and
\[
 \|X_i(\infty)\|^2=\frac{1+\sqrt{1+4\delta^2\|X_i^0\|^2\|Y_i^0\|^2}}{2},\quad
 Y_i(\infty)=\frac{\delta\|X_i^0\|}{\|X_i(\infty)\|}Y_i^0 ,
 \tag{6}
\]
where \(X^0=(U+V)\Sigma^{1/2}/2,Y^0=(U-V)\Sigma^{1/2}/2\) correspond to \(\delta=1\). Indeed \(d_i\) moves monotonically towards one; if its limit were below one then \(X_i\) would grow exponentially, violating boundedness from the fixed product, while if its limit were above one then the derivative is bounded away from zero. The vector formula follows by integrating the two opposed scalings in (5). Thus
\[
 W_*(G)_{ij}=\frac{\langle X_i^0,X_j^0\rangle}{\|X_i^0\|\|X_j^0\|}.
 \tag{7}
\]
The exceptional cases \(X_i^0=0\) have Gaussian probability zero, as is also immediate from the orthogonal geometry below. Product-flow uniqueness while invertible follows from smoothness of (1) there. In fact \(P Q^T\) stays invertible at every finite time: stack \(P,Q\) and observe that balancedness means if \(Pz=0\) then \(Qz=0\); a common annihilated vector cannot occur in finite time because the stacked linear system with continuous coefficients has invertible evolution and the initial stack has full column rank. Hence the balanced factor solution equals the end-to-end full-rank solution throughout.

If \(d=-1\), the relative orthogonal transformation between \(U,V\) is a reflection in the plane. The matrices \((U\pm V)/2\) each have rank one, with perpendicular left lines and perpendicular right lines, so \(X^0=a x^T,Y^0=b y^T\) as in Theorem 2. Both entries of \(a\) are nonzero almost surely: conjugation of \(G\) by a simultaneous planar rotation rotates its left line uniformly in law, while preserving determinant sign. Thus (7) gives \(J_\epsilon\), \(\epsilon=\operatorname{sgn}(a_1a_2)\). Conjugation by \(\operatorname{diag}(1,-1)\) swaps the signs and preserves the conditional Gaussian law, giving equiprobability.

For the finer limit (3), put \(L=\|x\|\) and \(e=x/L\). At terminal time the factor rows are \(P_i=X_i+Y_i,Q_i=X_i-Y_i\), where from (6)
\[
 X_i=\operatorname{sgn}(a_i)e(1+O_G(\delta^2)),\qquad
 Y_i=\delta |a_i|L b_i y(1+O_G(\delta^2)).
\]
Both \(X,Y\) separately have determinant zero. Expanding the two row determinants gives
\[
 \det P/\delta\ \longrightarrow\
 [\operatorname{sgn}(a_1)|a_2|b_2-\operatorname{sgn}(a_2)|a_1|b_1]\det(x,y),
 \qquad \det Q=-\det P .
\]
The bracket has square \((a_2b_2-a_1b_1)^2=4a_1^2a_2^2\), and \(\det(x,y)^2=s_1(G)s_2(G)\) because the right lines before multiplying by \(\Sigma^{1/2}\) are orthonormal. Since \(\sigma_1(W_\infty)\to2\), \(\sigma_1\sigma_2=|\det W_\infty|\) gives (3).

For \(d=+1\), the relative orthogonal map is a rotation, and its sum with the identity is a scalar times a rotation (nonzero almost surely). Thus \(X^0(X^0)^T\) is a scalar multiple of \(H\Sigma H^T\) with \(H\) orthogonal; conditional on the singular values, its eigenbasis modulo sign is uniformly oriented, by simultaneous conjugation invariance of the Gaussian law. Formula (7) is therefore the correlation of the two coordinates of \(H\Sigma H^T\). Write \(q=(s_1-s_2)/(s_1+s_2)\in(0,1)\), and let \(\phi\) be uniform on \([0,2\pi]\) independently of \(q\). Then
\[
 C=\frac{q\sin\phi}{\sqrt{1-q^2\cos^2\phi}}.
 \tag{8}
\]
For clarity, the uniform angular law follows because simultaneous conjugation by any proper rotation rotates the left eigenbasis by that angle without changing the singular values or the relative rotation; normalized eigenbasis angle modulo \(\pi\) is therefore uniform given all invariant data. The principal sign convention in an SVD does not change the Gram matrix.

To calculate the ratio distribution, decompose \(G\) as
\[
 G=\begin{pmatrix}x+u&v-y\\v+y&x-u\end{pmatrix},
\]
where \(x,y,u,v\) are independent centered normal variables of variance \(1/2\). Put \(R=\sqrt{x^2+y^2},T=\sqrt{u^2+v^2}\); \(R^2,T^2\) are independent exponentials of rate one. Direct multiplication gives singular values \(R+T,|R-T|\), and \(\det G=R^2-T^2\). Conditional on \(R>T\), \(q=T/R\), and the density of \(q^2=t\in(0,1)\) is \(2/(1+t)^2\): change variables from the two independent exponentials and divide by probability \(1/2\). Consequently \(B=q^2/(1-q^2)\) has tail \(\Pr(B>z)=1/(1+2z)\), \(z\ge0\). Equation (8) implies \(C^2/(1-C^2)=B\sin^2\phi\). For \(0<c<1\),
\[
 \Pr(|C|>c)=\frac1{2\pi}\int_0^{2\pi}
 \frac{\sin^2\phi}{\sin^2\phi+2c^2/(1-c^2)}\,d\phi
 =1-\frac{\sqrt2\,c}{\sqrt{1+c^2}}.
\]
Here \(\frac1{2\pi}\int(a+\sin^2\phi)^{-1}d\phi=1/\sqrt{a(a+1)}\), from the tangent substitution on each quadrant. The signed distribution is symmetric by angle reflection. Differentiating the absolute-value CDF and splitting equally gives (2); its integral is one, and there are no atoms. The eigenvalues of the limiting completion are \(1\pm C>0\); the depth-two positive-det singular-value conclusion follows.

## 3. Signed singular decomposition and the homogeneous growth problem

From now on \(N>2\), \(h=p-1>0\). We work with a direct Gaussian initial matrix outside the null set where it is singular, its two singular values coincide, or the relative proper-rotation angle is \(0\) or \(\pi\) (the latter exclusion may be weakened). Write
\[
 W=R_\alpha\begin{pmatrix}a&0\\0&b\end{pmatrix}R_\beta^T,\qquad
 a>|b|>0,\quad \operatorname{sgn}b=\operatorname{sgn}\det W,
 \quad \theta=\alpha-\beta,\ \mu=(\alpha+\beta)/2.
 \tag{9}
\]
Here \(R_\varphi\) is the ordinary proper rotation. This chart is smooth locally, with continuous angle lifts along any path avoiding singular-value collisions. Shifting both angles by \(\pi\) leaves \(W\) unchanged, so \(\mu\) modulo \(\pi\) is unambiguous. The chart for \(b<0\) is obtained by putting the sign on the smaller singular value. Define
\[
 M(a,b)=\sum_{k=1}^N a^{2(N-k)/N}|b|^{2(k-1)/N}.
\]
The two off-diagonal coefficients of \(\mathcal A_W\) in its left and right singular bases are both \(M\) by reversing the summation, with \(a^p\le M\le N a^p\). The diagonal coefficients are \(N a^p,N|b|^p\). These formulas follow by multiplying the positive matrix powers in the singular bases; the sign of \(b\) appears only in the coordinate \(b\), not in the powers.

First study the trace-ascent ODE \(\dot Z=\mathcal A_Z(I)\) starting at \(G\). Use (9) for \(Z\). In the moving bases the driving matrix is \(R_{-\theta}\). The diagonal rates and two off-diagonal equations are
\[
 a'=Na^p\cos\theta,\quad b'=N|b|^p\cos\theta,\quad
 -b\alpha'+a\beta'=M\sin\theta,\quad
 a\alpha'-b\beta'=-M\sin\theta .
\]
Add and subtract:
\[
 \mu'=0,\qquad
 \theta'=-\frac{2M}{a+b}\sin\theta,\qquad
 c'=\frac{2M}{a+b}(1-c^2),\quad c=\cos\theta .
 \tag{10}
\]
Let \(\tau(t)=\int_0^t c(s)\,ds\). For as long as the chart is valid,
\[
 a(\tau)^{-h}=a_0^{-h}-Nh\tau,\qquad
 |b(\tau)|^{-h}=|b_0|^{-h}-d\,Nh\tau,\quad d=\operatorname{sgn}b_0.
 \tag{11}
\]
The principal positive branch \(a>|b|\) with finite nonzero values holds on an open \(\tau\)-interval containing zero and extending upwards to \(\tau_* =a_0^{-h}/(Nh)\). If \(d=+1\), its lower endpoint is \(-\infty\). If \(d=-1\), its lower endpoint is the finite collision time where \(a=|b|\); equation (11) gives it by equality of the two positive inverse powers. No other chart obstruction occurs on this open interval.

We prove \(c\) becomes positive before either possible lower endpoint is reached. On a segment with \(c<0\), differentiate \(F=\log(1-c^2)\):
\[
 \frac{dF}{d\tau}=-\frac{4M(a(\tau),b(\tau))}{a(\tau)+b(\tau)}.
 \tag{12}
\]
The integral of \(M/(a+b)\) towards the lower endpoint diverges. For the positive-sign branch, \(M/(a+b)\ge a^{p-1}/2\asymp1/|\tau|\) as \(\tau\to-\infty\). For the negative-sign branch, \(a+b\) vanishes linearly with distance to the collision endpoint by (11) (its derivative there is \(N(a^p+|b|^p)>0\)), while \(M\) remains positive. If \(c\) stayed negative all the way down to the endpoint, (12) would force \(F>0\), impossible. If instead physical time went to infinity with \(\tau\) bounded in a compact interior interval and \(c\le0\), then \(c\) would have to approach zero, but its derivative in (10) is bounded below by a positive constant near zero. That too is impossible. Thus \(c\) reaches zero and crosses it in finite time. An initially nonnegative \(c>-1\) already behaves so. Excluded \(c=\pm1\) are unnecessary null special cases; all assertions are for generic \(G\).

Thereafter \(c\) is increasing with some fixed positive lower bound. Hence \(\tau\) increases to \(\tau_*\) in a finite time \(T_*\), with no collision. Formula (11) gives \(a\to\infty\) and
\[
 b\to b_*:=d\left(|b_0|^{-h}-d\,a_0^{-h}\right)^{-1/h}\ne0 .
 \tag{13}
\]
Equation (12) is valid also on positive-\(c\) intervals; \(M/(a+b)\ge a^{p-1}/2\) in either sign case, and its integral diverges at \(\tau_*\) since \(a^{p-1}=(a_0^{-h}-Nh\tau)^{-1}\). Thus \(F\to-\infty\), and \(c\to1\). With angle lifts choose the eventual \(\theta\to0\) modulo \(2\pi\); if necessary shift lifts by \(2\pi\), shifting \(\mu\) by \(\pi\), which does not change the principal line. The angle \(\mu\) remains constant throughout. We have proved
\[
 \frac{Z(t)}{a(t)}\longrightarrow uu^T,\qquad
 u=(\cos\mu,\sin\mu)^T,\quad t\uparrow T_*.
 \tag{14}
\]
Almost surely both coordinates of \(u\) are nonzero, because conjugating \(G\) by any proper rotation adds its angle to \(\mu\) and leaves all signed singular data intact. Thus the principal line is uniform conditional determinant sign (indeed conditional the invariants). Its coordinate-product sign is equiprobable.

## 4. Perturbation through all small scales

The actual completion flow after rescaling \(W(t)=\delta Z(\delta^{p-1}t)\) is
\[
 \dot Z=\mathcal A_Z(I)-\delta\mathcal A_Z(\operatorname{diag} Z).
 \tag{15}
\]
Both maps are smooth on the open invertible matrices, and the trace solution in §3 stays invertible with separated singular values up to every time strictly before \(T_*\). For any fixed large \(R\), take the first sufficiently late time of the trace solution with \(a=R\), after \(c>0\). Existence, uniqueness and ordinary continuous dependence of smooth ODEs on compact subintervals before that time imply convergence of the rescaled solution there. Alternatively use the fixed time itself; its top singular value is \(R+o(1)\), sufficient here. At that actual time denote the top singular value of \(W\) by \(a_{\rm in}=\delta(R+o(1))\), its signed small singular value by \(b_{\rm in}=\delta(b_R+o(1))\), and its angles by \(\theta_{\rm in}=\theta_R+o(1)\), \(\mu_{\rm in}=\mu+o(1)\). By §3, as \(R\to\infty\), \(b_R\to b_*\), \(|b_R|/R\to0\), \(\theta_R\to0\).

Fix \(R\) sufficiently large and then choose a small fixed radius \(\eta>0\). We show the original trajectory reaches \(a=\eta\) while staying in a separated chart and nearly symmetric. In the chart the driver is \(R_{-\theta}-R_\alpha^T\operatorname{diag}W R_\beta\). Each entry of the perturbation is bounded in absolute value by \(a\). Thus
\[
 a'=Na^p(c+e_{11}),\qquad b'=N|b|^p(c+e_{22}),\quad |e_{ii}|\le a,
 \tag{16}
\]
and the two off-diagonal formulas from (10) acquire errors each bounded by \(M a\le N a^{p+1}\). As long as \(q=|b|/a\le q_0<1/4\), \(|\theta|\le1/4\), \(a\le\eta\le1/4\), this gives \(a'\ge (N/2)a^p>0\). With \(a\) as variable, the signed rate for \(b\) and positive rate for \(a\) give, for \(d=+1\),
\[
 \frac{dq}{d\log a}=q^p\frac{c+e_{22}}{c+e_{11}}-q\le 2q^p-q\le -q/2
 \tag{17}
\]
on decreasing \(\eta\), if necessary, and taking \(q_0\) so small that \(2q_0^{p-1}\le1/2\). If \(d=-1\) the first term is negative and the same upper bound holds. Here \(c=\cos\theta\) and \(c+e_{ii}>0\). The separated conditions permit solving the off-diagonal equations by division by \(a+b\) and \(a-b\), both at least \(3a/4\) in absolute value:
\[
 \theta'=-2M\sin\theta/(a+b)+O_N(a^p),\qquad \mu'=O_N(a^p).
\]
Divide by (16). Since \(M\ge a^p\), \(|\sin\theta|\ge|\theta|/2\) for \(|\theta|\le1/4\), and \(a+b\le5a/4\), there are constants \(c_N,C_N>0\) such that, in the upper derivative sense when \(\theta=0\),
\[
 \frac{d|\theta|}{da}\le -c_N|\theta|/a+C_N,\qquad
 \left|\frac{d\mu}{da}\right|\le C_N.
 \tag{18}
\]
Integrating (17)–(18),
\[
 q(a)\le q(a_{\rm in})(a_{\rm in}/a)^{1/2},\quad
 |\theta(a)|\le|\theta_{\rm in}|(a_{\rm in}/a)^{c_N}+C_N a,\quad
 |\mu(a)-\mu_{\rm in}|\le C_N a .
 \tag{19}
\]
Choose \(R\) so that entry conditions have strict margin \(q<q_0/2,|\theta|<1/8\), then \(\eta>0\) sufficiently small that \(C_N\eta<1/16\), and finally \(\delta\) small. The inequalities ensure these conditions persist by continuity until the target \(\eta\). The solution cannot stop earlier: its norm stays bounded, nonzero \(b\) cannot reach zero in finite time since from (16) \(|b'|\le C_N |b|^p\) with \(p>1\), and \(a>|b|\) remains separated; also \(a'\ge(N/2)a^p\) ensures the hitting time is finite. Thus (19) genuinely holds all the way to \(a=\eta\), not just on an assumed interval.

At the hitting time, for each fixed small \(\eta\), as \(\delta\downarrow0\), every subsequential limit is rank one \(W=\eta u_\eta v_\eta^T\) with
\[
 |\theta_\eta|\le C_N\eta,\qquad|\mu_\eta-\mu|\le C_N\eta,
 \tag{20}
\]
using angle lifts as in §3. Such limits exist by compactness. Since the coordinates of \(u\) in (14) are nonzero, by decreasing \(\eta\) depending on \(G\) each coordinate product \(u_{\eta,i}v_{\eta,i}\) is strictly positive. The signs of the two coordinates in each vector agree with those of \(u\) (up to simultaneous reversal). This argument preserves the sign of the final selected off-diagonal.

We also retain the sharper small singular value. Differentiate \(|b|^{-h}\) using (16):
\[
 \left|\frac{d}{dt}|b|^{-h}\right|
 \le C_N
\]
while \(a\le\eta\). In the growing phase, (16) gives time duration at most \(C_N a_{\rm in}^{-h}\). Hence
\[
 \left|\delta^h |b(\eta)|^{-h}-\delta^h|b_{\rm in}|^{-h}\right|
 \le C_N(R+o(1))^{-h}.
 \tag{21}
\]
The estimate is independent of \(\eta\) within the allowed range. For any fixed sufficiently small \(\eta\), we can start at arbitrarily large fixed \(R\) before the trace blowup, and the same actual trajectory reaches that same radius for the first time on this growing phase. To see independence of \(R\), for two fixed late trace times the rescaled trajectory between them stays near the bounded trace segment by (15), below \(\eta\) for small enough \(\delta\); thereafter \(a\) is increasing. Thus the hitting time and value in (21) agree. First let \(\delta\downarrow0\) with fixed \(R\); then let \(R\to\infty\) using \(b_R\to b_*\). It follows that
\[
 |b(\eta)|/\delta\longrightarrow |b_*|.
 \tag{22}
\]

## 5. Terminal behavior of rank-one trajectories

We need a genuine dynamical result at the singular boundary, not an assumption that the finite-radius limit is already a minimizer. Write \(W=suv^T=xy^T\), where \(s>0\), \(u,v\) unit, \(x=\sqrt{s}\,u,y=\sqrt{s}\,v\). On rank one formula (1) reduces exactly to
\[
 \mathcal A_W(Z)=s^p[PZ+ZQ+(N-2)PZQ],
 \qquad P=uu^T,\ Q=vv^T.
 \tag{23}
\]
The \(k=1,N\) terms have one zeroth power, and the middle terms both nonzero powers. Define \(g=u^T Dv\). The balanced vector dynamics
\[
 x'=s^{p-1}[Dy+(N/2-1)g x],\qquad
 y'=s^{p-1}[Dx+(N/2-1)g y]
 \tag{24}
\]
preserves \(\|x\|^2=\|y\|^2=s\), since their squared norm difference has derivative proportional to itself; either norm derivative is \(s'=Ns^p g\) when balanced. Its product derivative agrees exactly with (23), verifying the rank-one flow. In particular for each coordinate
\[
 (x_i^2-y_i^2)'=(N-2)s^{p-1}g(x_i^2-y_i^2),\quad
 K_i:=(x_i^2-y_i^2)s^{-(1-2/N)}\ \text{ is constant.}
 \tag{25}
\]
Also \(w_i=x_i+y_i\) solves
\[
 w_i'=s^{p-1}[1-d_i+(N/2-1)g] w_i,\qquad d_i=x_i y_i.
 \tag{26}
\]
Hence its nonzero sign is fixed. At the entry points (20), \(d_i>0\), and \(\operatorname{sgn} w_i=\operatorname{sgn}u_i\). We show any such rank-one starting point of radius \(s=\eta\) sufficiently small converges to a zero-loss rank-one completion.

First nonnegativity of \(d_i\) is preserved, and it stays positive at every finite time while \(s>0\): using (24),
\[
 d_i'=s^{p-1}\{(1-d_i)(x_i^2+y_i^2)+(N-2)g d_i\}.
 \tag{27}
\]
At a possible zero boundary the first term is nonnegative; more explicitly on a bounded interval \(d_i'\ge-Cd_i\) for \(0\le d_i\le1\), so positive cannot hit zero. Thus both \(x_i,y_i\) retain the common sign of \(w_i\) while \(d_i>0\). The loss decreases because (1) is a positive semidefinite operator in Frobenius inner product: in singular bases its coefficients are nonnegative, or directly by the square-root powers. At initial small positive diagonals \(E<1\), which excludes \(s\to0\) since \(|d_i|\le s\) and \(E(0)=1\). In fact \(s\) is bounded below by a positive constant depending on the initial point, uniformly for all time.

The loss bound also gives \(0\le d_i\le C\) (one may use \(C=3\)). From (25),
\[
 2s=\sum_i(x_i^2+y_i^2)
 =\sum_i\sqrt{4d_i^2+K_i^2 s^{2h}}
 \le 12+(|K_1|+|K_2|)s^h,\qquad h=1-2/N<1 .
 \tag{28}
\]
This bounds \(s\) globally, and uniformly in the entry family as \(\eta\to0\), since \(|K_i|\le\eta^{1-h}=\eta^{2/N}\). The balanced vector flow is smooth on these bounded sets with \(s\) separated from zero. Existence is therefore global; the above sign and positivity arguments extend over all finite times.

Every limit point is a rank-one stationary point. Indeed the derivative of the loss is \(-\langle D,\mathcal A_W(D)\rangle\). At rank one,
\[
 \langle D,\mathcal A_W(D)\rangle
 =s^p(\|Dv\|^2+\|Du\|^2+(N-2)|u^TDv|^2).
 \tag{29}
\]
This continuous nonnegative dissipation has finite time integral, and it is uniformly continuous along the bounded trajectory (the vector field is bounded and all variables stay in a compact smooth set). Hence it tends to zero; otherwise disjoint intervals of uniform positive dissipation contradict the finite integral. At every limit point \(D u=D v=0\); for each coordinate, either \(d_i=1\) or \(x_i=y_i=0,d_i=0\). The pair \((d_1,d_2)\) therefore has limit points in the finite set \(\{0,1\}^2\). Its limit exists: a continuous bounded curve has connected nonempty intersection of its nested compact tail closures; a connected subset of this finite set is a singleton. Since \(E<1\), both cannot tend to zero. If one tended to zero and other to one, all limit points would have \(g=0\) by (29), hence \(g\to0\). But (26) for the missing row would then give \((\log|w_i|)'\ge c>0\) eventually (as \(s\) has a positive lower bound). This contradicts boundedness and \(w_i\to0\). Thus \(d_1,d_2\to1\).

We next verify that \(x,y\), hence \(W\), have actual terminal limits. By (25) and (28), on any limiting point with \(d_i=1\) the value of \(s\) satisfies
\[
 2=\sum_{i=1}^2\sqrt{4s^{-2}+K_i^2 s^{2h-2}} .
 \tag{30}
\]
The right side is strictly decreasing for \(s>0\) (because \(h<1\)), so there is at most one positive solution, and existence follows from a limiting point. Thus \(s\) converges; each \(x_i^2,y_i^2\) is uniquely determined by its product and difference. Their signs remain the fixed initial signs. The vectors converge, and the terminal \(W\) is rank one with diagonal exactly one. Moreover (25) at the terminal, (28), and \(|K_i|\le\eta^{2/N}\) show \(|x_i^2-y_i^2|=O_N(\eta^{2/N})\). Since \(|x_i y_i|=1\), \(x_i,y_i\) approach their common unit signs with error \(O_N(\eta^{2/N})\) as \(\eta\to0\). In particular, uniformly for all entry limits (20),
\[
 \|W_{\rm rank\,1,\infty}-J_\epsilon\|_F\le C_N\eta^{2/N},
 \qquad\epsilon=\operatorname{sgn}(u_1u_2).
 \tag{31}
\]
This finishes the rank-one terminal analysis.

## 6. Transfer from small full-rank trajectories to terminal solutions

Two elementary continuity facts are essential. First, finite-time continuous dependence holds for initial matrices approaching a nonzero rank-one point, for as long as its reference rank-one trajectory stays bounded away from zero. Although (1) need not be locally Lipschitz as a map of all matrix entries at rank one, the following restricted argument is sufficient. The vector field is continuous on all matrices by continuity of positive matrix powers and the fixed convention for exponent zero, hence uniformly bounded on bounded sets. Solutions starting close to the reference on a short fixed interval remain in a fixed compact neighborhood (by the bound on speed), and subsequences converge uniformly by Arzelà–Ascoli. Passing to the integral equation gives a solution starting at the rank-one point. In that neighborhood the top singular value is separated from the smaller one. For the approximating full-rank curves, the exact signed diagonal rate gives \(|b'|\le C |b|^p\). This bound implies \(b\to0\) uniformly there as the initial \(b\to0\), by integration or Gronwall on a compact interval. They thus remain full rank until that interval ends (the inverse-power bound prevents finite-time zero) and every subsequential limit stays rank one with positive top singular value. On the rank-one manifold the vector field is smooth locally, as (23) or (24) makes explicit, so this limit solution is unique. Iterating finitely many neighborhoods covering a compact time segment of the reference curve proves the finite-time dependence claimed. No uniqueness theorem for arbitrary low-rank initial matrices is required. This argument also establishes that the nearby full-rank trajectories exist through that segment: their norms are bounded, no singular collision is possible in the separated neighborhoods, and the nonzero \(b\) cannot hit zero in finite time.

Second, there is a uniform local terminal stability statement near every rank-one zero-loss solution whose two row/column directions have nonzero coordinates (in particular all terminals in §5). At such a point \(W_0\), the two-dimensional space of diagonal matrices \(Z\) satisfies
\[
 \langle Z,\mathcal A_{W_0}(Z)\rangle\ge c_0\|Z\|_F^2,\quad c_0>0,
 \tag{32}
\]
by (29), since either unit direction has both coordinates nonzero. By continuity, for all \(W\) in a sufficiently small fixed neighborhood \(\mathcal U\) the inequality holds with \(c_0/2\). The full operator \(\mathcal A_W\) is bounded there. Thus (1) yields \(E'\le-c_0 E\) and \(\|W'\|_F\le C\sqrt{E}\) there. For any initial point sufficiently near \(W_0\), these imply exponential loss decay and total path length at most \(C'\sqrt{E_{\rm initial}}\). Choosing the distance and initial loss small enough that this length cannot exit \(\mathcal U\) proves the statement for all time by continuation. In this neighborhood the positive top singular value is separated from the small one; finite-time persistence of full rank follows from \(|b'|\le C|b|^p\), as above, or the reference rank-one solution remains smooth there. Hence the terminal exists, has zero loss, and its distance from the entering point is at most \(C'\sqrt{E_{\rm initial}}\). In particular the terminal map is continuous along full-rank sequences tending to the rank-one point, and the integrated residual satisfies the uniform bound \(\int \|D(W(t))\|_F\,dt\le C''\sqrt{E_{\rm initial}}\) once inside this neighborhood. These statements use no lower bound on the smaller singular value.

Fix a generic \(G\) and a sufficiently small \(\eta\) as in §4. Take any sequence \(\delta_l\downarrow0\). At radius \(\eta\) extract a subsequence whose matrices converge to a positive-coordinate-product rank-one point \(W_\eta\) satisfying (20). Reference its rank-one trajectory from §5. It is bounded and has a terminal \(V_\eta\) with both diagonal entries one and nonzero directions. By finite-time dependence, at any fixed finite time along it the full-rank trajectory converges to the reference trajectory. Choose a large fixed reference time \(T\) when it is already well within the terminal neighborhood of \(V_\eta\). For all large \(l\) the full-rank trajectories reach that neighborhood, so they exist globally thereafter with zero-loss terminals. By taking \(T\) arbitrarily late, the uniform path-length bound there implies their terminal matrices converge precisely to \(V_\eta\). More formally for any tolerance choose \(T\) with both distance to \(V_\eta\) and residual path bound below a third of the tolerance; then continuity at time \(T\) supplies the remainder. This argument applies to every sequence of sufficiently small initial scales after a subsequence at radius \(\eta\). If there were arbitrarily small scales with nonexistence or nonconvergence, the same subsequence construction would contradict them. Thus the full statement of global existence and convergence for all sufficiently small scales follows.

By (31), every such subsequential terminal limit has distance at most \(C_N\eta^{2/N}\) from \(J_\epsilon\), with the same sign selected by the trace line, independently of the extracted subsequence. Consequently the limsup as \(\delta\downarrow0\) of that distance has the same bound (a sequence violating it would admit the above subsequence). We can take arbitrarily small fixed \(\eta\); letting \(\eta\downarrow0\) proves the actual almost-sure limit \(W_*=J_\epsilon\). This is a terminal-time result: the approximation (15) alone would not suffice, and the order of limits is exactly as in the question. Simultaneous reflection conjugation of \(G\) preserves its determinant-conditioned law and flips the sign \(\epsilon\), or directly its trace line is uniform as remarked after (14). Hence the two probabilities are \(1/2\).

## 7. Higher-depth smaller-singular-value coefficient

We finish by preserving (22) through the reference and terminal portions of the trajectory. In any signed singular chart with separated top singular value the diagonal rate for \(b\) is exactly \(N|b|^p (R_\alpha^T D R_\beta)_{22}\), whether or not the driver is near \(I\). Therefore
\[
 \left|\frac{d}{dt}|b|^{-h}\right|\le Nh\,\|D(W)\|_2 .
 \tag{33}
\]
For a fixed small \(\eta\), along any subsequence of scales we can extract the rank-one entry convergence in §6. The full-rank trajectories then follow a fixed finite segment of the rank-one reference with top singular value bounded away from zero and smaller one tending uniformly to zero. That segment thus stays in the separated chart and has a uniform bound on the time integral of the residual. The remaining part lies in the terminal neighborhood of §6; it also remains in the separated chart and has a uniform finite residual integral by its exponential loss decay. Equation (33) thus gives along the extracted subsequence
\[
 \left|\delta^h\sigma_2(W_\infty)^{-h}-\delta^h|b(\eta)|^{-h}\right|=O(\delta^h)\to0 .
\]
The smaller singular value at the full-rank terminal is nonzero: (33) and finite integrated residual bound its inverse power along the entire segment and tail for each fixed initial point. This also permits passage to terminal time in (33). The limit in (22) is independent of subsequences. Since every sequence of scales admits the argument, the full limit exists and equals \(|b_*|\). Substitution of (13) proves exactly (4).


## 8. Complete nonzero rank-one basins, and the full-rank obstruction at the hyperbola

The preceding argument also resolves two explicit questions in [3, Problem 1(a)], which asks which rank-one initial conditions converge to the rank-one hyperbola, and whether any full-rank initial point can converge to it exactly. We do not claim all basins for arbitrary full-rank initial matrices.

**Theorem 3.** Fix any depth \(N\ge2\) and any nonzero real rank-one initial point \(W=xy^T\) with \(\|x\|^2=\|y\|^2=s>0\). Here \(x,y\) are unique up to simultaneous sign reversal. Set \(w_i=x_i+y_i\).
* If both \(w_i\) are nonzero, the rank-one curve converges to a rank-one zero-loss point (the hyperbola \(W_{11}=W_{22}=1\), \(W_{12}W_{21}=1\)).
* If exactly one \(w_i\) is nonzero, it converges to the coordinate projector with a one in that diagonal entry and zero elsewhere.
* If both \(w_i=0\), it converges to zero.

These are necessary and sufficient basins among nonzero rank-one initial matrices. In each nonzero case the terminal rank-one point is uniquely determined by the constants \(K_i\) of (25), the surviving coordinate set \(\{i:w_i\ne0\}\), and the signs of its \(w_i\). In contrast, **no full-rank initial point** admits a globally defined solution converging exactly to any point on the rank-one zero-loss hyperbola at that fixed initialization.

*Proof.* The vector dynamics (24), invariants (25), and loss dissipation (29) hold for all \(N\ge2\), including \(h=p-1=0\) at depth two, without any sign assumption on \(x_i,y_i\). The bounded loss gives a uniform bound on \(|d_i|\) (depending on the initial point), and the identity in (28) with \(|d_i|\) in place of \(d_i\) bounds \(s\) globally because \(h<1\). For finite time \(s\) cannot reach zero: \(|s'|\le C s^p\) by (24) and boundedness, and \(p\ge1\); integrating \((\log s)'\) for \(p=1\) or \((s^{-h})'\) for \(p>1\) excludes a finite first zero. On any bounded finite time interval this supplies a positive lower bound on \(s\), hence continuation in the smooth balanced vector system. The curve exists globally on the nonzero rank-one manifold (it may approach zero only at infinite time).

Let \(\mathcal D(W)=\langle D,\mathcal A_W(D)\rangle\). This is nonnegative and continuous even at zero, and the product curve \(W\) stays bounded with uniformly bounded speed by (1). Thus \(\mathcal D(W(t))\) is uniformly continuous and integrable in time from loss descent, and tends to zero as before. Every nonzero limit point has \(D u=D v=0\) by (29), so each row coordinate is either \(d_i=1\) or \(x_i=y_i=0,d_i=0\). At zero both diagonals are zero. The same nested-tail connectedness argument as in §5 implies that each \(d_i\) converges, with limit in \(\{0,1\}\). If both vanish, all critical limit points must be zero: a nonzero rank-one limit point with both diagonals zero would have both \(x,y\) zero by (29), a contradiction. In this case \(s\to0\). Conversely if at least one \(d_i\to1\), then \(s\) is bounded below eventually and each limit point is nonzero.

We show \(s\not\to0\) if some \(w_i\ne0\) initially. Write \(z=x-y\), so
\[
 w_i'=s^h(1-d_i+(N/2-1)g)w_i,\qquad
 z_i'=s^h(-1+d_i+(N/2-1)g)z_i .
 \tag{34}
\]
The nonzero status and sign of each coordinate are fixed for finite time. If \(z=0\), then \(u=v\), so \(g=u^TDu\to1\) if \(s\to0\), and \(s'=Ns^p g>0\) eventually, a contradiction. If \(z\ne0\) and \(w\ne0\), (34) gives
\[
 (\log(\|w\|/\|z\|))'\ \ge 2s^h(1-s),
\]
since \(|d_i|\le s\) and the common scalar term cancels. The inequality follows by taking weighted averages of the displayed coordinate logarithmic derivatives, with weights the squared coordinates in each vector. If \(s\to0\), the inequality \(|s'|\le C s^{h+1}\) implies \(\int_0^\infty s^h\,dt=\infty\): for \(h>0\), \(s^h\ge(s(0)^{-h}+Ch t)^{-1}\), and for \(h=0\) the integrand is one. Hence \(\|w\|/\|z\|\to\infty\). Balancedness gives
\[
 u^Tv=\frac{x^Ty}{s}
 =\frac{\|w\|^2-\|z\|^2}{\|w\|^2+\|z\|^2}\longrightarrow1 .
\]
Since \(\|D-I\|\le s\to0\), this means \(g\to1\), contradicting \(s\to0\) by the eventual positive derivative. Thus some initial \(w_i\ne0\) implies some \(d_i\to1\), and \(s\) stays bounded below eventually.

For initial \(w_i=0\), (34) preserves that identity, so \(x_i=-y_i\) and \(d_i\le0\) always. Then \(d_i\to0\). If both initial \(w_i=0\), both \(d_i\to0\) and the curve tends to zero. If some initial \(w_i\ne0\), we have a nonzero limit set as proved above, \(g\to0\) by the dissipation identity and positive lower bound on \(s\), and every coordinate with \(d_i\to0\) satisfies \(x_i,y_i\to0\) (all limit points have these coordinates zero by (29), so the assertion follows by compactness of balanced factors). But if that row had \(w_i\ne0\) initially, then by (34), \((\log|w_i|)'\ge c>0\) eventually, a contradiction. Hence the limiting diagonal equals the indicator of initial \(w_i\ne0\). This proves all three asserted alternatives for diagonal limits. When at least one diagonal limit is one, equation (30), with \(4d_{i,\infty}^2\) replacing each numerator 4, determines the unique possible \(s>0\): the right side remains strictly decreasing because at least one numerator is positive, while \(h-1<0\). Equation (25) then determines the limiting squared coordinates. On surviving rows both signs eventually agree with the fixed sign of \(w_i\), since the product tends to \(+1\); nonsurviving rows tend to zero. This proves actual convergence and the uniqueness assertion. When exactly one survives the terminal is precisely the stated coordinate projector since its lone product equals one.

Finally suppose a solution starting full rank is globally defined and converges to a rank-one zero-loss point \(W_0\). It remains full rank at every finite time. To verify this directly, on any bounded finite time interval \(\|W'\|_F\le C\|W\|_F^p\) by (1), so it cannot hit the zero matrix in finite time. A first rank loss at a nonzero rank-one matrix would occur in a neighborhood where the singular values are separated and the top stays positive. There the signed singular-value rate \(b'=N |b|^p(R_\alpha^T D R_\beta)_{22}\) bounds \(|(\log |b|)'|\) when \(p=1\) and \(|(|b|^{-h})'|\) when \(p>1\), excluding a finite hit of zero. The first-loss argument does not require any chart through a full-rank repeated-singular-value point.

Now \(W_0\) has diagonal one, hence both unit directions have both coordinates nonzero. Inequality (32) and its path-length/exponential-decay argument apply near \(W_0\) at every depth, so the hypothetical full-rank curve, once sufficiently late, has \(\int\|D(W(t))\|_2\,dt<\infty\). Its singular values are separated, and the same signed singular-value differential bounds, now with the residual explicitly in the right side as in (33) (or \(N\|D\|_2\) for the logarithm at \(N=2\)), imply that \(|b(t)|\) remains bounded away from zero. This contradicts convergence to the rank-one \(W_0\). The distinction between approaching the hyperbola as \(\delta\to0\) and reaching it at any fixed full-rank initialization is exact. \(\square\)

## 9. Historical relation and precise scope

Menon [1] asked the rank selection question for the two-by-two matrix completion flow, including dependence on depth. The August 2026 public formulation [3, Problem 1(b)] specified the same direct Gaussian initialization, determinant conditioning and numerical depth transition, and asked for the exponents. Our proof answers that precise specialization: almost-sure convergence in the stated order of limits, the entire conditional law for each depth, and the scale constants as above. Treviño [6, Proposition 11.5] already obtained the depth transition and exact leading smaller-singular-value coefficients on the invariant symmetric plane, including the negative-determinant depth-two quadratic scale and the larger-depth linear scales. His Theorem 11.7 also treats nonsymmetric equal-diagonal positive-determinant perturbations at larger depths. Section 12.3 explicitly leaves the Gaussian end-to-end endpoint distribution and its determinant-conditioned behavior open. Our result addresses this general Gaussian question, not priority for the restricted-family coefficients or their exponents. The deterministic two-factor decoupling in (5) is elementary and adjacent to the known diagonal-observation analysis of Shin–Yun [4]; our contribution there is the actual balanced end-to-end Gaussian law, not a first observation of rowwise factor dynamics. The general-depth proof uses the exact metric powers of the original flow, not a heuristic claim that nuclear norm is minimized at higher depth. In particular (2) is consistent with the known minimum-nuclear-norm set for the commuting depth-two measurements; not every point in that set is selected equally. Section 8 additionally settles the full rank-one basin classification and the full-rank exact-hyperbola obstruction requested in [3, Problem 1(a)]. We do not settle all basins among arbitrary full-rank initial matrices, Problem 1(c) free-energy dynamics, nor the broader loss and width settings. A prior result proving general loss convergence is not taken as identification of its selected limit; our proof includes its own local terminal stability and convergence argument.

Targeted current and raw registry checks on the source, Menon deep linear matrix completion, and the small Gaussian initialization law retrieved the original questions, the deterministic and adjacent flow papers, and the numerical conjecture [3] but not the exact law with rigorous higher-depth selection. Raw WRS 14,045 and AIRR 5,212 full-record searches found no matching direct-Gaussian law or all-depth selection theorem. The fresh untruncated own tree at ebf5e8f, 87,477 paths, had no matching normalized Menon/deep/matrix-completion/Gaussian-selection aliases. Independent internal cold reviewers reconstructed the entire proof, including both signed singular regimes, the exact Gaussian density and small-singular-value coefficients, the perturbative passage from blowup to fixed radius, the balanced rank-one terminal law, the finite-time rank-one dependence and uniform local loss coercivity, and the arbitrary rank-one basins/full-rank hyperbola obstruction.

## References

[1] Govind Menon, *The geometry of the deep linear network*, arXiv:2411.09004v1 (2024), §14.1 equations (14.1)–(14.5), actual primary https://arxiv.org/html/2411.09004v1#S14.SS1 . Earlier framework and exact metric powers credited.

[2] Alex Townsend, *Open Problems in Numerical Linear Algebra*, RA-68, actual exact direct Gaussian statement and December 30, 2026 literature status https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-68/README.md .

[3] garry-gum, *Two open problems from Menon, "The geometry of the deep linear network"*, Math-for-AI-Safety/MAIS issue 32, opened August 31, 2026, Problem 1(b), https://github.com/Math-for-AI-Safety/MAIS/issues/32 . The explicit conditional limiting laws and empirical exponents were already conjectured in this primary problem formulation, and are credited. The issue remained open when checked on January 1, 2027.

[4] Baekrok Shin and Chulhee Yun, *Implicit Bias and Loss of Plasticity in Matrix Completion: Depth Promotes Low-Rankness*, arXiv:2603.04703v1, March 5, 2026, https://arxiv.org/html/2603.04703v1 . In particular its deterministic family of initializations and Gaussian factor experiments are adjacent prior; the exact direct Gaussian product-coordinate law in this paper is different from independent Gaussian initialization of factors.

[5] Alan Chen, Tejas Kotwal, Govind Menon, *Entropic Regularization in the Deep Linear Network*, arXiv:2512.06137 (2025), https://arxiv.org/abs/2512.06137 , adjacent deep linear dynamics and free energy; as discussed in [3], identifying the selected limit for completion remains distinct from existence or singular-value-symmetric loss reductions.

[6] Rodrigo Treviño, *Failure of Entropic Selection for Diagonal Matrix Completion in Deep Linear Networks*, arXiv:2610.05551v1, October 4, 2026, https://arxiv.org/abs/2610.05551 . See Proposition 11.5, Theorem 11.7, and Section 12.3.
