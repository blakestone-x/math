# Scan-order-dependent implicit bias of cyclic block gradient descent on nonseparable logistic data

Blake Stone — January 1, 2027

## Abstract

For homogeneous linear logistic regression on arbitrary finite data, cyclic block gradient descent with fixed sufficiently small block step sizes has a complete asymptotic description, including when the empirical risk has no finite minimizer. The nonseparable part converges to its unique bounded optimum at rate $O(1/k)$, while the projected separable part follows a logarithmic ray determined by a strongly monotone variational inequality with a generally non-symmetric Gauss–Seidel operator. Every separable example has an exact additional margin exponent and a rescaled loss coefficient selected by relative entropy on the multiplier face. The full empirical excess risk has an exact positive inverse-time coefficient. Reversing the coordinate order can change the actual logarithmic ray and even the decay exponent of an individual training loss on data spanning the full feature space. This contrasts with Ji–Telgarsky's unique Euclidean maximum-margin direction for full gradient descent. The proof transfers the oblique margin and entropy mechanism developed for tensor scaling to a distinct standard learning algorithm, after establishing its own active-face convergence and sharp rate.

## 1. Setting and main statements

Let $v_i=y_i z_i\in\mathbb R^d$ be arbitrary signed feature vectors of finitely many labelled binary examples, and let $\omega_i>0$ be fixed weights. We include degenerate and duplicated data and any initial parameter. The empirical logistic loss is
\[
 f(x)=\sum_{i=1}^n\omega_i\log(1+e^{-v_i^Tx}).
 \tag{1}
\]
The weights can include the usual factor $1/n$. Partition the coordinates into $b$ mutually orthogonal coordinate blocks, with orthogonal projections $P_a$ onto the individual blocks. During one full sweep, update successive blocks in a fixed order, relabelled $a=1,\ldots,b$, by
\[
 x^{[a]}=x^{[a-1]}-\eta_aP_a\nabla f(x^{[a-1]}),\qquad \eta_a>0 .
 \tag{2}
\]
We use a fixed step size separately on each block, not greedy coordinate selection, exact block minimization, line search, coordinate normalization, or randomly sampled examples. Require only
\[
 \eta_a L_a<2\quad\text{if }L_a>0,\qquad
 L_a=\tfrac14\sum_i\omega_i\|P_a v_i\|^2.
 \tag{3}
\]
If $L_a=0$ the block gradient vanishes and any positive step size is allowed. This is a concrete sufficient bound for ordinary logistic block descent. Let $x_k=x^{[0]}$ denote the iterate at the start of sweep $k$.

The structural split of the data is the following intrinsic one, closely related to the separable/nonseparable decomposition of Ji–Telgarsky [JT]. Define
\[
 \mathcal R=\{\zeta\in\mathbb R^d:v_i^T\zeta\ge0\ \forall i\},\qquad
 J=\{i:\exists\zeta\in\mathcal R,\ v_i^T\zeta>0\},\quad
 I=\{1,\ldots,n\}\setminus J.
 \tag{4}
\]
Set $U=\operatorname{span}\{v_i:i\in I\}$ and $K=U^\perp$, with corresponding orthogonal projections $P_U,P_K$. For $i\in I$ the vector $v_i$ annihilates $\mathcal R$. The partial loss
\[
 f_I(y)=\sum_{i\in I}\omega_i\log(1+e^{-v_i^T y})
\]
on $U$ has a unique minimizer $x_U^*$, as proved below; the zero-dimensional case has minimizer zero. Put $H=\nabla^2f_I(x_U^*)$, viewed on the whole ambient space (so $\ker H=K$), and $D=\operatorname{diag}_a(\eta_a^{-1}I_a)$. Relative to the fixed block order define
\[
 B=D+H_{\rm strictly\ lower\ block\ part},\qquad
 C=P_K B|_K .
 \tag{5}
\]
Here $I_a$ denotes identity on block $a$, not an example index set. By (3), $B+B^T=H+2D-H_{\rm block\ diag}$ and $2D-H_{\rm block\ diag}\succ0$. Hence the symmetric part of the compression $C$ is positive definite. We use $C$ on the nontrivial slow space only when $J\ne\varnothing$.

For each $i\in J$ write $w_i=P_K v_i$ and place these vectors as columns of $V$. They admit a common strict separator in $K$. Define the nonempty margin polyhedron
\[
 \mathcal F=\{z\in K:w_i^Tz\ge1\ (i\in J)\}.
\]
The generalized maximum-margin vector is the unique solution of the strongly monotone variational inequality
\[
 \widehat z\in\mathcal F,\qquad
 \langle C\widehat z,z-\widehat z\rangle\ge0
 \quad(z\in\mathcal F).
 \tag{6}
\]
This is a Euclidean margin quadratic program when $C$ is a scalar identity on $K$, and more generally a weighted quadratic program when $C$ is symmetric. In general it is not a quadratic minimization problem.

