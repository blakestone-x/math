# Three-body prediction measured in local dynamical times

**Status.** Candidate theorem with a proof for review. The computational lower bound used for the corollary is external. Neither this upper bound nor its interpretation is claimed to have been formally verified.

## 1. The statement

Use three positive rational masses, rational initial data in two or three dimensions, positive rational $G$ and a rational endpoint $T>0$. Assume collision-free Newtonian motion on $[0,T]$. Use explicit binary numerators and denominators, of total bit length $L$. Write $x_{ij}=x_i-x_j$, $v_{ij}=v_i-v_j$, $r_{ij}=|x_{ij}|$. Define
$$
 \omega(t)=\max_{i<j}\max\left\{\frac{|v_{ij}|}{r_{ij}},
 \sqrt{\frac{G(m_i+m_j)}{r_{ij}^3}}\right\},
 \qquad A=\int_0^T\omega(t)\,dt.
$$

**Theorem.** For an integer $p\ge1$, a deterministic bit algorithm outputs each final pair distance with relative error at most $2^{-p}$ in time polynomial in $L+p+\lceil A\rceil$. No prior bound on $A$ or minimum separation is needed. Accepted integration uses $O(1+A)$ local steps. The work per step includes precision that can grow linearly in the step budget.

This also implies an upper bound with the larger integrand $\max |v_{ij}|/\min r_{ij}+\sqrt{G\sum m_i/(\min r_{ij})^3}$. The pair-specific bound avoids charging the entire mass of a distant third body to a close binary.

## 2. A uniformly analytic local problem

Store relative positions and velocities with body 3 as origin, deriving the remaining pair by subtraction. This preserves all linear consistency constraints. Hatted quantities denote the current stored rational state. Choose dyadic powers $d_{ij}\le\hat r_{ij}<2d_{ij}$ and $\hat\omega\le\lambda<2\hat\omega$. The distances squared and the frequencies to the fourth power are rational, allowing exact comparisons. Use these fixed scales during this step,
$$
 U_{ij}=x_{ij}/d_{ij},\qquad W_{ij}=v_{ij}/(d_{ij}\lambda),
 \qquad s=\lambda(t-t_0).
$$
Take the maximum over all pair vector norms, using Euclidean norms also for complex vectors. Work in the linear subspace of consistent pairs. At the stored center both normalized variables have norm at most 2. In the complex ball of radius $1/8$ about it, the normalized field
$$
 U'_{ij}=W_{ij},\qquad W'_{ij}=\frac{a_i-a_j}{d_{ij}\lambda^2}
$$
is holomorphic and has norm at most $M=2^{15}$. Here $a_i$ is the Newtonian acceleration.

To check this, write $f(z)=z/(z\cdot z)^{3/2}$ with the bilinear dot product and the branch positive at real nonzero vectors. Within $d/4$ of a real vector of length $r\ge d$, the quadratic form differs from $r^2$ by at most $9r^2/16$. Direct differentiation gives $|f|\le8/d^2$ and $\|Df\|\le64/d^3$. For every pair $a,b$,
$$
 G(m_a+m_b)\le8\lambda^2d_{ab}^3.
$$
The mutual contribution to $W'_{ij}$ is therefore at most 64. For the third body $k$, put $d=d_{ij}$, $e=d_{ik}$, $h=d_{jk}$. If $\min(e,h)\le32d$, the real triangle inequality gives $\max(e,h)\le66d$. The two third-body terms together are bounded by $64(e+h)/d$. Otherwise the entire complex segment between $x_{ik}$ and $x_{jk}$ lies within $e/4$ of $\hat x_{ik}$, since $e/8+(17/8)d<e/4$. Its length is at most $(17/8)d$ by consistency. Integrating $Df$ along that segment bounds the normalized third-body contribution by $8\cdot64\cdot17/8$. This proves the uniform bound.

