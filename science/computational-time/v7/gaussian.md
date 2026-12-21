# Extending the velocity calculation to Gaussian jumps

**Higher-risk extension for specialist review.** Begin with $N$ particles at zero. At each discrete generation every parent has two children, each adding an independent standard normal displacement to its parent's position. Keep the $N$ rightmost children. Write $v_N$ for the asymptotic speed. We propose that, with $L=\log N$, $W=L+3\log L$ and $\theta=\sqrt{2\log2}$,
$$
             v_N=\theta-\frac{\pi^2\theta}{2W^2}+O(L^{-3}).        \tag{1}
$$
For jumps of law $\mathcal N(\mu,\tau^2)$ with $\tau>0$, the speed is $\mu+\tau v_N$ by translation and scaling. This concerns a discrete binary branching walk. No continuous-time diffusion approximation is made.

The [bounded-step upper](binary-upper.md) and [lower](binary-lower.md) arguments require changes in the presence of arbitrarily large jumps. We give these changes explicitly below. In particular we never cut off the law at an $N$-dependent displacement. The contextual references and the prior velocity prediction are discussed in [Section 6 of the upper argument](binary-upper.md).

## 1. Existence and centering

Use independent arrays of pairs of normal jumps, indexed by generation and decreasing parent rank. Let $U_i$ be the maximum absolute value of all $2N$ jumps in generation $i$. The leader changes by at most $U_i$ in absolute value and
$$
          \Pr(U_i>t)\le\min(1,4Ne^{-t^2/2}),\qquad
          \mathbb E U_i^2\le C(1+L).
$$
The first inequality follows from a union bound and the second by integration at the cutoff $\sqrt{2\log(4N)}$. The rank update is monotone and commutes with translations. Consequently the leader's position from an all-zero start over successive intervals of generations is subadditive in this array. The integrable bound by the sum of the $U_i$ over the interval gives the hypotheses of Kingman's subadditive ergodic theorem and a deterministic speed at fixed $N$, almost surely and in mean.

For $N\ge2$ put $r=\lceil\log_2 N\rceil$. From the leader at generation $n-r$, after $k\le r$ steps at least $\min(2^k,N)$ particles are above or at its former position minus the sum of the intervening $U_i$. This follows by doubling before selection. At generation $n$ the spread is thus at most twice the sum over the last $r$ steps, sublinear almost surely and in mean by the tail bound at fixed $N$. The speed is common to all ranks. For $N=1$ the spread is zero.

The log Laplace transform of the mean offspring measure is $\psi(t)=\log2+t^2/2$, so $\psi(\theta)=\theta\psi'(\theta)$, $v=\psi'(\theta)=\theta$ and $\sigma^2=\theta^2\psi''(\theta)=\theta^2$. Write $K=\pi^2\sigma^2/2$. In the coordinates of the bounded-step arguments the first tilt makes $Y=\theta(v-X)$ a centered normal of variance $\sigma^2$. For small $a>0$ take
$$
       s=a/\sigma^2,\qquad \lambda=1-s,\qquad
       \gamma=a-\frac{a^2}{2\sigma^2},\qquad v_w=v-a/\theta .
$$
Under the second tilt $\exp(sY-\sigma^2s^2/2)$ the variable $Z=Y-a$ is again centered normal of the same variance. In the coordinate $x=\theta(v_w i-P)$ at position $P$ in generation $i$, the original mean offspring displacement measure is exactly
$$
                 e^{\lambda Z+\gamma}\,\mathcal N(0,\sigma^2)(dZ).
$$
Consequently for a centered normal walk $S$ and a test on a length-$h$ path the expectation over all unselected descendants uses weight $e^{\lambda S_h+\gamma h}$. In each application choose the small solution of the equation for $\gamma$, so $a=\gamma+O(\gamma^2)$.

## 2. A killed normal walk at integer times

Let $P$ now denote the centered walk transition killed on leaving $[0,w]$ at integer times. The following estimates replace the bounded-jump parts of [the kernel proof](branch-kernel.md). All constants are independent of large $w$.

