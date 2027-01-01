# Complete width-two finite-temperature depth-two matrix-completion dynamics

## Generic linear escape, exceptional temperature transition, and exact slow shadow time

**Abstract.** Menon's free-energy question for two-by-two diagonal matrix completion and the subsequent Math for AI Safety Problem 1(c) ask what the entropy-regularized deep-linear flow does when no global minimizer exists. Treviño's 2026 paper proves generic unboundedness at depth strictly greater than two and explicitly leaves the finite-temperature depth-two classification open. For width two and depth two we give a complete classification for every invertible initial matrix and every \(\beta>0\). Off the exceptional set where the orthogonal polar factor is a diagonal sign matrix, the solution exists for all time, its loss tends to zero, and its norm diverges linearly: the nuclear norm divided by time tends to \(1/\beta\), and the normalized matrix converges to an explicit nonzero off-diagonal direction. The entropy-regularized free energy is asymptotic to \(-(\log t)/(2\beta)\) with exact additive constant. On the exceptional set the solution converges to a finite matrix, determined explicitly by its fixed row correlation and sign chamber. The mixed-sign chamber loses its interior equilibria exactly at \(\beta=1/4\), where it instead converges to a rank-one coordinate projector with a temperature-dependent value. For direct small Gaussian end-to-end initialization, almost every matrix is in the escaping case. In the ordered limits \(\beta\to\infty\) followed by the initialization scale \(\delta\downarrow0\), we identify the complete slow-time trajectory after its initial fitting layer and show that its departure from a fixed neighborhood of the ordinary completion occurs after \(2\beta\log(1/\delta)\) to leading order. All of these are deterministic or almost-sure results, and no all-depth or arbitrary-width phase portrait is claimed.

## 1. Source and exact statements

Let \(W\in\mathbb R^{2\times2}\) and set
\[
 E(W)=\frac12\sum_{i=1}^2(W_{ii}-1)^2,\qquad D(W)=\operatorname{diag}(1-W_{11},1-W_{22}).
\]
We work on the full-rank real matrices with the depth-two end-to-end Riemannian metric. Its inverse metric operator is
\[
 \mathcal A_W(Z)=(WW^T)^{1/2}Z+Z(W^TW)^{1/2}.
 \tag{1}
\]
The Menon–Yu entropy of the fiber (up to additive constant) is
\[
 S_2(W)=\frac12\log(\sigma_1(W)+\sigma_2(W))
       =\frac12\log\|W\|_* .
\]
Indeed the general depth entropy pair factor from Menon [1, Theorem 10, Eq. (6.2)] is \(\frac12\log[(\sigma_i^2-\sigma_j^2)/(\sigma_i^{2/N}-\sigma_j^{2/N})]\). At depth \(N=2\) and width two there is just one pair and the ratio is \(\sigma_1+\sigma_2\), including coincident positive singular values by continuity. We choose the displayed entropy constant zero. If the full fiber-volume constant is retained it shifts the free energy by a fixed constant and does not change the dynamics.

At inverse temperature \(\beta>0\), the free energy \(F_\beta=E-\beta^{-1}S_2\) has depth-two gradient flow \(-\mathcal A_W(\nabla F_\beta)\) as in Menon [1, §12.12], Chen–Kotwal–Menon [2], and Treviño [3]. This is the **deterministic free-energy flow**, not the Langevin stochastic dynamics. The same quadratic-energy diagonal completion is the explicit test case in Menon [1, §14.1–14.2] and the Math for AI Safety formulation [4, Problem 1(c)], which observes that the infimum is \(-\infty\) and asks for its dynamical behavior and near-completion shadow scale. Treviño [3, main theorem and Remark 8.5, §§12.4–12.5] proves generic unboundedness for each width \(d\ge2\) and depth \(N>2\), explicitly leaves the stronger asymptotic escape questions and the separate finite-temperature depth-two classification open, and notes that critical manifolds and rank-boundary losses may occur at depth two. We prove that complete classification at width two (not arbitrary width), as follows.

Write \(W_0=H_0 R_0\) for its left polar decomposition with \(H_0=(W_0W_0^T)^{1/2}>0\), \(R_0\in O(2)\). The exceptional set in the theorem is exactly \(R_0=\operatorname{diag}(\epsilon_1,\epsilon_2)\), \(\epsilon_i=\pm1\).

**Theorem 1 (complete finite-temperature phase portrait, width two and depth two).** For every \(\beta>0\) and every invertible \(W_0\), the free-energy flow exists for all \(t\ge0\) and remains full rank at every finite time.

1. If \(R_0\) is not a diagonal sign matrix, the completion loss tends to zero and there exists a nonzero real matrix \(V=V(W_0,\beta)\) with zero diagonal such that
\[
 W(t)/t\to V,\qquad \|V\|_*=1/\beta,\qquad
 \|W(t)\|_*/t\to1/\beta,\qquad
 F_\beta(W(t))+\frac1{2\beta}\log t\to\frac1{2\beta}\log\beta .
 \tag{2}
\]
An exact finite formula for \(V\) in terms of the balanced SVD factors is given in (12) below. Consequently \(\|W(t)\|_F\to\infty\) without large returns, and \(W(t)/\|W(t)\|_F\) converges to \(V/\|V\|_F\), whose rank and signs are determined by that explicit off-diagonal matrix. In fact \(V\) has rank two in this case. This is the generic case: the exceptional locus has Lebesgue measure zero in the space of all real two-by-two matrices.