On the ball of radius $1/16$, the directional Cauchy estimate gives Lipschitz constant $32M$. Put $R=1/(128M)$ and $\theta=R/4$. Any start within $1/32$ of the center has an analytic solution on $|s|\le R$ staying within $1/16$ of the center. Indeed the integral Picard map moves a start by at most $RM$ and contracts by at most $32MR$. For real steps $0\le s\le\theta$ two such solutions separate by at most twice their starting difference by Grönwall's inequality. Each solution has norm below 3, so its Taylor tail after order $n$ is at most $4\cdot4^{-n-1}$ on this step by Cauchy's estimate.

## 3. The real trajectory controls the number of steps

Applying the field bound with the exact state as center shows $|a_i-a_j|\le4M r_{ij}\omega^2$. Hence, almost everywhere,
$$
 |(\log r_{ij})'|\le\omega,\qquad |\omega'|\le(4M+2)\omega^2.
$$
For the latter, differentiate each speed ratio and each square root, then take their finite maximum. These functions are locally Lipschitz even at zero relative speed. Consequently all $|\log r_{ij}|$ and $|\log\omega|$ are $O(L+A)$, by the explicit rational initial data. This controls both tiny scales and large ones.

Measure the current error by
$$
 E=\max_{i<j}\max\left\{
 \frac{|\hat x_{ij}-x_{ij}|}{r_{ij}},
 \frac{|\hat v_{ij}-v_{ij}|}{r_{ij}\omega}
 \right\}.
$$
If $E\le1/256$, comparison in the definition of $\omega$ gives $\omega/2\le\lambda\le4\omega$ and $r_{ij}/d_{ij}\le3$. Indeed each speed ratio changes by at most $2E\omega/(1-E)$ and each gravity rate is multiplied by a factor between $(1+E)^{-3/2}$ and $(1-E)^{-3/2}$. The exact start lies within $6E<1/32$ in the step norm.

Advance by $\Delta t=\min(T-t_0,\theta/\lambda)$. Since $|(1/\omega)'|\le4M+2$ and $\omega(t_0)\Delta t\le2\theta$, the frequency stays within a factor two of its initial value. So do all separations, by the logarithmic derivative bound. Every full step consumes at least $\theta/8$ of $A$.

Compute the local endpoint from the stored center to normalized error $2^{-P}$, including rounding. In step units the new error is at most $12E+2^{-P}$. Conversion to the next true relative units costs at most a factor 32 since $d_{ij}/r_{ij}(t_0+\Delta t)\le4$ and $\lambda/\omega(t_0+\Delta t)\le8$. Thus
$$
 E_{\rm next}\le512E+32\cdot2^{-P}.
$$
Start from exact data. For a trial budget $N$ steps use $P=p+10N+30$. The geometric sum keeps every error below $2^{-p-10}$ through step $N$, closing the induction even on a trial that runs out of steps. Round final norms by rational square-root bisection to the remaining tolerance. Double $N$ from 1 and restart from the input until a trial finishes. A budget $1+\lceil8A/\theta\rceil$ suffices. This also bounds the total number of steps over all trials up to a constant factor.

## 4. Bit cost of a step

Here are details to rule out a hidden real-arithmetic oracle. Take order $n=P+4$. Round the two independent output position vectors to the dyadic mesh $2^{-P-6}\min d_{ij}$, and velocities to the same mesh times $\lambda$. Compute their coordinates before rounding within one mesh unit. By subtraction and dimension at most three this, together with the Taylor tail, costs less than $2^{-P}$ in the step norm. Every restart thus has rational data of bit length $O(L+A+P+1)$ per coordinate. Nonfinal time increments are dyadic powers, so the sum has polynomial bit length too. The shortened last step is rational.

For clarity, Taylor coefficients can be computed exactly before final evaluation. Adjoin three variables $q_{ij}$ with initial values $d_{ij}/\hat r_{ij}$, obeying
$$
 q'_{ij}=-q_{ij}^3 U_{ij}\cdot W_{ij}.
$$
Substitute $f(x_{ij})=U_{ij}q_{ij}^3/d_{ij}^2$ into the accelerations. This is a fixed-dimensional degree-at-most-five polynomial system with rational coefficients. Its real solution has the required inverse lengths by differentiation and uniqueness. Each initial radical is a positive square root of a rational. Compute in the eight-dimensional rational algebra generated by symbols $z_a$ with $z_a^2=c_a$ for the three rational radicands $c_a$. The homomorphism evaluating positive roots suffices even when the roots are dependent. No division by algebra elements is required.