Let the nonnegative multiplier face and its entropy weights be
\[
 \begin{split}
 \Lambda&=\{\lambda\ge0:V\lambda=C\widehat z,\
          \lambda_i(w_i^T\widehat z-1)=0\ \forall i\in J\},\\
 a_i&=\omega_i e^{-v_i^T x_U^*},\qquad
 \lambda^*=\arg\min_{\lambda\in\Lambda}
 \sum_{i\in J}[\lambda_i\log(\lambda_i/a_i)-\lambda_i+a_i] .
 \end{split}
 \tag{7}
\]
The proof below gives existence and uniqueness of $\widehat z,\lambda^*$ even with degenerate or redundant margin inequalities.

**Theorem 1.** If $J=\varnothing$, the iterates converge exponentially to a finite minimizer of (1), with projected limit $x_U^*$. If $J\ne\varnothing$, the following hold:
\[
 P_Ux_k-x_U^*=O(1/k),\qquad
 x_k=x_U^*+\widehat z\log k+O(\sqrt{\log k}).
 \tag{8}
\]
For every separable-part example $i\in J$, its margin and weighted logistic loss have limits
\[
 \frac{v_i^T x_k}{\log k}\to w_i^T\widehat z\ge1,\qquad
 k\,\omega_i\log(1+e^{-v_i^T x_k})\to\lambda_i^* .
 \tag{9}
\]
Moreover
\[
 k(f(x_k)-\inf f)\longrightarrow
 \sum_{i\in J}\lambda_i^*=\widehat z^TC\widehat z>0.
 \tag{10}
\]
The same assertions hold at every fixed intermediate block position. A tight-margin example ($w_i^T\widehat z=1$) has positive inverse-time loss coefficient exactly when some multiplier in $\Lambda$ has positive mass at that example. Thus tight examples need not all have positive leading coefficient.

We also give in §6 exact $1/k$ coefficient formulas for the attained probabilities of the nonseparable-part examples and the bounded active offset at every intermediate block position.

This result concerns fixed finite data and fixed steps. It does not assume that a full-gradient Euclidean implicit-bias theorem remains valid for cyclic updates, and it does not provide input-uniform time complexity, a finite-time generalization bound, or population-risk statements.

## 2. Active-face decomposition and convergence

### 2.1 Intrinsic data split

By definition of $J$, for each $i\in J$ one can choose a vector in $\mathcal R$ with strictly positive $i$-th margin. Sum this finite collection. Every resulting margin is nonnegative and all those in $J$ are strictly positive. The resulting vector is orthogonal to all $v_i$ for $i\in I$, by the definition of $I$, and hence belongs to $K$. Rescaling, choose a vector $\xi\in K$ satisfying
\[
 w_i^T\xi\ge1\quad(i\in J).
 \tag{11}
\]
If $J$ is empty no such separator is needed.

We claim that no nonzero $y\in U$ can satisfy $v_i^Ty\ge0$ for all $i\in I$. Indeed if $J$ is nonempty, add a sufficiently large positive multiple of $\xi$ to $y$ to make all $J$ margins nonnegative too. If $J$ is empty no addition is needed. The resulting vector lies in $\mathcal R$, so all its $I$ margins vanish by definition, and $\xi$ is orthogonal to them. Thus $v_i^Ty=0$ for every $i\in I$. Since these vectors span $U$ this implies $y=0$ on $U$.

Consequently if $U\ne\{0\}$ there is $c>0$ such that for every unit $y\in U$ some $i\in I$ has $v_i^T y\le-c$. This follows by the continuous maximum of the finitely many functions $-v_i^Ty$ on the compact sphere. Since $\log(1+e^{-t})\ge\max(0,-t)$, the function $f_I$ is coercive on $U$. Its Hessian is
\[
 H_I(y)=\sum_{i\in I}
 \omega_i\frac{e^{v_i^Ty}}{(1+e^{v_i^Ty})^2}v_i v_i^T ,
\]
strictly positive definite on $U$ at every finite $y$. Thus its minimizer exists uniquely. If $U=0$, it is the constant function on that space and its unique argument there is zero. This proves the stated decomposition even for zero feature vectors.