2. If \(R_0=\operatorname{diag}(\epsilon_1,\epsilon_2)=J_\epsilon\), set
\[
 c=\frac{(H_0)_{12}}{\sqrt{(H_0)_{11}(H_0)_{22}}}\in(-1,1).
 \tag{3}
\]
Then the terminal matrix is
\[
 W_\infty=\begin{pmatrix}u_1&c\sqrt{u_1u_2}\\
 c\sqrt{u_1u_2}&u_2\end{pmatrix}J_\epsilon ,
 \tag{4}
\]
where the exact \(u_i\) are:
\[
\begin{array}{c|c}
 (\epsilon_1,\epsilon_2)& (u_1,u_2)\\ \hline
 (+,+)&(w_+,w_+),\quad w_+=(1+\sqrt{1+1/\beta})/2\\
 (-,-)&(w_-,w_-),\quad w_-=(-1+\sqrt{1+1/\beta})/2\\
 \text{mixed},\ \beta<1/4&
 u_+=1+(2\sqrt\beta)^{-1},\quad u_-=-1+(2\sqrt\beta)^{-1}\\
 \text{mixed},\ \beta\ge1/4&
 u_+=(1+\sqrt{1+2/\beta})/2,\quad u_-=0 .
\end{array}                                                   \tag{5}
\]
The \(+\) and \(-\) subscripts in the mixed cases designate the coordinates of the corresponding signs. In particular at and above \(\beta=1/4\) in a mixed exceptional chamber the full-rank trajectory converges to a finite rank-one point, not to an interior critical matrix. All other exceptional limits are full rank. Each full-rank terminal in (4) is stationary, and these matrices with arbitrary \(c\in(-1,1)\) and the admissible temperature/sign cases of (5) are exactly all full-rank critical points.

Thus at width two the global phase portrait has explicit generic escape and explicit exceptional dynamics in every sign chamber. In particular the determinant sign is preserved for all finite times, but an exceptional mixed-sign trajectory can lose rank at infinity in time.

**Theorem 2 (slow shadow profile, direct small Gaussian data).** Let \(G\) be a fixed invertible matrix with nondiagonal-sign orthogonal polar factor, and initialize \(W(0)=\delta G\), \(\delta>0\). This holds almost surely for independent standard real Gaussian entries. Let \(W^{0}_\delta\) be the zero-temperature (ordinary completion) terminal from the same initialization. For each fixed \(\delta>0\) and any compact interval of slow times \(\tau=t/\beta\) contained in \((0,\infty)\), as \(\beta\to\infty\) the free-energy trajectory converges uniformly to an explicit zero-loss curve \(\mathcal W(z(\tau))\) defined in (20). The scalar \(z\) satisfies
\[
 z(0)=\delta,\qquad \dot z=\frac{z}{\sum_i\sqrt{1+4r_i^G z^2}},\qquad
 \mathcal W(\delta)=W_\delta^0 ,
 \tag{6}
\]
where \(r_i^G>0\) are determined by balanced SVD factor rows of \(G\), as defined below. The limiting value at \(\tau=0+\) is the fitted matrix \(W_\delta^0\), not the untrained initial point \(\delta G\). Hence the initial fitting is a genuine boundary layer. For fixed \(z_*>0\), the slow time to reach \(z_*\) from \(0<\delta<z_*\) is
\[
 \tau_\delta(z_*)=\int_\delta^{z_*}\sum_i\sqrt{1+4r_i^G u^2}\,\frac{du}{u}
 =2\log(1/\delta)+O_{G,z_*}(1).
 \tag{7}
\]
The curve \(\mathcal W(z)\) extends continuously to \(z=0\) at the ordinary small-initialization selected limit of [5], and its norm tends to infinity as \(z\to\infty\).

More precisely, fix any departure radius \(r>0\) in Frobenius norm. For each sufficiently small \(\delta>0\), choose a finite ordinary fitting time \(t_0=t_0(G,\delta,r)\), independent of \(\beta\), sufficiently late as specified in §5. Define the first departure from the ball centered at \(W_\delta^0\) after that time:
\[
 T_{\beta,\delta}(r)=\inf\{t\ge t_0:\|W_{\beta,\delta}(t)-W_\delta^0\|_F\ge r\}.
 \tag{8}
\]
For all sufficiently large \(\beta\) the curve is strictly inside at \(t_0\), and the exit is finite by (2). Then
\[
 \lim_{\delta\downarrow0}\liminf_{\beta\to\infty}\frac{T_{\beta,\delta}(r)}{\beta\log(1/\delta)}
 =\lim_{\delta\downarrow0}\limsup_{\beta\to\infty}\frac{T_{\beta,\delta}(r)}{\beta\log(1/\delta)}
 =2 .
 \tag{9}
\]
This is the ordered-limit shadow timescale of [4, Problem 1(c)] in a precise fixed-neighborhood convention. It does not assert a uniform asymptotic if \(\beta,\delta^{-1}\) tend to infinity simultaneously, nor count the initial fast fit as an exit. The constant is independent of the chosen sufficiently late fitting time and fixed positive tolerance in this convention.