For $G\sim\mathcal N(0,\sigma^2)$ and $z\ge0$, the overshoot $O_z=(G-z\mid G>z)$ has density on the positive half-line proportional to $e^{-zu/\sigma^2}e^{-u^2/(2\sigma^2)}$. It is stochastically dominated by $O_0$ since the likelihood ratio decreases. In particular its first three moments are uniformly bounded. The same holds at the other boundary by symmetry, conditional on the pre-exit position and exit side. Stopping the mean and $(b+S_i)(t-S_i)+\sigma^2 i$ at exit from $[-b,t]$ or time $m$, with $b=\sqrt m$, gives
$$
             \Pr(\max_{i\le m}S_i\le t)\le C(1+t)/\sqrt m
                            \qquad(t\ge0).
$$
Indeed the lower-exit probability by time $m$ is at most $(t+C)/(b+t+C)$, and the expected stopped time is at most $(bt+C(b+t+1))/\sigma^2$ by bounding the expected negative part at exit. The identical estimate applies to $-S$.

Put $g_d(x)=\sin(r(x+d))$, $r=\pi/(w+2d)$. The unrestricted expectation after one step is $\ell_d g_d(x)$ with $\ell_d=\exp(-\sigma^2 r^2/2)$. At either excluded boundary the conditional expected sine is $\mathbb E\sin(r(d-O_z))$. For $d=0$ it is nonpositive because the density of $O_z$ decreases, so pairing successive half-waves gives $\mathbb E\sin(rO_z)\ge0$. For fixed $d>\mathbb E O_0+1$ it is positive for large $w$ by the bound
$$
 \mathbb E\sin(r(d-O_z))
               \ge r(d-\mathbb E O_z)-r^3\mathbb E|d-O_z|^3/6.
$$
Thus $Pg_0\ge\ell_0g_0$ and $Pg_d\le\ell_d g_d$ for this positive $d$. The sine functions are comparable to the distance to the nearer wall divided by $w$, with one added to that distance for $g_d$. The flat survival estimate over $\lceil w^2\rceil$ steps and the second inequality give, for all $h\ge0$,
$$
             P^h1\le C\ell_d^h\le C e^{-(K/w^2-D_0/w^3)h}        \tag{2}
$$
with fixed $D_0$. In the first inequality shorten the proof for $h<\lceil w^2\rceil$ by using the bound one and increasing $C$.

For the lower speed bound use $\gamma=K/w^2$, $K_h=e^{\gamma h}P^h$, $D(x)=1+\min(x,w-x)$ and $f_h=(1+\min(h,w^2))^{-3/2}$. Equations (1)–(3) of [the kernel proof](branch-kernel.md) apply, with constants uniform for $h\le5w^3$. Write $A_*$ for the fixed terminal tolerance in (3) there. A fixed narrowing changes $K/w^2$ by $O(w^{-3})$, costing only a bounded factor over this horizon. To make explicit every place where bounded jumps entered that proof, the flat estimate and both sine comparisons were established above. The reserve proof for bin probabilities uses only these and the normal interval bound $C/\sqrt m$ on an interval of length two. The central connection and lower bound from the two walls use the exact normal probabilities in place of Berry–Esseen and the maximal inequality with variance $\sigma^2$. The first step can be required to land in $[1,2]$, with fixed positive probability. The reversed piece starts in the narrowed strip as there, independently of the middle increments, so no conditioning on a continuous endpoint is necessary.

For the short crossing estimate between bins separated by at least $\delta w$, $h<w^2$, first remove paths with some jump exceeding $\delta w/12$ in absolute value. Their probability is at most $2w^2\exp(-c_\delta w^2)$, negligible even compared with $w^{-3}$. On the remaining paths the forward and reversed crossings of the two trisection points leave a middle displacement of magnitude at least $\delta w/8$, accounting for the terminal bin tolerance. Bound the two hitting probabilities without the jump restriction, using the stopped mean with bounded expected overshoots just proved. Their product is at most $C_\delta D(x)D(y)/w^2$. For a given positive number $m$ of middle steps the normal probability of the required interval is at most $C m^{-1/2}e^{-c_\delta w^2/m}\le C'/w$. The disjoint increment decomposition and summation of hitting probabilities from the kernel proof now give the separated-bin bound.