For the whole loss, $f(x)\ge f_I(P_Ux)\ge f_I(x_U^*)$ and equality of the infimum holds: when $J\ne\varnothing$, take $x_U^*+s\xi$ with $s\to+\infty$ so every $J$ loss tends to zero by (11); when $J=\varnothing$ equality is attained. Therefore
\[
 \inf f=f_I(x_U^*).
 \tag{12}
\]

### 2.2 Descent and active limits

The logistic Hessian everywhere is bounded on block $a$ by $L_a I_a$ as in (3). The elementary smoothness descent inequality along one block gives
\[
 f(x^{[a]})-f(x^{[a-1]})
 \le-\eta_a(1-\eta_a L_a/2)
       \|P_a\nabla f(x^{[a-1]})\|^2 .
 \tag{13}
\]
All nonzero block constants are strictly positive; for a zero block the gradient is identically zero. Since $f$ is bounded below, the squared norms of all these pre-update block gradients are summable over sweeps. Their associated block steps are summable in squared norm as well. The whole gradient is globally Lipschitz since the full Hessian is bounded by $\frac14\sum_i\omega_i\|v_i\|^2$. Comparing each block gradient at the start of a sweep to its value immediately before that block's update, using a finite sum of preceding step norms and Cauchy–Schwarz, yields
\[
 \sum_k\|\nabla f(x_k)\|^2<\infty .
 \tag{14}
\]
In particular the full sweep gradients and every intermediate block step tend to zero.

For $i\in J$ define the positive logistic derivative mass
\[
 q_i(k)=\frac{\omega_i}{1+e^{v_i^T x_k}},\qquad \mu_k=\sum_{i\in J}q_i(k).
 \tag{15}
\]
When $J=\varnothing$ use $\mu_k=0$. Since $\nabla f(x_k)=-\sum_i(\omega_i/(1+e^{v_i^Tx_k}))v_i$, the separator (11) shows
\[
 \mu_k\le -\xi^T\nabla f(x_k)\le\|\xi\|\|\nabla f(x_k)\|
 \quad(J\ne\varnothing).
 \tag{16}
\]
Hence all $q_i(k)\to0$ for $i\in J$, so their log margins tend to $+\infty$. The active gradients satisfy $\nabla f_I(P_Ux_k)\to0$ because the off-active gradient contributions vanish and the full gradient tends to zero. Coercivity of $f_I$ and the monotonic bound $f(x_k)\le f(x_0)$ keep $P_Ux_k$ in a compact subset of $U$. Every cluster point is stationary for $f_I$ and therefore equals $x_U^*$. Thus
\[
 e_k=P_Ux_k-x_U^*\longrightarrow0.
\]
Taylor expansion of the active gradient and strict positive definiteness of $H$ on $U$ give eventually
\[
 \nabla f(x_k)=H e_k-\sum_{i\in J}q_i(k)v_i+O(\|e_k\|^2),\qquad
 \|e_k\|\le C(\|\nabla f(x_k)\|+\mu_k).
 \tag{17}
\]
The second bound follows by applying the lower singular bound of $H|_U$ and absorbing the small quadratic error. It is trivial if $U=0$. Together (14), (16) yield
\[
 \sum_k(\|e_k\|^2+\mu_k^2)<\infty .
 \tag{18}
\]

## 3. The exact block expansion

Let $\delta_{a,k}$ denote the parameter change in block $a$ during sweep $k$, and $\delta_k=x_{k+1}-x_k$ the concatenation. Formula (2) and the Lipschitz bound on the full gradient, applied successively over the finitely many blocks starting from (17), show
\[
 \sum_a\|\delta_{a,k}\|=O(\|e_k\|+\mu_k).
 \tag{19}
\]
For detail, immediately before block $a$ the gradient norm is bounded by a constant times $\|e_k\|+\mu_k+\sum_{j<a}\|\delta_{j,k}\|$. Multiplying by its fixed step size and inducting in $a$ proves (19).

For the active part of the gradient, smooth Taylor expansion at $x_U^*$ through these preceding block changes gives its block-$a$ value
\[
 (H e_k)_a+\sum_{j<a}H_{aj}\delta_{j,k}
                +O((\|e_k\|+\mu_k)^2).
\]
For each $i\in J$, the derivative of $\log(\omega_i/(1+e^{v_i^Tx}))$ in any direction of unit length is bounded in modulus by $\|v_i\|$. Hence its mass $q_i$ changes by at most $Cq_i(k)\sum_{j<a}\|\delta_{j,k}\|$ over the preceding short steps, which is of the same second-order size after summing over $i$. Combining the exact gradient step (2) with these expansions gives
\[
 B\delta_k=-H e_k+\sum_{i\in J}q_i(k)v_i+\epsilon_k,\qquad
 \|\epsilon_k\|\le C(\|e_k\|+\mu_k)^2 .
 \tag{20}
\]
The error is absolutely summable by (18). The matrix $B$ is precisely (5): unlike a simultaneous gradient step, a cyclic sweep sees the lower-block Hessian contributions from already updated coordinates.

