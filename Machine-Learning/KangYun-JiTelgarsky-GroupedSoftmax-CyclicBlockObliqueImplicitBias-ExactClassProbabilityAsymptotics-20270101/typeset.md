# Complete implicit bias of cyclic block descent for finite grouped log-sum-exp losses

Blake Stone — January 1, 2027

## Abstract

We extend the oblique variational-margin law for nonseparable binary logistic regression to arbitrary finite grouped log-sum-exp objectives, including ordinary multiclass softmax regression, weighted and soft-label cross entropy, and arbitrary finite affine offsets. The result determines exactly the logarithmic parameter ray, all escaping pairwise margin exponents, the leading probability mass at each escaping class, the first-order change of every retained class probability, and the inverse-time coefficient of the excess risk, for fixed-step cyclic block gradient descent. The variational inequality is genuinely non-symmetric and depends on the scan order. An explicit four-example, three-class linear softmax model with two features has different actual class margin exponents under forward and reverse coordinate orders. The classical full-gradient and norm-steepest-descent bias theorems do not give this order effect. The proof uses the exact correction to the active softmax gradient from disappearing classes, and proves the sharp inverse-time mass rate before using the entropy selection.

## 1. Setup and related results

Let $\mathcal G$ be a finite collection of groups. Each group $g$ has a finite collection of features $v_{gs}\in\mathbb R^d$, indexed by $s\in S_g$, with fixed coefficients $\beta_{gs}>0$ and group weight $\omega_g>0$. Consider
\[
 f(x)=\sum_{g\in\mathcal G}\omega_g
       \log\left(1+\sum_{s\in S_g}\beta_{gs} e^{-v_{gs}^Tx}\right).
 \tag{1}
\]
A group may have no non-base indices, in which case its loss is zero. For convenience adjoin a base index $0$ to each group with $v_{g0}=0$ and $\beta_{g0}=1$.

The ordinary multiclass softmax loss at feature vector $z_g$ and target class $y_g$ has exactly this form: for each incorrect class $s$, take $v_{gs}=(\mathbf e_{y_g}-\mathbf e_s)\otimes z_g$ and $\beta_{gs}=1$; the parameter $x$ concatenates the class-specific weight vectors. Affine score offsets produce fixed positive coefficients $\beta_{gs}$. A general soft-label empirical cross entropy is also included: expand an example into one group for each class having positive target-label mass, weight that group by the target-label mass times the original example weight, and use its class as the base. The result is the original cross entropy exactly, not an approximation, since cross entropy is the weighted sum of the negative logarithms of class probabilities. Algebraic redundancy between groups is allowed.

Kang and Yun [KY], *The Implicit Bias of Steepest Descent on Multiclass Nonseparable Data*, December 2026, ICLR 2027, explicitly identify that pairwise margin constraints for one multiclass example can differ in separability. Their norm-dependent steepest descent result gives the separable/nonseparable decomposition and margin direction under the indicated norm conditions. This is a substantive direct antecedent, not an original claim here. Ji–Telgarsky [JT] similarly analyze the full-gradient binary logistic problem; Soudry et al. [Sou] include separable multiclass settings. We consider instead fixed-step cyclic block gradient descent on a finite grouped objective and obtain a generally non-symmetric variational inequality, exact coefficients, and an explicit scan-order dependence of actual multiclass margin exponents. The preceding binary cyclic-gradient theorem [L] and multi-marginal scaling theorem [VI] supply the oblique descent mechanism. We give the generalized active-gradient and probability identities in detail.

Partition the parameter into mutually orthogonal coordinate blocks, with projections $P_a$ in the fixed scan order $a=1,\ldots,b$. Given arbitrary initial $x_0$, one sweep makes successive updates
\[
 x^{[a]}=x^{[a-1]}-\eta_a P_a\nabla f(x^{[a-1]}),\quad \eta_a>0,\qquad x_{k+1}=x_k^{[b]}.
 \tag{2}
\]
Choose any valid global block Hessian bounds $L_a\ge0$ for which $P_a\nabla^2 f(x)P_a\le L_a I_a$, and require $\eta_a L_a<2$ for $L_a>0$. An explicit bound is
\[
 L_a=\sum_g\omega_g\max_{s\in S_g\cup\{0\}}\|P_a v_{gs}\|^2,
 \tag{3}
\]
since each group Hessian is a covariance of its vectors and covariance is at most the uncentered second moment. A zero block gradient may be skipped; the choice of a positive step on it is immaterial. For scalar coordinates a sharper bound is one quarter of the squared range in each group, since the variance of a real random variable in a closed interval is at most the squared interval length divided by four. The overall gradient is globally Lipschitz by the analogous full-vector bound.