We prove the two theorems by reducing all dynamics to a scalar row system with one common entropy growth variable.

## 2. Balanced factors and the exact row reduction

Let \(W=P Q^T\) be any balanced SVD factorization with \(P^TP=Q^TQ\), obtained, for example, from \(W=U\Sigma V^T\) by \(P=U\Sigma^{1/2},Q=V\Sigma^{1/2}\). Invertible \(W\) yields invertible \(P,Q\). This factorization is deterministic from \(W\), up to a common right orthogonal action, and all formulae for \(W(t)\) are invariant under that action. There is no independent Gaussian factor initialization.

For positive singular values \(\|W\|_*\) is smooth and has Euclidean gradient \(UV^T\) (the polar factor). On the SVD bases the operator \(\mathcal A_W\) acts on the \((i,j)\) coefficient by \(\sigma_i+\sigma_j\). Therefore
\[
 \mathcal A_W(\nabla S_2)
 =\frac1{2s}\mathcal A_W(UV^T)=W/s,\qquad s=\|W\|_* .
\]
This proves the exact free-energy flow is
\[
 W'=(WW^T)^{1/2}D+D(W^TW)^{1/2}+\frac{W}{\beta s}.
 \tag{10}
\]
This source normalization is essential: the factor \(1/2\) in the entropy yields the coefficient of the escape and the shadow constant derived below.

Use the factor system
\[
 P'=D Q+\gamma P,\qquad Q'=D P+\gamma Q,\qquad
 \gamma=1/(2\beta s),
 \quad s=\tfrac12(\|P\|_F^2+\|Q\|_F^2),
 \quad D=\operatorname{diag}(1-(P Q^T)_{ii}).
\]
It is smooth on pairs with \(s>0\). The difference \(P^TP-Q^TQ\) satisfies its derivative equal to \(2\gamma\) times itself, so balance persists. In balance \(PP^T=(WW^T)^{1/2}\), \(QQ^T=(W^TW)^{1/2}\), and \(s=\|W\|_*\): the first identity follows by squaring \(PP^T\) using balance, similarly the second, and taking trace gives the last. Thus the product derivative is (10). We will bound the factor solution globally and show it remains invertible at finite time, so uniqueness for smooth (10) identifies it with the prescribed flow throughout.

For each \(i=1,2\), denote the factor rows by \(P_i,Q_i\), and define row vectors \(x_i=(P_i+Q_i)/2,\ y_i=(P_i-Q_i)/2\), with scalar squared norms \(X_i=\|x_i\|^2,Y_i=\|y_i\|^2\). Set
\[
 d_i=W_{ii}=X_i-Y_i,\quad s_i=X_i+Y_i,\quad s=s_1+s_2 .
\]
Here \(s_i\) denotes the row-sum scalar and not a singular value. The vector equations are
\[
 x_i'=(1-d_i+\gamma)x_i,\qquad y_i'=(-1+d_i+\gamma)y_i .
\]
Thus each nonzero row vector has fixed direction and positive scaling; zero rows stay zero. The scalar equations give
\[
 \begin{aligned}
 X_i'&=2(1-d_i+\gamma)X_i,&Y_i'&=2(-1+d_i+\gamma)Y_i,\\
 d_i'&=2s_i(1-d_i)+d_i/(\beta s),&
 (X_iY_i)'&=2 X_iY_i/(\beta s).
 \end{aligned}
\]
Let
\[
 r_i=X_i(0)Y_i(0)\ge0,\qquad H(0)=1,\quad H'=H/(\beta s).
\]
The exact conservation and row identities are
\[
 X_iY_i=r_i H^2,\qquad
 s_i=\sqrt{d_i^2+4r_iH^2},\quad s=\sum_i\sqrt{d_i^2+4r_iH^2}.
 \tag{11}
\]
The scalar \(H\) is smooth and strictly increasing while the trajectory exists. All of these statements follow by direct differentiation; no approximation at small matrices is used.

Balance has a special width-two consequence:
\(\sum_i (x_i^T y_i+y_i^T x_i)=0\).
If exactly one \(r_i\) were positive, the other summand would vanish, so a single pair of nonzero real row vectors \(x,y\) would have \(x^Ty+y^Tx=0\). This is impossible: choose a column vector \(v\) with both \(xv\) and \(yv\) nonzero (the union of two proper hyperplanes is not the full space), and its quadratic form is \(2(xv)(yv)\ne0\). Thus either both \(r_i>0\) or both \(r_i=0\).

If both are zero, then in each row exactly one of \(x_i,y_i\) is nonzero (neither cannot occur because \(P\) is invertible initially). Consequently \(Q_i=\epsilon_i P_i\) for a sign \(\epsilon_i\), and \(W=PP^T J_\epsilon\); its left polar factor is \(J_\epsilon\). Conversely if \(W=H_0 J_\epsilon\) with \(H_0>0\), in any balanced factorization \(PP^T=H_0\) and \(Q=J_\epsilon P\), from \(P Q^T=H_0 J_\epsilon=PP^T J_\epsilon\) and inversion of \(P\). So both \(r_i=0\). This establishes the exact generic/exceptional partition independent of the balanced factor choice. For each sign pair the exceptional condition is that \(W J_\epsilon\) be symmetric positive definite, a subset of one proper linear hyperplane in matrix space. The union over four sign pairs is Lebesgue null.

