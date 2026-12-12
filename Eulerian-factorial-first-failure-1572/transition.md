# A log 3 transition for the repeated-factor Eulerian transform

Use the [same polynomials](theorem.md)
$$
 P_n(x)=\sum_{k=1}^n \binom{n-1}{k-1}\frac{t^{n-k}}{k!}E_k(x),
 \qquad E_k(x)=\sum_{j=1}^k A(k,j)x^j,
$$
where $A(k,j)$ counts permutations with $j-1$ descents. Here $t=t_n=n\tau>0$, $L=\log\tau$ and $L/n\to\rho$ with $0<\rho<\infty$. We use the coordinate of the [zero-array theorem](asymptotic.md):
$$
 x=1+\tau L^2u^2,\qquad \Re u>0.
$$

**Theorem.**

* For $0<\rho<\log 3$, there are at least $c_\rho n$ simple nonreal conjugate pairs for all sufficiently large $n$, with $c_\rho>0$. They can be found with $u$ in a fixed compact subset of the open right half-plane, in particular a positive distance from the imaginary axis.
* For $\rho\ge\log 3$, every such compact set is eventually zero-free.
* For $\rho>\log 3$, all zeros are eventually simple and real: zero and $n-1$ zeros below $-1$. In fact this last conclusion holds for each $n\ge1024$ and $t\ge 3^n$, without a rate limit hypothesis.
* At $\rho=\log 3$ the rate alone does not determine eventual real-rootedness. The preceding sufficient condition covers $t_n=3^n$, but another sequence at the same rate has a number of simple nonreal pairs tending to infinity.

This concerns the repeated-factor family, not an ordinary or weighted Eulerian matrix square. The new nonreal pairs above the earlier range $0<\rho<\log 2$ need not approach the positive ray. We give no full description of critical sequences.

## 1. An exact harmonic maximum

We recall the estimates proved in §§1–2 of the [zero-array theorem](asymptotic.md). Put $F_n(v)=L_{n-1}^{(1)}(-v/n)/n$ using the associated Laguerre polynomial. For $|x|>1$,
$$
 \frac{P_n(x)}{t^{n-1}(x-1)^2}=\sum_{r\ge1} T_r,\qquad
 T_r=r x^{-r}F_n(r(x-1)/\tau).
$$
On compact subsets of $\Re u>0$, each fixed $L^{-1}\log T_r$ converges holomorphically to $\Phi_r(u)=G_\rho(\sqrt r\,u)-r$, with branches real on the positive axis. The sum over $r\ge R$ is $O_R(e^{-LR/2})$ there for all sufficiently large fixed $R$. This uses $|x|\ge e^L$ eventually and $|F_n(v)|\le e^{2\sqrt{|v|}}$.

Write
$$
 g(w)=\rho G_\rho(w/\rho),\qquad
 q(w)=\frac{2w}{\sqrt{w^2+4}+w},\qquad \Re w>0,
$$
taking the principal square root. Thus $q^2=w^2(1-q)$, and $q$ never equals 0 or 1 in this domain. By the positive-axis saddle formula (5) there and analytic continuation,
$$
 g(w)=q(w)-\log(1-q(w)),\qquad g'(w)=2q(w)/w.
$$
Indeed $q=\rho p$ there, and the integral in (5) after scaling is $-(1-q)\log(1-q)-q$; the log branch is real on the positive axis.

For $\lambda>1$, define $H_\lambda(w)=\Re[g(\sqrt\lambda w)-g(w)]$. Then
$$
 \sup_{\Re w>0} H_\lambda(w)=\log(2\lambda-1),
 \qquad H_\lambda(w)<\log(2\lambda-1)\quad(\Re w>0).
 \tag{1}
$$
To prove this, extend $\Re g=\Re q-\log|1-q|$ continuously to the imaginary axis from the right. At infinity $q=1-w^{-2}+O(|w|^{-4})$ uniformly up to that boundary, by expanding the square root as $w\sqrt{1+4/w^2}$. Hence $H_\lambda\to\log\lambda$ uniformly. On the boundary, let $a(y)=\Re q(iy)$ for $y\ge0$. The quadratic formula gives
$$
 a(y)=
 \begin{cases}
 y^2/2,&0\le y\le2,\\
 2/(1+\sqrt{1-4/y^2}),&y\ge2 .
 \end{cases}
