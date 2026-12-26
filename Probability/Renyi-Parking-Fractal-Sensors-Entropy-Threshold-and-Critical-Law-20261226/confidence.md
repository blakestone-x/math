# Biased sensors, rate transitions and a discontinuity for fixed posterior confidence

Independent mathematical check and extension. Here all logs are natural. I use the experiment and notation of the paper, with true signal $x=r(V,1-V)$, $V$ uniform on $(0,1)$, observed mark $Y=x+\lambda D$, $\lambda=aB^n$, $1\le a\le B$, and error law $\nu$ of $D$. For an inserted point let $\Pr_R$ take $r$ uniform on $(0,R)$, for fixed $R>0$. Write $p_R(y)=\pi_y((0,R])$ for the posterior probability under intensity $dr$. Digit probabilities are $P=p^3+(1-p)^3$ at zero and $p(1-p)^2,p^2(1-p)$ at three digits each. Assume $0<p<1$ and $3<B<e^H$, where $H$ is their Shannon entropy.

Use
$$
 d=\log B,\quad A=-\log P,\quad q=p(1-p),\quad C=-\log q,\qquad
 L(t)=\log\sum_v p_v^{1+t},\qquad \chi(t)=-td-L(t).
$$
The unique largest mass is $P$, and $P\ge q$ with equality exactly at $p=1/2$. Thus $A\le C$.

## A further result at fixed posterior confidence

The inserted-point rate for an exponentially small threshold does not always describe a fixed threshold. For every fixed $0<\theta<1$, uniformly along phases,
$$
 \boxed{\displaystyle
 J_\theta(d)=\lim_{n\to\infty}-\frac1n\log\Pr_R\{p_R(Y)\ge\theta\}
 =
 \begin{cases}
 C,&d<A,\\[2pt]
 \min\{C,A(1+\theta)/(1-\theta)\},&d=A,\\[2pt]
 \max_{t\ge0}\chi(t),&d>A .
 \end{cases}}
 \tag{1}
$$
At $\theta=1$ the answer is $C$ throughout. Whenever $1/3<p<2/3$ and $p\ne1/2$, the line $B=1/P$ is in the allowed region and the one-sided limits of (1) there differ. The left limit is $C$, the right limit is $A$. Indeed
$$
 \chi(t)= A-t(d-A)-\log\left(1+\sum_{v\ne0}(p_v/P)^{1+t}\right).
$$
For $d\downarrow A$ from above first take any large fixed $t$ and then let $t\to\infty$. At the line, for biased bits the exponent for fixed confidence has a corner at $\theta=(C-A)/(C+A)$. Thus simply taking $x\downarrow0$ in the rate for $p_R\ge e^{-nx}$ would miss this behavior.

### Easy directions

Use the paper's word count $q_l=(l+1)q^l+Pq^{l-1}$ for a length $l$ block admitting no alternative strictly smaller in both coordinate strings. Separation implies that a witness anywhere in the first $n-O_R(1)$ digits makes the posterior assign positive mass above $R$. This proves an upper probability bound with exponent $C$ for $p_R=1$. Conversely force the first $n+h$ digits to lie in $\{(-1,0),(0,-1)\}$. The cost is $q^{n+h}$. For $h$ fixed sufficiently large, the diameter of a remaining cylinder in signal units is much smaller than $R$. Any alternative first differing within the forced word exceeds the true error in some coordinate by at least $c B^{-h}$ in these units. Take both signal coordinates strictly positive and sufficiently small, in a fixed rectangle. Every compatible error then gives a rate in $(0,R]$. This proves the exponent at confidence one and gives $J_\theta\le C$ at all lower confidences, in the limsup sense.

The paper's posterior moment bound for $t>0$ with $\chi(t)>0$ yields
$$
 \liminf -n^{-1}\log\Pr_R(p_R\ge\theta)
 \ge \sup_{t\ge0}\min(\chi(t),C).
