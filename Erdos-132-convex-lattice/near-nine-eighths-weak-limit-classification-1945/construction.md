# Realizing arbitrary width data by paired arcs

We prove the converse of the [weak-limit theorem](theorem.md). Fix an allowed $\lambda,x,\mu,\nu$, with notation as there. We first produce a finite system of circular arcs **on one new body of width one**, then insert outer and inner point sets on paired arcs, and finally insert the short-edge components. The order matters: simply moving arcs independently could introduce a third distance above the intended second distance.

## 1. Preparing circular windows

Write
$$
          b(\theta)=x(\theta)-e(\theta)/2,\qquad
          w(\theta)=\rho(\theta)-1/2.
$$
Then $b$ is $\pi$-periodic, $w$ is antipodally odd almost everywhere, and
$$
       b'=wf,\quad \int_0^\pi w f\,d\theta=0,\qquad
       \lambda\,d\mu\le(1/2-|w|)\,d\theta .                            \tag{5}
$$
We will prescribe subintervals of constant $b$, redistributing $w$ in the remaining intervals. The vector integral in (5) must be restored **exactly**, not just asymptotically.

Let $0<\epsilon<1/8$. Partition $[0,\pi)$ into finitely many half-open cells $I_i$ of common length $s\le\epsilon^3/100$, and use their translates on $[\pi,2\pi)$. Put $\mu_i=\mu(I_i)$, so $\sum_i\mu_i=1/2$. For $\mu_i>0$ take a centered closed window $J_i\subset I_i$ of length $l_i$; cells of zero mass have no window, with $l_i=0$. Choose
$$
 \begin{array}{c|c|c}
       & l_i\quad(\mu_i>0) & \lambda_\epsilon\\ \hline
 \lambda>0 & 2(1-\epsilon)\lambda\mu_i & (1-2\epsilon)\lambda\\
 \lambda=0 & \epsilon s/4              & \epsilon s/8
 \end{array}
$$
and the same windows translated by $\pi$. In both cases $\lambda_\epsilon>0$ tends to $\lambda$, and
$$
           2\lambda_\epsilon\mu_i<l_i\le(1-\epsilon)s
                  \qquad(\mu_i>0).                                    \tag{6}
$$
The positive-$\lambda$ upper bound uses (5); the zero case allows even atomic $\mu$.

Let $E$ be the complement of the windows in the first half-turn. On that half-turn set $w_0=0$ on all windows and
$$
              w_0=\frac{1-\epsilon}{s-l_i}\int_{I_i}w(t)\,dt
                               \quad\text{on } I_i\cap E .
$$
For $\lambda>0$, (5) gives $|\int_{I_i}w|\le s/2-\lambda\mu_i$, whence $|w_0|\le(1-\epsilon)/2$. For $\lambda=0$, $|w_0|\le(1-\epsilon)/(2(1-\epsilon/4))\le1/2-3\epsilon/8$.

Correct the two moments simultaneously. With $f$ a column vector, put
$$
       v_0=\int_0^\pi w_0 f,\qquad
       G=\int_E ff^{\mathsf T},\qquad
       w_\epsilon=w_0-1_E f^{\mathsf T}G^{-1}v_0.                      \tag{7}
$$
Indeed $|v_0|\le\pi s$: subtract $(1-\epsilon)w$ from $w_0$, which changes no total moment by (5), and use the zero mean of that difference on each cell and the variation of $f$ there by at most $s$. For any unit vector $y$, the function $(y\cdot f)^2$ is nonnegative with variation at most $2s$ in a cell. Since $|E\cap I_i|\ge\epsilon s$, summing lower estimates by cell minima gives
$$
        y^{\mathsf T}Gy\ \ge\ \epsilon\pi/2-2\pi s\ \ge\ \epsilon\pi/4 .
