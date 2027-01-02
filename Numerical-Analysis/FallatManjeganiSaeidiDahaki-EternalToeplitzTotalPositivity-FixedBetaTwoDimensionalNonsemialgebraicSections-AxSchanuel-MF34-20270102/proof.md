# Nonsemialgebraic two-dimensional fixed-ratio sections of eternal total positivity in order-five symmetric Toeplitz matrices

Blake Stone — January 2, 2027.

## Abstract

Fallat, Manjegani and Saeidi Dahaki (2026, §11.4) derive an exact finite exponential-critical-point test for eternal total positivity of order-five symmetric Toeplitz matrices and ask for a coefficient criterion. Our January 1 paper already proved nonsemialgebraicity of the three-dimensional logarithmic section with only the first parameter fixed, using a logarithmic-gradient envelope and elementary algebraic-function theory. Here we establish a genuinely stronger fixed-ratio result: the set is not semialgebraic even with the first two logarithmic parameters fixed at \(1,17/5\), respectively, and indeed for every real second parameter in a nonempty open interval about \(17/5\). The proof is independent of the earlier Hessian certificate. A compact finite-positive-time boundary is rigorously located with all lower-order and principal conditions strict, then differential Ax–Schanuel forces rational dependence of analytic exponent functions, which we exclude via elementary exponential independence, a Newton-exponent span comparison and a Laurent squarefreeness argument. This is a stronger restricted-section theorem, not a first answer to MF-34. It relies on the proved differential theorem of Ax, not the numerical Schanuel conjecture.

## 1. Exact statement, source and reductions

For real \(\alpha,\beta,\gamma,\eta\) set \(r_0=0,r_1=\alpha,r_2=\beta,r_3=\gamma,r_4=\eta\), and \(T_5(t)=(e^{-t r_{|i-j|}})_{1\le i,j\le5}\), \(t>0\). A matrix is totally positive (TP) if all its minors of every positive order are strictly positive. Call the logarithmic tuple eternally totally positive (ETP) if \(T_5(t)\) is TP for every \(t>0\).

**Theorem.** The fixed-ratio two-dimensional ETP section with \(\alpha=1,\beta=17/5\) is not semialgebraic. Moreover there exists an open real interval \(J_\beta\subset(2,4)\) about \(17/5\) such that the same conclusion holds for every real \(\beta\in J_\beta\). Here semialgebraic means described by a finite Boolean combination of polynomial comparisons with arbitrary real coefficients. The earlier January 1 theorem treated the three-dimensional section with only \(\alpha=1\) fixed; the present theorem strictly strengthens that scope.

In addition, the rational tuple
\[
 (\alpha,\beta,\gamma,\eta)=(1,17/5,169/25,5389/500)
 \tag{1}
\]
satisfies strict conditional definiteness of the logarithmic kernel, all order-three and lower eternal positivity conditions, and a strictly positive leading coefficient of the remaining order-four determinant at \(t=0\), but fails eternal total positivity. This is a different explicit rational witness; the earlier January 1 paper already gave a witness with all lower-order conditions strict, strengthening the limitation of [FMS, Example 11.7], whose original example also failed an order-three condition. Neither the original recursive criterion nor its fifteen-term determinant expansion, nor the first such obstruction, is claimed as new here.

We use the classical contiguous-minor test for TP (positivity of all minors on consecutive row and consecutive column sets suffices; see [FMS] and its references). We recall why the lower-order conditions used below are sufficient without a preliminary TP assumption at \(t=1\). If the adjacent logarithmic second differences of the Toeplitz distance list are strictly positive, then every \(2\times2\) minor of \(T_5(t)\) is strictly positive: the logarithm of its positive cross-product ratio is a sum of adjacent rectangular differences, each positive by the strict discrete convexity of the even distance list. This includes the central difference \(2\alpha>0\). For a normalized positive \(3\times3\) logarithmic core \(\begin{pmatrix}a&b\\c&d\end{pmatrix}\) after scaling the first row and column to ones, these strict \(2\times2\) conditions imply \(0<a<b,c<d\) and \(a+d>b+c\). If \(ad\ge bc\), the determinant
\[
 (e^{ta}-1)(e^{td}-1)-(e^{tb}-1)(e^{tc}-1)
\]
is positive for all \(t>0\). This is exactly the sufficiency proof in [FMS, Theorem 5.1], requiring only the indicated inequalities: its ordered exponential terms have three sign changes; the origin is a zero of order at least two and the largest exponent has positive coefficient. If \(ad>bc\), it is positive near zero and infinity and any positive zero would produce at least two additional real zeros counted with multiplicity, impossible by the exponential sign rule. If \(ad=bc\), there are at least three zeros at the origin and none elsewhere, so positivity at infinity suffices. This also verifies the boundary case without invoking a prior determinant at \(t=1\). The exponential sign rule is the standard Descartes rule for real exponential sums, proved by the usual induction using Rolle's theorem after removal of a first exponential factor.

For the principal blocks, it suffices that the symmetric distance kernel be strictly conditionally negative: on zero-sum real vectors \(v\ne0\), \(v^\top Rv<0\). As in [FMS, Lemma 11.1], its centered Gram realization gives \(r_{|i-j|}=\|p_i-p_j\|^2\) for distinct Euclidean points \(p_i\); consequently the Gaussian matrix is strictly positive definite at every \(t>0\). One may see this directly by positive diagonal scaling of \((e^{2t\langle p_i,p_j\rangle})\) and its symmetric tensor power expansion. For a nonzero vector, the quadratic form cannot vanish at every tensor order, since polynomials separate the finitely many distinct points. In particular its contiguous principal determinants are strictly positive.