$$
For $R<1$ use the bound at cutoff one by monotonicity and restriction of true signals. This proves (1) when $d<A$. When $d>A$ the lower bound on the exponent is $\chi(t_*)$, where $\chi'(t_*)=0$.

For $d>A$ tilt the first $n$ digits to probabilities proportional to $p_v^{1+t}$ for any $t>t_*$ close to $t_*$. The reversed walk of increments $-\log(Bp_v)$ has negative drift $\chi'(t)$. Under the tilt its exponential sum $\sum_{j=1}^n e^{S_j}$ is tight by the strong law and the iid representation. With tilted probability bounded below, this sum stays bounded by a fixed constant while $S_n=n\chi'(t)+o(n)$. After dividing by the true prefix mass as in the paper, the contribution of rates above $R$ is then bounded. Indeed outer shells obey the paper's shell estimate, and the innermost fixed cylinder has bounded normalized mass and kernel at most $1/R$ on those rates.

Force the next $h$ fine digits to be zero, and choose a signal rectangle with both coordinates between $M B^{-h}$ and $2M B^{-h}$ for a suitable fixed large $M$. Matching those $h$ fine digits gives compatible positive rates of order $B^{-h}$, hence normalized contribution at least $c(BP)^h$ within $(0,R]$. Since $BP>1$, choose fixed $h$ large enough for confidence $\theta$. These extra restrictions have a cost bounded independently of $n$. Undoing the tilt gives exponent at most $\chi(t)-t\chi'(t)$, which tends to $\chi(t_*)$ as $t\downarrow t_*$. This proves the third line.

### A potential estimate at the boundary $BP=1$

Let $k(x)=\mathbf1_{x_1,x_2>0}/(x_1+x_2)$ with the zero convention, and write
$$
 F(y)=\int k(y-z)\nu(dz),\qquad
 \kappa=\int_{\text{first digit of }z\ne0} k(-z)\nu(dz).
$$
The number $\kappa$ is finite by separation and positive by the digit pair $(-1,0),(0,-1)$. Each coordinate marginal is nonatomic by digit separation and independence across scales. Thus
$\int_{\text{first digit}\ne0}k(u-z)\nu(dz)\to\kappa$
as $u\to0$, by dominated convergence. I claim, for every $s>0$,
$$
 \lim_{n\to\infty}-n^{-1}\log
 \int_{\{F(y)\ge sn\}} F(y)\,dy
 =\frac{2 A s}{\kappa}.
 \tag{2}
$$

For the upper probability bound choose a nearest point of the support to $y$ in sup norm, with digits $v_i$, prefix value $z_i$ through digit $i$, $z_0=0$, distance $\Delta$. The support has zero area since $B^2>7$. Ignore its null set. Put
$$
 N=\max(0,\lfloor-\log_B\Delta\rfloor),\qquad
 a_i=\prod_{j=1}^i (B p_{v_j}),\quad a_0=1 .
$$
By first differing digit and homogeneity,
$$
 F(y)=\sum_{i\ge0}a_i Q_i,\qquad
 Q_i=\int_{\text{first digit of }z\ne v_{i+1}}
                 k\big(B^i(y-z_i)-z\big)\nu(dz).
 \tag{3}
$$
The identity holds for any chosen address since a singleton has zero mass. The chosen nearest point and separation imply $Q_i\le C_1\min(1,B^{-i}/\Delta)$. Indeed the distance from $y$ to a competitor is at least $\Delta$, and at least half the distance from the nearest point to the competitor. In particular $F(y)\le C_2(1+N)$. For $i\le N-h$ followed by $h$ zero digits, $|Q_i-\kappa|\le\varepsilon_h\to0$, uniformly, since the argument shift is $O(B^{-h})$.