$$
Thus the correction is bounded by $4s/\epsilon<\epsilon/8$, and we obtain
$$
          |w_\epsilon|\le 1/2-\epsilon/4,\qquad
          \int_0^\pi w_\epsilon f=0 .
$$
Extend $w_\epsilon$ antipodally oddly. Define $b_\epsilon(0)=b(0)$ and $b_\epsilon'=w_\epsilon f$ by integration. The moment condition makes $b_\epsilon$ exactly $\pi$-periodic, so $x_\epsilon=b_\epsilon+e/2$ satisfies (1). The maps converge uniformly to $x$: on any initial half-turn subinterval the error from $w_0-(1-\epsilon)w$ against $f$ is at most $\pi s+s$ by full cells plus one partial cell, and the other errors are bounded by $\pi\epsilon/2+4\pi s/\epsilon$. In particular the error is $O(\epsilon)$.

Each window and its antipode have the same constant $b_\epsilon=b_i$. Their images are paired arcs of radius $1/2$ about $b_i$. The bound $\rho_\epsilon=1/2+w_\epsilon\ge\epsilon/4$ ensures the support map is injective, and only antipodal angles can give distance one, by §2 of the theorem. Distinct window pairs are compact, disjoint and separated from antipodal overlap. Consequently all distances **between different pairs of windows** are bounded away from both zero and one, at this fixed stage. We do not require a stage-independent separation.

## 2. Selecting the active and matched sites

At fixed $\epsilon$ put
$$
       a=2\lfloor3n/16\rfloor,\qquad
       \omega=\lambda_\epsilon/a,\qquad
       R=\frac1{2\cos(3\omega/2)},\quad
       r=\sqrt{1-R^2\sin^2\omega}-R\cos\omega,\qquad m=R-r .
$$
Thus $D=2R\cos(\omega/2)>1$, $m\sim\omega^2$, $2r<1$, $\tau\to2$, as in [1943](../near-nine-eighths-sharp-minimum-scale-1943/theorem.md). Choose integers $k_i$ of sum $a/2$, with $|k_i-a\mu_i|\le1$ and $k_i=0$ for zero-mass cells. Rounding down and distributing the remainder to positive fractional parts suffices. For all sufficiently large $n$, every nonzero cell has $k_i\ge2$ and
$$
                         2k_i\omega<l_i
$$
by (6). If $\alpha_i$ is the left endpoint of $J_i$, use the directions
$$
        \alpha_i+2j\omega,\qquad
        \alpha_i+\pi+(2j+1)\omega,\qquad 0\le j<k_i .
$$
At each such angle $\theta$ place two points
$$
       2R x_\epsilon(\theta)=2R b_i+R e(\theta),\qquad
       2R x_\epsilon(\theta)-m e(\theta)=2R b_i+r e(\theta).          \tag{8}
$$
The common dilation $2R\to1$ and displacements of size $m\to0$ preserve the strict cross-window margins of §1 for sufficiently large $n$.

Within each window pair, angles in a single window span at most $s$, and the differences across opposite windows deviate from $\pi$ by positive odd multiples of $\omega$ smaller than $s$. Thus on the outer circle the largest lengths are exactly $D$ and one, at deviations $\omega,3\omega$, respectively; all other pairs are shorter than one. There are $2k_i-1$ diameter pairs and $2k_i-3$ outer unit pairs by counting index differences $0,-1$ and $1,-2$. A mixed pair has maximum length one exactly across a diameter's two directions, giving $2(2k_i-1)$ mixed unit pairs. All inner chords are shorter than one. The minimum separation is $m$, achieved on precisely the $2k_i$ shared rays: same-circle nonzero distances are at least $2r\sin\omega>m$ and mixed distances off a shared ray exceed $R-r$. Each outer site has at least one mate and each inner site has at least one unit neighbor.

Writing $g$ for the number of nonempty window pairs, this gives
$$
                   |A|=|B|=a,\qquad N=3a-5g,\qquad
                   M_{\mathrm{arcs}}=a .                             \tag{9}