We now set \(c=\gamma,\ d=\eta\), with \(\alpha=1,\beta=17/5\) fixed. To avoid confusing coefficients with exponentials, put
\[
 x=e^{-t/5},\quad y=e^{-ct},\quad z=e^{-dt}.
\]
The three small scalar polynomials used below are
\[
 \begin{split}
 P_0(x)&=x^{20}-3x^{27}+x^{34}+2x^{44}-x^{68},\\
 P_1(x)&=2(x^5-x^{15}-x^{22}+x^{39}),\\
 P_2(x)&=x^{10}-x^{17},\\
 D(x)&=1-2x^{10}+2x^{27}-x^{34}.
 \end{split} \tag{2}
\]
Write \(P(x,y)=P_0(x)+P_1(x)y+P_2(x)y^2\). These are precisely the expansion in [FMS, Eq. (26)] after specializing \(\alpha,\beta\). The remaining contiguous order-four upper off-principal block \(B_4\) has determinant
\[
 f(c,d,t)=P(x,y)-zD(x). \tag{3}
\]
For \(0<x<1\), \(D(x)>0\) by the strictly positive definite \(3\times3\) principal block (also \(D=(1-x^{17})(1+x^{17}-2x^{10})>0\)). The only additional coefficient fact needed at this stage is \(P_2(x)>0\) on \(0<x<1\). We do not assume \(P_0\) or \(P_1\) positive on that interval.

## 2. Locating a real open boundary arc

For \(c\in J=[32/5,169/25]\), define
\[
 l(c)=\frac{-175c^2+3240c-11157}{255},\qquad
 h(c)=\frac{25c^2-220c+722}{35}. \tag{4}
\]
These are the zero thresholds for the logarithmic \(3\times3\) core \(L_B\) of \(B_4\) and the logarithmic \(2\times2\) core \(C_*\) of the sole extra off-principal order-three block in [FMS, §11.3], respectively. The leading determinant coefficient is a positive multiple of \(d-l(c)\), and the latter core determinant is a positive multiple of \(h(c)-d\). Indeed the two cores in this slice are
\[
 L_B=\begin{pmatrix}
 \beta-2&c-\beta-1&d-c-1\\
 \beta&c-1&d-\beta\\
 2\beta-2&\beta+c-1&\beta+d-2
 \end{pmatrix},\qquad
 C_*=\begin{pmatrix}1+c-2\beta&1+d-\beta-c\\c-1-\beta&d-2\beta\end{pmatrix}.
\]
Expanding their determinants gives coefficients \( \beta(4-\beta)>0\) for \(d\) and \(2-\beta<0\) for \(d\), respectively, and zeros (4).

For \(l(c)<d\le h(c)\), all adjacent logarithmic second differences are strictly positive; the principal conditional negativity is strict and all contiguous order-three blocks ETP. Here are explicit interval checks, including endpoints of \(J\):
\[
 \begin{split}
 h-l&=(50c-339)^2/1785>0,\\
 l-(2c-\beta)&=-7(5c^2-78c+294)/51>0,\\
 l-(c-1)^2/\beta&=-2(5c-39)(25c-144)/255>0,\\
 4\beta-(1+2\beta-c)^2/(4-\beta)-h
   &=-(50c^2-678c+2277)/21>0 .
 \end{split} \tag{5}
\]
The signs follow directly from the interval endpoints and the vertices of these quadratics. Also \(\beta>2\), \(c>2\beta-1\), \(\beta<4\), \((\beta-1)^2<c<1+\beta^2/2\) throughout \(J\). The conditional negativity conditions from [FMS, Proposition 11.6] are exactly the two bounds on \(d\) in (5). The order-three conditions for \(T_3,B_3\) are the two inequalities for \(\beta,c\) just stated, as in [FMS, Theorem 11.4]; the \(C_*\) condition is \(d\le h(c)\), including equality by the sufficiency argument in §1. These verify all the claimed signs, and the TP criterion now reduces in this strip to \(f(c,d,t)>0\) for every \(t>0\). In particular \(\partial_d f=t z D(x)>0\).

For the safe point \(c_0=32/5,d_0=48/5\) we have \(l(c_0)<d_0<h(c_0)\) by (4), and the specialization of (3) is the integer polynomial with \(y=x^{32},z=x^{48}\). It factors as \(x^{20}(1-x)^3g(x)\) with \(\deg g=59\). All 60 coefficients of
\[
 (1+u)^{59}g(1/(1+u)) \tag{6}
\]
are strictly positive integers (minimum 1). This is an exact finite identity/inequality, verified by ordinary integer polynomial division and binomial expansion; a self-contained checker is supplied. It follows that \(f>0\) for all \(t>0\), since \(x\in(0,1)\), \(u=x^{-1}-1>0\). By strict monotonicity in \(d\), \(f(c_0,h(c_0),t)>0\) as well.

At \(c_1=169/25\), \(d_1=h(c_1)=9431/875\), exact rational Taylor bounds at \(t=1/10\) give
\[
 -4\cdot10^{-6}<f(c_1,d_1,1/10)<-3\cdot10^{-6}. \tag{7}
\]
They also show strict negativity at the rational tuple (1), where the logarithmic core determinants are \(\det L_B=7/12500,\det C_*=1/2500\), respectively. For (7) one can replace each of the four positive exponentials \(e^{-t r_j}\) by its Taylor sum of degree 40. Their arguments are at most \(1.1\); the alternating remainder is bounded by \(1.1^{41}/41!\). The determinant of the original \(4\times4\) block changes by at most \(4!4\,2^3\) times this bound by product telescoping (entries below 2). The checker carries out the rational comparisons. These estimates are far smaller than the displayed margins.

To prove genuine boundary existence with finite positive-time contact, use the normalized determinant \(g_*(c,d,t)=e^{4t} f(c,d,t)\). Uniformly along the compact path \(d=h(c),c\in J\), it tends to 1 as \(t\to\infty\), since all other exponents in the finite determinant expansion exceed \(4\alpha=4\) by a fixed positive gap under the strict adjacent convexity inequalities (or directly from (2)–(3)). Moreover \(f/t^3\) extends continuously to a strictly positive value at \(t=0\) along this path by \(\det L_B>0\) and logarithmic normalization [FMS, Eq. (26) following calculation]. By compactness there are \(0<\epsilon<M<\infty\) such that \(f>0\) outside \([\epsilon,M]\) along the path. Both statements remain valid in a sufficiently small uniform neighborhood of this compact path, with \(d>l(c)\) and the strict inequalities needed for these determinant asymptotics.