There is also a strict contraction on the active quotient. Define
\[
 \mathcal A=P_U(I-B^{-1}H)|_U .
 \tag{21}
\]
Before projection the map $I-B^{-1}H$ is the full cycle of block gradient steps on the quadratic $Q(y)=y^THy/2$, with the same positive block steps. By (3), every such step decreases the quadratic by at least
\[
 \eta_a(1-\eta_a L_a/2)\|(Hy^{[a-1]})_a\|^2 .
\]
If equality occurs over the sweep, all these gradients vanish, there are no changes and $Hy=0$. On $U$, $H$ is positive definite and no nonzero vector satisfies that condition. Projection onto $U$ does not change $Q$. Thus on the compact $H$-unit sphere in $U$ the linear map (21) has norm at most $\theta<1$ in the $H$-norm. This remains true in the vacuous zero-dimensional case.

If $J=\varnothing$, project (20) onto $U$ after multiplying by $B^{-1}$; it gives $e_{k+1}=\mathcal A e_k+O(\|e_k\|^2)$, hence exponential convergence of $e_k$. By (19) the entire parameter changes are then exponentially summable, so $x_k$ converges exponentially to a finite parameter with $P_Ux=x_U^*$, which minimizes the full loss by (12). All intermediate stages do the same. This proves the no-separable-part assertion.

## 4. Sharp inverse-time rate without assuming a direction

Assume $J\ne\varnothing$. Define the oblique slow variable
\[
 u_k=C^{-1}P_K B(x_k-x_U^*)
 =P_Kx_k+C^{-1}P_KBe_k.
 \tag{22}
\]
This differs from $P_K x_k$ by $O(\|e_k\|)=o(1)$. Projection of (20) and $P_KH=0$ give
\[
 u_{k+1}-u_k=C^{-1}\sum_{i\in J}q_i(k)w_i+\widetilde\epsilon_k,
 \qquad\sum_k\|\widetilde\epsilon_k\|<\infty .
 \tag{23}
\]
Each logistic derivative mass has the exact form
\[
 q_i(k)=a_i(k)e^{-w_i^Tu_k},\qquad a_i(k)\to a_i>0 ,
 \tag{24}
\]
because
\[
 q_i(k)=\frac{\omega_i e^{-v_i^Tx_k}}{1+e^{-v_i^Tx_k}},
\]
its margin tends to $+\infty$, its active potential tends to $x_U^*$, and the orthogonal and oblique projected potentials differ by $o(1)$. The limit $a_i$ in (24) is exactly the one in (7).

We recall the following direct dissipation argument, also used for the boundary rates in [S]. Subtract the convergent cumulative error $\sum_{j<k}\widetilde\epsilon_j$ from $u_k$, calling the result $z_k$. This removes the additive errors in (23) exactly and multiplies the coefficients $a_i(k)$ in (24) by factors converging to strictly positive limits. Denote these adjusted limits by $\bar a_i>0$ and let
\[
 F(z)=\sum_{i\in J}\bar a_i e^{-w_i^T z}.
\]
Along $z_k$ it is comparable to $\mu_k$ and tends to zero. The exact update after removal of errors is
\[
 z_{k+1}-z_k=C^{-1}(-\nabla F(z_k)+o(F(z_k))).
\]
The separator (11) gives $\|\nabla F(z_k)\|\ge F(z_k)/\|\xi\|$, and the finite exponential sum gives a matching constant upper bound and step size $O(F(z_k))$. The symmetric part of $C^{-1}$ is positive definite: if $v=Cw\ne0$, then $v^TC^{-1}v=w^TCw>0$. The Hessian of $F$ along one step is $O(F(z_k))$. Taylor's theorem therefore gives, with $F_k=F(z_k)$ and some positive constants,
\[
 F_{k+1}-F_k\le-c F_k^2,\qquad
 |F_{k+1}-F_k|\le C_1 F_k^2
\]
for all sufficiently large $k$. The first inequality follows from the strictly negative term $-\nabla F^TC^{-1}\nabla F$, of magnitude at least a constant times $F_k^2$, absorbing the $o(F_k^2)$ perturbation and $O(F_k^3)$ Taylor remainder. The second is immediate from the step and gradient bounds. For late $k$, $F_{k+1}\ge F_k/2$; taking reciprocals and summing the two inequalities gives
\[
 F_k\asymp 1/k,\qquad \mu_k\asymp1/k.
 \tag{25}
\]
This rate was derived without first assuming the direction or the stronger first-order remainder bounds.

