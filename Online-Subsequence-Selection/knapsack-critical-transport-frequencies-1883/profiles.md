# Profiles and time changes

Notation is from the [statement](theorem.md). Here is the representation input explicitly. Set $a_0=d/(d+1)$, $a=\gamma/2$, $p=1/a>2$ and $\tau_n=(a_0n)^a/a$. Let $Z$ be standard normal, $\phi$ the density of $\sqrt c\,Z$ and
$$
                         K(v)=\mathbb E(\sqrt c\,Z-|v|)_+.
$$
The [critical representation theorem](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md) says that, modulo an additive $o(1)$, the deficit sequences under (1) are exactly
$$
       f(\tau_n),\qquad f(r)=\tfrac12+(K*\mu)(r),\qquad
       \mu\ge0,\quad D_\mu:=\sup_{s<t}|\mu((s,t])-\gamma(t-s)|<\infty.    \tag{6}
$$
Every such sequence, to this accuracy, is available in each of the three size-law classes in the statement. All measures are locally finite. All convolutions in this argument are on the **whole real line**. The kernel $K$ is even, strictly positive, $\int K=c/2$, and
$$
                              K''=\phi-\delta_0
$$
distributionally: away from zero differentiate the two normal tails, and at zero the slope drops by one. Both $K$ and its one-sided derivatives have Gaussian decay.

## 1. Necessary profile conditions

We call a real function $f$ on the line a permissible curve if for some finite $M\ge1$,
$$
 \begin{gathered}
   \inf f>1/2,\qquad \|f\|_\infty\le M,\qquad
   \operatorname{Lip}(f)\le M,\qquad f''\le M\,dr,\\
               \left|\int_s^t(f(r)-C)\,dr\right|\le M
                       \quad\text{for all }s<t.                         \tag{7}
 \end{gathered}
$$
The curvature inequality means precisely that $f(r)-Mr^2/2$ is concave. In particular it allows downward jumps of the velocity. For (6), the uniform bound on $\mu$ over unit intervals and the Gaussian tails imply boundedness and the Lipschitz estimate (bound the oscillation by the supremum of the absolute one-sided slopes on each translated unit interval, enlarged by one for increments of size at most one). Likewise $f''=\phi*\mu-\mu$ has a uniform upper bound as a measure. The positive mass $\mu((s,s+L])\ge\gamma L-D_\mu$ for fixed $L>D_\mu/\gamma$, and $\min_{[0,L]}K>0$, give the strict separation from $1/2$. Finally, integrating the convolution on $(s,t)$ and using the discrepancy of every translate of that interval gives the signed integral bound $(c/2)D_\mu$. Thus (7) holds.

## 2. The converse after a dilation

Every curve satisfying (7) yields a sequence available in (6) after **one fixed dilation of time**. The dilation may depend on the curve, not on the horizon.

Use $\widehat h(\xi)=\int e^{-i\xi x}h(x)\,dx$. Let $R$ be the real even Schwartz function with
$$
 \widehat R(\xi)=\frac{\xi^2}{e^{c\xi^2/2}-1},
 \qquad \widehat R(0)=2/c .
$$
Indeed the removable singularity is smooth and at infinity all derivatives decay rapidly. Since $\xi^2\widehat K(\xi)=1-e^{-c\xi^2/2}$, we have $K*R=\phi$. For $L>1$ write $g(t)=f(t/L)-C$ and set
$$
                      \mu=\gamma\,dt-g''+(R*g)\,dt.                     \tag{8}
$$
The distribution $g''$ is the signed derivative measure of the right slope of $g$. On each bounded interval this slope is a decreasing function plus a linear function, by (7), and is right continuous with absolute value at most $M/L$. Thus $g''((s,t])=g'_+(t)-g'_+(s)$ and its total variation is uniformly bounded over unit intervals (the positive part there is at most $M/L^2$). The convolution term satisfies
$$
          \|(R*g)-(2/c)g\|_\infty
                  \le(M/L)\int|x R(x)|\,dx .
$$
Because $\gamma+2g(t)/c=(2/c)(f(t/L)-1/2)$ is bounded strictly away from zero, and $g''\le(M/L^2)\,dt$, the measure (8) is nonnegative for large fixed $L$. Its discrepancy is at most $2M/L+LM\|R\|_1$ by (7), integrating each translated copy of $g$ separately.

Now $K*g''=K''*g=(\phi*g)-g$. To justify this without any decay assumption on $g$, test against a smooth compactly supported function. Its convolution with $K$ and all derivatives decay rapidly; integration by parts in distributions therefore applies, by the unit-interval variation bound and boundedness of $g$. The two resulting functions are continuous, using continuity and Gaussian decay of $K$ for the convolution with $g''$. Fubini also gives $K*(R*g)=\phi*g$. Hence
$$
                 \frac12+K*\mu=C+g=f(\,\cdot\,/L).
$$
This proves the converse at the claimed time scale.

## 3. The two cluster sets

For a permissible curve set
$$
     \Pi_T^f=\frac{p}{T^p}\int_0^T r^{p-1}\delta_{f(r)}\,dr\qquad(T>0).
$$
Take $L=1$ for (6) or fixed $L$ from (8). The pointwise cluster set of $f(\tau_n/L)+o(1)$ is exactly that of $f(r)$ at $r\to+\infty$, since the grid is increasing to infinity with gaps tending to zero and $f$ is Lipschitz. This is a compact interval by continuity and boundedness, lying strictly above $1/2$.

Use the bounded Lipschitz metric on probabilities, testing functions with absolute value and Lipschitz constant at most one. At $T=\tau_N/L$ the bounded Lipschitz distance from the discrete empirical law to $\Pi_T^f$ tends to zero. Indeed the pushforward of the uniform measure on $[0,N]$ by $y\mapsto(a_0 y)^a/(aL)$ has precisely the indicated time density. Rounding $y$ up to the nearest integer changes the test values by a vanishing amount on late unit intervals; the initial finitely many intervals have vanishing relative weight. A termwise $o(1)$ in the original deficits has vanishing Cesàro effect. Between consecutive $T$ values the continuous prefix laws differ in that metric by at most $2(1-(T_{\rm small}/T_{\rm large})^p)=o(1)$. Thus the weak cluster set is exactly that of $\Pi_T^f$ as $T\to\infty$, unaffected by the dilation.

All laws are supported on a common compact interval, and the limiting laws are supported on the pointwise cluster interval because $f$ eventually lies in each of its neighborhoods. Their means are $C$: integrating by parts the primitive in (7) gives $\big|\int v\,d\Pi_T^f-C\big|\le 2pM/T$. In particular the point interval contains $C$. Finally $T\mapsto\Pi_T^f$ is continuous and its tail closures are nested compact connected sets in the weak topology; their intersection is nonempty compact connected. This proves conditions 1 and 2 and reduces the rest of the theorem to permissible curves.