## 3. Descending records from arbitrarily high positions

For the upper speed bound take $w=W+C_0$, $\gamma=K/w^2-A/w^3$, $q=w^{-3}$, $\beta=1/2$ and $\lambda=1-s$ as above. Then $\lambda-\beta\ge1/4$ for large $w$. For $x=0$ or **any** $x>w$ put
$$
        E_h(x)=\{0\le x+S_i\le w\ (1\le i<h),\ x+S_h<0\}.
$$
Uniformly in these $x$ and $h>w^2$,
$$
 \mathbb E[e^{(\lambda-\beta)(x+S_h)}\mathbf1_{E_h(x)}]
             \le C w^{-3}e^{-(K/w^2-D_0/w^3)h}.                  \tag{3}
$$
To see this, reserve $\lfloor w^2/4\rfloor$ steps at each end and another such free piece before the last reserve. On the first reserve one has $S_i\le w-x<0$ when $x>w$, and $S_i\ge0$ when $x=0$. Both cost at most $C/w$ uniformly, even if the first jump has to be very large. The last reversed sums must be negative, costing $C/w$. The central survival is bounded using (2). In the free piece, conditional on the other increments, each terminal interval $[-k-1,-k)$ for $x+S_h$ has probability at most $C/w$ by its normal density. Multiply by $e^{-k/4}$ and sum over integers $k\ge0$. The three reserves change the central exponential estimate by a bounded factor. This gives (3) without bounding the overshoot deterministically.

The no-high-point contribution in [the upper record calculation](binary-upper.md) is
$$
   \sum_{h\ge1} e^{(\gamma-q)h}
        \mathbb E[e^{(\lambda-\beta)S_h}\mathbf1_{E_h(0)}].
$$
For $h\le w^2$ the unweighted first-crossing events are disjoint and the inner exponential saves a fixed amount in expectation at $h=1$ on $S_1<-1$. The outside factors increase the sum by at most $Cw^{-2}\mathbb E[\tau\wedge\lfloor w^2\rfloor]=O(w^{-1})$, where $\tau$ is the first negative time, by the flat estimate. For $h>w^2$ use (3) and sum to get $C/(A+1-D_0)$. Thus for sufficiently large fixed $A$ the total is bounded away from one.

If a segment has a high intermediate point, retain the last such particle and its suffix. There are at most $N$ possible particles at any generation $i$. The total expected contribution conditional on the initial configuration is at most
$$
 N\sum_{i\ge1}e^{-qi}\sup_{x>w}\left[
 e^{-\lambda x}\sum_{h\ge1}e^{(\gamma-q)h}
  \mathbb E[e^{(\lambda-\beta)(x+S_h)}\mathbf1_{E_h(x)}]\right]
                      \le C N w^3e^{-\lambda w}.
$$
Indeed disjointness up to $w^2$ bounds the inner sum there by $e^K$, and (3) bounds its tail uniformly. No bound on how far above $w$ the particle lies is needed. Since $(1-\lambda)w=O(1/w)$, the right side is at most $C'e^{-C_0}$. Choose $C_0$ large after $A$. This gives the strict conditional contraction for the two witness types. The witness lists and telescoping weights of Section 5 of the upper argument use only retained particle identities, positions and generations, so give the same bound here. Consequently
$$
                   v_N\le v-\frac{K}{\theta W^2}+O(L^{-3}).
$$

## 4. Lower bound without bounded sibling displacements

For the lower bound return to $\gamma=K/w^2$. Use the strip-pruned tree and forest of [the lower argument](binary-lower.md). The bounds on a single lineage now follow from Section 2. For pairs splitting at a given parent, independent identical children give a simplification. Let $m_1,m_2$ be the expected numbers in two path tests descending through **all** children, each test at least one step beyond this parent. Then the expected number of ordered pairs meeting those tests through distinct children is exactly $m_1m_2/2$. Each test has half its expected count through either child, and the two subtrees, including the initial displacements, are independent. This identity concerns the full strip-pruned tree before population selection.

