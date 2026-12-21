# A velocity extension under exponential moments

**Higher-risk appendix for specialist review.** This argument builds on the [bounded upper](binary-upper.md), [bounded lower](binary-lower.md), [strip estimates](branch-kernel.md) and [Gaussian extension](gaussian.md). The key additional issue is that a jump with an exponential moment can still have arbitrarily large **conditional** expected overshoot. The comparison below uses unconditional expectations.

At each generation replace every particle by two children with independent, identically distributed real displacements of law $p$, using independent families over parents and time. Start with $N$ particles at zero and retain the $N$ rightmost at every step. Set
$$
 \psi(t)=\log(2\mathbb E_p e^{tX}),\quad
 \theta\psi'(\theta)=\psi(\theta),\quad v=\psi'(\theta),\quad
 \sigma^2=\theta^2\psi''(\theta),\quad K=\pi^2\sigma^2/2.
$$
Assume there exists a finite $\theta>0$ as above, that $\psi$ is finite on an open interval containing $[0,\theta]$, and that $\sigma^2>0$. With $L=\log N$, $W=L+3\log L$, the candidate conclusion for the common speed is
$$
                     v_N=v-\frac{K}{\theta W^2}+O(L^{-3}).           \tag{1}
$$
Atoms and lattice support are permitted. Constants may depend on the fixed law. We retain the independence of siblings throughout.