## 2. Intrinsic split and theorem

Use the non-base index pairs $j=(g,s)$ as a single finite index set. Define
\[
 \mathcal R=\{z:v_{gs}^Tz\ge0\ \text{for every }g,s\},\qquad
 J=\{(g,s):\exists z\in\mathcal R,\ v_{gs}^Tz>0\},\quad I=J^c.
\]
The base indices are always retained and have zero features; write $I_g=\{s:(g,s)\in I\}\cup\{0\}$ and $J_g=\{s:(g,s)\in J\}$. Let $U=\operatorname{span}\{v_{gs}:(g,s)\in I\}$ and $K=U^\perp$. Let $P_U,P_K$ be their projections.

For $y\in U$, the retained group denominator, probability and mean are
\[
 Z_g^0(y)=\sum_{s\in I_g}\beta_{gs} e^{-v_{gs}^Ty},\qquad
 p^0_{gs}(y)=\frac{\beta_{gs}e^{-v_{gs}^Ty}}{Z_g^0(y)},\qquad
 m_g(y)=\sum_{s\in I_g}p^0_{gs}(y)v_{gs}.
 \tag{4}
\]
Define $f_I(y)=\sum_g\omega_g\log Z_g^0(y)$. It has a unique minimizer $x_U^*$ on $U$, as proved in §3. Its Hessian there, extended by zero on $K$, is
\[
 H=\sum_g\omega_g
 \left[\sum_{s\in I_g}p^0_{gs}(x_U^*)v_{gs}v_{gs}^T
              -m_g(x_U^*)m_g(x_U^*)^T\right],
 \quad\ker H=K.
 \tag{5}
\]
Let $D=\operatorname{diag}_a(\eta_a^{-1}I_a)$ and set
\[
 B=D+H_{\mathrm{strict\ lower\ block}},\qquad
 C=P_KB|_K,\qquad \mathcal A=P_U(I-B^{-1}H)|_U.
 \tag{6}
\]
As in [L], the symmetric part of $C$ is positive definite, and $\mathcal A$ is a strict contraction on $U$ in the $H$-norm. These statements follow from the actual step conditions and are verified below.

