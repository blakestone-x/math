# A Gaussian limit after many cubic logarithmic blocks

**Conditional on the companion proof.** Assume the [rank profile and fluctuation results](fluctuations.md) under their bounded-family hypotheses. Use the scaled positions $P_{n,k}=\theta X_{n,k}$ and write $u_N=\theta v_N$ for the true speed in those units. Let $L=\log N$, $a=3\log L$, $b_N=\lceil L^3\rceil$ and $m=n/b_N$. For a flat start at zero we propose, uniformly in all large $N$, $n\ge b_N$ and ranks $1\le k\le N$,
$$
 \begin{aligned}
 \mathbb E P_{n,k}&=u_N n+L-a-r_k+O(1),\\
 \operatorname{Var}(P_{n,k})&=nD_N+O(\sqrt m),\qquad
                        c/b_N\le D_N\le C/b_N,\\
 \sup_z\left|\Pr\left\{\frac{P_{n,k}-u_Nn-L+a+r_k}{\sqrt{nD_N}}
                       \le z\right\}-\Phi(z)\right|&\le C m^{-1/7}.
 \end{aligned}                                                       \tag{1}
$$
Here $\Phi$ is the standard normal distribution function, $e^{r_k}(1+\min(r_k,L-r_k))=k$ with $r_k\in[0,L]$, and $D_N$ is the actual asymptotic variance per generation in scaled units. The bounds imply a normal limit along **every** sequence with $n/(\log N)^3\to\infty$. The centering uses the true speed. An error of order $L^{-3}$ in speed can accumulate to much more than the standard deviation.

There is a Brownian limit on the time grid of multiples of $b_N$. This leaves the physics prediction for the specific law at a fixed multiple of $(\log N)^3$ unanswered. In particular this argument gives no limit for $b_N D_N$ as $N$ increases.

## 1. Resetting a cloud

Use two initial states, the flat state and the deterministic vector $Q=(-r_k)_{k\le N}$. Both have diameter at most $L$. Write $Y_n$ for the scaled leader started from $Q$. For either initial condition the estimates of Section 8 of [the profile proof](fluctuations.md) hold with any fixed finite moment order in the one-block error estimate. Indeed the diameter has $p$th moment $O_p(L^p)$ for fixed $p$ by the same growth bound, using the initial diameter plus the deterministic displacement bound for short ages. The tail integration with cutoff $A\log L$ works at any fixed order by choosing $A$ sufficiently large for that order. In particular for $n\ge b_N$ apply the one-block estimate to the last $b_N$ steps. Subtracting the leader removes the random offset and gives
$$
           \left\|\max_k |P_{n,k}-P_{n,1}+r_k|\right\|_4\le C .     \tag{2}
$$

In the coupling using the future arrays of independent offspring lists ordered by parent rank, replacing the cloud at $n$ by $P_{n,1}+Q$ changes every later rank by at most this same discrepancy, pointwise. In particular
$$
        \|P_{n+t,1}-P_{n,1}-Y_t'\|_4\le C\qquad (n\ge b_N,\ t\ge0), \tag{3}
$$
where $Y_t'$ uses only fresh arrays and is independent of the cloud at $n$. Equation (3) holds for either initial state. In particular for $Y$ it is an approximate addition law.

For $n\ge b_N$, iterate the corresponding mean estimate on $j$ consecutive intervals of length $n$ and divide by $j$. At fixed $N$, the position divided by elapsed time tends in mean to $u_N$ by [the speed law](../v7/binary-upper.md) and rank comparison, since the flat state and $Q$ differ by at most $L$. Hence $|\mathbb E Y_n-u_N n|\le C$. To transfer to the flat start, compare the two leaders on an initial block of length $b_N$ by the one-block estimate. The offset for the flat state is $L$, that for $Q$ is $a+O(1)$. To see the latter, evaluate the normalization sum for $Q$ at test height $a$. It equals
$$
                 e^{-a}\sum_{k\le N}\frac{D_L(r_k)D_L(a+r_k)}k ,
$$
using the companion definition $D_L(x)=1+\min(x,(L-x)_+)$. It is bounded above by $C e^{-a}L^3$ using the harmonic sum, and below by $c e^{-a}L^3$ restricting to $L/3\le r_k\le 2L/3$, where the harmonic sum has order $L$. The same bounds after shifting $a$ by any fixed $z$ acquire a factor $e^{-z}$ with universal constants for sufficiently large $L$. This brackets the true offset.