## 3. Generic case: exact linear escape and full direction

Assume both \(r_i>0\), let \(L=\sqrt{r_1}+\sqrt{r_2}>0\), and take fixed unit row directions
\(e_i=x_i(0)/\|x_i(0)\|\), \(f_i=y_i(0)/\|y_i(0)\|\).
First all \(d_i\) are bounded on their maximal existence interval by a constant depending on the initialization and \(\beta\): \(|d_i/(\beta s)|\le1/\beta\) since \(|d_i|\le s_i\le s\). For \(d_i\) large positive, the first term \(2s_i(1-d_i)\le-2d_i(d_i-1)\) is strongly negative; for \(d_i\) large negative it is at least \(2|d_i|(1+|d_i|)\) and strongly positive. Fixed barrier levels outside the initial values therefore trap both \(d_i\). The argument is uniform for \(\beta\ge1\) for a fixed initialization.

Since \(H\ge1\), (11) now gives
\[
 2LH\le s\le 2LH+C,\qquad
 \frac{H}{\beta(2LH+C)}\le H'\le\frac1{2\beta L}.
\]
These are elementary bounds valid throughout the interval, using \(\sqrt{v^2+u^2}\le |v|+|u|\). In particular \(H\) grows at least linearly with positive slope and at most linearly. On bounded time intervals \(s\) is bounded above and away from zero. All factor entries are bounded since their squared norms sum to \(2s\); the smooth factor system continues globally. Its full rank is preserved at each finite time: if \(W=P Q^T\) lost rank then \(P\) or \(Q\) would be singular. Balance implies \(\ker P=\ker Q\), so some nonzero column vector \(v\) would annihilate both \(P,Q\). But for this fixed vector the column pair \((Pv,Qv)\) solves a linear system with the continuous time-dependent coefficients \(D,\gamma\); it cannot be zero at a finite time unless initially zero. This contradicts invertibility at time zero. Therefore \(W(t)\) is the unique solution of (10) throughout and is full rank at finite time.