Let $\rho=\max_{v\ne0} Bp_v<1$. For fixed $h$ the sum of $a_i$ over indices $i$ followed within $h$ positions by a nonzero digit is at most $h/(1-\rho)$. Group by the next nonzero digit, using $a_i\le\rho^{j-1}$ before the $j$th nonzero when it is the next one. Hence
$$
 F(y)\le C_h+(\kappa+\varepsilon_h)\sum_{i=0}^{N-1} a_i .
$$
The area of $\{N\ge k\}$ for $k\ge1$ is at most $C_3(7/B^2)^k$ by the cylinder cover. Hence $N>Kn$ contributes exponentially little to the tail integral, with arbitrarily large exponent by taking $K$ large. On $N\le Kn$, if $F(y)\ge sn$, the first $\lfloor(s/\kappa-\epsilon)n\rfloor$ digits of the nearest point must contain at most a fixed number of nonzero digits for any $0<\epsilon<s/\kappa$. Indeed take $h$ large, then that number large so that $K\rho^{\text{number}}<\epsilon/3$. Otherwise even summing $a_i\le1$ through this prefix and the smaller weights afterward cannot suffice. The same bound implies $N$ is at least this prefix length. The corresponding polynomially many cylinders have neighborhoods of total area at most $\mathrm{poly}(n)B^{-2\lfloor(s/\kappa-\epsilon)n\rfloor}$. The factor $F(y)=O(n)$ does not change the rate.

For the converse, if $\|y\|_\infty\le B^{-m}$, the first $m$ shells along the all-zero address give $F(y)\ge(\kappa-o(1))m$ uniformly, by the same continuity and Cesàro averaging. The omitted shells are nonnegative. Take $m=\lceil(s/\kappa+\epsilon)n\rceil$ and use this square of area $4B^{-2m}$. Its contribution proves (2) as $\epsilon\downarrow0$. This lower bound persists when restricting the kernel to any fixed neighborhood of the origin since that omits a bounded contribution.

### Proof on the line $d=A$

Use $N_0=n-m_R$ coarse digits in the ordinary most-significant-first order, choosing $m_R$ fixed large enough that any compatible discrepancy there gives rate above $R$. Write $z_i$ for their prefix values and $a_i$ for the products in (3), now along the true word. Put $y=Y/\lambda$ and $w=B^{N_0}(y-z_{N_0})$. The outer discrepancy terms have sum $U=\sum_{i<N_0}a_i Q_i$ in (3) and the inner term is $a_{N_0}F(w)$. The $Q_i$ are uniformly bounded by separation, since the true perturbation is small compared with distance to each competing cylinder. If the next $h$ digits are zero and $i+h\le N_0$, then $Q_i=\kappa+O(\varepsilon_h)$ as before, with $\varepsilon_h\to0$. Given the coarse word, $w$ has density
$$
 \frac bR \int k(w-z)\mathbf1_{\{b|w-z|_+\le R\}}\nu(dz),
 \qquad b=\lambda B^{-N_0}=aB^{m_R} ,
$$
where $|x|_+=x_1+x_2$ on the positive quadrant. Its difference from $bF(w)/R$ in absolute value is at most $(b/R)^2$, since an omitted kernel value is at most $b/R$ before multiplying by $b/R$. This is the inserted-point law, including the independent fine tail.

Let $u=\theta/(1-\theta)$. Necessarily $p_R\ge\theta$ implies
$$
 F(w)\ge u\, U/a_{N_0}.
 \tag{4}
$$
By (2) we may discard $F(w)>n^2$ at superexponential cost. Inspect successive disjoint blocks of fixed length $l$ in the $N_0$ coarse digits. If the first block admitting a witness ends at position $j$, a competing cylinder contributes at least $c_l a_j$ to $U$. Thus (4) implies $a_j/a_{N_0}\le n^2/(u c_l)$, forcing at most $O_l(\log n)$ nonzero digits after $j$. For fixed $h$, all but $O_l(h\log n+h)$ indices from $j$ to $N_0-1$ then have $h$ following zeros. Since $a_i\ge a_{N_0}$,
$$
 U/a_{N_0}\ge (\kappa-\varepsilon_h)
       (N_0-j-O_l(h\log n+h)).