For an explicit size bound, expand the polynomial field in these rational coordinates using the multiplication table. Its coefficients and the starting entries have polynomial bit length. Take an integer $B\ge2$ divisible by all their denominators and bounding their absolute values, with polynomial bit length. In the recursion
$$
 (j+1)Y_{j+1}=[s^j]F\left(\sum_{i=0}^{j}Y_i s^i\right)
$$
the entries of $Y_j$ have denominators dividing $j! B^{5j+1}$. Indeed for a monomial of degree $b\le5$ the indices sum to $j$, the product of their factorials divides $j!$, and the exponent including the coefficient is at most $5j+b+1$. For magnitude, expand the recursion into rooted ordered trees. Each term at order $j$ uses $j$ field coefficients and at most $4j+1$ initial entries, with divisors at least one. Bounded arity and a fixed number of labels give at most $C^{j+1}$ trees for an absolute $C$. Thus each rational entry has polynomial bit length. Fixed-degree series multiplication computes the recurrence in polynomially many rational operations without enumerating trees, reducing fractions as needed. Intermediate products and partial sums obey the same polynomial size bounds.

Evaluate the degree-$n$ truncation at the rational step, still in the eight coordinates, and undo the rational scales. All entries have polynomial bit length. Each resulting expression is a sum of at most eight rational multiples of products of at most three roots. Bisection of the roots to polynomially many bits therefore suffices for the stated absolute mesh error, even under cancellation. For example if every coefficient and root is at most $2^b$ in magnitude, root error $2^{-h}$ for $h\ge1$ gives total absolute error at most $2^{3b+8-h}$ by telescoping each product, for $b\ge1$. This proves the bit bound.

## 5. What the hardness result implies

Doron-Arad and Mossel, [The Three-Body Problem is Computationally Hard](https://arxiv.org/pdf/2612.22767), Definition 1, Theorem 1 and Corollary F.3, give a PSPACE-hard multiplicative distance prediction problem, even at fixed target time for collision-free planar data. Use the explicit rational encoding in that paper. A constant-precision relative approximation from this theorem, say $p=2$, is sufficient for their allowed factor.

**Conditional conclusion.** Assuming their reduction and $\mathrm P\ne\mathrm{PSPACE}$, no polynomial in $L$ bounds $A$ throughout the image of their fixed-time reduction from a PSPACE-complete language. Otherwise the algorithm above composed with that reduction would decide the language in polynomial time. Equivalently, for each polynomial bound there are arbitrarily long reduced instances exceeding it. This is a worst-case statement. It gives neither a per-instance lower bound nor a proof of the complexity-class separation. Succinct scientific exponents do not satisfy the explicit rational bit-length hypotheses used here.

For $b>0$, the transformation
$$
 \tilde t=bt,\qquad \tilde x_i(\tilde t)=b x_i(\tilde t/b),
 \qquad \tilde m_i=bm_i
$$
preserves the equations with fixed $G$. Velocities are unchanged, accelerations scale by $1/b$, and $\tilde\omega(\tilde t)=\omega(t)/b$. Thus $\tilde A=A$. With rational $b=1/T$ one can make the endpoint time one at polynomial cost in the explicit encoding, rescaling distances accordingly. Multiplicative error is unchanged for a fixed factor, although changing input length may change a length-dependent tolerance.

**Why this is only an upper bound.** For $G=1$, take masses $1,6,1$ at $(-1,0),(0,0),(1,0)$ with initial velocities given by rigid rotation at angular speed $5/2$. The inward acceleration at either endpoint is $6+1/4=(5/2)^2$, and the middle body's force cancels. All distances stay constant while $A\ge(5/2)T$. Taking $T=2^n$ and then applying $b=2^{-n}$ yields fixed-time rational instances with $O(n)$ bits, exponentially large $A$ and trivial distances. Accumulated local dynamical time bounds the cost of one prediction method. Its value alone cannot certify irreducible computational depth, nor does a Newtonian argument derive time without a pre-existing time parameter.