Project (20) onto $U$ after multiplying by $B^{-1}$:
\[
 e_{k+1}=\mathcal A e_k+P_UB^{-1}\sum_{i\in J}q_i(k)v_i
                    +O((\|e_k\|+\mu_k)^2).
\]
Since $e_k,\mu_k\to0$, absorb the second-order term using norm equivalence on $U$ and the strict contraction (21), obtaining eventually
\[
 \|e_{k+1}\|_H\le\theta'\|e_k\|_H+C_2\mu_k,\qquad\theta'<1.
\]
Geometric convolution with (25) gives $e_k=O(1/k)$, by splitting the convolution at $k/2$. This proves the first assertion of (8).

We now have the stronger structural estimates
\[
 \epsilon_k=O(k^{-2}),\qquad
 a_i(k)=a_i(1+O(k^{-1})).
 \tag{26}
\]
The first is (20). For the second, use the explicit expression preceding (24): the active potential difference and orthogonal-oblique correction are $O(1/k)$; also $e^{-v_i^Tx_k}=O(1/k)$ follows from (15), since $q_i(k)/\omega_i\to0$ and $e^{-v_i^Tx_k}=q_i(k)/(\omega_i-q_i(k))$. Thus all factors in the coefficient representation have relative error $O(1/k)$. This stronger estimate is the input to exact direction and coefficient selection.

## 5. Strongly monotone margin and entropy selection

The polyhedron $\mathcal F$ is nonempty by (11). Since the symmetric part of $C$ is positive definite, for sufficiently small $t>0$ the map $I-tC$ is a strict contraction: its squared norm is bounded by $1-2t c+t^2\|C\|^2<1$ for a positive coercivity constant $c$. Composition with orthogonal projection onto the nonempty closed convex set $\mathcal F$ gives a strict contraction of $\mathcal F$ into itself. Its unique fixed point is exactly (6) by the projection variational inequality. The normal cone formula for finite intersections of halfspaces gives the nonnegative multipliers in (7), with the signs as displayed, since $-C\widehat z$ is a conic combination of the outward normals $-w_i$ at tight inequalities. Conversely the multiplier conditions imply (6). For every feasible multiplier,
\[
 \sum_{i\in J}\lambda_i=\widehat z^T V\lambda
             =\widehat z^TC\widehat z>0 .
 \tag{27}
\]
The equality follows from the tightness requirement and positivity follows because $\widehat z\ne0$ and $C$ is coercive. Thus the multiplier face is nonempty and compact, and its relative entropy objective in (7) has a unique minimizer by strict convexity.

We give the full coefficient argument for the logistic setting. It is the discrete entropy dissipation mechanism of [VI], not an assertion that the non-symmetric metric is Euclidean. Set
\[
 X_i(k)=k a_i e^{-w_i^T u_k},\qquad
 \mathsf A=V^TC^{-1}V .
\]
By (24)–(26), these are bounded positive quantities and $q_i(k)=X_i(k)/k+O(k^{-2})$. Equation (23) now gives
\[
 \log X(k+1)-\log X(k)
     =\frac{\mathbf1-\mathsf A X(k)}{k}+O(k^{-2}),
 \quad
 X_i(k+1)-X_i(k)
     =\frac{X_i(k)(1-(\mathsf A X(k))_i)}{k}+O(k^{-2}).
 \tag{28}
\]
Here the first assertion uses $\log(1+1/k)$ and the second uses exponentiation of the uniformly $O(1/k)$ log increment; no coordinate is required to be bounded below.

