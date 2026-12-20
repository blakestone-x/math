# From the layer law to expected path lengths

The [layer calculation](layer.md) predicts a distributional shift for a
longest path starting at vertex one. Passing to expectations requires tail
control. We give that argument here and bound the oscillation in the
limiting mean caused by integer path lengths.

## Result

Include each edge $i\to k$, $i<k$, independently with probability $p_k$.
Let $R_n$ be the longest path length in edges from vertex one. Set
$$
 T=\sum_{k=2}^n p_k,\quad r=\sqrt{\mathrm e T},\quad
 h_T=\mathrm e T-\tfrac32\log(\mathrm e T),\quad
 K=\lfloor h_T\rfloor,\quad \theta_T=h_T-K .
$$
Suppose $T\to\infty$ and $\max p_k\le \exp(-3ar/4)$ eventually for some
fixed $a>0$. Then
$$
                    \limsup_{n\to\infty}\mathbb E(R_n-K)^2<\infty .        \tag{1}
$$
This condition holds in the layer model with its parameter $a$. The tail
argument only uses the maximum probability and the total $T$.

Under the additional hypotheses and distributional conclusion of
[the layer theorem](layer.md), write $J=J(\mu)>0$ for its limiting
excursion weight. Let $M$ have survival function
$G(x)=\mathbb E\exp(-C_* Z_\infty e^x)$, with $C_*>0$ and
$0<Z_\infty<\infty$ almost surely, as in the [tree calculation](critical-window.md).
Then
$$
 \mathbb E R_n=K+\mathbb E\lfloor \theta_T+\log J-M\rfloor+o(1).          \tag{2}
$$
For two orderings of the same probabilities with limiting weights
$J_1,J_2$, put $D=\log(J_1/J_2)$. Their mean difference satisfies
$$
 \mathbb E R_n^{(1)}-\mathbb E R_n^{(2)}
   =D+\rho(\theta_T)+o(1),\qquad
            \sup_\theta|\rho(\theta)|<0.00021 .                          \tag{3}
$$
The bound applies only to the periodic term. The $o(1)$ has no estimated
rate, so (3) gives no numerical error guarantee at a specified graph size.

## Tree inputs and the random deadline

Start with a root at time zero. Each individual gives birth forever at
rate one, independently. For a particle $u$ born at $X(u)$ in generation
$i$ write $V(u)=\mathrm e X(u)-i$. Put $m_k=\tfrac32\log k$ for $k\ge1$.
Let $M_k$ be the minimum of $V-m_k$ in generation $k$, and $M_k(d)$ the
same minimum restricted to paths with every ancestral position, including
the final one, at most $d\sqrt k$. Use $+\infty$ for an empty minimum.
We use just the following two convergence statements from
[Section 3 of the homogeneous proof](critical-window.md), for fixed $d>0$,
$$
 M_k\Rightarrow M,\qquad M_k(d)\Rightarrow M-\log Q(d),
 \qquad Q(d)=\Pr(\max\mathcal E\le d)>0
$$
where $\mathcal E$ is a standard unit Brownian excursion. In particular
$0<G(x)<1$ for every finite $x$ and $G$ is continuous.

Mark the root and rank the marked population in decreasing generation,
breaking ties by birth order. While awaiting vertex $k$, mark a child of
the marked parent of rank $i$ with probability $(1-p_k)^{i-1}$ using a
fresh uniform. Children of unmarked parents stay unmarked. With $m$ marks
add dummy arrivals at rate $(1-p_k)^m/p_k$. The marked and dummy arrivals
together have rate $1/p_k$. Their transition probabilities coincide with
the highest reachable predecessor rule in the graph. Zero probabilities
can be omitted since the corresponding vertices are unreachable. Therefore
$R_n$ is the highest marked generation at a deadline $S$ whose successive
gaps are independent exponentials of means $p_k$. We have
$$
 \Pr(|S-T|>1)\le \sum p_k^2\le T p_{\max},\qquad p_{\max}=\max p_k.       \tag{4}
$$
This comparison needs no independence between $S$ and the tree.

## Upper tail

First we derive a uniform left-tail estimate for $M_k$. For
$0\le y\le k+m_k$ put $v=\Pr(M_k\le-y)$. Run the tree for $y/\mathrm e$
units. The number $N$ alive has the geometric law on $\{1,2,\dots\}$
with parameter $z=e^{-y/\mathrm e}$. Indeed the probabilities
$e^{-t}(1-e^{-t})^{m-1}$ solve the pure-birth equations with rates $m$
and one initial particle.

From each living individual start a fresh subtree using only births
after this time. These subtrees are independent even for individuals
related before the cut. Each has probability $v$ to gain $k$ generations
in the remaining $(k+m_k-y)/\mathrm e$ units. Any success implies the
original tree has reached generation $k$ by $(k+m_k)/\mathrm e$. Hence
for all sufficiently large $k$,
$$
 0<c_0\le\Pr(M_k>0)\le\mathbb E(1-v)^N
     =\frac{z(1-v)}{v+z(1-v)} .
$$
Here one may take $c_0=G(0)/2$. It follows that
$\Pr(M_k\le-y)\le c_0^{-1}e^{-y/\mathrm e}$, also for $y>k+m_k$ by
impossibility.

For positive integer $x$ put $k=K+x$. Since $m_K=\tfrac32\log(\mathrm e T)+o(1)$,
we have $k+m_k-\mathrm e(T+1)\ge x-O(1)$ uniformly. Comparing to the full
tree at $T+1$ and using (4) gives
$$
                 \Pr(R_n\ge K+x)\le C e^{-x/\mathrm e}+T p_{\max}.        \tag{5}