$$
The probability cost of the word restrictions is bounded above by
$q_l^{j/l-1}P^{N_0-j}\exp(o(n))$, by counting placements of $O_l(\log n)$ exceptional digits. Independently the required fine signal probability is controlled by (2) and the density bound above. Taking a largest term in the sum over $j$ and a subsequence with $j/n\to z$ gives a lower bound on the exponent
$$
 z\,(-\log q_l)/l +(1-z)\left[A+2A u(1-\varepsilon_h/\kappa)\right].
$$
When $z=1$ use only the trivial fine probability bound, which also covers the case of no witnessed block. Let $h,l\to\infty$ and minimize over $z\in[0,1]$.

For the matching probability bound use either confidence one, already established, or an all-zero coarse word, which costs $P^{N_0}$. Then $a_{N_0}=1$ and $U=\kappa n+o(n)$ uniformly. Require $\|w\|_\infty\le B^{-\lceil(u+\epsilon)n\rceil}$. Here $F(w)\ge(\kappa-o(1))(u+\epsilon)n$, and the part of the inner potential giving rates above $R$ is bounded by $b/R$. Thus the posterior reaches $\theta$ for large $n$. The lower density bound for $w$ gives the additional exponent at most $2A(u+\epsilon)$. Let $\epsilon\downarrow0$ to complete (1).

## Width and shape of the discontinuity

In fact the jump in (1) has a transition on the scale $1/n$. Fix $P<1/3$ and allow $B=B_n$ with $n(\log B_n-A)\to w\in\mathbb R$. Write
$$
 f_w(s)=\int_0^s e^{wt}\,dt,\quad
 g_w(v)=\int_0^v e^{-wt}\,dt,\quad
 h_w(v)=f_w^{-1}(u g_w(v)),\quad u=\theta/(1-\theta).
$$
Set $h_w=+\infty$ if the target is outside the range of $f_w$ on $[0,\infty)$. Then
$$
 \lim -n^{-1}\log\Pr_R(p_R(Y)\ge\theta)
 =\min_{0\le v\le1}\left\{(1-v)C+v A+2A h_w(v)\right\}.
 \tag{5}
$$
At $w=0$ this gives the middle line of (1). At $w\ne0$ one has
$$
 h_w(v)=\frac{\log(1+u(1-e^{-wv}))}{w}
$$
when the log argument is positive. For $w>0$ the function is concave, so only the endpoints are needed. For $w<0$ the function is strictly convex on its finite domain. If $u\ge\alpha=(C-A)/(2A)$, take $v=0$ there. If $u<\alpha$, take
$$
 v=\min\left(1,\frac1{|w|}\log\frac{\alpha(1+u)}{u(1+\alpha)}\right).
$$
These statements follow by differentiating $h_w$. The limits at $w\to-\infty$ and $w\to+\infty$ are $C$ and $A$. An intermediate mixture of the two types of word can thus be strictly better than either pure strategy.

Here are details of the uniform proof. Use the notation of (2) and (3), with the appropriate base and measure at each $n$. Evaluate $\kappa$ at $B_0=1/P$. All separation constants are uniform. The continuity argument for $Q_i$ remains valid as the base varies, by coupling identical symbolic streams and using the nonatomic marginals at $B_0$. With $w_n=n\log(B_nP)\to w$ now
$$
 a_i=e^{w_n i/n}\prod_{j\le i}(p_{v_j}/P).