In particular the hit second moment bound of Section 2 of the lower argument holds using the entire continuation expectation from the parent. Terms with an immediate ancestral hit or a diagonal hit are bounded as there. For a candidate and competitor in bins $I_j,I_l$ at common distance $h\ge1$ in generations from the split parent at $x$, the distinct-child contribution is bounded by
$$
         C e^{\lambda(j+l-2x)}D(x)^2D(j)D(l) f_h^2 .
$$
For $x\le w/4$, $j\ge w/2$, replace one $f_h$ by $w^{-3}$ using the separated-bin estimate, now also for $h=1$. This uses the entire $h$-step kernels from the parent and never bounds the first displacement. Different seed trees obey the same estimate at zero by independence. Summing with the ancestor means and completion counts as in Section 3 of [the lower argument](binary-lower.md) gives expected hit loss at most $C M^2 e^w/(Nw^3)$ for $M$ seeds. The comparison with the actual selected particles only uses monotonicity under matched increments, valid for all real displacements. Thus the window failure bound (5) of that argument still holds.

## 5. Preparing seeds and paying for the unused part of a block

Use the same generations for the windows as in Section 4 of [the lower argument](binary-lower.md), with $M=r^6$, $H_r=2M$, $w_r=W-r$ and $1\le r\le R=\lceil D_1\log L\rceil$. Given the current leader at zero, compare with a binary tree capped at $M$ individuals, starting from this leader. Before saturation take both children and, when necessary, discard excess children by a fixed ordering independent of their jumps. After saturation keep only the first child of each parent. By generation $H_r$ exactly $M$ comparison individuals exist. The comparison is dominated by the actual process by rank coupling. Each comparison individual there has marginal displacement $\mathcal N(0,H_r)$ by its predetermined lineage, regardless of dependence among the lineages. Thus all $M$ lie above $-2H_r$ except with probability at most $M e^{-2H_r}$. The actual process then has $M$ eligible seeds. Only fresh independent increments after this time are used for the window test.

Test the threshold $-2H_r+v_{w_r}(t-H_r)-A_*/\theta$ at generations $t$ in window $r$. The window failure probability conditional on the initial state is at most $C e^{-cr}$ by the same estimates as in the bounded case. Use the first success, or stop at $n_*=\lceil2L^3\rceil$ on total failure. For duration $\tau$ and leader gain $G$ the positive part of $(v-K/(\theta W^2))\tau-G$ is at most $C(1+r^6)$ on success at stage $r$. Reaching stage $r>1$ requires failure at $r-1$. On total failure the positive part is bounded by $C n_*+\sum_{i=1}^{n_*} U_i$. Its contribution to the conditional expectation is at most
$$
                  C n_* \sqrt{1+L}\,e^{-cR/2}
$$
by Cauchy–Schwarz. Choose $D_1$ sufficiently large. The expected positive loss per block is bounded uniformly in $N$ and the starting configuration.

Repeat at each stopping generation. Through a deterministic time $n$ there are at most $1+n/L^3$ blocks started before $n$. Include the entire last block when summing expected losses, conditioning at each start. To return to $n$, the extra change of leader position after $n$ is bounded in magnitude by $\sum_{i=n+1}^{n+n_*}U_i$, of expectation at most $C n_*\sqrt{1+L}$. The extra deterministic speed term costs at most $C n_*$. Both are independent of $n$ in the bound. Divide by $n$, let $n$ grow at fixed $N$ and use the mean speed limit. This proves the reverse inequality in (1) up to $O(L^{-3})$ and completes the candidate extension.

The independence of the two children in Section 4, Gaussian tail control and the exact centered normal tilt are hypotheses specific to this proof. No extension to arbitrary unbounded reproduction laws follows from it.