$$
Use (5) only up to $k\le4T$. For $k>4T$ count paths directly. The sum of
their probabilities is the elementary symmetric sum of degree $k$ in the
head probabilities, so
$$
       \Pr(R_n\ge k)\le T^k/k!\le(\mathrm e T/k)^k\le(\mathrm e/4)^k.    \tag{6}
$$
This avoids accumulating the deadline error over a possibly very large
number of vertices.

## Lower tail

Take integers $6\le x\le x_*=\lfloor\min(1,a/2)r\rfloor$ and put
$k=K-x+1$. Consider the root children born by $x/(3\mathrm e)$. In each
child's own coordinates seek a path of length $k-1$ with
$M_{k-1}(a/4)\le0$. By the restricted minimum limit each child succeeds
with probability at least some $\delta>0$ uniformly in this range for
large $T$, since $K-x_*\to\infty$. Independence of the subtrees and the
Poisson number of children give failure probability at most
$\exp(-\delta x/(3\mathrm e))$.

Every such success yields a path from the original root by
$$
 \frac{x/3+k-1+m_{k-1}}{\mathrm e}
     \le T-\frac{2x}{3\mathrm e}\le T-1 .
$$
Here $k-1=K-x$ and $m_{k-1}\le\tfrac32\log(\mathrm e T)$.
All positions on the path are bounded by
$x/3+(a/4)\sqrt{k-1}\le ar/2$.

Choose one successful path using only the full tree, before looking
at any marking uniforms. To see that its marks survive with high
probability, let $N_i$ count all full-tree individuals at generations
at least $i-1$ born by $t_i=(i+ar/2)/\mathrm e$. At the path's $i$th
birth the parent's rank, if marked, is at most $N_i$. The expected
population of generation $\ell$ by time $t$ is $t^\ell/\ell!$, by
iterated integration. Thus
$$
 \mathbb E N_i
   =\sum_{\ell\ge i-1}\frac{t_i^\ell}{\ell!}
   \le\sum_{\ell\ge i-1}e^{\mathrm e t_i-\ell}\le C e^{ar/2}.
$$
Conditional on the full tree and past marking choices, a first lost
mark at this step before the deadline costs at most $p_{\max}N_i$ by
the fresh uniform rule. One can continue marking after the last arrival
at $p_{\max}$ to avoid stopping the test partway. We sum the first-loss
bounds without conditioning on the deadline's accuracy. Together with
(4) this proves
$$
 \Pr(R_n\le K-x)
   \le e^{-\delta x/(3\mathrm e)}+CTe^{-ar/4}+Tp_{\max}.                 \tag{7}
$$
For $x_*<x\le K$ use the right-hand side at $x_*$ by monotonicity.
Larger $x$ have zero probability.

For a nonnegative integer variable $Y$ its second moment is
$\sum_{x\ge1}(2x-1)\Pr(Y\ge x)$. Apply this identity to the positive
and negative parts of $R_n-K$. The exponential tails in (5)–(7) are
summable with these weights. All remaining errors are bounded by
polynomials in $T$ times $e^{-c\sqrt T}$ for some $c>0$. This proves
(1) and uniform integrability of the centered heights.

## Passing to means and bounding the lattice oscillation

Along any subsequence on which $\theta_T\to\theta\in[0,1]$, the layer
law at integer threshold $K+l$ gives
$$
 \Pr(R_n-K<l)\longrightarrow G(\theta-l+\log J)
      =\Pr(\lfloor\theta+\log J-M\rfloor<l).
$$
By (1) the means converge along this subsequence. In particular the
limiting integer variable is integrable, hence so is $M$. The expected
floor is continuous in $\theta$ because $M$ is atomless and the change
of the floor is bounded on bounded phase intervals. The subsequence
argument proves (2), including sequences whose phases do not converge.

Write $\{x\}=x-\lfloor x\rfloor$. Subtraction in (2) yields (3) with
$$
 \rho(\theta)=
   \mathbb E\{\theta+\log J_2-M\}
    -\mathbb E\{\theta+\log J_1-M\}.
$$
In distribution $M=\log U-\log(C_*Z_\infty)$ for a mean-one exponential
$U$ independent of $Z_\infty$. Integrating the density of $U$ and using
Euler's reflection formula gives, for $t>0$,
$$
 \left|\mathbb E e^{itM}\right|
 \le|\Gamma(1+it)|=\sqrt{\frac{\pi t}{\sinh(\pi t)}} .
$$
The fractional part has constant Fourier coefficient $1/2$ and
nonzero coefficients of magnitude $1/(2\pi |k|)$. One may first take
Fejér averages, which are bounded between zero and one and converge
away from integers, then pass to expectations by atomlessness. The
resulting expected series is absolutely convergent. In particular
$$
 \begin{aligned}
 |\rho(\theta)|
 &\le \frac{2}{\pi}\sum_{k\ge1}\frac1k
                 \sqrt{\frac{2\pi^2 k}{\sinh(2\pi^2 k)}}\\
 &=4\sum_{k\ge1}\frac{e^{-\pi^2 k}}{\sqrt{k(1-e^{-4\pi^2 k})}}
 \le \frac{4e^{-\pi^2}}{(1-e^{-\pi^2})\sqrt{1-e^{-4\pi^2}}}
 <0.00021 .
 \end{aligned}
$$

For the [paired simulation](layer_check.py), place a layer of limiting
width $w$ at the start and then at the midpoint. With
$q=\Pr(\mathcal E(1/2)\le a\mid\max\mathcal E\le b)$, the predicted
start-minus-midpoint mean loss has leading term
$D=-\log(q+(1-q)e^{-\mathrm e w})$. The periodic correction above
is uniformly small. The remaining finite-size error can be much larger
than the simulation's sampling uncertainty.