$$
For $y\le2$ one has $|1-q(iy)|=1$; for $y\ge2$, $q(iy)=a(y)$. Away from the two breakpoints $2/\sqrt\lambda,2$, the derivative of $H_\lambda(iy)$ with respect to $\log y$ is
$2[a(\sqrt\lambda y)-a(y)]$. The difference is positive below the first breakpoint, negative above the second and strictly decreasing between. Its unique zero there occurs at
$$
 y^2=\frac{4\lambda}{2\lambda-1},\qquad
 a(y)=a(\sqrt\lambda y)=\frac{2\lambda}{2\lambda-1}.
$$
Thus the maximum is $-\log(a(y)-1)=\log(2\lambda-1)$. Conjugation handles $y<0$. The maximum principle on large half-disks and nonconstancy give the strict interior assertion; continuity from the right gives sharpness.

## 2. Crossings away from the real axis

We have
$$
 \Re(\Phi_{r+1}-\Phi_r)
 =\rho^{-1}H_{1+1/r}(\rho\sqrt r\,u)-1.
$$
For $\rho\ge\log 3$, (1) makes all these differences strictly negative, even at equality of rates. On a fixed compact set, finitely many strict gaps and then the uniform tail estimate show $T_1$ dominates the sum of all others in modulus for large $n$. Indeed $|T_1|\ge e^{-CL}$ there for some fixed $C$, and $R$ can be chosen larger than $2C+2$. This proves local zero-freeness. It says nothing directly about zeros approaching $\Re u=0$ or escaping compact sets.

The earlier theorem already proves the nonreal count for $0<\rho<\log2$, in a fixed disk about its positive crossover. Suppose now that $\log2\le\rho<\log3$. For all $r\ge2$ the differences above are strictly negative by (1). For $r=1$ the difference is positive at some interior point in the upper right quadrant by the sharp boundary maximum, and negative sufficiently close to zero in the same quadrant. Join those points by a segment there. At a zero $u_0$ of the difference on this segment, exactly terms 1 and 2 tie at the top.

Set $h=\Phi_2-\Phi_1$. Its derivative
$$
 h'(u)=\frac{2}{\rho u}\,[q(\rho\sqrt2\,u)-q(\rho u)]
$$
never vanishes: $q$ determines the squared argument by its quadratic equation. Take a small closed disk about $u_0$ wholly inside the upper right quadrant with a strict uniform gap from both leading exponents to all remaining ones, using the uniform tail as before. There, writing $h_n=L^{-1}\log(T_2/T_1)$,
$$
 T_1^{-1}\sum_{r\ge1}T_r=1+e^{Lh_n(u)}+O(e^{-\kappa L}),\qquad \kappa>0,
$$
with a uniform holomorphic error. Shrink the disk so that eventually $|h_n'-h'(u_0)|<|h'(u_0)|/2$ there. Integration on segments makes $h_n$ injective, even though the reference derivative can be complex. By uniform convergence and Rouché on the boundary its image contains a fixed disk about $h(u_0)$, which is purely imaginary. In the coordinate $v=Lh_n(u)$ this gives a disk of radius $\eta L$ centered on the imaginary axis, for some fixed $\eta>0$. At least a positive constant times $L$ disjoint radius-$1/4$ disks centered at $(2k+1)\pi i$ lie inside it. On their circles $|1+e^v|$ has a uniform positive lower bound by periodicity, so Rouché gives exactly one zero with multiplicity in each. They give distinct simple upper-half-plane zeros in $x$, since the coordinate is injective with nonvanishing derivative and $\Im x=2\tau L^2\Re u\Im u>0$. Conjugation gives the pairs, and $L/n\to\rho>0$ gives the claimed order.

## 3. Global real-rootedness above the transition

Let $B_j(y)=L_j^{(1)}(y)$, so $B_0=1$, $B_{-1}=0$ by convention. Use the $n$ positive simple zeros $y_i$ of $B_n$, in increasing order; positivity and simplicity follow from the orthogonality argument in §1 of the [zero-array theorem](asymptotic.md). The expansion
$$
 B_j(y)=\sum_{k=0}^j \binom{j+1}{k+1}(-y)^k/k!
$$
gives $\sum_i 1/y_i=-B_n'(0)/B_n(0)=n/2$, so $y_i\ge2/n$. We use the identities
$$
 y B_j=(2j+2)B_j-(j+1)B_{j+1}-(j+1)B_{j-1},
 \qquad yB_n'=nB_n-(n+1)B_{n-1},
