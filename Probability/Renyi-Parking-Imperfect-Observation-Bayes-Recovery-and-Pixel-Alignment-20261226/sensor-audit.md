# Coarse additive measurements and the best last-car decision

**Independent mathematical check, 26 December 2026.** Both constants in the proposed Gaussian and unit-uniform laws survive this check. The proof below also gives a family of exponents indexed by the vanishing orders of a compactly supported density, and a second family for exponential power tails. The asymptotics concern the limiting Poisson experiment, taking the scaled error amplitude to infinity **after** the long-street limit. Section 5 checks the fixed-amplitude Gaussian passage from finite streets. These are proposed mathematical proofs without machine verification or a separate priority search.

## 1. Setup and results

In the notation of the observation audit let $r$ be the true scaled free width. The Poisson process has intensity $dr$ on positive rates, with independent times of laws $\operatorname{Exp}(r)$. A uniform variable $V\in[0,1]$ gives the split of the free width. Use error-amplitude units for the observation. A point of rate $r$ has observed pair

$$
 (a,b)=s(V,1-V)+(E_0-E_-,E_+-E_0),\qquad s=r/\lambda,
$$

where all three errors are independent and identically distributed. The draws at distinct points are independent. Denote the density of this pair by $K_s$ and put $k=K_0$. The observer has both coordinates of every point. Let $S(\lambda)$ be the optimal probability of identifying the largest time.

The rule selecting the smallest sum $a+b$ attains each of the following asymptotic equivalents for $S$.

* For standard normal errors,

$$
 S(\lambda)\sim \frac{\sqrt{\log\lambda}}{\lambda}.
$$

* For uniform errors on any interval of length one,

$$
 S(\lambda)\sim
 \frac{6^{2/3}\Gamma(2/3)}3\,\lambda^{-2/3}.
$$

* More generally take a probability density on $[0,1]$ of the form

$$
 f(x)=x^p(1-x)^q g(x),\quad p,q\ge0,
$$

where $g$ is positive and continuously differentiable on the closed interval. Put

$$
 m=p+q+1,\quad
 \kappa=g(0)g(1)\int_0^1 x^p(1-x)^q\,dx,
 \quad D=\frac{\kappa}{(m+1)(m+2)}.
$$

Then

$$
 S(\lambda)\sim (m+1) D^{1/(m+2)}
 \Gamma\left(\frac{m+1}{m+2}\right)
 \lambda^{-(m+1)/(m+2)}. \tag{1}
$$

When $p=q=0$ this gives the uniform constant multiplied by $(f(0)f(1))^{1/3}$. A density proportional to $x(1-x)$ gives exponent $4/5$. The middle observation participates in the joint likelihood, yet the leading optimal score in these families depends only on the two exterior errors.

## 2. An insertion bound valid for arbitrary decisions

The winning rate and time have joint density

$$
 r e^{-rt-1/t}\,dr\,dt.
$$

Indeed the absence of competitors with time above $t$ has probability $e^{-1/t}$. In particular $1/t$ has the unit exponential law, and the winning rate has mean two. Conditional on $r,t$ the other observed points form an independent Poisson process $\mathcal N_t$ with intensity density

$$
 v_t(y)=\lambda\int_0^\infty(1-e^{-\lambda st})K_s(y)\,ds,
 \qquad y=(a,b). \tag{2}
$$

For a fixed decision rule let $F_t(y)$ be its probability of selecting the point inserted at $y$, averaged over $\mathcal N_t$ and any decision randomization. For any measurable region $G$ and nonnegative function $h$, the Poisson insertion formula gives

$$
 \int_G F_t(y) v_t(y) h(y)\,dy
 \le \mathbb E\sup_{y\in\mathcal N_t\cap G} h(y), \tag{3}
$$

with empty supremum zero. The left side is the expected weighted number selected by the rule on the competing process alone. Taking $h=1$ gives a bound of one. Taking $h=k/v_t$ gives a sharper estimate near the edge of the support. In particular one may optimize conditionally on $t$ in this upper bound even though the actual decision does not know $t$.

In all three cases $\|K_s-k\|_1\le C s$. For the compact family the zero extension of $f$ has bounded variation, including when it jumps at an endpoint. The same variation bound holds for the standard normal density. Conditional on $E_0$ and $V$, shift the two independent outside errors separately and apply the $L^1$ translation bound for bounded variation, then average. Thus replacing the winning density $K_{r/\lambda}$ by $k$ costs at most $O(1/\lambda)$ in success uniformly over rules after integrating in $r,t$. Only the winning density is replaced. We keep (2) unchanged.

