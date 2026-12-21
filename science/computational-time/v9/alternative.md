# A local variational proof for arbitrary family-size tails

**Candidate theorem.** Each parent independently produces a finite family of $J\ge1$ children with displacements $|X_i|\le B_0$, with common law across parents and generations. Allow arbitrary dependence within the family. Suppose $1<\mathbb E J<\infty$ and
$$
 \psi(t)=\log\mathbb E\sum_i e^{tX_i},\qquad
 \psi(\theta)=\theta\psi'(\theta),\quad v=\psi'(\theta),\quad
 \sigma^2=\theta^2\psi''(\theta)>0
$$
for a finite $\theta>0$. Give a family and a marked child the probability law
$$
 Q(f)=\mathbb E\sum_i e^{\theta X_i-\psi(\theta)}f(\text{family},i),
 \qquad F(x)=Q(\log J>x).
$$
Start with $N$ particles at zero, retaining only the $N$ rightmost children globally after each generation, resolving ties without future information. Set $D=\sigma^2/2$, $L=\log N$. Write $v_N$ for the limiting speed at fixed $N$. Then as $N\to\infty$ we propose
$$
 \boxed{\displaystyle
 \theta(v-v_N)\ \sim\ \mu_L=
 \inf_{\substack{0\ne f\in H_0^1(0,L)}}
 \frac{\int_0^L (D|f'|^2+F f^2)\,dx}{\int_0^L f^2\,dx}.}                 \tag{1}
$$
No regular variation, smoothness or logarithmic moment assumption is imposed. This is a relative leading term. It cannot by itself determine a correction smaller than $\mu_L$.

The [speed existence argument](../v7/binary-upper.md) uses bounded displacements, at least one child, and positive probability of multiple children. It applies here without a bound on $J$. In brief, use independent family lists indexed by generation and parent rank, giving monotone translation-equivariant dynamics on sorted positions. The leader is subadditive over concatenated time intervals from flat starts. Kingman's theorem gives a deterministic limiting speed in mean and almost surely. For fixed $N$, a block of $\lceil\log_2 N\rceil$ steps where all parents have at least two children has positive probability and reduces the spread to at most twice the displacement bound times the block length. The elapsed time since the last such block has geometric tails in block units, so all ranks have the same speed. This last observation permits the use of a large, capacity-dependent rank rather than the leader.

## 1. Localizing the spectral problem

Put $b=\mu_L^{-1/2}$, $\ell=L/b$ and $V(y)=b^2 F(by)$ for $y\ge0$. Then $b\to\infty$ by testing the last half of the original interval and using $F(L/2)\to0$. Also $\ell\ge\pi\sqrt D$ by the Dirichlet Poincaré inequality. In the scaled coordinate the ground energy of $-D\partial_{yy}+V$ on $(0,\ell)$ is exactly 1. The length $\ell$ can be arbitrarily large. Our errors will be uniform in it.

Fix $0<\epsilon<1/4$. We need two facts, with all auxiliary constants independent of $L$.

1. For some $\eta>0$ and $H<\infty$, the ground energy with potential $\min(H,V)$ on $(0,\ell+4\eta)$ is at least $1-\epsilon/2$.
2. There are $d>0$ and finitely many pairs $(\beta,U)$, where $\beta>0$ and $U$ is a bounded nonnegative step function on $[0,\beta]$, such that for each $L$ one pair satisfies
$$
 \ell\ge d+\beta,\quad V(\ell-d-\beta+y)\le U(y)\quad(0\le y\le\beta),
 \qquad \lambda_1(-D\partial_{yy}+U;(0,\beta))\le 1+\epsilon/2 .        \tag{2}
$$
Here $\lambda_1$ denotes the first eigenvalue with zero boundary values.

To see both assertions, localize a normalized nonnegative test of energy at most 1 to an interval of fixed length $R$, with energy increase at most $\epsilon/16$ after renormalization. Indeed multiply by translates of a smooth function of $L^2$ norm one supported on an interval of length $R$, rescaled from a fixed cutoff. Integrating squared norms over the translates gives one. Integrating energies gives the original energy plus $O(D/R^2)$, since the derivative cross term integrates to zero. Some nonzero translate has the desired quotient for large $R$. Intersect supports with the given domain and extend by zero.

For the localized normalized test $g$, let $C=\sqrt{2/D}$, so $|g(y)-g(z)|\le C\sqrt{|y-z|}$. Replace $g$ by $(g-\delta)_+$ for a fixed $\delta>0$ so small that the norm loss $\le\delta\sqrt R$ increases its quotient by at most $\epsilon/16$. The unnormalized energy only decreases. Every point with $g(y)\ge\delta$ is at distance at least $4\rho$ from both ends of the localization interval intersected with the domain, where $\rho=(\delta/(2C))^2$. On its preceding interval of length $\rho$, $g\ge\delta/2$.

For assertion 1 argue by contradiction, starting with a test of energy below $1-\epsilon/2$ in the enlarged interval. Choose $4\eta<\rho$ and $H>8/(\rho\delta^2)$. By monotonicity the truncated potential cannot equal $H$ at any $y$ with $g(y)\ge\delta$, since its integral against $g^2$ would exceed 2 using the preceding interval. The new test is inside $(0,\ell)$ and encounters only the original potential. Its quotient is below 1, a contradiction.

For assertion 2 start with the original ground state. Translate the localized test to the right until the right end of its localization interval meets $\ell$. This cannot increase the potential integral. Write $y_*$ for the first point with $g(y_*)=\delta$. The value of $V$ at $y_*-\rho/2$ is bounded by $16/(\rho\delta^2)$, using $[y_*-\rho,y_*-\rho/2]$ and monotonicity. Choose a left endpoint in $[y_*-\rho/2,y_*-\rho/4]$ from the grid $\ell-k\rho/8$, and use right endpoint $\ell-\rho$. These intervals have only finitely many possible lengths since $y_*\ge\ell-R$. The trimmed test lies inside, the potential is bounded there, and we take $d=\rho$. Approximate the translated potential from above on each possible interval by taking its left-endpoint values on a fine mesh and rounding up to a fine grid of heights. For a decreasing bounded function the integral excess is at most its bound times the mesh size plus interval length times the rounding step. The normalized trimmed tests have uniformly bounded supremum by their length and derivative bounds. Thus finite grids suffice to increase the quotient by less than $\epsilon/4$. This proves (2) including at jumps.

## 2. A uniform supersolution for the speed upper bound

Smooth the capped potential by taking
$$
 U(y)=\int_\eta^{2\eta}\varphi(t)\min(H,V(y+t))\,dt
                 \qquad(-\eta\le y\le\ell+2\eta),
$$
where $\varphi$ is a smooth nonnegative probability density supported inside $(\eta,2\eta)$. It has uniformly bounded derivatives, and
$$
   \min(H,V(y+2\eta))\le U(y)\le V(y+\eta).
$$
By translating the interval by $2\eta$ and using assertion 1, the Dirichlet operator with potential $U$ has energy at least $1-\epsilon/2$. Put $\alpha=1-\epsilon$ and solve
$$
       -Dh''+(U-\alpha)h=1,\qquad h(-\eta)=h(\ell+2\eta)=0 .
$$
The gap at least $\epsilon/2$ ensures existence and uniqueness by the spectral theorem. Testing the negative part gives $h\ge0$. A uniform bound on $h$ is important since the length can diverge.

For that bound let $A=\max h$, $g=h/A$. If $A\ge1$ the equation bounds $g''$ uniformly. A fixed neighborhood of a maximum has $g\ge1/2$ by Taylor's theorem, including a uniform lower bound on the distance to the endpoints. Use a smooth cutoff $\zeta$ around that point equal to one within distance $S$, zero beyond $2S$, with derivative bounded by $C/S$. Multiply the equation by $\zeta^2g$ after normalization and integrate to get
$$
 \frac\epsilon2\int(\zeta g)^2
  \le D\int(\zeta')^2g^2+A^{-1}\int\zeta^2g\le C/S+CS/A .
$$
Taking first a fixed large $S$ proves $A$ bounded. The equation now gives uniform bounds on $h'',h',h'''$ by interpolation on intervals of fixed length and differentiation. On points at distance at least $\eta/2$ from the endpoints, $h$ is bounded below by a positive constant. On a subinterval of radius $\eta/2$ about such a point compare to a sufficiently small multiple of $(\eta/2)^2-(y-y_0)^2$ using $-D\partial_{yy}+H+1$, for which $h$ is a supersolution with right side at least 1. This use of an inhomogeneous equation avoids a potentially exponentially small ground-state value near the left endpoint.

Take $a=\alpha/b^2$, $w=L+\eta b$. Use $Y=\theta(v-X_i)$ under $Q$, so $Q(Y)=0$ and $Q(Y^2)=\sigma^2$. A step in the frame lag coordinate $x$ is $Z=Y-a$ bounded in absolute value by a constant $B$. Put
$$
 f(x)=e^{-x}h(x/b)/h(0)\quad(0\le x\le w),
 \qquad f(x)=1\ (x<0),\qquad f(x)=0\ (x>w).
$$
The formula before clipping is positive and decreasing on $[-B,w+B]$ for large $b$ by the uniform bounds. Put $\mathcal T f(x)=\mathbb E[1-\prod_i(1-f(x+Z_i))]$. At $0\le x\le w$, in units $e^{-x}/h(0)$, the unrestricted linear sum before clipping is
$$
 e^a Q[h((x+Z)/b)]
   =h(y)+b^{-2}(U(y)h(y)-1)+O(b^{-3}),\qquad y=x/b.
$$
On $\log J>x+\eta b$ that sum contributes at least $F(x+\eta b)(h(y)-C/b)$ in these units, whereas the nonlinear probability contributes at most $C e^{-\eta b}F(x+\eta b)$ by bounded displacements and the definition of $Q$. The saving therefore covers $b^{-2}U(y)h(y)$ up to $O(b^{-3})$ since $b^2F(x+\eta b)\ge U(y)$ and $h$ is bounded below. For other families the nonlinear probability is at most the unrestricted linear sum. Consequently $\mathcal T f\le f$ on the strip and trivially on the left. On the right, $\mathcal T f\le C e^{-w}\mathbf1_{\{x\le w+B\}}$ by the finite offspring mean.

Apply the integrated comparison of [the width proof, Section 3](../v8/width.md) to scaled positions $z_i=\theta P_i$. The functional
$$
 \int_{\mathbb R}\left[1-\prod_i(1-f(t-z_i))-\mathbf1_{\{t<0\}}\right]dt
$$
lies within $w$ of the maximum and is translation equivariant. Conditional on the current configuration, ignoring selection and subtracting the frame displacement $\theta v-a$ replaces $f$ by $\mathcal T f$ in expectation by family independence. The increase costs at most $CNe^{-w}$ by telescoping products. Thus
$$
        \theta(v-v_N)\ge (1-\epsilon)/b^2-O(e^{-\eta b}).            \tag{3}
$$

## 3. A local strip for the speed lower bound

Use (2), $a=(1+\epsilon)/b^2$, and $T=L-(\beta+d)b\ge0$. From a parent at lag $x\in[0,\beta b]$, erase the whole family if $\log J>T+x$, otherwise retain children whose new lag $x+Z$ stays in that strip. This pruning is before selection. For their weighted mean transition let
$$
 P(x,dy)=\mathbb E\sum_{\rm retained} e^{-(y-x)}\delta_y(dy).
$$
Before spatial killing it equals $e^a$ times the $Q$ step law restricted to $\log J\le T+x$. Its mass is at most $e^a$ and at least
$$
       \exp\{(1+\epsilon-U(x/b))/b^2-O(b^{-4})\}.
$$
Indeed $b^2F(T+x)\le U(x/b)$, a bounded step potential. This statement does not presume that the size and displacement marks are independent.

Take a nondegenerate closed interval $I$ strictly inside $(0,\beta)$, and $x_0=b\inf I-2$. For some fixed $s>0$ and $m=\lfloor sb^2\rfloor$, all large $b$ satisfy
$$
                 P^m(x,bI)\ge1,\qquad x\in bI\cup\{x_0\}.            \tag{4}
$$
To see this normalize the pre-killing kernel at each step. Couple it to independent $Q$ steps by resampling only when the family mark exceeds the cutoff. Clamp the lag to the strip to define the resampling rule after exit. On $m$ steps the expected number of steps resampled is bounded, since the rejection probability is $O(b^{-2})$. Bounded increments and $ma=O(1)$ show the scaled walk has the same invariance principle as the centered $Y$ walk, converging to Brownian motion of variance rate $\sigma^2$. Along any sequence of initial locations converging after division by $b$ to $y\in I$, the product of the mass lower bounds gives a liminf for (4) at least
$$
 e^{(1+\epsilon)s}\mathbb E_y\!\left[
   \exp\left(-\int_0^s U(B_t)\,dt\right)
   \mathbf1_{\{B_{[0,s]}\subset(0,\beta),\,B_s\in I\}}\right].
$$
Here $B_t$ denotes the Brownian path. It spends zero Lebesgue time at the finitely many discontinuities of $U$, and boundary events of the interval test have probability zero. Thus the bounded functionals converge by the continuous mapping theorem, using step interpolation for the potential sum. The expression grows uniformly on $I$ at least as $c e^{\epsilon s/2}$ for large $s$ by the Dirichlet Feynman–Kac formula, (2), and the positive first eigenfunction. The gap above the simple first eigenvalue bounds the remaining terms in $L^2$, and one unit of heat evolution maps $L^2$ to bounded functions by Gaussian domination. Choose $s$ sufficiently large. Compactness of the starting interval gives (4). All estimates are uniform since there are finitely many profiles in (2).

Start each tree at $x_0$. In each block of $m$ steps from $x\in bI\cup\{x_0\}$ additionally keep only endpoints in $bI$ and thin those independently with probability $1/P^m(x,bI)$. This ensures mean weight one per full block, counting with weight $e^{-(y-x)}$ from the block start. The weighted expected mass from any intermediate parent to a later generation is bounded by a constant even given the earlier block history. Ignore the endpoint thinning in up to two partial blocks, each costing at most $e^{ma}$, and use mean one on all intervening complete blocks. All descendants use fresh randomness conditional on the given history.

## 4. Recycling a rank instead of rebuilding from the leader

Let $n=m\lceil b^2\rceil$. For one such unselected pruned tree write $Z_*$ for the sum of final weights $e^{-(y-x_0)}$. It has mean one. At a split parent of lag $x$ the expected number of ordered distinct child pairs is at most $\mathbb E[J]e^{T+x}$. Each child has expected final contribution at most $Ce^{-(x-x_0)}$ by bounded steps. The ancestor measure equals a measure of bounded mass multiplied by $e^{x-x_0}$. Conditional independence after the split and summation over split times, plus the diagonal bound $e^{x_0}$, give
$$
                    \mathbb E Z_*^2\le C(1+n)e^{T+x_0}.             \tag{5}
$$
Choose $0<\tau<d$ and $M=\lceil e^{T+x_0+\tau b}\rceil\le N$. For $M$ independent trees the chance of total weight below $M/2$ is at most $C(1+n)e^{-\tau b}$ by (5).

Additionally keep the best $N$ in the forest after each generation. At a first deletion the candidate at lag $y$ has at least $N$ competitors at lags $z\le y$ in the full forest. Charge its future weight to every such ordered pair divided by $N$. The expected continuation weight is at most $C e^{-(y-x_0)}$ given the history up to the deletion. For distinct seeds the expected weighted candidate mass is at most $C$ and expected competitors at most $C e^{\beta b-x_0}$. For a common seed split at lag $x$, the product of the ancestor density factor, the child pair bound, the two descendant factors and the continuation factor is at most
$$
 C e^{x-x_0}e^{T+x}e^{y+z-2x}e^{-(y-x_0)}
       =C e^{T+z}\le C e^{T+\beta b}.
$$
The bounded step of each split child is absorbed by $C$. More precisely the descendant factors multiply measures of uniformly bounded mass given the split family and prior history. Sum over the candidate and competitor locations and the at most $n^2$ pairs of split and deletion times. The expected total lost weight divided by $M$ is bounded by
$$
 \frac{C n^2}{N}\left[M e^{\beta b-x_0}+e^{T+\beta b}\right]
                 \le C' n^2 e^{-(d-\tau)b}.                        \tag{6}
$$
The number of steps is polynomial in $b$ regardless of how large $L$ is.

Except with probability $Ce^{-cb}$, at least $M/4$ total weight remains by (5), (6) and Markov's inequality. Every surviving endpoint lies in $bI$, so each weight is at most $e^{-2}<1/4$ by the choice of $x_0$. There are therefore at least $M$ endpoints. This converts a mass estimate into a repeatable rank estimate.

Start each trial with $M$ coincident seeds at the current physical position of **rank $M$**. Use coordinates $x=x_0+(\theta v-a)i-\theta(P-P_{\rm start})$ at time $i$. The selected actual process dominates the retained pruned forest in sorted positions by matching ranks at each step and giving corresponding parents identical families. On success rank $M$ at the end has gained at least $(v-a/\theta)n-\beta b/\theta$. Even on failure the rank loses at most $B_0 n$ in position since every parent has at least one child. This comparison holds from every initial state. Taking expectations over consecutive trials and applying the common speed law at fixed $N$ gives
$$
        \theta(v-v_N)\le (1+\epsilon)/b^2+O(b/n+e^{-cb}).             \tag{7}
$$
There is no $O(L)$ cost of regenerating seeds. Even for $b=o(\log L)$ both error terms are $o(b^{-2})$. Combining (3) and (7) then sending $\epsilon$ to zero proves (1) subject to review.

## 5. Scope and checks for a referee

The speed proof needs neither a scaling limit of the potential nor a lower bound on the rate of divergence of $b$. The two places where that distinction matters most are the bounded resolvent in Section 2 and the use of polynomial time in $b$ for a whole trial in Section 4. A direct comparison with a principal eigenfunction normalized at one endpoint can have an uncontrolled prefactor when the eigenfunction concentrates at the other end. Rebuilding the seed rank from just one leader could likewise cost more than the entire trial.

The procedure changes neither the true reproduction rule nor the observation model. The hypothetical trees are used solely for comparison. No identifiability statement beyond a given observation ceiling follows without a separate construction. This proof is a candidate asymptotic result, pending independent specialist review.

## 6. Extension to finite tilted variance and countable families

The local argument also gives an alternative route under the [general normalization](spectral.md). Assume at least one child almost surely, a positive chance of at least two, and an integrable negative part of the best displacement. Allow countably many children. Set
$$
 \begin{gathered}
 Y_i=\theta(v-X_i),\qquad W=\sum_i e^{-Y_i},\qquad \mathbb E W=1,\\
 Q(g)=\mathbb E\sum_i e^{-Y_i}g(\text{family},i),\qquad Q(Y)=0,\quad Q(Y^2)=\sigma^2\in(0,\infty).
 \end{gathered}
$$
Use $F(x)=Q(\log W>x)$ here instead of the size tail. For the fixed-rank law use the integrable increment and successful-block argument in the general normalization. In particular $W$ is finite almost surely and finite intervals of allowed lags contain only finitely many children. We give the additional argument needed at each point where Section 1–4 used bounded displacements or finite mean size.

**Upper test.** Use the same $h$ and $f$ as in Section 2. In units $e^{-x}/h(0)$ the expected clipped linear sum at $0\le x\le w$ is
$$
 e^a Q\big[h(0)e^{x+Z} f(x+Z)\big].
$$
The integrand inside $Q$ is uniformly bounded on the entire line. On $|Z|\le\delta b$ for fixed $0<\delta<\eta/2$, it is at most $h((x+Z)/b)$ by the clipping inequality. On the complement $Q(|Z|>\delta b)=o(b^{-2})$. Taylor's theorem on the smaller jumps gives the same upper expansion as in Section 2 with a uniform $o(b^{-2})$ remainder, by the finite second moment and uniformly bounded third derivative. Specifically, the neglected tail contributions of the constant, linear and quadratic Taylor terms are $o(b^{-2})$ in the scaled expression, and the smaller-jump remainder is bounded by $C\delta/b^2$ before sending $\delta$ down to zero.

For the nonlinear comparison apply the Taylor upper bound to the **unrestricted small-jump expression** on $|Z|\le\delta b$ and use the bounded clipped expression for other jumps. The part of this majorant on $\log W>x+\eta b$ is at least
$$
 e^a\big[(h(x/b)-C\delta) F(x+\eta b)-o_\delta(b^{-2})\big].
$$
The nonlinear contribution there is at most $h(0)e^{-\eta b}F(x+\eta b)$ in the same units, since $Q$ weights families by $W$. For fixed sufficiently small $\delta$ the remaining margin $b^{-2}$ in the inhomogeneous equation absorbs the $O(\delta)b^{-2}$ error using $U\le H$. For $x>w$ the clipped linear sum is at most $C e^{-x}$ by the global bound on the integrand, so the integrated tail cost is still $O(e^{-w})$ per parent. The original branching selection retains only finitely many children, and the dominating linear sum is integrable in expectation for fixed test location. Infinite products can be defined as limits of finite products. The conditional expectation comparison under the integral follows by truncating the integration interval and passing to the limit using the finite expected absolute maxima of the retained cloud and the integrated right tail estimate. The retained absolute maxima here refer to absolute positions, bounded in mean by the positive displacement maximum and the negative part of the smallest of the $N$ best parental displacements plus the starting diameter and location.

**Return estimate.** Use the cutoff $\log W\le T+x$. The rejection probability remains $O(b^{-2})$. In the Donsker coupling the number of resampled steps stays tight. The maximum size of any original or replacement jump on the $O(b^2)$ time interval is $o_{\mathbb P}(b)$ since $Q(|Y|>\delta b)=o(b^{-2})$ and the normalized conditional tail is at most twice this probability. The total displacement discrepancy is therefore $o_{\mathbb P}(b)$. The same return estimate follows.

**Split estimates.** The relevant ordered-pair factor, including the child displacements, is now
$$
 \mathbb E\left[\mathbf1_{\{\log W\le T+x\}}
        \sum_{i\ne j} e^{-Z_i-Z_j}\right]
   \le e^{2a}\mathbb E[W^2\mathbf1_{\{W\le e^{T+x}\}}]
   \le e^{2a+T+x}.
$$
Indeed a child at $x+Z_i$ contributes a factor $e^{-Z_i}$ when factoring $e^{-(x-x_0)}$ out of its expected terminal weight or $e^{y-x}$ out of its descendant measure. This expression thus replaces the pair bound and bounded child-step factors in both (5) and (6), without separate first or second moments for $J$.

**Failure of a trial.** With unbounded negative steps one needs more than a small failure probability. From $M$ parents, the number of children at displacement at least $-u$ can be lower bounded by a sum of $M$ independent copies of $C_u=\min(2,\#\{i:X_i\ge-u\})$. Choose $u_0>0$ so $\mathbb E C_{u_0}>1$. The event that the sum is below $M$ requires at least one parent with zero such children. After choosing this parent the other $M-1$ summands must have sum below $M$, a probability at most $C e^{-cM}$ uniformly for $u\ge u_0$, by bounded-variable concentration. Thus the negative one-step displacement $D_M$ of rank $M$ (positive part of a loss) satisfies, conditionally on the past,
$$
 \Pr(D_M>u\mid\text{past})\le C M e^{-cM}\Pr(\max_i X_i<-u),\quad u\ge u_0.
$$
The first $M$ current parents suffice for this bound. Integration gives conditional expectation $O(Me^{-cM})$ for $(D_M-u_0)_+$. On trial failure bound the loss by a fixed multiple of $n$ plus the sum of these excesses over all $n$ steps. In (7) this adds $O(Me^{-cM})=o(b^{-2})$ because $M\ge e^{\tau b}$. No second moment of the negative best displacement is needed.