$$
On $N\le Kn$ the extra exponential factor is bounded by a constant depending on $K,w$. The proof of (2) applies with the following changes. For $N>Kn$ use $F(y)\le C(1+N)\exp((w_n)_+ N/n)$, from the same geometric tail estimate in (3). Its integral over $N>Kn$ is still exponentially negligible with arbitrarily large exponent as $K$ increases. On $N\le Kn$, a prefix of length $\lfloor xn\rfloor$ contributes at most $(\kappa+o_h(1)+o_n(1))n f_w(x)+O_{h,K}(1)$ to the sum, or less if truncated at $N$. The bad indices are bounded exactly as before with $\rho=\max_{v\ne0}p_v/P$ and the extra bounded factor. The remaining contribution is arbitrarily small relative to $n$ once the prefix contains sufficiently many nonzero symbols. For $s>0$, take any $x$ with $\kappa f_w(x)<s$. If $F\ge sn$ then $N\ge\lfloor xn\rfloor$ and this prefix contains at most boundedly many nonzero symbols. This gives an exponent at least $2Ax$ as before. For $\kappa f_w(x)>s$, the box $\|y\|_\infty\le B_n^{-\lceil xn\rceil}$ has $F(y)\ge n(\kappa f_w(x)-o(1))$ by the all-zero shells. Thus (2) becomes $2A f_w^{-1}(s/\kappa)$ including $+\infty$ for unattainable finite arguments.

Apply the block proof of (4). The bound on $a_j/a_{N_0}$ still forces only $O_l(\log n)$ nonzero digits after the first witnessed block because $w_n$ stays bounded. If $(N_0-j)/n\to v$ then
$$
 U/a_{N_0}\ge n\left((\kappa-\varepsilon_h) g_w(v)-o(1)\right)
$$
since each ratio $a_i/a_{N_0}$ is at least $e^{-w_n(N_0-i)/n}$. Use the modified (2), first approaching the required positive threshold from below, then taking $h,l\to\infty$. This proves the lower bound on the exponent in (5).

For the converse, fix $0<v\le1$ with $h_w(v)<\infty$. Force the first $\lfloor(1-v)N_0\rfloor$ digits to be minimal and the remaining coarse digits to be zero. No compatible discrepancy with the forced minimal prefix exists, by separation. The subsequent zero runs give
$U/a_{N_0}=n(\kappa g_w(v)+o(1))$.
Use the small box for the inner variable at any $x>h_w(v)$. Its inserted probability has cost at most $2Ax$ in the exponent, and it ensures (4) with a linear margin absorbing the bounded omitted inner contribution. The word costs $(1-v)C+vA$. Let $x\downarrow h_w(v)$. The case $v=0$ is given by confidence one. This proves (5).

## Checks on the list and history exponents

The word classification for biased bits in the paper is exact. The minimal pair of digits has total mass $q$, as does either allowed suffix alphabet after the first digit $(-1,1)$ or $(1,-1)$. The zero terminal is the only extra case. In particular the contribution from the first occurrence of one of these two digits at some specified position is exactly $q^l$. The moment proof needs a strict exponent $\alpha<\min(1,A/d)$, which exists because $\chi(t)>0$ implies $t(d-A)<A$. Uniform bounds are conditional on the entire digit stream, so no independence between numerator and suffix is required. For $0<t<1$ Jensen on the finite signal measure contributes at most a polynomial in the cutoff. For cutoffs below one restriction of the interval and monotonicity reduce the upper bound to the cutoff one case.

For the history proof, let $m=\pi(e^{-\tau r/2})$. The difference $H_\pi-c_\pi$ is at most $2m^2$ by rationalization for $m\le1/2$, and by the triangle inequality for larger $m$. Conversely on a compact interval $J\Subset(0,\infty)$ the pair kernel has a positive minimum and $H_\pi+c_\pi\le2$, giving $H_\pi-c_\pi\ge c_{J,\tau}\pi(J)^2$. Disintegration removes precisely one factor of the posterior in both bounds. With the paper's moment estimate and the whole-word tilt, the stated $\gamma=\max_{[0,1]}\chi$ follows including the zero-drift optimizer. The ratio comparison is
$$
 \beta_0<\gamma\le 2\beta_0 .