$$
both immediate by coefficient comparison. Apply the first recurrence at $y,z$, cross-multiply by the other $B_j$, subtract, divide by $j+1$ and sum from $0$ to $n-1$. The resulting telescoping identity is
$$
 (y-z)\sum_{j<n}\frac{B_j(y)B_j(z)}{j+1}
 =B_{n-1}(y)B_n(z)-B_n(y)B_{n-1}(z).
$$
Taking $z=y_i$ and then $y\to y_i$ gives
$$
 \sum_{j<n}\frac{B_j(y_i)^2}{j+1}
 =-B_n'(y_i)B_{n-1}(y_i)=\frac{n+1}{y_i}B_{n-1}(y_i)^2.
 \tag{2}
$$
Thus $B_{n-1}(y_i)$ alternates in sign by the derivative identity, and
$$
 |B_{n-1}(y_i)|\ge\sqrt{y_i/(n+1)},\qquad
 \max_{j<n}|B_j(y_i)/B_{n-1}(y_i)|\le M_i:=\sqrt{n(n+1)/y_i}.
$$

The exact dilation formula is
$$
 B_{n-1}(r y)=\sum_{j=0}^{n-1}\binom{n}{j+1}r^j(1-r)^{n-1-j}B_j(y).
$$
Indeed, compare coefficients of $(-y)^k/k!$, using
$\binom n{j+1}\binom{j+1}{k+1}=\binom n{k+1}\binom{n-k-1}{j-k}$
and the binomial theorem. For integer $r\ge2$ the sum of the absolute weights is $[(2r-1)^n-(r-1)^n]/r$. Hence
$$
 r|B_{n-1}(r y_i)/B_{n-1}(y_i)|\le M_i(2r-1)^n.
$$

Now suppose $n\ge1024$ and $t\ge3^n$, so $\tau\ge3^n/n$. At $x_i=1-t y_i$ we have $x_i<-1$ and $|x_i|\ge\tau$. In the exterior series,
$$
 T_r(x_i)=\frac{r x_i^{-r}}{n}B_{n-1}(r y_i).
$$
For $r\ge3$ use $2r-1\le5^{(r-1)/2}$, by induction from $r=3$. Uniformly in $i$ this gives
$$
 \sum_{r\ge3}|T_r/T_1|
 \le M_i\sum_{r\ge3}((\sqrt5)^n/\tau)^{r-1}
 \le 2n^4(3/4)^{2n},
$$
since $M_i\le n^2$, $\sqrt5<9/4$ and $n(3/4)^n<1/2$.

For $r=2$ and $y_i\ge n/8$ the dilation bound gives
$$
 |T_2/T_1|\le \sqrt{8(n+1)}\,3^n/(n3^n/8-1)\le 27/\sqrt n\le 27/32,
$$
using $n3^n/8-1\ge n3^n/9$ and $8(n+1)\le9n$. For $y_i<n/8$ use $|B_{n-1}(2y_i)|=n|F_n(-2ny_i)|\le n e^{2\sqrt{2ny_i}}\le n e^n$ instead. Then
$$
 |T_2/T_1|\le 2n e^n\sqrt{n(n+1)/2}\,/\,\tau\le 2n^3(11/12)^n
$$
since $e<11/4$. The last bound and the tail bound $2n^4(3/4)^{2n}$ are each below $1/16$: at $n=1024$ this is direct integer arithmetic, and each decreases thereafter by the consecutive ratio. Likewise $n(3/4)^n<1/2$. At every checkpoint the exterior sum therefore has the sign of $T_1$, alternating with $i$. The prefactor $t^{n-1}(x_i-1)^2$ is positive. The $n-1$ intervening intervals each contain a real zero below $-1$; these and the origin exhaust the degree, so all are simple. This argument is separate from the compact-set statement.

## 4. Critical rate

Choose any increasing sequence $\rho_j\uparrow\log3$ from below with $\rho_1>0$. By the first assertion choose strictly increasing integers $N_j$ so that $t=n e^{\rho_j n}$ gives at least $j$ simple nonreal pairs for all $n\ge N_j$. Use that formula for $N_j\le n<N_{j+1}$, taking any positive values earlier. Then $L/n\to\log3$ yet the number of simple nonreal pairs tends to infinity. Together with $t_n=3^n$ this proves the stated critical distinction, not a classification there.

Run `python3 -B transition-check.py` for exact finite checks of the algebra. The proof of the asymptotic statements does not rely on finite root tests.