For lower bounds let $H$ be the distribution function of $E_+-E_-$, with density $h_0$. The smallest-sum rule is well defined, since the mean number of points below any fixed sum is finite and tends to zero at minus infinity. With the winning density replaced, the competing mean count below the inserted sum $b_0$ is at most $\lambda\int_{-\infty}^{b_0}H(x)\,dx$, dropping the survival factor in (2). Consequently the actual success of the smallest-sum rule is bounded below by

$$
 \int_{\mathbb R}h_0(b_0)
 \exp\left[-\lambda\int_{-\infty}^{b_0} H(x)\,dx\right]db_0-O(1/\lambda).
 \tag{4}
$$

For the upper bounds we may restrict to $t\ge1/(3\log\lambda)$, losing probability only $\lambda^{-3}$.

## 3. Gaussian errors

Use the observed sum $B=a+b$ and difference $J=a-b$. Let $\phi_v$ denote the centered normal density of variance $v$. At zero signal the two coordinates are independent with variances two and six. At signal $s$, the sum shifts by $s$, and the difference shifts uniformly on $[-s,s]$. Thus, taking densities in these coordinates,

$$
 \frac{K_s(B,J)}{k(B,J)}
 =e^{Bs/2-s^2/4}\,
 \frac{1}{2s}\int_{-s}^s e^{Ju/6-u^2/12}\,du
 \ge e^{Bs/2-s^2/3}.
$$

The symmetric average of $e^{Ju/6}$ is at least one. This bound is uniform even in an extreme observed difference.

Fix $\epsilon>0$. Under $k$ the region $B<-2(1+\epsilon)\sqrt{\log\lambda}$ has mass $o(\sqrt{\log\lambda}/\lambda)$. Elsewhere, writing $A=(1+\epsilon)\sqrt{\log\lambda}$,

$$
 \frac{v_t}{k}
 \ge \lambda\int_0^\infty (1-e^{-\lambda st}) e^{-As-s^2/3}ds
 \ge \lambda\left(\frac{1+o(1)}A-\frac1{\lambda t}\right).
$$

Substitute $u=As$ for the main term. The time cutoff makes the subtracted term negligible. Equation (3) with $h=1$ and then $\epsilon\downarrow0$ prove the upper bound with leading coefficient one.

For (4), $H$ is the variance-two normal distribution function and $G(b)=\int_{-\infty}^b H(x)dx$. As $x\to\infty$,

$$
 H(-x)\sim 2\phi_2(x)/x,\qquad
 G(-x)\sim 4\phi_2(x)/x^2 .
$$

For example write these quantities as $\int_0^\infty \phi_2(x+u)du$ and $\int_0^\infty u\phi_2(x+u)du$, then scale $u$ by $2/x$. For every fixed $z>0$, $b=G^{-1}(z/\lambda)$ satisfies $-b\sim2\sqrt{\log\lambda}$ and $\phi_2(b)/H(b)\sim\sqrt{\log\lambda}$. Change variables $z=\lambda G(b)$ in (4). Dividing by $\sqrt{\log\lambda}/\lambda$, Fatou's lemma gives liminf at least $\int_0^\infty e^{-z}dz=1$. This matches the upper bound.

## 4. Compact errors and the negative-sum boundary

Write $f$ as in Section 1 and extend it by zero. The density of the two differences at zero signal is

$$
 k(a,b)=\int f(z)f(z+a)f(z+a+b)\,dz .
$$

Its support is the closed hexagon $\max(|a|,|b|,|a+b|)\le1$. For the uniform law

$$
 k(a,b)=[1-\max(|a|,|b|,|a+b|)]_+.
$$

In the negative quadrant write $a=-l$, $b=-1+l+U$, giving $0<U<1$, $0<l<1-U$. The Jacobian is one. Substitution of $z=1-w$ gives

$$
 k(-l,-1+l+U)=\int_0^U f(1-w)f(1-w-l)f(U-w)\,dw.
$$

Consequently $k\le C U^m$ and, uniformly for $l\in[\epsilon,1-\epsilon]$ as $U\downarrow0$,

$$
 k=(1+o(1))\kappa f(1-l) U^m.
$$

The marginal density of the sum at $-1+U$ is $h_0(-1+U)\sim\kappa U^m$ since the middle factor is absent there. Thus (4), restricted to this endpoint, gives the constant in (1). In detail the integrated distribution function at $-1+U$ is asymptotic to $D U^{m+2}$. Substitute $U=\lambda^{-1/(m+2)} z$ and apply Fatou's lemma. The resulting constant is