The continuous function \(m(c)=\min_{\epsilon\le t\le M} g_*(c,h(c),t)\) is positive at \(c_0\) and negative at \(c_1\). Let \(c_*\in(c_0,c_1)\) be the first zero reached from \(c_0\); \(m(c)>0\) on \([c_0,c_*)\), and at \(c_*\) some \(t_*\in[\epsilon,M]\) gives zero. Choose a fixed \(\delta>0\) so small that \(h(c)-\delta>l(c)\) on all \(J\), that the uniform endpoint positivity persists throughout \(h(c)-\delta\le d\le h(c)\), and \(g_*(c_*,h(c_*)-\delta,t_*)<0\). The last inequality follows from strict \(d\)-monotonicity. By continuity this negative test persists for \(c\) in a neighborhood of \(c_*\). Thus on a nonempty open interval \(I\) immediately to its left,
\[
 \min_{[\epsilon,M]}g_*(c,h(c)-\delta,t)<0<
 \min_{[\epsilon,M]}g_*(c,h(c),t).
\]
Because \(\partial_d g_*>0\) continuously on the compact parameter/time region, the minimum is strictly increasing in \(d\), uniformly with a positive lower slope. It is jointly continuous by compactness. Consequently there is a unique continuous function \(d=\phi(c)\) on \(I\), strictly in \((h(c)-\delta,h(c))\), at which this minimum is zero. On the strip above it every \(t>0\) has positive determinant, and below it at least one has negative determinant. For each \(c\in I\) some time \(t(c)\in[\epsilon,M]\) satisfies
\[
 f(c,\phi(c),t(c))=0,\qquad f_t(c,\phi(c),t(c))=0. \tag{8}
\]
The stationary condition holds because all positive times have nonnegative determinant there and the zero is interior in the positive time axis. All lower-order and principal positivity conditions are strict on this boundary. We have obtained a real open arc, not merely a numerical tangency estimate.

Suppose the ETP set were semialgebraic. Its restriction to this two-dimensional slice has a finite Boolean description in nonzero real polynomials of \((c,d)\), after discarding identically constant comparisons. At every point \((c,\phi(c))\) at least one of these polynomials must vanish, since otherwise continuity of their signs would make it an interior point of the set or its complement. Thus the product polynomial vanishes along the entire graph. Over the complex rational function field \(\mathbb C(c)\) take a squarefree nonconstant-in-\(d\) part of this product; discard any factors depending only on \(c\), whose real roots are finite. Outside its finitely many discriminant and leading-coefficient zeros, the continuous graph is locally a real analytic branch algebraic over \(\mathbb C(c)\), by the implicit function theorem. Restrict \(I\) to one such subinterval.