For each escaping pair $j=(g,s)\in J$ set
\[
 w_j=P_Kv_{gs},\qquad
 a_j=\frac{\omega_g\beta_{gs}e^{-v_{gs}^T x_U^*}}{Z_g^0(x_U^*)}.
 \tag{7}
\]
Let $V$ have columns $w_j$. For $J\ne\varnothing$ there exists a common separator, so the polyhedron $\mathcal F=\{z\in K:w_j^Tz\ge1,\ j\in J\}$ is nonempty. Define the unique VI vector and its entropy-selected multiplier by
\[
 \widehat z\in\mathcal F,\quad
 \langle C\widehat z,z-\widehat z\rangle\ge0\quad(z\in\mathcal F),
 \tag{8}
\]
\[
 \Lambda=\{\lambda\ge0:V\lambda=C\widehat z,\ 
              \lambda_j(w_j^T\widehat z-1)=0\ \forall j\in J\},\qquad
 \lambda^*=\arg\min_{\lambda\in\Lambda}\sum_j
  [\lambda_j\log(\lambda_j/a_j)-\lambda_j+a_j].
 \tag{9}
\]
The weights and multipliers are defined per group-index pair, even when projected features coincide. Define the actual probability of every group index (including its base) by
\[
 p_{gs}(x)=\frac{\beta_{gs}e^{-v_{gs}^Tx}}
 {Z_g^0(P_Ux)+\sum_{s'\in J_g}\beta_{gs'}e^{-v_{gs'}^Tx}},
 \qquad q_{gs}(x)=\omega_g p_{gs}(x).
 \tag{10}
\]
For a standard softmax group these are the model probabilities and the group-weighted probabilities.

**Theorem 1.** Under the fixed block-step conditions above:
- If $J=\varnothing$, the parameters converge exponentially to a finite minimizing parameter, with active projection $x_U^*$.
- If $J\ne\varnothing$, then
\[
 P_Ux_k-x_U^*=O(k^{-1}),\qquad
 x_k=x_U^*+\widehat z\log k+O(\sqrt{\log k}),
 \tag{11}
\]
and for every escaping pair $j=(g,s)$,
\[
 \frac{v_{gs}^Tx_k}{\log k}\to w_j^T\widehat z\ge1,\qquad
 k\,\omega_g p_{gs}(x_k)\to\lambda_j^* .
 \tag{12}
\]
A tight pair has positive leading coefficient exactly if it belongs to the support of any feasible multiplier in (9). The full excess risk has exact limit
\[
 k(f(x_k)-\inf f)\longrightarrow
 \sum_{j\in J}\lambda_j^*=\widehat z^TC\widehat z>0 .
 \tag{13}
\]
All assertions hold at every fixed intermediate block position.

**Theorem 2 (the retained probability response).** In the escaping case put
\[
 g^1=\sum_{j=(g,s)\in J}\lambda_j^*(v_{gs}-m_g(x_U^*)),\qquad
 h=(I-\mathcal A)^{-1}P_U B^{-1}g^1,\quad
 \Delta=B^{-1}(g^1-Hh).
 \tag{14}
\]
The inverse in (14) is on $U$. Let $p_{gs}^*=p_{gs}^0(x_U^*)$ on $I_g$, and let $p_{gs}^*=0$ on $J_g$. At intermediate stage $a$, let $\Delta^{(\le a)}$ retain the first $a$ blocks and zero out the others, including $\Delta^{(\le0)}=0$. Then
\[
 k(P_Ux_k-x_U^*)\to h,\qquad k(x_{k+1}-x_k)\to\Delta ,
 \tag{15}
\]
and, for every retained index $s\in I_g$,
\[
 k\bigl(p_{gs}(x_k^{[a]})-p_{gs}^*\bigr)
 \ \longrightarrow\
 -p_{gs}^*(v_{gs}-m_g(x_U^*))^T
      (h+\Delta^{(\le a)})
 -\frac{p_{gs}^*}{\omega_g}\sum_{j\in J:\,j=(g,s')}\lambda_j^*.
 \tag{16}
\]
For escaping indices the probability coefficient is $\lambda_j^*/\omega_g$ by (12). Thus all class probabilities have exact first-order expansions and can be extrapolated at the same fixed sweep position to remove the leading error, though the extrapolates need not themselves be probabilities or arise from one linear parameter. This is a fixed-instance asymptotic statement, not a uniform stopping guarantee.

## 3. Global convergence and the active loss

First, there exists a common strict separator $\xi\in K$ for every escaping pair: if $J$ is nonempty, sum its finitely many recession witnesses and rescale so that $w_j^T\xi\ge1$ for all $j$. Each retained feature is orthogonal to every recession direction by definition and hence to this sum. No nonzero $y\in U$ can satisfy $v_{gs}^T y\ge0$ for all retained non-base indices: otherwise adding a sufficiently large multiple of $\xi$ (or doing nothing if $J=\varnothing$) gives a recession direction, so every retained margin must be zero. Since the retained vectors span $U$, this would imply $y=0$.

It follows by the compact unit sphere argument in $U$ that some retained margin is $\le-c\|y\|$ for every $y\in U$ with a common $c>0$, unless $U=0$. The corresponding group log term is at least $-v_{gs}^Ty+\log\beta_{gs}$, and all group terms are nonnegative since the denominator includes 1. Taking the minimum over finitely many positive weights and offsets proves coercivity of $f_I$ on $U$. Each retained group has a strictly positive base probability at the zero feature. Therefore its covariance is zero in a direction only when all its retained feature inner products equal the base inner product zero. Summing groups proves that the Hessian is strictly positive definite on $U$ everywhere. Thus $f_I$ has a unique minimizer there, including the trivial $U=0$ case.

The full objective is at least $f_I(P_Ux)$ since every omitted term is positive. When $J\ne\varnothing$, going along $x_U^*+t\xi$ removes all the escaping exponentials and retains the bounded terms, proving $\inf f=f_I(x_U^*)$. If $J=\varnothing$ this equality is immediate and the minimum is attained.

The descent proof of [L] applies here because the Hessian is globally bounded. A block step decreases $f$ by at least $\eta_a(1-\eta_a L_a/2)\|P_a\nabla f(x^{[a-1]})\|^2$. Thus its block gradient squares and step squares are summable. Comparing the pre-update block gradients to the corresponding full-sweep-start gradient via the global Lipschitz constant and the sum of the finitely many preceding steps yields
\[
 \sum_k\|\nabla f(x_k)\|^2<\infty.
 \tag{17}
\]

The exact gradient identity peculiar to grouped softmax losses is
\[
 \boxed{\ \nabla f(x)=\nabla f_I(P_Ux)
       -\sum_{j=(g,s)\in J} q_{gs}(x)
                    (v_{gs}-m_g(P_Ux)).\ }
 \tag{18}
\]
To verify it, write the full group mean as the retained mean $m_g$ times the total retained probability $1-\sum_{s\in J_g}p_{gs}(x)$ plus the escaping probability-weighted feature sum. The gradient is the negative of that mean times $\omega_g$. The retained component is exactly the derivative of the partial loss except for the indicated escaping correction. This proves (18) without ignoring the effect of vanished probabilities on the retained ones.

Let $\mu_k=\sum_{j=(g,s)\in J}q_{gs}(x_k)$. In (18) the retained gradient and all $m_g$ lie in $U$. Therefore the separator yields
\[
 \mu_k\le-\xi^T\nabla f(x_k)\le\|\xi\|\|\nabla f(x_k)\|
\]
when $J\ne\varnothing$, so $\mu_k\to0$ and its squares are summable. In the empty case set $\mu_k=0$. The active projections $P_Ux_k$ remain in a bounded subset of $U$ because $f_I(P_Ux_k)\le f(x_k)\le f(x_0)$ and $f_I$ is coercive. Equation (18), boundedness of the finitely many group means and (17) imply $\nabla f_I(P_Ux_k)\to0$. Hence $P_Ux_k\to x_U^*$.

In particular every $Z_g^0(P_Ux_k)$ converges to a strictly positive finite limit. If $Q_g=\sum_{s\in J_g}q_{gs}(x_k)/\omega_g$, then $Q_g\to0$. The total escaping exponential weight in that group is exactly $Z_g^0(P_Ux_k)Q_g/(1-Q_g)$, tending to zero. Thus all escaping margins tend to $+\infty$, a conclusion requiring control of the retained denominator (not just a vanishing ratio). There is no such issue for groups with $J_g$ empty.

Put $e_k=P_Ux_k-x_U^*$. Linearizing the active gradient and the means in (18) gives
\[
 \nabla f(x_k)=H e_k-
 \sum_{j=(g,s)\in J}q_{gs}(x_k)(v_{gs}-m_g(x_U^*))
 +O((\|e_k\|+\mu_k)^2).
 \tag{19}
\]
Indeed $m_g(P_Ux_k)-m_g(x_U^*)=O(\|e_k\|)$, which is multiplied by total escaping mass. Invertibility of $H$ on $U$ and $e_k\to0$ then give
\[
 \|e_k\|\le C(\|\nabla f(x_k)\|+\mu_k),\qquad
 \sum_k(\|e_k\|^2+\mu_k^2)<\infty.
 \tag{20}
\]
The assertion on $\|e_k\|$ is vacuous if $U=0$. These convergence arguments allow arbitrary positive offsets, repeated or zero features, and arbitrary parameter initialization.

## 4. Block expansion and sharp inverse-time rate

Let $\delta_k=x_{k+1}-x_k$ be the concatenation of the actual block changes in sweep $k$. Since the initial gradient is $O(\|e_k\|+\mu_k)$ by (19), global Lipschitz continuity and induction through finitely many preceding blocks imply all block changes together are $O(\|e_k\|+\mu_k)$ in norm. Each positive $q_{gs}(x)$ has log gradient $-v_{gs}$ plus the full group mean, which is uniformly bounded as a convex combination of finitely many feature vectors. Its relative change along these short steps is therefore $O(\|e_k\|+\mu_k)$. Using (18) at every intermediate stage, Taylor expansion of its active part supplies the strictly lower block Hessian terms and quadratic error; the off-mass terms change by at most a constant times $\mu_k(\|e_k\|+\mu_k)$, and the retained mean correction has the same bound. Thus the exact sweep expansion is
\[
 B\delta_k=-H e_k+
   \sum_{j=(g,s)\in J}q_{gs}(x_k)(v_{gs}-m_g(x_U^*))
   +\epsilon_k,\qquad
 \|\epsilon_k\|\le C(\|e_k\|+\mu_k)^2.
 \tag{21}
\]
The error is absolutely summable by (20).

As in [L], the strict step conditions give $B+B^T=H+2D-H_{\rm block\ diag}$ with $2D-H_{\rm block\ diag}$ strictly positive definite. Thus the orthogonal compression $C$ to $K$ has positive definite symmetric part. The map $I-B^{-1}H$ is the cycle of block gradient steps for the quadratic $y^THy/2$, with positive steps obeying the same descent inequalities. Equality of energy across a full sweep implies all block gradients vanished and the starting vector lies in $\ker H=K$. Projection onto $U$ leaves the energy unchanged. Therefore compactness of the unit $H$-sphere in $U$ yields strict contraction of $\mathcal A$ in (6). If $J=\varnothing$, projecting (21) gives $e_{k+1}=\mathcal A e_k+O(\|e_k\|^2)$ and exponential convergence; the actual changes to the entire parameter are $O(\|e_k\|)$, hence their exponentially summable tail converges exponentially as well. This proves that case.

Suppose now $J\ne\varnothing$. Set the slow oblique potential
\[
 u_k=C^{-1}P_K B(x_k-x_U^*)
 =P_Kx_k+C^{-1}P_KB e_k .
\]
Projecting (21) uses $P_K H=0$ and $P_K m_g(x_U^*)=0$, hence
\[
 u_{k+1}-u_k=C^{-1}\sum_{j=(g,s)\in J}q_{gs}(x_k)w_j+\widetilde\epsilon_k,
 \qquad \sum_k\|\widetilde\epsilon_k\|<\infty .
 \tag{22}
\]
Also $q_{gs}(x_k)=a_j(k)e^{-w_j^Tu_k}$ for positive coefficients $a_j(k)\to a_j$ as in (7), because the bounded active potential converges, $u_k-P_Kx_k=O(e_k)\to0$, and the full group denominator tends to its retained limit. Every exponential here tends to zero by the escaping-margin limit of §3.

These are precisely the inputs of the elementary inverse-time mechanism in [L, §4] and [S, §4]. For self-contained clarity, subtract the convergent cumulative error from $u_k$, rename the result $\bar u_k$, and absorb the bounded shift into the coefficients. Their limits remain positive. Let $F(z)=\sum_j\bar a_j e^{-w_j^Tz}$ for those limiting coefficients. Along $\bar u_k$, $F_k=F(\bar u_k)\to0$ and is comparable to $\mu_k$; the update is $C^{-1}(-\nabla F(\bar u_k)+o(F_k))$. The separator makes $\|\nabla F\|$ at least a constant times $F_k$, and the finite sum bounds it above by a constant times $F_k$. The positive symmetric part of $C^{-1}$ and a Taylor expansion with Hessian $O(F_k)$ throughout the $O(F_k)$ step give 
\[
 -C_1F_k^2\le F_{k+1}-F_k\le-c_1F_k^2
\]
eventually, where $c_1,C_1>0$. Reciprocals then give $F_k\asymp 1/k$ and hence $\mu_k\asymp1/k$. This argument does not assume the logarithmic direction or its coefficient limits.

Project (21) onto $U$ after multiplying by $B^{-1}$ and use the strict contraction (6). Absorbing the quadratic error for late iterates yields $\|e_{k+1}\|_H\le\theta'\|e_k\|_H+C_2\mu_k$ with $\theta'<1$. Geometric convolution with $\mu_k=O(1/k)$ gives $\|e_k\|=O(1/k)$. Thus the intermediate block changes are all $O(1/k)$, and now (21), (22) have $O(1/k^2)$ errors. Moreover
\[
 a_j(k)=a_j(1+O(k^{-1})).
 \tag{23}
\]
To check (23), the active potential and oblique-orthogonal projected potential differences are $O(1/k)$, the retained denominator is smooth at its positive limit, and the full/retained denominator ratio is $1/(1-Q_g)=1+O(1/k)$ because $Q_g\le \mu_k/\omega_g$. These facts give all relative coefficient estimates directly.

## 5. Complete oblique margin and exact mass selection

At this point the slow evolution (22), (23) is of precisely the same form as the one in [L, §5] and [VI], with a positive symmetric compression and a common separator. We recall the argument so that the extension does not rely on a formal analogy.

The polyhedron $\mathcal F$ is nonempty, and strong monotonicity of $C$ gives a unique fixed point of $\operatorname{proj}_{\mathcal F}(I-t C)$ for sufficiently small $t>0$, yielding (8). The normal cone formula gives (9)'s multiplier face, nonempty. Taking the inner product of $V\lambda=C\widehat z$ with $\widehat z$ gives $\sum_j\lambda_j=\widehat z^TC\widehat z$ by complementary slackness. This is strictly positive, so the face is compact and the entropy problem has a unique minimizer.

Put $X_j(k)=k a_j e^{-w_j^Tu_k}$ and $\mathsf A=V^T C^{-1}V$. These vectors $X(k)$ are bounded by the rate just proved; $q_{gs}(x_k)=X_j(k)/k+O(k^{-2})$ by (23). Equation (22) now yields
\[
 \log X(k+1)-\log X(k)
       =\frac{\mathbf1-\mathsf A X(k)}{k}+O(k^{-2}),\qquad
 X_j(k+1)-X_j(k)=\frac{X_j(k)(1-(\mathsf A X(k))_j)}{k}+O(k^{-2}).
\]
The entropy of a fixed $\lambda\in\Lambda$ against the positive vector $X(k)$ has exact one-step expansion
\[
 \begin{split}
 \Delta\sum_j[\lambda_j\log(\lambda_j/X_j)-\lambda_j+X_j]
 &=-\frac1k (X-\lambda)^T\mathsf A(X-\lambda)\\
 &\quad-\frac1k\sum_j X_j(w_j^T\widehat z-1)+O(k^{-2}).
 \end{split}
\]
For zero $\lambda_j$ the summand is $X_j$, so the expression is defined without any lower bound on $X_j$. The first dissipated quadratic controls $\|VX-C\widehat z\|^2$ by strict positivity of the symmetric part of $C^{-1}$; the other is nonnegative by feasibility. As the steps of $X$ are $O(1/k)$, summability of these dissipated quantities divided by $k$ implies each tends to zero: fixed positive spikes would persist on intervals of fixed harmonic length. Thus every cluster point $\lambda'$ of $X$ belongs to $\Lambda$.

For each such point and every $y\in\Lambda$ one has the exact identity
\[
 \sum_j(y_j-\lambda'_j)\log(X_j(k)/a_j)
 =\log k\sum_j(y_j-\lambda'_j)-u_k^TV(y-\lambda')=0.
\]
Along the cluster subsequence a vanished $\lambda'_j$ with $y_j>0$ would give a negative infinite summand and no counterbalancing positive divergence. So $\lambda'$ is positive on the feasible support. Taking limits there gives the first-order optimality equations for the entropy problem (9). Thus every cluster point equals its unique minimizer $\lambda^*$, giving convergence of the entire vector.

Moreover 
\[
u_{k+1}-u_k=\frac{\widehat z}{k}
    +\frac{C^{-1}(VX(k)-C\widehat z)}{k}+O(k^{-2}),
\quad
\sum_k\frac{\|VX(k)-C\widehat z\|^2}{k}<\infty .
\]
Cauchy–Schwarz and the harmonic sum give $u_k=\widehat z\log k+O(\sqrt{\log k})$. Since $P_Kx_k-u_k=O(1/k)$ and the active coordinates converge at that rate, we obtain (11)–(12). The same holds at each intermediate stage because the log changes are $O(1/k)$, so escaping probabilities are changed only by relative factors $1+O(1/k)$.

For the excess risk, the retained loss differs from its minimum by $O(\|e_k\|^2)=O(k^{-2})$, while the exact group identity
\[
 \omega_g\log\left(1+\frac{\sum_{s\in J_g}\beta_{gs}e^{-v_{gs}^Tx_k}}
                              {Z_g^0(P_Ux_k)}\right)
 =-\omega_g\log(1-Q_g)
 =\sum_{s\in J_g}q_{gs}(x_k)+O(k^{-2})
\]
holds since $Q_g=O(1/k)$. Sum groups and use the converging rescaled masses and the identity for their total multiplier to get (13). This also holds at intermediate stages by the same bounds. Theorem 1 follows.

## 6. Exact response of retained classes

Set $g^1$ as in (14). The convergence of escaping masses implies that the off-active sum in (21) equals $g^1/k+o(1/k)$. Thus
\[
 e_{k+1}=\mathcal A e_k+\frac{P_U B^{-1}g^1}{k}+o(1/k).
\]
The bounded sequence $k e_k$ obeys the strict contraction plus its constant and a vanishing term after multiplying by $k+1$. Taking the limsup of norms after subtracting its fixed point proves convergence to $(I-\mathcal A)^{-1}P_U B^{-1}g^1$. Equation (21) then yields $k\delta_k\to\Delta$ from (14). Stopping at any intermediate block $a$ gives the corresponding partial coefficient $\Delta^{(\le a)}$ because blocks change only once per sweep. This proves (15).

For any retained index (including the base), its retained probability is the smooth map $p_{gs}^0(P_U x)$ of (4), and its actual probability is that map multiplied by the total retained probability $1-Q_g$. Differentiating (4) gives for any direction $z$
\[
 d p_{gs}^0(x_U^*)[z]
 =-p_{gs}^*(v_{gs}-m_g(x_U^*))^T z .
\]
For each stage the relevant active displacement equals $(h+P_U\Delta^{(\le a)})/k+o(1/k)$, and the incoming escaping probability fraction is
\[
 Q_g^{[a]}=\frac1{k\omega_g}\sum_{s'\in J_g}\lambda_{(g,s')}^*+o(1/k).
\]
All retained features and means belong to $U$, so projection of $\Delta^{(\le a)}$ is unnecessary inside their derivative inner product. Multiplying the retained probability expansion by $1-Q_g^{[a]}$ proves (16). This concludes Theorem 2. It gives the complete first-order response of every conditional probability rather than only a direction of the diverging parameter.

## 7. Actual three-class softmax data with different scan-order exponents

Use three classes, two real-valued features and four unit-weight examples:
\[
 ((1,1),1),\quad ((1,1),2),\quad ((1,0),1),\quad ((0,2),2).
 \tag{24}
\]
Write the six parameters in the order $(\theta_{11},\theta_{12},\theta_{21},\theta_{22},\theta_{31},\theta_{32})$. The first two groups have opposite retained margin vectors $\pm a$ with $a=(1,1,-1,-1,0,0)$; their other margin is escaping. All remaining margins are escaping. To see this directly, the opposite pair must vanish on every recession direction. The parameter with class vectors $(2,1)$, $(1,2)$, $(0,0)$ respects that equality and gives strictly positive margins on all six remaining pairs. Thus $U=\operatorname{span}\{a\}$, $K=a^\perp$, $x_U^*=0$, and $H=aa^T/2$ from the two binary retained losses. Their group denominators at the bounded optimum equal 2; those of the other two groups equal 1.

Every scalar coordinate Hessian of the full softmax loss is at most one quarter the sum of squared values of its feature coordinate across the examples: in a group the scalar margin feature ranges over an interval of length the magnitude of that feature coordinate. These bounds are $3/4$ on coordinates of the first feature and $3/2$ on the second, since the squared feature sums are 3 and 6. Thus unit scalar steps obey $\eta_aL_a<2$.

In the order of the two escaping pairs from the contradictory examples, then the two from the third example, then the two from the fourth example, the six full feature vectors are
\[
 \begin{array}{ll}
 v_1=(1,1,0,0,-1,-1),&v_2=(0,0,1,1,-1,-1),\\
 v_3=(1,0,-1,0,0,0),&v_4=(1,0,0,0,-1,0),\\
 v_5=(0,-2,0,2,0,0),&v_6=(0,0,0,2,0,-2).
 \end{array}
 \tag{25}
\]
The projected pair $w_1=w_2$ is identical since $v_1-v_2=a$, and their entropy weights are both $1/2$ by (7). The other four weights are one.

For forward scalar order $1,2,\ldots,6$, $B_{\rm f}$ has diagonal 1 and entries $a_i a_j/2$ for $i>j$. For reverse scalar order, in the same ambient coordinate order the triangular matrix is $B_{\rm r}=B_{\rm f}^T$. The following are exact candidate VI vectors and nonnegative multiplier vectors:
\[
 \begin{array}{ll}
 z_{\rm f}=(12,-6,-4,10,-5,-5)^T/16,&
 \widetilde\lambda_{\rm f}=(5,0,12,0,0,0)^T/16,\\[2pt]
 z_{\rm r}=(34,-14,-18,38,-18,-14)^T/52,&
 \widetilde\lambda_{\rm r}=(14,0,37,4,0,0)^T/52.
 \end{array}
 \tag{26}
\]
Both parameter vectors lie in $K$ (their inner product with $a$ is zero). Direct integer arithmetic gives
\[
 B_{\rm f}z_{\rm f}-\sum_j\widetilde\lambda_{{\rm f},j}v_j
       =-\frac{10}{32}a,\qquad
 B_{\rm r}z_{\rm r}-\sum_j\widetilde\lambda_{{\rm r},j}v_j
       =-\frac{76}{104}a .
\]
Projection onto $K$ annihilates those differences, proving the required stationarity $Cz=V\widetilde\lambda$. The actual margin vectors (in the order (25)) are
\[
 \begin{split}
 (v_j^Tz_{\rm f})_{j=1}^6&=(1,1,1,17/16,2,15/8),\\
 (v_j^Tz_{\rm r})_{j=1}^6&=(1,1,1,1,2,2).
 \end{split}
 \tag{27}
\]
Every margin is at least one and every nonzero displayed multiplier occurs at a tight margin. Thus the complementarity conditions hold, and uniqueness of (8) identifies the exact VI vectors in (26), without any numerical optimization.

The tight projected vectors for either order have no further linear dependence after grouping the identical first two. Indeed $w_1,w_3,w_4$ are independent: if a linear combination of $v_1,v_3,v_4$ lies in $\operatorname{span}(a)$, compare its sixth coordinate to force the $v_1$ coefficient zero, then its second coordinate to force the multiple of $a$ zero, and finally the two remaining independent vectors force their coefficients zero. Thus the aggregate multipliers in (26) are unique after grouping the first two, and the entropy choice splits their combined value equally, by strict convexity and their equal weights. The resulting coefficient vectors are
\[
 \lambda^*_{\rm f}=(5/32,5/32,3/4,0,0,0),\qquad
 \lambda^*_{\rm r}=(7/52,7/52,37/52,1/13,0,0).
 \tag{28}
\]
The forward total coefficient is $17/16$; the reverse total coefficient is $55/52$. More strikingly, the probability of class 3 on the third example $(1,0)$ has actual logarithmic decay exponent $17/16$ in the forward order, but one and positive inverse-time coefficient $1/13$ in the reverse order. The class-3 probability on the fourth example $(0,2)$ has exponents $15/8$ and 2, respectively. These are genuine multiclass training-probability effects, not merely a change in the common-shift gauge of the parameters. The group softmax probabilities have the same exponents as their escaping raw exponentials because each retained denominator has a finite positive limit.

This explicit feasible-direction and complementarity calculation is exact. It demonstrates that the symmetric norm-margin direction of steepest descent and the cyclic fixed-step oblique-margin direction cannot in general be interchanged.

## 8. Scope and references

The result concerns linear predictors or, more generally, fixed features entering (1) linearly, a fixed finite group collection, and fixed cyclic block gradient steps. It does not assert directional convergence for arbitrary non-strictly-convex steepest-descent norms or every tie-breaking rule of a greedy coordinate method, a question explicitly studied by Kang–Yun. Indeed these are different optimization dynamics. It gives a complete VI and entropy law for the cyclic update, with no separability assumption on the full data and no nondegeneracy assumption on its multiplier face.

[KY] Changmin Kang, Chulhee Yun, *The Implicit Bias of Steepest Descent on Multiclass Nonseparable Data*, December 2026, ICLR 2027. Author primary abstract and paper link: https://chulheeyun.github.io/publication/kang2027implicit/ ; OpenReview https://openreview.net/forum?id=bIagCbDBwu .

[JT] Ziwei Ji, Matus Telgarsky, *The implicit bias of gradient descent on nonseparable data*, COLT 2019, PMLR 99, 1772–1798. https://proceedings.mlr.press/v99/ji19a.html

[Sou] Daniel Soudry, Elad Hoffer, Mor Shpigel Nacson, Suriya Gunasekar, Nathan Srebro, *The Implicit Bias of Gradient Descent on Separable Data*, JMLR 19 (2018). https://www.jmlr.org/papers/v19/18-188.html

[Gun] Suriya Gunasekar, Jason Lee, Daniel Soudry, Nathan Srebro, *Characterizing Implicit Bias in Terms of Optimization Geometry*, ICML 2018, PMLR 80, 1832–1841. https://proceedings.mlr.press/v80/gunasekar18a.html

[L] Blake Stone, *Scan-order-dependent implicit bias of cyclic block gradient descent on nonseparable logistic data*, January 1, 2027. The binary cyclic case and its independent rate mechanism. https://github.com/blakestone-x/math/blob/b93721b2d840efa35728a35c9898447a9c6f5c5f/Machine-Learning/JiTelgarsky-CyclicBlockLogistic-NonseparableImplicitBias-ObliqueMarginEntropy-20270101/paper.md

[VI] Blake Stone, *Exact entry exponents and first-order coefficients for multi-marginal Sinkhorn scaling: an oblique variational inequality*, January 1, 2027. https://github.com/blakestone-x/math/blob/d6a04be885723a7f2b0d323a01aafe4b6680f813/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/MultimarginalExactEntryExponents-ObliqueVariationalMargin-ScanOrderHardness/paper.md