$$
 \int_0^\infty \kappa z^m e^{-Dz^{m+2}}dz
 =(m+1)D^{1/(m+2)}\Gamma\left(\frac{m+1}{m+2}\right).
$$

We next show why the two-dimensional measurement cannot improve this leading term.

### Interior of the negative edge

Put $\delta=\lambda^{-1/(m+2)}$, $U_0=\log^2(\lambda)/\lambda$. For fixed $\epsilon>0$ restrict first to the negative quadrant, $l\in[\epsilon,1-\epsilon]$, $U_0\le U\le\sqrt\delta$. Subtracting the signal $s(V,1-V)$ replaces $U$ by $U-s$ and $l$ by $l+sV$. Hence $K_s=0$ for $s>U$ and

$$
 K_s=(1+o(1))\kappa f(1-l)(U-s)^m\quad(0\le s<U)
$$

uniformly in this region. The deleted integral involving $e^{-\lambda st}$ in (2) is at most a fraction $(m+1)/(\lambda tU)=o(1)$ of the leading integral. Thus

$$
 v_t=(1+o(1))\frac{\lambda\kappa f(1-l)}{m+1} U^{m+1},
 \qquad
 k/v_t=(1+o(1))\frac{m+1}{\lambda U}. \tag{5}
$$

For uniform errors this calculation is exact before the asymptotic simplification. In the whole negative quadrant $K_s=(U-s)_+$ and
$v_t=\lambda U^2/2-U/t+(1-e^{-\lambda tU})/(\lambda t^2)$.

Projecting the competing process in this region onto $U$ gives intensity bounded by $(1+o(1))\lambda\kappa U^{m+1}/(m+1)$, since $\int_0^1 f(1-l)dl=1$. Enlarge it to the process with this latter density on all $U>0$. Its minimum $W$ has $(1+o(1))\lambda D W^{m+2}$ distributed as a unit exponential, where the deterministic intensity multiplier is chosen as an upper bound tending to one. Larger intensity can only increase the supremum of $1/U$. By (3) and (5) the success contribution here is at most

$$
 (1+o(1))\frac{m+1}{\lambda}\mathbb E[1/W]
 =(1+o(1))(m+1)D^{1/(m+2)}
 \Gamma\left(\frac{m+1}{m+2}\right)\delta^{m+1}.
$$

The expectation of the reciprocal minimum is important. Replacing it with the reciprocal of a typical minimum would change the coefficient.

### Remaining edges

Here is a lower bound on $K_s$ robust to all the endpoint powers. Whenever $x,y\ge0$ and $(a-2x,b-2y)$ is in the hexagon,

$$
 k(a-x,b-y)\ge c_1 k(a,b) \tag{6}
$$

for a positive constant depending only on $f$. Choose a triple in $[0,1]^3$ with consecutive differences $a-2x,b-2y$. Average it with each triple $(z,z+a,z+a+b)$ occurring in the integral for $k(a,b)$. The new triple has differences $a-x,b-y$. Each new coordinate is at least half the old one and its distance to one is at least half the old distance to one. Thus the density product decreases by at most a fixed factor because $p,q\ge0$ and $g$ is bounded above and below. The integration Jacobian is $1/2$. This proves (6).

For $a,b<0$, (6) applies to every split of $s\le U/2$. Therefore $v_t/k\ge c_2\lambda U$ for $U\ge U_0$, using just $s\in[U/4,U/2]$. For $U>\sqrt\delta$ the contribution is $O(1/(\lambda\sqrt\delta))=o(\delta^{m+1})$ by (3). For $U<U_0$ the inserted mass is $O(U_0^{m+1})=o(\delta^{m+1})$. Near the two ends of the edge, $l\notin[\epsilon,1-\epsilon]$, split at $U=B\delta$ with fixed $B>1$. The smaller widths have inserted mass $O(\epsilon B^{m+1}\delta^{m+1})$, and the larger cost at most $C\delta^{m+1}/B$ by (3). Send $\epsilon\downarrow0$ and then $B\to\infty$.

For $a,b\ge0$ apply (6) to all splits of $s\le1/2$. This gives $v_t/k\ge c_3\lambda$ and contribution $O(1/\lambda)$.