$$
Indeed below $t=1$ use $\chi(t)\le\gamma$, above one use $\chi(t)\le t\chi(1)$, and for the second inequality evaluate the list objective at the history optimizer. Equality on the right holds exactly when both optimizers are one.

### All physical transitions of the two exponents

Write $E_t=L(t)-(1+t)L'(t)$ for the entropy of the tilted digit law and $D_t=tL'(t)-L(t)$ for its divergence relative to the original law. For $d+\ell<H$, the uncapped list optimum $t_0$ solves $E_{t_0}=d+\ell$, since the derivative of the objective has numerator $E_t-d-\ell$. It is unique as $E'_t=-(1+t)L''(t)<0$ and $E_\infty=0$. At this optimum $\chi(t_0)=(1+t_0)D_{t_0}+t_0\ell$. Hence the cap begins at
$$
 (1+t_c)D_{t_c}+t_c\ell=C,\qquad d_c=E_{t_c}-\ell.
$$
The left side increases strictly from zero to infinity. The cap is active exactly for $d<d_c$, and only physically present for $d_c>\log3$. At first contact the derivative of the contact parameter with respect to $d$ is $t_c/\chi'(t_c)>0$, whereas the stationary optimizer has derivative $-1/((1+t_c)L''(t_c))<0$. Stationarity gives matching first derivatives and the different slopes give a nonzero loss at second order by strict curvature. The history optimum moves off one at $d_h=-L'(1)$ with matching first derivatives and curvature changing from zero to $1/L''(1)$. In particular
$$
 d_c<A<d_h<H ,
$$
since $\chi(t)<A\le C$ at every finite $t$ when $d\ge A$, and $-L'(1)$ averages strictly more than the minimum surprise. Thus the discontinuity in (1) lies between the two score transitions whenever all three are physical. At their upper entropy endpoints the list and history exponents vanish quadratically, to leading order $(H-d-\ell)^2/(2L''(0))$ and $(H-d)^2/(2L''(0))$, respectively. There is no jump of either score exponent or of its first derivative at any of these switches.

### Which biases allow each transition?

By symmetry consider $p\le1/2$. The sorted probabilities have strictly decreasing nontrivial leading partial sums as $p$ increases to $1/2$. This follows at ranks one and four by differentiating $P$ and $1-3p^2(1-p)$, then at other ranks by interpolation. Hence $H$ and $-L(t)$ for $t>0$ increase strictly.

For $0\le t\le3$, the tilted entropy $E_t$ also increases strictly. Set $s=1+t$, $z=p/(1-p)$, let $U$ be the total tilted nonzero mass, and $V=z^s/(1+z^s)$. Then
$$
 \frac{U}{1-U}=\frac{3z^s(1+z^s)}{(1+z^3)^s},
 \qquad E_t=h(U)+U(\log 3+h(V))
$$
with $h$ binary entropy. The logarithmic derivative of the odds in $\log z$ is $s(3\tanh(3x/2)-\tanh(sx/2))/2>0$ for $x=-\log z>0$, by monotonicity and concavity of $\tanh$ on the positive half-line. The entropy expression increases in $U$ since the zero digit outweighs each of the other digits, and it increases in $V\le1/2$. Moreover $E_3(1/2)=h(3/11)+(3/11)\log6<\log3$, so all physical unconstrained list optimizers satisfy $t_0<3$. At fixed $d,\ell$, $t_0$ increases with $p$ where positive, and so does $\chi(t_0)-C$ since $\chi'(t_0)=D_{t_0}+\ell>0$. The history location $d_h=(E_1-L(1))/2$ likewise increases strictly.

As numerical orientation, solving the implicit equations at $B=3$ gives the lower biases $p\approx 0.12173688$ for the entropy boundary, $0.24041466$ for the history switch, $1/3$ for (1), and $0.41179328$ for the single-name cap. The values are rounded, and the implicit conditions above determine the regimes.

These are paper proofs and independent mathematical checks. They have not been formalized in a proof assistant.