Fix $\lambda\in\Lambda$ and consider
\[
 \Psi_\lambda(X)=\sum_i[\lambda_i\log(\lambda_i/X_i)-\lambda_i+X_i]\ge0,
\]
where the zero-$\lambda_i$ summand is $X_i$. The exact one-step entropy difference obtained from (28) is
\[
 \Psi_\lambda(X(k+1))-\Psi_\lambda(X(k))
=-\frac{(X(k)-\lambda)^T\mathsf A(X(k)-\lambda)
             +\sum_i X_i(k)(w_i^T\widehat z-1)}{k}
 +O(k^{-2}).
 \tag{29}
\]
This follows by expanding $(X-\lambda)^T(1-\mathsf A X)$, using $\mathsf A\lambda=V^T\widehat z$ and complementarity. The non-symmetric quadratic term is at least $c_1\|V(X-\lambda)\|^2$ for some $c_1>0$, since the symmetric part of $C^{-1}$ is positive definite. The other term is nonnegative because $\widehat z$ is feasible. Telescoping yields
\[
 \sum_k\frac{\|VX(k)-C\widehat z\|^2}{k}<\infty,\qquad
 \sum_k\frac{\sum_i X_i(k)(w_i^T\widehat z-1)}{k}<\infty.
 \tag{30}
\]
Each bounded sequence $X(k)$ changes by $O(1/k)$ by (28). Thus if either nonnegative residual in (30) failed to tend to zero, a fixed positive spike would persist over a subsequent interval of fixed positive harmonic length. Infinitely many disjoint such intervals would contradict the respective convergent sum. For the first sum use the square of the residual's norm, whose spikes likewise give positive harmonic contributions. It follows that
\[
 VX(k)\to C\widehat z,\qquad
 X_i(k)\to0\quad\text{for every slack index }w_i^T\widehat z>1.
 \tag{31}
\]