There is also an analytic selection of the contact time on a smaller nonempty interval. To be precise, fix an interior \(c_0'\). The real analytic function \(f(c_0',\phi(c_0'),t)\) has finitely many zeros in \([\epsilon,M]\); it is not identically zero in \(t\), by its positive large-time asymptotic. All possible contact times for nearby \(c\) lie near these finitely many zeros by compactness. At each such zero, the Weierstrass preparation theorem writes the complex analytic germ of \(f(c,\phi(c),t)\) as a nonvanishing factor times a polynomial in \(t-t_0\) with analytic coefficients in \(c-c_0'\). Over the field of meromorphic germs in \(c-c_0'\), take the squarefree part of each polynomial. Its nonzero discriminant and leading coefficient do not vanish at sufficiently small nonzero \(c-c_0'\); thus away from \(c_0'\) all local roots of each squarefree polynomial are analytic under small changes of \(c\). At any such nearby real \(c\), at least one real contact root exists by (8). A simple root of the squarefree polynomial with real coefficients remains real locally by uniqueness/conjugation (the squarefree part can be taken over real meromorphic germs), and continues as an analytic root of the original determinant. Every such real positive root is stationary by the nonnegative determinant on the boundary. Shrink to a small open real interval again. We now have analytic germs \(c,\ d=\phi(c),\ t=t(c)>0\), with \(d\) algebraic over \(\mathbb C(c)\) and both identities (8).

## 3. Differential Ax–Schanuel reduces the contradiction to rational relations

We invoke the unconditional differential theorem of Ax [Ax, Theorem 3]: if \(g_1,\dots,g_n\) are analytic germs in one complex variable whose classes modulo constant germs are linearly independent over \(\mathbb Q\), then
\[
 \operatorname{trdeg}_{\mathbb C}\mathbb C(g_1,\dots,g_n,e^{g_1},\dots,e^{g_n})\ge n+1.
 \tag{9}
\]
This is the formal-power-series consequence of the differential result: the field of meromorphic germs has derivation \(d/dc\) and constant field \(\mathbb C\); after subtracting their constant terms the analytic germs embed in \(\mathbb C[[c-c_0']]\). The rank of their derivative row is one if any is nonconstant. The theorem is proved, not the numerical Schanuel conjecture.

Apply (9) to \(-t/5,-ct,-dt\). Their exponentials \(x,y,z\) are the germs in (3). On the real interval \(0<x<1\) and \(D(x)>0\), so \(z=R(x,y)=P(x,y)/D(x)\). The partial derivative equation \(f_t=0\) at fixed \(c,d\) yields
\[
 (x\partial_x/5+cy\partial_y)R(x,y)-dR(x,y)=0. \tag{10}
\]
This is a nonzero rational polynomial relation in the two formal variables \(x,y\) over \(\mathbb C(c,d)\). In fact, evaluate its expression at formal \(y=0\): \(R(x,0)=P_0(x)/D(x)=x^{20}(1-3x^7+O(x^{10}))\) as \(x\to0\); its logarithmic Euler derivative is nonconstant, so it cannot satisfy \(x R_x/5=dR\) identically for any coefficient \(d\) independent of formal \(x\). Therefore \(x,y\) have joint transcendence degree at most one over \(\mathbb C(c,d)\), and \(z\) is in their rational function field. Because \(d\) is algebraic over \(\mathbb C(c)\), we have
\[
 \operatorname{trdeg}_{\mathbb C}\mathbb C(c,d,t,x,y,z)\le 1+1+1=3.
\]
This contains all six germs used in (9). As \(c\) varies and \(t>0\), at least one among \(t,ct,dt\) is nonconstant. Thus (9) forces a nonzero rational triple \((A,B,C)\) and a constant \(K\in\mathbb C\) such that
\[
 t(A/5+Bc+Cd)=K. \tag{11}
\]
Since the variables and coefficients are real on the interval, \(K\) is real. We now exclude every possible rational relation of this form, under the analytic contact identities.

## 4. Relations with nonzero constant

Suppose some \(K\ne0\) in (11), so \(t=K/(A/5+Bc+Cd)\) is algebraic over \(\mathbb C(c)\). Thus every exponent function \(t/5,ct,dt\) is algebraic. We will use the elementary fact that exponentials of finitely many algebraic analytic germs, no two differing by a constant, are linearly independent over \(\mathbb C\). One proof views the algebraic functions on a common compact connected Riemann surface. A nonconstant difference has a pole. At any pole group the functions by equal principal parts. In a sufficiently generic angular sector at that pole the real parts of different principal parts are asymptotically strictly ordered (exclude the finitely many rays where the leading real part of a difference is zero). Factor the largest exponential from a purported linear relation. Its group coefficient is analytic at the pole, whereas all remaining groups decay faster than every power along such a ray. Therefore this analytic coefficient has zero Taylor series and vanishes identically. This splits off one group, and repetition splits every group at that pole. Perform this at all the finitely many poles of differences; functions remaining in one group have differences with no poles and hence constant on the compact surface. This establishes the stated linear independence between distinct classes modulo constants. All identities extend from an initial germ by analytic continuation on the surface away from poles.

If \(d(c)\) is not an affine function of \(c\), the rational dependence space of the three exponent functions modulo constants has dimension at most one. Indeed two independent identities of the form (11) eliminate \(t\) and give a nontrivial affine relation in \(1,c,d\), unless both constants vanish; even one zero-constant relation forces an affine \(d\), since \(c\) varies and \(t\ne0\). With a nonzero-constant relation, independence of the rational triples ensures the eliminated affine expression is not the zero formal expression. Thus in the nonaffine case the dependence space is a rational line.

Expand (3) as the sum of its monomials in \(x,y,z\); all have nonzero integer coefficients. In the nonaffine case two monomial exponent functions may differ by a constant only if their integer exponent triples differ by a vector along that rational line. If the line has a nonzero \(z\) component, each class contains at most two monomials, one with \(z\)-exponent zero and one with exponent one. All \(z\)-layer monomials have \(y\)-exponent zero, whereas the other layer has monomials at three distinct \(y\)-exponents \(0,1,2\). For any fixed line direction, a monomial in the zero \(z\) layer can be paired with one in the \(z\)-layer only by the same prescribed change in \(y\)-exponent. At least two of the three \(y\)-levels in the zero \(z\) layer therefore have singleton classes. If the line has zero \(z\) component but nonzero \(y\) component, every \(z\)-layer monomial is singleton since all such monomials have \(y=0\). If the line points only along \(x\), then \(t\) is constant, treated separately below. In either singleton case the exponential independence just proved contradicts (3), because the nonzero coefficient of that class cannot be canceled.

It remains within this case to analyze an affine function \(d=a+bc\) with arbitrary real \(a,b\), and constant \(t\) for affine or nonaffine \(d\). If \(t\) is nonconstant, (11) implies \(ct=u+vt\) with real constants \(u,v\), since the coefficient of \(c\) in the affine denominator must be nonzero (otherwise \(t\) constant). Then also \(dt=w+kt\). Substituting into (3) gives, over a real interval of \(x\in(0,1)\), an identity
\[
 P(x,K_1 x^{r})=K_2 x^{s}D(x),\qquad K_1,K_2>0,\quad r,s\in\mathbb R. \tag{12}
\]
Finite real power sums are linearly independent when their exponents differ (replace \(x=e^u\) and consider growth at infinity). But the exponent span on the left is at least 48, while on the right it is 34. Explicitly the smallest exponent on the left is
\(\min(20,5+r,10+2r)\le20\); the leading coefficients at these exponents are \(1,2K_1,K_1^2>0\), so ties do not cancel. The largest exponent is \(\max(68,17+2r)\ge68\), with coefficients \(-1,-K_1^2\) at those terms. The largest exponent \(39+r\) in the linear \(y\) terms is strictly below that maximum: if \(r\le 25.5\) it is at most 64.5, and otherwise \(17+2r>39+r\). Thus the largest exponent also cannot cancel. The right side has distinct nonzero endpoint exponents \(s,s+34\). This proves impossibility of (12).

If \(t=t_0>0\) is constant and \(d\) nonaffine algebraic, the exponentials of \(ct_0,2ct_0,dt_0\) and the constant exponent, omitting zero coefficients, have distinct classes modulo constants, contradicting (3) since \(P_2(x)>0\). If \(d=a+bc\) is affine real, then (3) becomes a sum of powers in \(Y=e^{-ct_0}\),
\[
 P_0(x)+P_1(x)Y+P_2(x)Y^2=e^{-at_0}D(x)Y^b,
 \quad x=e^{-t_0/5}\in(0,1).
\]
Since \(P_2(x)>0\), this identity could only hold if \(b=2\) and both \(P_0(x)=P_1(x)=0\). But at any \(P_1(x)=0\), writing \(B=x^{17}\in(0,1)\) and \(A=x^{10}\), the relation is \(A=1-B+B^2\). Substitution gives
\[
 P_0=A^2-3AB+2AB^2+B^2-B^4
     =(B-1)^3(2B-1).
\]
Its only possible zero in \((0,1)\) is \(B=1/2\), but then \(A=3/4\) and the defining relation \(A=B^{10/17}\) would give \((3/4)^{17}=(1/2)^{10}\), impossible by prime factorization. Hence this last identity is impossible as well. This excludes all nonzero-constant relations.

## 5. Relations with zero constant: squarefreeness

The other possibility is a nonzero rational relation (11) with \(K=0\). Since \(t>0\) and \(c\) varies, \(C\ne0\) and \(d=a+bc\) with \(a,b\) rational. A constant \(t\) was already excluded, independently of the existence of a nonzero-constant relation, in §4. Thus \(x=e^{-t/5}\) is nonconstant. Substitute \(z=x^{5a}y^b\) into (3). Let \(A=5a\in\mathbb Q\) and \(B=b\in\mathbb Q\). The resulting rational Laurent power polynomial is
\[
 L(x,y)=P_0(x)+P_1(x)y+P_2(x)y^2-D(x)x^A y^B. \tag{13}
\]
Differentiating the analytic identity \(f(c,d(c),t(c))=0\) in \(c\), and using \(f_t=0\), gives \(f_c+b f_d=0\). As \(f_c=-t y P_y\), \(f_d=t zD\), this is exactly \(y L_y=0\) after substitution. Thus both \(L(x,y)=0\) and \(L_y(x,y)=0\) along a germ with nonconstant \(x\), nonzero \(y\).

We prove that for arbitrary rational \(A,B\), (13) has no repeated nonzero root in \(y\) over an algebraic closure of \(\mathbb C(x)\), allowing rational powers by passing to a finite ramified cover in \(x,y\). Write \(B=m/n\) in lowest terms with \(n>0\), set \(y=v^n\), and clear a power of \(v\) if \(m<0\). Multiple nonzero roots are unchanged by this substitution, as \(d y/dv=n v^{n-1}\ne0\). Rational \(x^A\) can similarly be realized by adjoining one root of \(x\). The relevant classical Newton–Puiseux fact is that any nonzero algebraic root over \(\mathbb C(x)\) has a convergent or formal nonzero Puiseux series at \(x=0\), with a rational leading valuation; formal series suffice.

First consider \(B=0,1,2\). These make (13) at most quadratic in \(y\). The leading valuations and coefficients of \(P_0,P_1,P_2,D\) at zero are respectively \((20,1),(5,2),(10,1),(0,1)\). If \(B=0\), its discriminant is \(P_1^2-4P_2 P_0+4P_2D x^A\), which is strictly positive for all sufficiently small positive real \(x\), since \(P_1^2\) dominates \(P_2 P_0\) and the last term is positive. If \(B=2\), the discriminant is \(P_1^2-4(P_2-Dx^A)P_0\), with the same conclusion since \(P_0>0,D>0\) near zero. If \(B=1\), the discriminant is \((P_1-Dx^A)^2-4P_2P_0\). The square has leading valuation \(\min(10,2A)\le10\), because at \(A=5\) the leading coefficient of the difference is \(2-1=1\), so no cancellation; it dominates the product of valuation 30. All discriminants are nonzero rational-power germs. A degeneration to a linear polynomial cannot yield a repeated nonzero root, and the coefficients \(P_1\) or \(P_2\) needed are nonzero.

Now suppose \(B\notin\{0,1,2\}\). If \(v\sim k x^{r/n}\) for \(k\ne0,r\in\mathbb Q\) were a repeated root, the leading valuations of the four terms in \(L(x,v^n)\) would be
\[
 20,\quad 5+r,\quad 10+2r,\quad A+Br.
\]
The smallest valuation must occur at least twice, and their leading coefficients must cancel also after applying \(v\partial_v\). A tie involving just two distinct \(v\)-powers cannot cancel both value and derivative. Thus at least three terms must attain this same minimum. The first three valuation lines form a lower envelope with exactly two corner points \(r=-5\) and \(r=15\), no triple tie. Consequently any multiple root requires one of these corner points and the fourth line attaining the same value. At \(r=15\), the leading polynomial equations are
\[
 1+2k^n-k^m=0,\qquad 2n k^n-m k^m=0.
\]
They imply \(k^n=m/[2(n-m)]\), \(k^m=n/(n-m)\), as \(m\ne0,n\). Raising the first equality to \(m\) and the second to \(n\) and equating gives
\[
 m^m(n-m)^{n-m}=2^m n^n. \tag{14}
\]
Negative integer powers are allowed and all bases nonzero. The three integers \(m,n-m,n\) are pairwise coprime in absolute value. Taking valuations at any odd prime in (14) shows none can have an odd prime divisor: an odd prime could divide at most one base, whose nonzero exponent would give a nonzero valuation on only one side. Thus their absolute values are powers of two. By pairwise coprimality at most one exceeds one, and their additive relation \(m+(n-m)=n\) leaves only \((m,n)=(-1,1),(2,1),(1,2)\), aside from excluded \(m=0,n\). None is allowed with (14): \(m=2,n=1\) is one of the already separated values; the other two give different absolute products explicitly. At \(r=-5\), the leading polynomial is \(2k^n+k^{2n}-k^m\). Divide by \(k^{2n}\) and replace \(k\) by \(k^{-1}\), yielding \(1+2(k^{-1})^n-(k^{-1})^{2n-m}\). A nonzero repeated root would satisfy the identical previous argument with \(m\) replaced by \(2n-m\), still coprime to \(n\), excluding this case too. This proves the asserted squarefreeness.

Finally, (13) along a nonconstant \(x\) germ contradicts this algebraic result: after clearing rational powers choose analytic local nonvanishing roots of \(x,y\), and evaluate the Laurent polynomial and its \(v\)-derivative there. If they had no common nonzero root over the algebraic closure of \(\mathbb C(x)\), their suitable resultant after removing any common fixed monomial in \(v\) would be a nonzero algebraic rational function of \(x\) and could not vanish identically at a nonconstant analytic \(x(c)\). Equivalently the polynomial gcd is a unit in the Laurent ring over this function field, and its Bezout identity gives an immediate contradiction in the analytic germ field. This excludes the last possible relation, and hence the assumed semialgebraic description is impossible.

## 6. An open interval of rational fixed second parameters

The exact slice argument extends without an extra certificate to every rational second logarithmic parameter \(\beta\) in some open interval about \(17/5\). We give the details to distinguish this all-rational-ratio strengthening from an unproved claim about irrational fixed parameters.

First vary \(\beta\) in a sufficiently small real neighborhood of \(17/5\) while retaining the entire compact interval \(J\) of \(c\)'s in §2. Let \(l_\beta(c)\) and \(h_\beta(c)\) be the zeros in \(d\) of the same logarithmic determinants \(\det L_B,\det C_*\), now using variable \(\beta\) in the displayed cores. Their respective affine coefficients in \(d\) are \(\beta(4-\beta)>0\) and \(2-\beta<0\); consequently both thresholds depend continuously (indeed rationally) on \((\beta,c)\) for \(2<\beta<4\). Every strict inequality in (5), the strict adjacent convexity and the strict \(T_3,B_3\) conditions persist on the compact interval by continuity and positive minima at \(17/5\). This includes the positive separation \(h_\beta-l_\beta\). At \(c_0=32/5\), the old safe value \(d_0=48/5\) still lies strictly between the two thresholds. Its positive determinant for every \(t>0\) also persists: the positive leading coefficient near zero and unique least decay exponent 4 at infinity give uniform tails in a compact neighborhood of this single safe parameter; positivity on the remaining compact time interval follows from the strictly positive minimum furnished by (6). At \(c_1=169/25,d=h_\beta(c_1)\), the negative fixed time test (7) persists by continuity. The same compact path and strip argument of §2 therefore constructs a nonempty open true boundary arc at every such fixed real \(\beta\), with the analytic germ consequence under a hypothetical semialgebraic description. No uniform chosen \(c\)-subinterval for different \(\beta\)'s is needed.

Now fix a rational \(\beta=p/q\) in this neighborhood, with positive integers \(p,q\) and \(2q<p<4q\). Set \(x=e^{-t/q}\), \(y=e^{-ct}\), \(z=e^{-dt}\). The four polynomials (2) become
\[
 \begin{split}
 P_0&=x^{4q}-3x^{2q+p}+x^{2p}+2x^{2q+2p}-x^{4p},\\
 P_1&=2(x^q-x^{3q}-x^{q+p}+x^{q+2p}),\\
 P_2&=x^{2q}-x^p,\qquad
 D=1-2x^{2q}+2x^{2q+p}-x^{2p}.
 \end{split}
 \tag{15}
\]
The determinant relation (3) remains exactly the same. The Euler derivative in (10) is now \(x\partial_x/q\), which is nonconstant on \(R(x,0)\) in logarithmic ratio: its leading term is \(x^{4q}\), followed by relative correction \(-3x^{p-2q}\) with strictly positive exponent \(p-2q<2q\), so it cannot be a monomial. Thus Ax again forces \(t(A/q+Bc+Cd)=K\) with a rational nonzero triple. The nonaffine algebraic-exponent singleton argument is unchanged: the monomial supports have \(z\)-layers 0 and 1, the latter only at \(y=0\), the former at all three \(y\)-levels (all polynomials in (15) nonzero). In the affine real case with \(K\ne0\), the smallest exponent of \(P(x,K_1x^r)\) is \(\min(4q,q+r,2q+2r)\le4q\) with positive coefficients, and the largest is \(\max(4p,p+2r)\ge4p\) with negative coefficients. Indeed the highest linear-\(y\) exponent \(q+2p+r\) is strictly below that maximum, since at their crossing \(r=3p/2\) it is \(q+7p/2<4p\). Hence its span is at least \(4p-4q>2p\), whereas that of \(x^sD\) is \(2p\). Constant time would again require, in the affine exceptional case, simultaneous \(P_0=P_1=0\); this implies \(x^p=1/2,\ x^{2q}=3/4\) by the same elementary factor, impossible since \((3/4)^p\ne(1/2)^{2q}\). The nonaffine constant-time argument is unchanged.

For the zero-constant relation \(d=a+bc\) with rational \(a,b\), replace \(A=5a\) in (13) by \(A=qa\). Its Newton–Puiseux proof is identical except that the valuations of \(P_0,P_1,P_2\) at zero are \(4q,q,2q\). In the quadratic cases \(B=0,1,2\), the discriminant argument compares valuations at most \(2q\) of the squared linear coefficient with the product of valuation \(6q\), preserving strict dominance; if \(A=q\), the relevant leading coefficients are again 2 and 1 so do not cancel. For nonquadratic rational \(B=m/n\), the lower envelope lines are \(4q,q+r,2q+2r\); their two corners occur at \(r=3q,-q\), with identical leading coefficient equations \(1+2k^n-k^m=0\) or its reciprocal counterpart. Thus (14) excludes all the same cases. The contradiction is unchanged, proving the stated open interval of rational fixed ratios. The next section establishes the corresponding fixed irrational-\(\beta\) sections.

## 7. Fixed irrational second coefficients

The real boundary strip proof in §6 above was already uniform over a real interval about \(17/5\), without using rationality. We now prove the same nonsemialgebraicity for **every irrational** \(\beta\) in that interval. This strengthens the rational fixed-ratio theorem to a real open interval. All assumptions about the boundary and analytic selections remain exactly the same. We use the same differential Ax theorem and the rational slice Laurent squarefreeness already proved.

Fix an irrational \(\beta\in(2,4)\) in the open neighborhood of §6. Under a semialgebraic hypothesis, select germs \(c,d(c),t(c)>0\) as in §2; \(d\) is algebraic over \(\mathbb C(c)\), the determinant and its partial time derivative vanish. Use
\[
 X=e^{-t},\quad Y=e^{-\beta t},\quad Z=e^{-ct},\quad W=e^{-dt},
 \qquad R(X,Y,Z)=P(X,Y,Z)/D(X,Y)
\]
where \(P,D\) are the original source polynomials in §1, before the specialization to a single \(x=e^{-t/q}\). Their explicit expressions are
\[
 \begin{split}
 P&=X^4-3X^2Y+2X^2Y^2+Y^2-Y^4
         +2XZ(1-Y+Y^2-X^2)+(X^2-Y)Z^2,\\
 D&=1-2X^2+2X^2Y-Y^2 .
 \end{split}
\]
The contact equations give
\[
 W=R,\qquad
 (X\partial_X+\beta Y\partial_Y+cZ\partial_Z)R=dR.
 \tag{I1}
\]
The latter is a nonzero rational relation in the three formal variables \(X,Y,Z\) over \(\mathbb C(c,d)\): set \(Y=Z=0\), where \(R=X^4/(1-2X^2)\), whose logarithmic Euler derivative is nonconstant. The denominator is not identically zero; on the contact interval \(D>0\). Hence \(X,Y,Z,W\) generate over \(\mathbb C(c,d)\) a field of transcendence degree at most two. Adding \(t\) and using algebraicity of \(d\) bounds
\[
 \operatorname{trdeg}_{\mathbb C}\mathbb C(c,d,t,X,Y,Z,W)\le4.
\]
The four germs \(-t,-\beta t,-ct,-dt\) are not all constant since \(c\) varies and \(t>0\). Ax for four germs forces some nontrivial rational relation modulo constants:
\[
 t(A+B\beta+C c+E d)=K,\qquad A,B,C,E\in\mathbb Q,
 \quad K\in\mathbb R.
 \tag{I2}
\]

If \(t=t_0>0\) is constant, the proof of §4 applies as written. The coefficient of \(Z^2\) is \(X^2-Y>0\) as \(\beta>2\). A nonaffine algebraic \(d\) makes the exponent \(-dt_0\) distinct modulo constants from \(-ct_0,-2ct_0,0\), contradicting exponential independence. An affine \(d\) could only make the one exponential on the right of (I1) match the nonzero quadratic coefficient on the left if both its constant and linear coefficients vanished. Writing \(A_0=X^2,B_0=Y\), the vanishing linear coefficient implies \(A_0=1-B_0+B_0^2\); as in §4 the constant coefficient then equals \((B_0-1)^3(2B_0-1)\). For positive time both vanish only at \(B_0=1/2,A_0=3/4\), impossible because \(\beta<4\) gives \(B_0=X^\beta>X^4=9/16\). Hence \(t\) cannot be constant.

Suppose next that (I2) has \(K\ne0\). It makes \(t\) algebraic over \(\mathbb C(c)\); all four exponent functions are algebraic. If \(d\) is not affine, the space of rational relations among the four germs modulo constants has dimension at most one. Indeed none has constant zero: by irrational \(\beta\), \(A+B\beta\ne0\) unless \(A=B=0\), and a nontrivial affine equation in \(1,c,d\) would force \(d\) affine (or \(c\) constant). Further, every such relation with nonzero \(K\) must have \((C,E)\ne(0,0)\), because \(t\) is nonconstant. Two such relations, with constants \(K,K'\ne0\), can be combined to eliminate \(t\), yielding a formal affine identity in \(1,c,d\). Nonaffinity means all three coefficients vanish. Since some \(C\) or \(E\) is nonzero, proportionality of the corresponding rational coefficients shows that the proportionality ratio \(K'/K\) is rational. Irrationality of \(\beta\) then implies proportionality of \(A,B\) separately. Thus the rational coefficient vectors are themselves proportional, proving dimension at most one.

In the monomial expansion \(P-WD\), classify exponent vectors in \(\mathbb Z^4\) by differences lying on that rational line. If its \(W\) component is nonzero, a class has at most two points since the \(W\)-layers are zero and one, and a zero-layer point can be matched to a one-layer point only by a fixed change in the \(Z\) exponent. The one-layer monomials have \(Z=0\), while the zero-layer has monomials at all three \(Z\)-levels \(0,1,2\); hence at least two levels give singleton classes. If the line has zero \(W\) but nonzero \(Z\) component, every one-layer monomial is singleton. The remaining possibility of both \(Z,W\) components zero is excluded by the nonconstant \(t\) and irrationality of \(\beta\), as explained above. Exponential independence of algebraic germs modulo constants contradicts a singleton class in the exact zero determinant.

If \(d\) is affine real and (I2) has \(K\ne0\), then \(ct\) and \(dt\) are real affine functions of \(t\), exactly as in §4, since \(t\) nonconstant. Thus \(Z=C_1 X^r,W=C_2 X^s\) for positive constants \(C_1,C_2\) and real \(r,s\). Substituting \(Y=X^\beta\), the smallest exponent in \(P(X,X^\beta,C_1X^r)\) is \(\min(4,1+r,2+2r)\le4\), with positive leading coefficients, and largest exponent \(\max(4\beta,\beta+2r)\ge4\beta\), with negative leading coefficients. The largest linear-\(Z\) exponent \(1+2\beta+r\) is strictly smaller than this maximum because \(\beta>2\), as in §6. Its span is therefore at least \(4\beta-4>2\beta\), incompatible with \(C_2 X^s D(X,X^\beta)\) which has span \(2\beta\). No such relation is possible.

It remains to exclude a zero-constant relation (I2). Since \(t>0\) and \(\beta\) irrational, \(E\ne0\) (otherwise \(c\) varying gives \(C=0\), then \(A+B\beta=0\) forces \(A=B=0\)). Thus \(d=a+b\beta+\lambda c\) with rational \(a,b,\lambda\), and
\[
 L(X,Y,Z)=P(X,Y,Z)-D(X,Y)X^aY^b Z^\lambda=0.
 \tag{I3}
\]
As \(d'(c)=\lambda\), differentiating the contact identity and using partial time stationarity gives \(Z L_Z=0\), precisely as §5. We prove that (I3) is squarefree in its nonzero \(Z\)-roots over the algebraic closure of \(\mathbb C(X,Y)\), with rational-power branches understood.

Adjoin the necessary finite roots of \(X,Y\) and put \(Z=v^n\) to realize \(\lambda=m/n\). The resulting Laurent polynomial in \(v\), after removing its fixed lowest monomial power in \(v\), is an ordinary polynomial with nonzero constant and leading coefficients in the field of rational functions of the chosen fractional-power variables. If it had a repeated nonzero root, its discriminant/resultant with its \(v\)-derivative would vanish identically as a rational Laurent polynomial in these two independent fractional-power variables. Now specialize \(X=x^q,Y=x^p\) for some positive integers \(p,q\) with \(2<p/q<4\). We can choose the ratio outside a finite set of exceptional rational slopes so that every nonzero coefficient of the polynomial in \(v\) remains nonzero, and its degree and lowest power are therefore preserved: after clearing monomial denominators, each coefficient is a finite Laurent sum of distinct monomials in the two fractional-power variables, and equality of any two exponent values under the specialization is one of finitely many linear rational slope equalities. The discriminant would remain identically zero after specialization (a polynomial discriminant in the coefficients), giving a repeated nonzero root for
\(P(x^q,x^p,v^n)-D(x^q,x^p)x^{qa+pb}v^m\).
But this is exactly the arbitrary-rational-\(A,B\) squarefreeness result of §6, with \(A=qa+pb\), \(B=\lambda\), and all integer \(p,q\) with \(2<p/q<4\) allowed in that *algebraic* proof. The contradiction proves the claimed generic Laurent squarefreeness.

Finally the analytic germs \(X=e^{-t},Y=e^{-\beta t}\) are algebraically independent over \(\mathbb C\) when \(t\) is nonconstant and \(\beta\) irrational. Otherwise a nonzero finite polynomial in \(X,Y\) would be a constant-coefficient exponential sum in the varying real variable \(t\) with distinct real exponents \(i+\beta j\), impossible by independence of such sums. The same remains true with the indicated fractional powers (distinct rational exponents have the same irrational-ratio separation). Thus evaluation embeds their rational function field into the analytic germ field. The squarefree Bezout identity of the Laurent polynomial (I3) and its \(Z\)-derivative, after the \(v\) substitution, is valid under this embedding and contradicts their simultaneous zero. This eliminates the last possible rational relation.

All arguments depend on the fixed irrational \(\beta\) only through \(2<\beta<4\) and the real boundary-strip existence, already uniform over an actual neighborhood of \(17/5\). Consequently on **every real** fixed second parameter of that nonempty interval the two-dimensional logarithmic ETP section is not semialgebraic. The result remains a strengthening of the earlier three-dimensional section theorem, not a first MF-34 resolution. No statement about all \(\beta\in(2,4)\) is made, since the boundary arc was established only near the explicit safe/bad slice.


## 8. Scope, sources and exact checker

[FMS] S. M. Fallat, S. M. Manjegani, M. Saeidi Dahaki, *Eternal Total Positivity and Matrix-Dependent Hadamard Thresholds*, arXiv:2610.38757v1, actual §11.4, Proposition 11.8 and Example 11.7; §5 Theorem 5.1; Lemma 11.1, Proposition 11.6. https://arxiv.org/html/2610.38757v1 . Their recursive test, conditional negativity criterion, order-three core condition, determinant expansion and finite critical point criterion are fully imported/credited. Their example explicitly notes that it does not establish a remaining order-four obstruction after all order-three criteria pass. [NLA] OpenProblemsInNLA, MF-34, https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/matrix-functions-and-stability/MF-34 , exact semialgebraic formulation (editorial), current status December 30, 2026. The earlier January 1 theorem answered this precise formulation negatively; the present fixed-ratio section theorem strengthens that result.

[Ax] J. Ax, *On Schanuel's conjectures*, Annals of Mathematics 93 (1971), 252–268, DOI 10.2307/1970774, Theorem 3. https://annals.math.princeton.edu/1971/93-2/p03 . The formal analytic-germ version is the standard consequence restated in Bakker–Tsimerman's Ax–Schanuel exposition, Theorem 1.2.5, https://benjamin-bakker.github.io/montreal.pdf . We do not invoke the unproved numerical conjecture. Classical Newton–Puiseux theorem and Weierstrass preparation are used as stated. The exponential independence of algebraic germs is proved directly above.

[Parent] Blake Stone, *No semialgebraic coefficient test for eternal total positivity of symmetric Toeplitz matrices of order five*, January 1, 2027, immutable source https://github.com/blakestone-x/math/blob/78438ca5fdf4b2370c32d6e7c5b08c27d85b33f0/Numerical-Analysis/FallatManjeganiSaeidiDahaki-OrderFiveToeplitzEternalTP-NonsemialgebraicLogParameters-20270101/paper.md . The theorem there proves the three-dimensional \(\alpha=1\) section nonsemialgebraic using an invertible three-dimensional rational log-gradient, two independent base derivatives, and varying \(\beta\) in the final algebraic-function contradiction. Its proof does not fix \(\beta\); it explicitly excludes claims about specialized fixed-ratio tests. We fully credit its original MF-34 resolution and its earlier strict-lower-order rational witness. The current theorem fixes both parameters and uses a different proof.

The independent checker `FallatManjeganiSaeidiDahaki-EternalToeplitzTotalPositivity-MF34-exact-check.py` (2,912 bytes) was executed with exact Python fractions and integer coefficients. It returned `{'safe_coefficients': 60, 'minimum': 1, 'safe_g_at_1': 37, 'negative_witnesses': [-3.873146616367802e-06, -4.081414449881664e-06], 'core_dets': ['7/12500', '1/2500']}`. The displayed decimals are rounded only after exact rational negative comparisons. Independent cold audits of the fixed-slice mathematical body (28,880 bytes) from the Director, prior-art lane, and combinatorics lane were HARD with no gaps, including the classical imported theorem and exact checker replay. The general nearby-real slice extensions in §§6–7 are pending delta audits.

Final independent delta receipts: both the combinatorics and prior-art lanes returned HARD after reconstructing the general rational §6 and the irrational §7, including compact uniform strict inequalities, general exponent span, Puiseux corners, four-germ Ax transcendence-degree bound, nonaffine rational relation proportionality, residue-class singleton exclusion, generic rational-slope resultant specialization preserving every nonzero coefficient and degree, and algebraic independence of the actual two irrational-ratio exponentials. No gap. The final theorem is the stronger fixed two-dimensional section on a nonempty interval of real fixed second parameters. The Director independently audited the fixed explicit slice and approved both generalizations. The complete prior/current screening used fresh WRS 14,045 and AIRR 5,368 title/abstract records at 08:38 UTC and targeted source searches; no external exact fixed-ratio theorem was found. The actual previously published own January 1 full three-dimensional section theorem was read and is prominently credited as [Parent]. It does not assert the fixed-ratio section and specifically scopes specialized fixed ratios out. No first MF-34 resolution or first all-order-three obstruction is claimed. Exact checker output above; no mathematical changes after cold delta review.