For $a<0\le b$ put $A=1+a$. The first two error factors in $k$ and boundedness of the third give $k\le C A^m$, by the same endpoint integral as above. For $s\le A/2$, (6) applies to all splits, giving $v_t/k\ge c_4\lambda A$ when $A\ge U_0$. For $A\le s\le b/2$ the splits with $sV\le A/2$ also satisfy (6). Indeed $a-2sV\ge-1$, $b-2s(1-V)\ge0$, and the sum remains in $[-1,1]$. The split probability is $A/(2s)$. Thus for $b\ge2A$ and $A\ge U_0$ there is an additional bound

$$
 v_t/k\ge c_5\lambda A\log(b/(2A)). \tag{7}
$$

This logarithmic gain prevents a second leading contribution from shrinking a single measured increment.

To make the comparison uniform set $A_-=\delta/\sqrt{\log\lambda}$ and $A_+=\delta\sqrt{\log\lambda}$. The region $A<A_-$ has mass $O(A_-^{m+1})$, and $A\le A_+$ with $b<\sqrt\delta$ has mass $O(\sqrt\delta\, A_+^{m+1})$, both $o(\delta^{m+1})$. For $A>A_+$ the first bound suffices. In the remaining region the logarithm in (7) is bounded below by a positive multiple of $\log\lambda$, so the reciprocal ratio is $O(\delta^{m+1}/\sqrt{\log\lambda})$. Apply (3) in both regions. Reflection of the triple and replacement of the error by $1-E$ deals with $b<0\le a$, interchanging the endpoint exponents. This proves the compact upper bound. Substituting $m=1$, $\kappa=1$ gives precisely $6^{2/3}\Gamma(2/3)/3$ in the unit-uniform case.

## 5. Passage to the Gaussian experiment from finite streets

The bounded-error proof in the observation audit needs an additional truncation for a Gaussian sensor. A truncation of **all** measurement errors at a fixed level would fail as $L$ grows. The following argument only truncates selected triples. It applies at fixed $\lambda_L=cL d_L\to\lambda\in(0,\infty)$.

For the finite street let $M=cL$. Use the original units for the scaled sums in this section, namely $v=r+\lambda_L(E_+-E_-)$. Select centers with $v\le H$ as in the observation audit, ignoring a fixed strip near the physical walls. If the positions are sorted after measurement, the probability of any swap is at most $O(L)\Pr(|E|>1/(3d_L))=o(1)$ since true starts are separated by at least one. One may therefore retain true order with vanishing TV cost. The strip decision can also use measured positions with a fixed margin, since the maximum displacement tends to zero in probability.

A bulk three-rod run with free lengths $x,y$ has space density bounded by
$C[(x+y)^{-1}+(1+|\log x|)(1+|\log y|)]$ by the orientation calculation in the observation audit. Integrating over $x+y\le R/M$ and the street gives a uniform expected count bound

$$
 C(1+R+R^2),\qquad R\ge0.
$$

For $1\le R\le M$ the two terms are at most $CR$ and $C R^2(1+\log M)^2/M$, and for $R>M$ capacity suffices. Smaller $R$ are covered by monotonicity. The errors used for a specified center have their original three independent laws in this expectation.

If any of its three errors exceeds $B$ in absolute value and the center passes the measurement cutoff, its true $r$ is at most $R=H+C_6(|E_-|+|E_+|)$ for a fixed $C_6$ and positive $H$. Consequently the probability of any such selected bulk center is at most

$$
 C\mathbb E[(1+R+R^2)\mathbf1_{\max(|E_-|,|E_0|,|E_+|)>B}],
$$

which vanishes as $B\to\infty$ uniformly for large $L$. Use the corresponding event of no such center as one extra bit of oracle information in the conditional calculation. On that event, conditional on the photograph and the exterior, all selected error triples are individually truncated to $[-B,B]^3$ and the admissible regions still factor. The proof of the observation audit now applies with the restricted error measure. The approximation to these truncated kernels after forgetting the extra bit costs at most the exceptional probability plus the previous errors. If a truncated normalizer is zero off the good event one may assign an arbitrary probability kernel there.

For the mark process, first retain only triples passing both the measurement cutoff and the error truncation. They have uniformly bounded true widths in scaled coordinates. The block argument gives a Poisson approximation with the same restricted measure. The omitted probability in the limit is bounded by integrating the indicator of the bad errors times the true rate intensity up to $R$, and vanishes as $B\to\infty$. Thus the joint limiting experiment with marks and times is recovered on the measured window. For the final removal of $H$, the true winner has tight scaled width and its own errors are independent of its identity before measurement. The probability it misses the measured window tends to zero in the successive limits. This proves the Gaussian passage. It does not assert a sharp error rate for simultaneous growth of the street and the scaled sensor noise.