Every cluster point $\lambda'$ of the bounded vector $X(k)$ therefore belongs to $\Lambda$. For every $y\in\Lambda$, at all $k$,
\[
 \sum_i(y_i-\lambda'_i)\log(X_i(k)/a_i)
 =\log k\sum_i(y_i-\lambda'_i)-u_k^TV(y-\lambda')=0
\]
by (27) and the defining balance of $\Lambda$. Along the cluster subsequence, a zero $\lambda'_i$ with $y_i>0$ would force its summand to $-\infty$ while every other zero-limit summand has a nonnegative coefficient and every positive-limit term remains finite. This is impossible. Thus $\lambda'$ is positive on the entire support used by any member of the multiplier face. Restricting to that support and taking limits in the same identity gives
\[
 \sum_i(y_i-\lambda'_i)\log(\lambda'_i/a_i)=0\quad(y\in\Lambda).
\]
These are the first-order conditions of the strictly convex entropy problem (7), so $\lambda'=\lambda^*$. Therefore every cluster point has the same value and $X(k)\to\lambda^*$. In particular $kq_i(k)\to\lambda_i^*$ at every index in $J$, including possibly vanishing tight coefficients. This selection argument avoids any assumption of a finite residual-potential optimizer or strict complementarity.

Finally sum (23), using (26) and (28), in the form
\[
 u_{k+1}-u_k=\frac{\widehat z}{k}
            +\frac{C^{-1}(VX(k)-C\widehat z)}{k}+O(k^{-2}).
\]
Cauchy–Schwarz and (30) bound the accumulated middle term in norm by a constant times $\sqrt{\sum_{j\le k}1/j}=O(\sqrt{\log k})$. We obtain $u_k=\widehat z\log k+O(\sqrt{\log k})$, and (22), (8)'s first assertion give its full-parameter version. For $i\in J$, $v_i^Tx_k=w_i^T\widehat z\log k+O(\sqrt{\log k})$ since $x_U^*$ is finite. Also
\[
 \omega_i\log(1+e^{-v_i^Tx_k})
 =q_i(k)+O(k^{-2})
\]
by elementary expansion at $e^{-v_i^Tx_k}=O(1/k)$. Thus (9) holds. The active loss excess is $O(\|e_k\|^2)=O(k^{-2})$, since $\nabla f_I(x_U^*)=0$. Summing the separable losses gives (10) with (12) and (27). All intermediate steps are $O(1/k)$ by (19), so their margins differ by $O(1/k)$ and their small loss derivative masses change by multiplicative factors $1+O(1/k)$. The intermediate active offsets likewise differ by $O(1/k)$, proving every stage version of Theorem 1.

## 6. Exact active first-order coefficients

Let $g^1=\sum_{i\in J}\lambda_i^* v_i$. Project (20) onto $U$ and use the just-proved exact coefficient limits:
\[
 e_{k+1}=\mathcal A e_k+\frac{P_U B^{-1}g^1}{k}+o(1/k).
\]
Since $k e_k$ is bounded, multiply by $k+1$ to obtain a strict contraction recursion up to a vanishing perturbation. Subtract its fixed point and take limsup in the $H$-norm to conclude
\[
 h=\lim k e_k=(I-\mathcal A)^{-1}P_UB^{-1}g^1\in U .
 \tag{32}
\]
Here the inverse acts on $U$. Equation (20) also gives
\[
 \lim k\delta_k=\Delta=B^{-1}(g^1-Hh).
\]
For a stage $a$ within the sweep, define $\Delta^{(\le a)}$ by retaining the first $a$ coordinate blocks and setting others to zero, and $\Delta^{(\le0)}=0$. This is exact for the partial sweep's parameter change, since each block is updated once. For any active index $i\in I$ its margin therefore satisfies
\[
 v_i^T x_k^{[a]}=v_i^Tx_U^*
        +\frac{v_i^T(h+\Delta^{(\le a)})}{k}+o(1/k).
 \tag{33}
\]
The weighted logistic derivative mass of an arbitrary example is $\omega_i/(1+e^{v_i^Tx})$. Its derivative with respect to the margin is $-\omega_i e^{v_i^Tx}/(1+e^{v_i^Tx})^2$. Substituting (33) gives, for active examples, the explicit signed coefficient
\[
 q_i^{[a]}(k)=\frac{\omega_i}{1+e^{v_i^Tx_U^*}}
 -\frac{\omega_i e^{v_i^Tx_U^*}}{(1+e^{v_i^Tx_U^*})^2}
       \frac{v_i^T(h+\Delta^{(\le a)})}{k}+o(1/k).
 \tag{34}
\]
For $i\in J$ the coefficient of $1/k$ is simply $\lambda_i^*$ with limiting derivative mass zero at every stage. These formulas expose the entire first-order prediction-probability error, even when the parameter itself diverges. Coordinatewise extrapolation $2q_i^{[a]}(2k)-q_i^{[a]}(k)$ cancels that leading error, but need not stay within the admissible probability range or correspond to a common linear predictor, so no such statistical claim is made.

## 7. Explicit scan-order dependence on full-span data

Consider four unit-weight examples in $\mathbb R^3$ with signed feature vectors
\[
 (1,1,1),\quad -(1,1,1),\quad v_1=(1,-1,0),\quad v_2=(2,0,-2).
 \tag{35}
\]
The first two cannot both have strictly increasing positive margins along any recession direction. They are exactly the set $I$ of (4); the vector $(1,-1,0)$ separates both $v_1,v_2$ while it annihilates the first two. Their loss is minimized at $x_U^*=0$ and $H=\frac12\mathbf1\mathbf1^T$ because each of those two terms has logistic curvature $1/4$ there. The active span is the line of constant vectors, $K$ is the plane of coordinate sum zero, and $v_1,v_2$ already lie in $K$. These three independent directions span the whole feature space, so the effect below is not an arbitrary choice in a training nullspace.

Choose scalar-coordinate steps $\eta_1=\eta_2=\eta_3=1$. All block Lipschitz constants in (3) are strictly below 2: their values are $7/4$, $3/4$, and $3/2$, respectively, by summing the squared feature coordinates with factor $1/4$. Thus both scan orders below satisfy the descent hypothesis.

For the forward order, $B$ has diagonal entries 1 and strict lower entries $1/2$. The projected equation $Cz=v$ for $z\in K$ is equivalent to $Bz-v$ constant in all three coordinates. Solving these scalar equations gives
\[
 C^{-1}v_1=(8,-10,2)^T/7,\quad
 C^{-1}v_2=(20,-4,-16)^T/7,\quad
 \mathsf A_{\rm f}=\tfrac17\begin{pmatrix}18&24\\12&72\end{pmatrix}.
\]
The multiplier $\lambda_{\rm f}=(1/3,1/24)^T$ is positive and satisfies $\mathsf A_{\rm f}\lambda_{\rm f}=(1,1)^T$. Thus it is the unique multiplier (the two columns are independent) for the variational inequality, and
\[
 \widehat z_{\rm f}=(1/2,-1/2,0),\qquad
 v_1^T\widehat z_{\rm f}=v_2^T\widehat z_{\rm f}=1.
\]
The forward excess risk coefficient is $1/3+1/24=3/8$.

For the reverse order the same ambient-coordinate matrix $B$ becomes its transpose. Solving the reversed equations gives
\[
 C_{\rm r}^{-1}v_1=(10,-8,-2)^T/7,\qquad
 v_1^TC_{\rm r}^{-1}v_1=18/7,\quad
 v_2^TC_{\rm r}^{-1}v_1=24/7.
\]
Thus $\lambda_{\rm r}=(7/18,0)^T$ satisfies complementarity: its first margin is 1 and its second is $4/3>1$. The unique VI solution and excess risk coefficient are
\[
 \widehat z_{\rm r}=(5,-4,-1)/9,\quad
 v_1^T\widehat z_{\rm r}=1,\quad
 v_2^T\widehat z_{\rm r}=4/3,\qquad
 \sum_i\lambda_{{\rm r},i}=7/18.
\]
The ordinary Euclidean max-margin solution on $K$ is $(1/2,-1/2,0)$ since it is the minimum norm solution of the first margin inequality and also satisfies the second at equality. The reverse scan does not converge to that ray. In particular the second separable example has exact loss power exponent 1 in the forward order but $4/3$ in the reverse order. This is a change in a prediction on the training data themselves, not merely a movement of unobservable parameter coordinates. There is also a different exact leading coefficient for the full excess empirical risk. The calculation is algebraic; a numerical diagnostic is optional and does not certify the theorem.

For comparison, when $J$ is nonempty and there is no active span ($U=0$), $H=0$, so $C=D$ is symmetric and independent of scan order for the same block learning rates. Ordinary simultaneous full gradient descent is the one-block special case: $C=\eta^{-1}I$ on $K$, and (6) reduces exactly to the Euclidean hard-margin solution in the separable orthogonal subspace. Thus the distinction arises from curvature of the bounded nonseparable part combined with cyclic updates.

## 8. Related work and scope

Ji and Telgarsky [JT], COLT 2019, characterize the unique asymptotic ray for full gradient descent on general logistic or exponential data via the maximal separable subset and bounded nonseparable optimum. Soudry et al. [Sou] and earlier boosting theory provide important exact and asymptotic maximum-margin results for separable data. Telgarsky [Tel] analyzes coordinate selection and shrinkage in AdaBoost and related exponential-tail methods; those greedy or normalized coordinate rules are not the fixed cyclic block steps (2). Gunasekar–Lee–Soudry–Srebro [Gun] establish the broader antecedent connection between optimization geometry and implicit bias for mirror descent, natural-gradient/steepest descent and separable linear classification. We make no claim of originating optimizer-dependent margin behavior in general. More recent continual linear classification under cyclic task presentations also studies a different type of alternation, switching between task losses rather than changing coordinate blocks of the same objective [CL]. Standard block descent smoothness and quadratic Gauss–Seidel contraction are classical ingredients. The rescaled multiplicative entropy dissipation is related to Goh's generalized Lotka–Volterra Lyapunov mechanism [Goh] and to our preceding tensor-scaling variational-inequality analysis [VI]. The contribution here is the nonseparable cyclic-coordinate implicit bias, including exact sharp rates, examplewise exponents, coefficient selection and an explicit full-span witness that reversing the scan changes the margin directions. No claim is made to originate the general nonseparable data decomposition, margin duality or logarithmic entropy Lyapunov functions.

## References

[JT] Ziwei Ji, Matus Telgarsky, *The implicit bias of gradient descent on nonseparable data*, COLT 2019, PMLR 99, 1772–1798. https://proceedings.mlr.press/v99/ji19a.html

[Sou] Daniel Soudry, Elad Hoffer, Mor Shpigel Nacson, Suriya Gunasekar, Nathan Srebro, *The Implicit Bias of Gradient Descent on Separable Data*, JMLR 19 (2018), 1–57. https://www.jmlr.org/papers/v19/18-188.html

[Tel] Matus Telgarsky, *Margins, Shrinkage, and Boosting*, ICML 2013, PMLR 28(2), 307–315. Classical greedy/normalized coordinate descent, not fixed cyclic coordinate steps. https://proceedings.mlr.press/v28/telgarsky13.html

[Gun] Suriya Gunasekar, Jason Lee, Daniel Soudry, Nathan Srebro, *Characterizing Implicit Bias in Terms of Optimization Geometry*, ICML 2018, PMLR 80, 1832–1841. https://proceedings.mlr.press/v80/gunasekar18a.html

[CL] *Convergence and Implicit Bias of Gradient Descent on Continual Linear Classification*, arXiv:2504.12712. https://arxiv.org/abs/2504.12712

[Goh] B. S. Goh, *Global Stability in Many-Species Systems*, The American Naturalist 111 (1977), 135–143, DOI 10.1086/283144.

[S] Blake Stone, *Sharp support-boundary rates for cyclic multi-marginal Sinkhorn scaling*, January 1, 2027. https://github.com/blakestone-x/math/blob/0da363b9897ade926dd5b58210261f406c0d0762/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/MultimarginalSharpBoundaryRate-DAGFreeObliqueGaussSeidel/paper.md

[VI] Blake Stone, *Exact entry exponents and first-order coefficients for multi-marginal Sinkhorn scaling: an oblique variational inequality*, January 1, 2027. The rescaled entropy argument is reproduced in the logistic setting for completeness. https://github.com/blakestone-x/math/blob/d6a04be885723a7f2b0d323a01aafe4b6680f813/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/MultimarginalExactEntryExponents-ObliqueVariationalMargin-ScanOrderHardness/paper.md