These are the binary model and hypotheses (A1)–(A3) of [Bérard and Gouéré, Section 1.2 and Theorem 1](https://arxiv.org/pdf/0811.2782#page=2). In their notation $\Lambda=\psi-\log 2$, $t^*=\theta$ and $\chi(p)=K/\theta$. Finiteness between the two moment endpoints follows by convexity, and a point mass cannot satisfy the critical equation. Their theorem gives $v-v_N\sim \chi(p)/L^2$. Equation (1) concerns the proposed finer estimate in that same setting.

## 1. Speed and tilted laws

Use the array indexed by time and rank in Section 1 of the Gaussian argument. If $U_i$ is the largest absolute displacement among the $2N$ jumps at time $i$, the moment hypothesis gives
$$
 \Pr(U_i>t)\le \min(1,CN e^{-ct}),\qquad
 \mathbb E U_i^2\le C(1+L)^2 .
$$
Integrate the tail split at $c^{-1}\log(CN)$ with $C\ge1$. Thus the subadditivity and integrability argument for the leader and the doubling argument for the spread apply verbatim, giving a common deterministic speed at fixed $N$ almost surely and in mean.

Use Section 2 of the bounded upper proof. Under $2e^{\theta X-\psi(\theta)}p(dX)$ the variable $Y=\theta(v-X)$ is centered with variance $\sigma^2$ and has an exponential moment of $|Y|$. Write $\chi(s)=\log\mathbb E e^{sY}$. For small $a>0$ let $\chi'(s)=a$, $\lambda=1-s$, $\gamma=a+\chi(s)-sa$ and $v_w=v-a/\theta$. Under the further probability tilt $e^{sY-\chi(s)}$ the variable $Z=Y-a$ has mean zero. The mean offspring measure of increments in the coordinate $\theta(v_w i-P)$, for position $P$ at generation $i$, is exactly $e^{\lambda Z+\gamma}$ times this centered probability law. We have
$$
 s=O(a),\qquad \gamma=a+O(a^2),\qquad
 \sigma_a^2=\mathbb E Z^2=\sigma^2+O(a).
$$
Here and below expectations of $Z$ use the further tilt. The map $a\mapsto\gamma$ has derivative $1-s$, so the small solution exists for our positive $\gamma$ of order $w^{-2}$.

All the walk estimates below apply uniformly for $0\le a\le 2K/w^2$, including when the law varies with $w$. In fact for both signs of $Z$ we have
$$
       \mathbb E e^{\alpha |Z|}\le C,\qquad \mathbb E Z^2\ge c>0
$$
for fixed $\alpha>0$ and all large $w$, by the moment hypothesis and continuity. Each sign has probability at least $c_1>0$ to lie in some interval $[b,B]$ with $0<b<B<\infty$, by convergence to a centered nondegenerate law, taking continuity points for the endpoints. We use no density assumption.

## 2. Corrected sine comparisons

Let $P$ now be the centered kernel killed outside $[0,w]$. Fix $0<k<\alpha/10$ sufficiently small. By centering, the variance lower bound and uniform Taylor estimates, $\mathbb E e^{\pm kZ}\ge1+c_k$ with $c_k>0$. Write
$$
                F(x)=e^{-kx}+e^{-k(w-x)} .
$$
For a large constant $H$ to be chosen, put $d=e^{2kH}$. Use shifts $D=d,-d$ and $r=\pi/(w+2D)$. For each shift choose $u=O(r^2)$ so that $\mathbb E[e^{uZ}\sin(rZ)]=0$. As in Section 1 of the bounded kernel proof, the value at $u=0$ is $O(r^3)$ and the derivative is $r\sigma_a^2+O(r^3)$ for $|u|=O(r^2)$ by the uniform exponential moment. Thus with
$$
 g_D(x)=e^{ux}\sin(r(x+D)),\qquad
 \ell_D=\mathbb E[e^{uZ}\cos(rZ)]
        =1-\sigma_a^2r^2/2+O(r^4),
$$
the unrestricted convolution sends $g_D$ to $\ell_D g_D$. The two shifts can have different $u$. Define on the whole line
$$
             h_+(x)=g_d(x)-F(x)/w,\qquad
             h_-(x)=g_{-d}(x)+F(x)/w .
$$
For unrestricted convolution the upper function has expectation at most $\ell_d h_+(x)-c_k F(x)/w$ and the lower function has expectation at least $\ell_{-d}h_-(x)+c_k F(x)/w$, since both eigenvalues are below one.

We verify the comparison after killing. At an excluded landing $y$ a distance $t$ beyond either endpoint, if $0\le t\le H$ then $h_+(y)\ge0$ and $h_-(y)\le0$. Indeed the sines there are $\sin(r(d-t))$ and $-\sin(r(d+t))$ for their respective $r$, the exponential prefactors tend uniformly to one, and $F(y)\le 2e^{kH}$. Choose $H$ large and then $w$ sufficiently large. For all $t\ge0$ we have
$$
              |h_\pm(y)|\le Cw^{-1}(1+d+t)e^{kt}
$$
by the sine bound at the nearer endpoint and $|u|=O(w^{-2})$. Here $C$ can be chosen independently of $H$ once $w$ is large compared to $d$. If the starting point has distance $z$ to the endpoint crossed, $|Z|=z+t$. Thus the expected absolute contribution from $t>H$ on that side is at most
$$
       Cw^{-1}(1+d)e^{-(\alpha-2k)H}e^{-\alpha z}
                  \le \tfrac{c_k}{2w}e^{-kz}
$$
by the uniform moment, taking $H$ sufficiently large since $d=e^{2kH}$. This absorbs both far tails into the strict margins. With $h_-^+=\max(h_-,0)$ inside the strip, positivity of $P$ gives
$$
               Ph_+\le \ell_d h_+,\qquad
               Ph_-^+\ge \ell_{-d} h_-^+ .                        \tag{2}
$$
For the second inequality, use the lower comparison where $h_->0$ and nonnegativity elsewhere. Writing $D_w(x)=1+\min(x,w-x)$, on the strip $h_+\asymp D_w/w$ by the outward shift and $F\le2$. The function $h_-^+$ is bounded above by $C D_w/w$, and bounded below by $c/w$ when the distance to the nearer wall is in any fixed interval $[d+1,B']$ with $B'>d+1$. Both eigenvalues satisfy
$$
                -\log \ell_D=K/w^2+O(w^{-3})
$$
uniformly in the tilt range. These conclusions also hold for a strip narrowed or enlarged by fixed amounts, with translated coordinates and adjusted constants.

## 3. Flat survival and separated bins

For killing below zero the function $f(x)=x+d-e^{-kx}$ on $[0,\infty)$ is positive and comparable to $1+x$. It is superharmonic for the killed walk. In fact the same formula on the line has an unrestricted negative drift at most $-c_k e^{-kx}$. At $y=-t$ with $0\le t\le H$ the function is nonnegative, and the absolute contribution from $t>H$ is at most $C(1+d)e^{-(\alpha-2k)H}e^{-\alpha x}$ as above. Increase the fixed $H$ if needed. This applies also to the reflected law.

For a walk from $x\ge0$ let $p_m(x)$ be the probability of remaining nonnegative through step $m$. Surviving paths ending at or above $\varepsilon\sqrt m$ cost at most $C f(x)/(\varepsilon\sqrt m)$ in probability by superharmonicity. The remaining paths cost at most $C(\varepsilon+m^{-1/2})p_{\lfloor m/2\rfloor}(x)$ by the Berry–Esseen interval bound on the independent final steps. Choose $\varepsilon$ small and then $m_0$ large so this multiplier is at most $1/4$ for $m\ge m_0$. Induction, increasing the constant for small $m$, proves $p_m(x)\le C(1+x)/\sqrt m$. Also, stopping the nonnegative killed supermartingale by time $m$ at its first visit to $[b_0,\infty)$ shows that the chance of that visit before killing and by $m$ is at most $C(1+x)/(1+b_0)$.

Applying the flat estimate at the nearer wall over $\lceil w^2\rceil$ steps and then (2) to preceding steps gives for all $h\ge0$
$$
             P^h1\le C\ell_d^h\le C e^{-(K/w^2-D_0/w^3)h}.        \tag{3}
$$
For $h<\lceil w^2\rceil$ use the bound one. For $h\ge\eta w^2$ the same argument with $\lfloor\eta w^2\rfloor$ terminal steps gives the additional factor $C_\eta D_w(x)/w$.

For $\gamma=K/w^2$ set $K_h=e^{\gamma h}P^h$. For $h\le5w^3$ the mass and unit-bin upper bounds (1) of the bounded kernel proof now follow by the same three reserves using (3), flat survival and uniform Berry–Esseen. For its separated-bin bound (2), only $h<w^2$ needs attention. Take $x<y$, $y-x\ge\delta w$, reflecting if needed, and target $[y-1,y+1]$. First exclude any jump exceeding $\delta w/12$ in absolute value, at total probability at most $Cw^2e^{-c_\delta w}$. With all jumps smaller the forward crossing of the first trisection point and the reversed crossing from $y$ of the second leave a positive number of intervening steps and require displacement at least $\delta w/8$ there for large $w$, allowing for the terminal error. The reversed walk uses the enlarged strip $[-1,w+1]$. The probabilities of the two crossings before the respective outer exits, dropping the jump restriction, are bounded by $C_\delta D_w(x)/w$ and $C_\delta D_w(y)/w$ by the preceding stopped supermartingale bound, using the sign appropriate at each wall.

For each pair of crossing times with a gap of $m$ steps, condition on the two outer pieces. For $m=1$ the required displacement costs $O(e^{-c_\delta w})$. For $m\ge2$ split the gap in halves. One half must move at least $\delta w/16$, costing $C_\delta m/w^2$ by Chebyshev. Conditional on it, hitting the required interval with the other half costs $C/\sqrt m$ by Berry–Esseen. Summing the alternatives gives $C_\delta/w$ since $m\le w^2$. The outer pieces use disjoint increments at each pair of times. Summing their first-crossing probabilities gives at most the product of the two bounds above. The discount is bounded here. This proves the separated-bin bound.

## 4. The terminal lower bound

For $c_0w^2\le h\le5w^3$, we need $K_h(0,[0,A_*])\ge c/w^3$ with fixed tolerance. For a start at distance in $[d+1,B']$ from a wall and $\eta w^2\le l\le5w^3$, the discounted integral of $h_-^+$ after $l$ steps is at least $c/w$ by (2). The part ending within $\varepsilon w$ of either wall contributes at most $C_\eta(\varepsilon+1/w)/w$ by (3) with the distance factor and the bound on $h_-^+$. Choosing $\varepsilon$ sufficiently small gives discounted central mass at least $c'/w$. This holds on a strip narrowed by fixed amounts as well.

Use the central connection of Section 3 of the bounded kernel proof, with tolerance $A$ fixed by the uniform Berry–Esseen constants. That proof uses only the variance bounds, the uniform third absolute moment and the maximal inequality. Require a fixed number $m_0'$ of initial increments in $[b,B]$ with $m_0'b\ge d+1$. This costs a fixed positive probability and reaches the required distance with $B'$ sufficiently large. Start the reversed walk at $y=A+d+1$ in $[A,w-A]$. Apply the two central mass estimates at $\eta=c_0/4$ to the forward and reversed outer pieces. As in Section 4 of the bounded kernel proof, choose the middle connection length at most $c_0 w^2/4$, then split the remaining $h-m_0'$ steps after subtracting that length as equally as possible between the two outer pieces. The central connection to the reversed central position plus $[0,A]$ costs at least $c/w$ in probability. Translating the reversed piece by that same offset stays in the strip and ends in $[y,y+A]$. Independence of the three pieces now gives the claimed lower bound with $A_*=y+A$.

## 5. Records, selection and blocks

For the upper bound use $w=W+C_0$, $\gamma=K/w^2-A_0/w^3$, $q=w^{-3}$ and $\beta=1/2$. The weighted crossing estimate (3) in the Gaussian argument applies to $x=0$ and all $x>w$. Indeed the initial and reversed final reserves each cost $C/w$ by flat survival, the middle survival uses (3) above, and the free reserve uses Berry–Esseen to bound each endpoint interval $[-j-1,-j)$ by $C/w$ before multiplication by $e^{-j/4}$ and summation. Here $\lambda-\beta\ge1/4$. The strict saving at step one for a record from zero follows from $\Pr(Z\le-b)\ge c_1$. Thus Section 3 of the Gaussian proof bounds the long-record sum by $C/(A_0+1-D_0)$ and the high-point contribution by $CNw^3e^{-\lambda w}$. Choose $A_0$ and then $C_0$ sufficiently large. The conditional contraction and record-list argument give the upper half of (1).

For the lower bound use $\gamma=K/w^2$. The mean counts and terminal estimates have the same form as in the Gaussian proof. For two tests beyond a common parent the expected distinct-child pair count is half the product of the two mean counts, by independent identical children. Hence Section 4 of that proof applies with the entire kernels from the parent, including the separated-bin bound at one step. The resulting failure probability for $M$ seeds and test times $\mathcal J$ in $[w^3/2,4w^3]$ is at most
$$
       \exp[-c M(|\mathcal J|/w^3)^2]+C M^2 e^w/(Nw^3).
$$

Use the windows of Section 4 of the bounded lower proof with $M=r^6$, $H_r=2M$, $w_r=W-r$ and $R=\lceil D_1\log L\rceil$. In the capped seed tree of Section 5 of the Gaussian proof each predetermined lineage has displacement a sum of $H_r$ independent original jumps. Choose $t>0$ with $\mathbb E_p e^{-tX}<\infty$ and $B_2>0$ so $e^{-tB_2}\mathbb E_p e^{-tX}\le e^{-1}$. The probability that any seed is below $-B_2H_r$ is at most $M e^{-H_r}$. Using that threshold in place of $-2H_r$ gives the same $Ce^{-cr}$ window failure bound and $C(1+r^6)$ loss on success in window $r$. For total failure, Cauchy–Schwarz and the bound on $U_i$ in Section 1 give expected positive loss at most $C\lceil2L^3\rceil(1+L)e^{-cR/2}$. Choose $D_1$ large. The expected positive loss per block is bounded uniformly. The expected cost of returning from the last block end to a deterministic horizon is at most $C\lceil2L^3\rceil(1+L)$ by the same jump bound. The fixed-$N$ limit argument in Section 5 of the Gaussian proof gives the lower half of (1).

The comparison functions and the unbounded-jump changes are the additional claims requiring review here. The argument does not address a critical tilt at the boundary of the moment domain or general dependent unbounded siblings.