On the same future arrays the two clouds after that block therefore differ, uniformly in rank, by $L-a$ plus an error of bounded fourth norm. Translation and rank comparison transfer the bound to every later time. Together with (2) this proves the mean assertion of (1) and
$$
              \|P_{n,k}-Y_n-L+a+r_k\|_4\le C                         \tag{4}
$$
for the flat start.

## 2. A variance per generation

Let $q(n)=\operatorname{Var}(Y_n)$. The Doob argument in the companion proof applies unchanged to $Q$, giving $q(n)\asymp n/b_N$ for $n\ge b_N$. Also
$$
                    \mathbb E|Y_n-\mathbb E Y_n|^4\le C m^2.         \tag{5}
$$
Indeed there are $O(m)$ blocks and each martingale increment has bounded fourth norm by the one-block estimate and Lipschitz comparison to the deterministic profile conditional on the starting cloud. This uses the unconditional fourth moment of the profile error and conditional Jensen to center. For a partial martingale sum $S$ and next difference $Z$, expand $(S+Z)^4$. The $S^3 Z$ term vanishes and Hölder bounds the expected increase by $C(1+\|S\|_4^2+\|S\|_4)$. Induction gives (5).

By (3) and independence, for $n,t\ge b_N$,
$$
 \left|\sqrt{q(n+t)}-\sqrt{q(n)+q(t)}\right|\le C,\qquad
 |q(n+t)-q(n)-q(t)|\le C\sqrt{(n+t)/b_N}.
$$
Consequently $q_*(n)=\lim_{j\to\infty}2^{-j}q(2^j n)$ exists with $|q_*(n)-q(n)|\le C\sqrt m$ by summing the dyadic errors. The same inequality on $2^jn,2^jt$ gives exact additivity of $q_*$ on integers at least $b_N$. Common multiples imply $q_*(n)=D_N n$ with $D_N\asymp1/b_N$. Equation (4) transfers the variance estimate by changing standard deviations by at most a constant.

## 3. A quantitative normal approximation

For large $m$ split $n$ into $J=\lfloor m^{2/7}\rfloor$ blocks of nearly equal lengths $t_i$. Write $S$ for the sum of independent centered leaders from $Q$ on these blocks, using their actual arrays. By (3), the mean estimate and (4),
$$
              \|P_{n,k}-u_Nn-L+a+r_k-S\|_2\le C J .
$$
The variance $s^2$ of $S$ is comparable to $m$, with $|s^2-nD_N|\le C\sqrt{mJ}$ by Section 2. The classical Berry–Esseen inequality for independent centered summands bounds the Kolmogorov distance of $S/s$ to a standard normal by a constant times the sum of third absolute moments divided by $s^3$. By (5) this is $O(J^{-1/2})$. Replacing $s$ by $\sqrt{nD_N}$ adds $O(\sqrt{J/m})$ by boundedness of $x\Phi'(x)$.

Finally, with probability at least $1-CJ^2/(m\delta^2)$ the standardized coupling error is at most $\delta$. Shift the test threshold by $\pm\delta$ and use the bounded normal density. With $\delta=m^{-1/7}$ the total error is $O(m^{-1/7})$. Enlarging constants covers the bounded range.

## 4. A functional consequence

Let $M\to\infty$ be an integer while $N$ may vary arbitrarily among sufficiently large integers. At times $j/M$ for $1\le j\le M$ take
$$
                    \frac{P_{j b_N,k}-u_Nj b_N-L+a+r_k}
                               {\sqrt{M b_N D_N}},
$$
assign zero at time zero and interpolate linearly. For any choice of rank $k=k_N$ the resulting process converges in law on $C[0,1]$ to standard Brownian motion. Indeed by (4) and a union bound the maximum grid error in replacing the numerator by $Y_{j b_N}-u_N j b_N$ is negligible after scaling, with exceedance probability $O(1/(M\varepsilon^4))$. For the latter process (3) compares any fixed list of successive increments over disjoint grid intervals to independent copies from $Q$, with bounded fourth norm error per increment. At the first interval from zero the comparison is exact. The normal approximation of Section 3 applies also to $Y$ by its proof, giving the finite-dimensional normal limits with independent increments.

For grid points at distance $h$ the fourth moment of the difference is at most $C h^2$ by (3), (5) and the mean estimate. This extends to interpolated times by splitting into the two end pieces and a grid interval. On a fraction $\lambda$ of one cell the moment is bounded by $C\lambda^4/M^2\le C(\lambda/M)^2$. The Kolmogorov tightness criterion completes the proof. This statement deliberately samples the process at cubic logarithmic intervals. A maximum over all intermediate generations would require further estimates on short excursions.