$$
No other distance above one has been allowed except $D$. Every regular matched direction is the chosen $\theta$ since the sole shortest neighbor of each outer site lies on that ray.

## 3. Placing the remaining population

Approximate $\nu$ weakly by finitely supported probabilities on $K$, taking the approximation error to zero with $\epsilon$. For example divide $K$ into Borel pieces of diameter at most $\epsilon$ and use one point per occupied piece of a finite partition. When (4) is required, use instead finite truncations with the tail mass pooled at one retained atom, so the sums of square roots of the weights are uniformly bounded by $\sum_i\sqrt{p_i}$. Move all the chosen points a fraction $\sqrt\epsilon$ toward a fixed interior point $z_*$ of $K$. This does not change the weak limit. Distinct centers stay distinct; denote them by $z_j$, with masses $p'_j$, $1\le j\le h$.

Some disk of radius $b_*>0$ about $z_*$ lies in $K$. By convexity each $z_j$ has a disk of radius $b_*\sqrt\epsilon$ in $K$. The support functions of $K$ and $K_\epsilon=\operatorname{conv}x_\epsilon(\mathbb T)$ differ by $O(\epsilon)$ by uniform convergence with that rate. Thus for all sufficiently small $\epsilon$ the disks of radius $b_*\sqrt\epsilon/2$ about the centers lie in $K_\epsilon$ (test its supporting half-planes). Since $K_\epsilon$ has diameter one, the centers are then separated from its boundary and their distances to all boundary points and to all other centers are strictly below one. For distinct centers there is a positive minimum separation when there is more than one. These margins again need hold only at each fixed stage.

Put $u=n-2a$ and round $u p'_j$ to integers $u_j$ of sum $u$ with error at most one. At $z_j$ insert a triangular patch of mesh $m$ of $u_j$ sites as in [1943 §3](../near-nine-eighths-sharp-minimum-scale-1943/theorem.md). Empty patches can be omitted. The radius is at most $2m\sqrt{u_j}$ and there are at least $3u_j-C_1\sqrt{u_j}$ shortest pairs for an absolute $C_1$, also for bounded $u_j$. All patch diameters tend to zero, and by the fixed margins every distance from one patch to another or to a site in (8) is strictly between $m$ and one for sufficiently large $n$. Thus the patches form precisely $U$ and (9) still holds, with total shortest count bounded below by
$$
                    M\ge a+3u-C_1\sum_j\sqrt{u_j}.                     \tag{10}
$$

## 4. Taking the limits

Let $\epsilon$ tend to zero in stages. At each stage all of the preceding claims hold for **every** sufficiently large $n$; choose successive increasing thresholds so they hold on the corresponding blocks and $g,h\le\sqrt n$. In the general case
$$
         \sum_j\sqrt{u_j}\le\sqrt{hu}\le n^{3/4}.
$$
When (4) holds this sum is at most $\sqrt u\sum_j\sqrt{p'_j}+h=O(\sqrt n)$. Equations (9)–(10) now give the required deficit bounds, since $3a=9n/8+O(1)$ and $a+3u=9n/8+O(1)$. Also $\lambda_\epsilon\to\lambda$ gives $n^2m\to(8\lambda/3)^2$ even at $\lambda=0$.

The unweighted angular probabilities of the outer points converge to $\mu$: each half-cell mass has rounding error at most $1/a$, the total error is at most $2g/a$, and the maximal angular cell length tends to zero. Here a half-cell means one cell of the first half-turn or its antipode. The uniform approximation $2R x_\epsilon\to x$ and the vanishing radial displacements give the two position limits. Removing the $O(\Delta)$ exceptional sites of 1935 does not change the angular or joint limit. The patch-center probabilities converge to $\nu$, their total rounding error is at most $h/u$, and their maximal radius tends to zero. This proves all parts of the converse.