As \(t\to\infty\), \(H\to\infty\), so \(s/H\to2L\) from the two-sided bound. Hence \(H'\to(2\beta L)^{-1}\) and \(H/t\to(2\beta L)^{-1}\) by integration. This yields the claimed nuclear escape speed \(s/t\to1/\beta\).

Also \(d_i\to1\). Indeed \(u_i=d_i-1\) satisfies \(u_i'=-2s_i u_i+d_i/(\beta s)\), with forcing bounded by \(1/\beta\), and \(s_i\ge2\sqrt{r_i}H\to\infty\). For any large starting time when \(2s_i\ge K>0\), variation of constants gives \(|u_i(t)|\le|u_i(t_0)|e^{-K(t-t_0)}+(1/\beta)/K\). Take \(t\to\infty\) then \(K\to\infty\). Consequently \(E\to0\) and \(s_i/H\to2\sqrt{r_i}\), so \(X_i/H,Y_i/H\to\sqrt{r_i}\).

Define two fixed matrices with rows
\[
 A_i=r_i^{1/4}(e_i+f_i),\qquad
 B_i=r_i^{1/4}(e_i-f_i).
\]
From the scalar row limits \(P/\sqrt H\to A,\ Q/\sqrt H\to B\). Thus the explicit limiting direction in Theorem 1 is
\[
 V=\frac{A B^T}{2\beta L},\qquad
 V_{ij}=\frac{(r_ir_j)^{1/4}}{2\beta L}
              \langle e_i+f_i,\ e_j-f_j\rangle .
 \tag{12}
\]
Each diagonal entry is zero because \(e_i,f_i\) both unit. The limiting balance \(A^TA=B^TB\) follows by dividing the exact balance by \(H\). In addition it implies \(\|AB^T\|_*=\|A\|_F^2\); this factor identity remains true if a factor is singular, by the same positive-square-root argument as §2. Since \(s/H\to2L>0\), \(\|AB^T\|_*=2L\), and hence \(\|V\|_*=1/\beta\).

We sharpen this direction statement to rank two. Since \(A B^T\) is nonzero with zero diagonal, rank one would mean exactly one off-diagonal is nonzero. By balance this would force \(A,B\) both rank one, and their nonzero row directions (in column space) lie on the same one-dimensional subspace: from \(A^TA=B^TB\) their row spans agree. Write their rows as scalar multiples of one unit vector \(w\). In each row \(A_i+B_i=2r_i^{1/4}e_i\), \(A_i-B_i=2r_i^{1/4}f_i\) are both nonzero with identical length; hence \(e_i,f_i\) lie on that same line and equal or opposite. Exactly one of \(A_i,B_i\) is nonzero in each row. This is compatible with balance if one row is active in \(A\) and the other in \(B\), and the weights are equal. Does this situation occur for invertible initial data? If all \(e_i,f_i\) lie on a single column line, then the original \(P_i=x_i+y_i\) and \(Q_i=x_i-y_i\) rows likewise all lie on that line, contradicting their initial invertibility. Therefore rank one cannot occur. More formally nonzero \(A B^T\) has singular values equal to the positive eigenvalues of \(A^TA\) under balance, so if its rank were one then so would \(A,B\), justifying the row-span argument. Thus both off-diagonal entries of \(V\) are nonzero, and its determinant sign agrees with that of \(W_0\) by finite-time sign preservation and the nonzero determinant of \(V\). In particular the direction and rank follow without any probabilistic generic exception within the nondiagonal polar case.

Finally \(E\to0\) and \(s/t\to1/\beta\) give
\[
 F_\beta(W(t))+\frac1{2\beta}\log t
 =E(W(t))-\frac1{2\beta}\log(s/t)\longrightarrow\frac1{2\beta}\log\beta .
\]
This proves all generic assertions (2). One may also read the two separate singular-value speeds directly from (12): since \(V\) has zero diagonal and both off-diagonal entries nonzero, the speeds are their absolute values, ordered decreasingly. Thus no small singular value vanishes in the generic escape regime at this width and depth.

## 4. Exceptional case: exact scalar convex system and temperature threshold

Assume now the polar factor is the diagonal sign matrix \(J_\epsilon\). Both products \(r_i\) vanish and zero vector coordinates stay zero, so \(Q_i=\epsilon_i P_i\) for all finite time. Write \(u_i=\|P_i\|^2=|d_i|>0\), initially positive; then \(d_i=\epsilon_i u_i\), \(s=u_1+u_2\). The fixed unit directions of \(P_1,P_2\) have constant inner product \(c\) of (3). The actual matrix is therefore given exactly by (4) at every finite time with time-dependent \(u_i\). These directions are linearly independent because the initial factors were invertible, so \(|c|<1\). The scalar system is
\[
 u_i'=2u_i(\epsilon_i-u_i)+\frac{u_i}{\beta(u_1+u_2)}
 =-2u_i\partial_i\Psi(u),\quad
 \Psi(u)=\frac12\sum_i(u_i-\epsilon_i)^2-\frac1{2\beta}\log(u_1+u_2).
 \tag{13}
\]
The function \(\Psi\) is the actual free energy in this exceptional set (since \((\epsilon_i u_i-1)^2=(u_i-\epsilon_i)^2\)). It extends smoothly to the closed orthant with \(u_1+u_2>0\) and is strictly convex there: its Hessian is \(I+(2\beta (u_1+u_2)^2)^{-1}{\bf1}{\bf1}^T>0\). It tends to infinity when \(u_1+u_2\to0\) or \(\|u\|\to\infty\), so it has a unique minimum on that closed domain.

The flow remains in a compact sublevel because
\(\Psi'=-2\sum_i u_i(\partial_i\Psi)^2\le0\).
In particular \(s\) remains bounded above and positively away from zero. Each \(u_i\) stays strictly positive for finite time because its logarithmic derivative in (13) is bounded on this compact set. Thus the factor solution and (10) continue globally with full rank at every finite time. This argument allows infinite-time rank loss.

We prove convergence to the constrained minimizer, not merely to one of the possibly degenerate boundary stationary points. The dissipation is continuous and uniformly continuous along the compact scalar curve, and integrable in time. It therefore tends to zero. Every limit point \(u^*\) satisfies \(\partial_i\Psi(u^*)=0\) for each strictly positive coordinate. Its active set is nonempty because \(s\) has a positive lower bound. For each possible active set there is at most one such point: strictly convex restriction to the corresponding relative face has at most one interior stationary point. Thus the possible accumulation points form a finite set. The limit set of a continuous bounded curve is the intersection of its nested compact connected tail closures, hence connected and nonempty. It must be a singleton \(u^*\), so the curve converges. If a zero coordinate at this limit had \(\partial_i\Psi(u^*)<0\), (13) would imply that its logarithm grows at a uniformly positive rate eventually, contradicting \(u_i\to0\). Thus the missing-coordinate derivatives are all nonnegative. Together with vanishing derivatives of the active coordinates, this is exactly the constrained first-order condition for the convex function on the nonnegative orthant. It implies global minimality by the convex supporting-hyperplane inequality, and the minimum is unique. This proves convergence to the claimed constrained minimum.

It remains to compute it, an explicit two-variable problem. The stationarity equations on positive coordinates are
\[
 u_i=\epsilon_i+\frac1{2\beta(u_1+u_2)}.
 \tag{14}
\]
In the all-positive or all-negative chamber symmetry and uniqueness imply \(u_1=u_2\). The symmetric value must be positive because their sum may not vanish. Equation (14) then gives precisely \(w_+\) or \(w_-\) from (5) by solving \(u-\epsilon=(4\beta u)^{-1}\). In a mixed-sign chamber the interior solution has
\(u_+=1+k,\ u_-=-1+k,\ k=[2\beta(2k)]^{-1}=1/(2\sqrt\beta)\); both are positive exactly when \(\beta<1/4\). This is then the minimizer. For \(\beta\ge1/4\), take \(u_-=0\) and solve \(u_+=1+(2\beta u_+)^{-1}\), giving \(u_+=(1+\sqrt{1+2/\beta})/2\). Its missing-coordinate derivative is \(1-(2\beta u_+)^{-1}=2-u_+\ge0\) exactly for \(\beta\ge1/4\), including equality at the transition. Hence this is the constrained minimizer there. Substituting these values into the matrix formula proves (4)–(5).

All stationary full-rank matrices must belong to the exceptional set by the generic escape already proved. Within that set, fixed \(c\in(-1,1)\) and these positive coordinate stationary values give stationary factors: the row rates vanish in (13), and the row directions already do not change. Thus they give stationary endpoint matrices, and conversely stationarity of the endpoint forces stationary observed diagonal entries, hence the same scalar conditions. The scalar diagonal all-positive/all-negative equilibrium formulas specialize the prior general formulas in Treviño [3, Proposition 6.6] (whose main higher-depth theorem has different hypotheses); no first scalar equilibrium claim is made. The interior critical manifolds and their loss to the singular boundary at \(\beta=1/4\) are explicit. This answers the finite-temperature width-two case identified as exceptional in [3, §12.5]. No claim is made about more than width two.

## 5. Exact slow profile and departure timescale

Fix an invertible \(G\) in the generic set and choose its balanced SVD factors at scale one. Let \(x_i^G,y_i^G\) be their half-sum and half-difference rows. Define
\[
 r_i^G=\|x_i^G\|^2\|y_i^G\|^2>0,\qquad
 e_i=x_i^G/\|x_i^G\|,\quad f_i=y_i^G/\|y_i^G\|,\quad
 L_G=\sqrt{r_1^G}+\sqrt{r_2^G}.
\]
For initialization \(\delta G\), the balanced factors scale by \(\sqrt\delta\), so their directions are unchanged and \(r_i=\delta^2r_i^G\). Put \(z=\delta H\). Rewrite the exact row system at slow time \(\tau=t/\beta\):
\[
 \frac{dz}{d\tau}=\frac{z}{s(d,z)},\quad
 \frac{d d_i}{d\tau}=2\beta s_i(d,z)(1-d_i)+d_i/s(d,z),
 \quad
 s_i(d,z)=\sqrt{d_i^2+4r_i^G z^2},
 \quad s=\sum_i s_i .
 \tag{15}
\]
Initial conditions are \(z(0)=\delta>0,\ d_i(0)=\delta G_{ii}\). Again \(|d_i/s|\le1\). For fixed \(\delta>0\) the barrier argument of §3 gives a bound on the \(d_i\) uniform for \(\beta\ge1\) (and all slow times). Also \(z\ge\delta\), \(s_i\ge2\sqrt{r_i^G}\delta\), and \(0<dz/d\tau\le1/(2L_G)\). In particular the \(z\) trajectories are uniformly bounded and Lipschitz on each compact slow interval, including \(\tau=0\). Variation of constants in the \(d_i-1\) equation gives, for all slow times,
\[
 |d_i(\tau)-1|\le |d_i(0)-1|e^{-4\beta\sqrt{r_i^G}\delta\,\tau}
              +(4\beta\sqrt{r_i^G}\delta)^{-1}.
 \tag{16}
\]
Thus for fixed positive \(\delta\), \(d_i\to1\) uniformly on every slow interval bounded away from zero as \(\beta\to\infty\). We do not assume this convergence at \(\tau=0\), where initial \(d_i\) are typically small.

From the Lipschitz bound, on any compact interval \([0,T]\) choose a subsequence with \(z\) converging uniformly by Arzelà–Ascoli. Its limiting integral equation follows from (15), (16) and dominated convergence:
\[
 z(\tau)=\delta+\int_0^\tau
       \frac{z(v)}{\sum_i\sqrt{1+4r_i^G z(v)^2}}\,dv .
 \tag{17}
\]
The convergence of \(d_i\) at \(v>0\) is sufficient since the integrands are uniformly bounded all the way to zero; the single initial time has measure zero. This equation has a unique solution for \(z\ge\delta>0\), by smoothness of its scalar right side and ordinary ODE uniqueness. Therefore the whole family converges uniformly on \([0,T]\), for every \(T\). This rigorously handles the initial boundary layer, and establishes the reduced equation in (6).

For arbitrary scalar \(d_i\) and \(z>0\) define
\[
 X_i(d,z)=\tfrac12(\sqrt{d_i^2+4r_i^G z^2}+d_i),\qquad
 Y_i(d,z)=\tfrac12(\sqrt{d_i^2+4r_i^G z^2}-d_i).
 \tag{18}
\]
The exact factor rows are
\[
 P_i(d,z)=\sqrt{X_i(d,z)}\,e_i+\sqrt{Y_i(d,z)}\,f_i,\qquad
 Q_i(d,z)=\sqrt{X_i(d,z)}\,e_i-\sqrt{Y_i(d,z)}\,f_i.
 \tag{19}
\]
Both amplitudes positive for \(z>0\); these formulas follow from (11) and the fixed directions. They depend continuously on the variables, including the limit at \(z=0\) when \(d_i=1\). Define the slow fitted curve
\[
 \mathcal W(z)=P({\bf1},z)Q({\bf1},z)^T,\qquad z\ge0 .
 \tag{20}
\]
It has diagonal one for all \(z\); its factors are balanced for every \(z\), since their balance difference is the sum of the fixed directional symmetric outer terms weighted by \(\sqrt{X_iY_i}=z\sqrt{r_i^G}\), exactly \(z\) times the zero initial balance expression at scale one. Thus its nuclear norm is \(\sum_i\sqrt{1+4r_i^G z^2}\), which tends to infinity. At \(z=0\), \(X_i=1,Y_i=0\), so
\(\mathcal W(0)_{ij}=\langle e_i,e_j\rangle\), precisely the small-initialization ordinary completion from depth two in [5]. At \(z=\delta\), the products are those of the original initialization and \(d_i=1\); hence \(\mathcal W(\delta)=W_\delta^0\). For completeness the ordinary completion is indeed this matrix by setting \(\gamma=0\) in the row system (so \(z=\delta\) fixed). Then \(d_i'=2s_i(1-d_i)\), \(s_i\ge2\sqrt{r_i^G}\delta>0\), giving \(d_i\to1\), boundedness and factor convergence. This also recovers the terminal determination independently of any limiting theorem. Equations (16)–(19) prove uniform matrix convergence to \(\mathcal W(z(\tau))\) on positive compact slow intervals. It is a limit curve on the fitted plane, not a replacement for the actual initial point. The formula includes the full continuous slow shadow trajectory, not only an escape-time scale.

Equation (17) is separable and strictly increasing, with strictly positive right side for \(z>0\). It reaches any larger finite \(z_*\) in finite slow time, and its inverse is exactly (7). The time estimate follows from
\(\sum_i\sqrt{1+4r_i^G u^2}=2+O_G(u^2)\) near zero, so the integral after subtracting \(2\log(z_*/\delta)\) is bounded uniformly down to \(\delta=0\) for fixed \(z_*>0\). For fixed \(\delta>0\), let \(T_{\beta,\delta}^{z_*}\) denote the first actual time when \(z(t)=z_*\). Uniform slow \(z\) convergence on intervals encompassing the unique reduced hitting time and its strict increase there imply
\[
 T_{\beta,\delta}^{z_*}/\beta\to\tau_\delta(z_*).
 \tag{21}
\]
To verify the hitting correspondence, take two slow times just below and above the reduced hitting time where the solution is strictly below and above the target. Uniform convergence ensures the same inequalities for sufficiently large \(\beta\); strict monotonicity brackets the first actual hitting. Shrink the slow times to the target. Actual hitting is finite by generic linear growth of \(H\).

We now prove the fixed-neighborhood departure statement (9), carefully excluding any spurious excursion during the fast fit. Fix \(r>0\). By continuity of \(\mathcal W\) at zero choose \(z_->0\) so that \(\|\mathcal W(z)-\mathcal W(0)\|_F<r/4\) for every \(0\le z\le z_-\). Since \(\|\mathcal W(z)\|_*\to\infty\), choose \(z_+>z_-\) with \(\|\mathcal W(z_+)-\mathcal W(0)\|_F>2r\) (the nuclear and Frobenius norms differ by at most \(\sqrt2\) in width two). For all small enough \(\delta<z_-\), the ordinary endpoint \(W_\delta^0=\mathcal W(\delta)\) is within \(r/4\) of \(\mathcal W(0)\).

The formula \(P(d,z)Q(d,z)^T\) is uniformly continuous for \(d\) in a fixed small compact neighborhood of \((1,1)\), \(0\le z\le z_-\). It extends continuously there by (18)–(19) even when some \(Y_i=0\) at \(z=0\). Thus choose \(\eta>0\) so that \(|d_i-1|\le\eta\) implies
\[
 \|P(d,z)Q(d,z)^T-\mathcal W(z)\|_F<r/4
 \quad(0\le z\le z_-).
 \tag{22}
\]
Since the ordinary fit has \(d_i\to1\), choose any fixed finite fitting time \(t_0=t_0(G,\delta,r)\) at which its \(d_i\) lie within \(\eta/4\) of one. For fixed \(\delta\), the free-energy trajectory at ordinary time \(t_0\) converges to the ordinary trajectory as \(\beta\to\infty\), by continuous dependence for the smooth scalar/factor system with \(1/\beta\) small, along the bounded ordinary trajectory with \(s\ge2L_G\delta>0\). Therefore for all sufficiently large \(\beta\), at \(t_0\) its \(d_i\) are within \(\eta/2\) and its \(z\) is close to \(\delta\), hence below \(z_-\). The same variation-of-constants estimate as (16), now starting at ordinary time \(t_0\), shows
\[
 |d_i(t)-1|
 \le |d_i(t_0)-1|+(4\beta\sqrt{r_i^G}\delta)^{-1}<\eta
 \quad (t\ge t_0)
\]
for all sufficiently large \(\beta\). This holds for all later time, by the exact increasing \(z\) and positive lower bound on \(s_i\). In particular until the hitting \(z=z_-\), (22) and the two \(r/4\) proximity bounds between \(\mathcal W(z),W_\delta^0\) and \(\mathcal W(0)\) show distance from \(W_\delta^0\) less than \(3r/4<r\). There is no early exit after \(t_0\).

At the hitting \(z=z_+\), (21) and the positive limiting slow hitting time put the actual matrix close to \(\mathcal W(z_+)\), by (16) and (18)–(20). Its distance from \(W_\delta^0\) is therefore greater than \(r\) for all sufficiently large \(\beta\). Hence
\[
 T_{\beta,\delta}^{z_-}\le T_{\beta,\delta}(r)
                        \le T_{\beta,\delta}^{z_+}.
\]
These times are finite by §3, and the path is continuous so the departure convention is well defined. Divide by \(\beta\), use (21) at fixed small \(\delta\), then divide by \(\log(1/\delta)\) and let \(\delta\downarrow0\). Both bounds tend to two by (7), proving (9). This sequential proof explicitly accounts for the fitting layer and needs no uniform fast-slow estimates as the lower scale \(\delta\) approaches zero: each fixed \(\delta>0\) is handled first.

Gaussian matrices are invertible and outside the exceptional polar locus almost surely since both excluded sets have Lebesgue measure zero. Thus all assertions in Theorem 2 hold almost surely under the direct Gaussian end-to-end initialization in the source. In particular the near-fitted trajectory indeed escapes eventually even in cases where the ordinary small-initialization law from [5] selects rank one.

## 6. Reference scope and verification

This resolves finite-temperature width-two depth-two dynamics for arbitrary invertible initial matrices and every positive inverse temperature, including the rank-deficient limiting exception, generic linear escape, and the precise slow shadow law for the small Gaussian specialization. The arbitrary-width depth-two question in Treviño [3, §12.5] is broader, and his depth \(N>2\) generic-unboundedness theorem and further unresolved escape questions are distinct. No assertion is made that deeper finite-temperature systems have linear escape or the same shadow scale, or that all full-rank initializations in those systems share a single terminal behavior. The unboundedness of the free energy on the zero-loss shear direction is prior [4,3], not a novelty claim. The different ordinary flow theorem [5] explicitly treats generic direct Gaussian selection in the zero-entropy case; here the row-factor reduction and its common entropy growth produce a different dynamical conclusion. Treviño [3, §11] already derives ordinary-flow endpoint formulas and small-singular-value exponents on symmetric and equal-diagonal restricted families, and §12.3 explicitly leaves the generic Gaussian angular analysis. These exact restricted antecedents are credited, not presented as novel here.

[1] Govind Menon, *The geometry of the deep linear network*, arXiv:2411.09004v1 (2024), actual Theorem 10 Eq. (6.2), §12 and §14.1–14.2, https://arxiv.org/html/2411.09004v1 .

[2] Alan Chen, Tejas Kotwal, Govind Menon, *Entropic regularization in the Deep Linear Network*, arXiv:2512.06137v1, December 2025, https://arxiv.org/html/2512.06137v1 . Exact flow framework and finite-dimensional spectral-energy equilibrium results credited; the loss here is not spectral.

[3] Rodrigo Treviño, *Failure of entropic selection for diagonal matrix completion in deep linear networks*, arXiv:2610.05551v1, October 4, 2026, actual main theorem, Remark 8.5, §11 Proposition 11.5, Theorem 11.7, and §§12.3–12.5, https://arxiv.org/html/2610.05551v1 . Explicitly leaves the finite-temperature depth-two classification open and distinguishes mere generic deeper unboundedness from convergence to infinity, loss decay and normalized directions. All its earlier results are prior.

[4] garry-gum, *Two open problems from Menon, "The geometry of the deep linear network"*, Math-for-AI-Safety/MAIS issue 32, opened August 31, 2026, actual Problem 1(c), https://github.com/Math-for-AI-Safety/MAIS/issues/32 . It asks the exact behavior when no minimizer exists and the time scale of shadowing the ordinary completion, in order \(\beta\to\infty\) then initialization \(\delta\downarrow0\). The issue remained open at the January 1, 2027 check.

[5] Companion, *Exact small-Gaussian-initialization selection in the two-by-two deep linear completion flow* (2027), RA68. [Immutable corrected source](https://github.com/blakestone-x/math/blob/f7a3a95e2c04b5b9c8ee1ffb16066797ab1216a8/Numerical-Linear-Algebra/MenonShinYun-DeepLinearMatrixCompletion-ExactGaussianSmallInitializationAllDepthLaw-RA68-20270101/paper.md). The exact generic Gaussian ordinary-completion law is distinct from this finite-temperature result.

Targeted current searches, raw WRS 14,045 and AIRR 5,212 full-record checks, and recent own tree checks retrieved the exact adjacent Treviño paper and our ordinary RA68 result, not the stated full depth-two finite-temperature width-two classification or leading shadow scale. Final independent cold and fresh own-tree gate requested.


## Final independent review and prior gate

The exact 35,764-byte proof above was reconstructed independently by three mathematical reviewers (root and two peers), each finding no mathematical gap. The two peer cold checks were on the unchanged 35,346-byte mathematical core; the subsequent edit only added attribution and the immutable RA68 parent citation. Root independently reconstructed the exact 35,764-byte version, including the balanced row system and entropy coefficient, product partition, generic full-rank escape, exceptional convex convergence and boundary instability, fixed-scale slow shadow and ordered exit-time limits. Current exact primary Treviño arXiv:2610.05551v1 §12.5 and §12.4 were read; the former explicitly leaves depth-two classification open. Current targeted searches and raw WRS 14,045/AIRR 5,252 entries yielded no matching depth-two theorem. Fresh untruncated normalized own-tree gate at immutable commit 9c68ddfc1a0fe1615a1c7017ee6a5bfe45d7b1c9 (87,536 paths, 18:14 UTC) found the distinct earlier RA68 zero-entropy theorem and singular-value gas only, not this free-energy classification. Scope is width two and depth two; the manuscript does not duplicate either prior result. No proof changes after the cold reviews.