## 6. A second proof route for the normal law and an extension

For independent errors with density proportional to $\exp(-|x|^p/p)$, $1\le p<\infty$, the same sum decision gives the optimal leading score

$$
 S(\lambda)\sim
 \frac{(p\log\lambda/2)^{(p-1)/p}}{\lambda}. \tag{8}
$$

This parameter $p$ is independent of the compact density notation above. In particular the Gaussian constant in Section 3 follows from a separate argument without independence of the sum and difference. The Gaussian finite-amplitude truncation also works for these tails.

For $p>1$ fix $\eta>0$ and in
$k(a,b)=\int f(z-a)f(z)f(z+b)dz$ restrict to exterior errors $x=z-a$, $y=z+b$ satisfying

$$
 (|x|^p+|y|^p)/p\le(1+\eta)\log\lambda .
$$

Denote the restricted density by $k_*$. The omitted mass is $o(1/\lambda)$ since the left side has gamma law of shape $2/p$ and rate one. In $K_s$ the same exterior coordinates in the integrand become $x+sV,y-s(1-V)$. The mean increase in $(|x|^p+|y|^p)/p$ is at most

$$
 \frac s2\left[(|x|+s)^{p-1}+(|y|+s)^{p-1}\right]
 \le s(A+s)^{p-1},\qquad
 A=(p(1+\eta)\log\lambda/2)^{1/p}.
$$

The first inequality integrates the derivative along each displacement. The second uses the power-mean and triangle inequalities. Jensen's inequality for the exponential yields $K_s\ge e^{-s(A+s)^{p-1}} k_*$. Integrating (2) over $0<s<B/A^{p-1}$ for fixed $B$ shows $v_t/k_*\ge (1-e^{-B}-o(1))\lambda/A^{p-1}$ uniformly on the time range of Section 2. Apply (3), let $B\to\infty$ and then $\eta\downarrow0$. The replacement error $O(1/\lambda)$ is smaller than the proposed leading order for $p>1$.

For the lower bound let $I(x)=2(x/2)^p/p$. The difference density satisfies

$$
 h_0(-x)\sim C_p x^{1-p/2} e^{-I(x)}
 \qquad(x\to\infty)
$$

for a positive constant $C_p$. Indeed substitute $z=xu$ in the convolution of the two densities. The exponent divided by $x^p$ is $(|u|^p+|1-u|^p)/p$, with unique minimum at $1/2$ and strictly positive second derivative there. The ordinary Laplace estimate applies in a neighborhood of the minimum. On its complement the positive gap above the minimum and integrability of the exponential at scale one bound the remainder exponentially. Integrating twice gives $H(-x)\sim h_0(-x)/I'(x)$ and $G(-x)\sim h_0(-x)/I'(x)^2$, with $G$ as in Section 3. For example substitute $I(x)$ in the integrals of the comparison function to reduce to upper gamma tails. Thus $-G^{-1}(z/\lambda)\sim 2(p\log\lambda/2)^{1/p}$ for fixed positive $z$, and the transformed integrand in (4) gives (8) by the same Fatou argument.

At $p=1$ one needs a stronger replacement estimate. In this case $e^{-s}k\le K_s\le e^s k$ by the triangle inequality. The winning rate is a product of independent unit-rate gamma variables of shapes two and one, by changing variables to $rt$ and $1/t$. The probability it exceeds $(4\log\lambda)^2$ is at most $(2+4\log\lambda)\lambda^{-4}$. Off that event the replacement of the winning density has a multiplicative $1+o(1)$ error. Also (2) gives $v_t/k\ge\lambda(1-1/(1+\lambda t))$. This proves the upper constant one. The difference density now equals $(1+x)e^{-x}/4$ at $-x$, $x>0$, so $h_0(-x)/H(-x)\to1$. The lower-bound argument of (4) with the multiplicative replacement proves (8) also at this endpoint.

## Numerical check on the quadrature

In a quadrature using $u=\lambda G(b_0)$, the uniform-error leading integrand after extracting $e^{-u}$ is proportional to $u^{-1/3}$. Ordinary fixed-order Laguerre quadrature can therefore retain a visible relative error as $\lambda$ grows. In the outer integral, generalized Laguerre nodes with parameter $-1/3$ and weights multiplied by $u^{1/3}$ preserve the desired integral and account for that endpoint behavior. This is a numerical consideration separate from the proof.
