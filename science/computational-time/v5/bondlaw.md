# A universal crossover law for a message between two endpoints

**Supplement to bondedge.md.** This candidate result resolves the bounded transition window. Communication across a sparse interval has a universal profile determined by dimension after one cone-dependent shift. The number of paths in that window has a Poisson limit with a random intensity. The randomness in the intensity comes from early branching near the two endpoints.

## 1. Statement

Use a proper cone $K$ in dimension $d\ge2$, a fixed strict displacement $x$, the minimizing covector $l$ with $l(x)=1$, and $\kappa=C(l)^{1/d}$ as in bonds.md. In $I(0,tx)$ draw Poisson sites of intensity $1/p$ with independent probability-$p$ links on all strict pairs, including pairs involving two extra endpoints $0,tx$. Let $Z$ be the number of directed paths joining the endpoints. Write
$$
 z=\kappa t,\qquad L=\log(1/p),\qquad a=(d-1)/2,\qquad
 \beta=z-L-a\log z .
$$
Suppose $p\to0$, $t\to\infty$, $\beta\to b\in\mathbb R$. Write $\mu,\Sigma$ for mean and covariance of the probability density $f(y)={\bf1}_K(y)e^{-\kappa l(y)}$, and set
$$
 c_K=\frac{(d/(2\pi))^a}{\sqrt{d\det\Sigma}} .
$$
Here the coordinate volume is the one used in $C(l)$ and in the sampling intensity. Under invertible linear coordinate changes the covariance transforms by the linear map and the compensating scale in $\kappa$, leaving $\det\Sigma$ unchanged.

Construct the following auxiliary branching process depending only on $d$. A particle of weight $w$ has children of weights $w e^{-u}$ for the points $u>0$ of an independent Poisson process of intensity $u^{d-1}du/(d-1)!$. Start with weight one. The total generation weights converge in mean square to a positive variable $W$ of mean one. Take independent copies $W_1,W_2$.

**Theorem.** The limit distribution of $Z$ is Poisson conditional on the random intensity $c_K e^b W_1 W_2$. In particular
$$
 \Pr(\text{link})\longrightarrow
         1-\mathbb E\exp\{-c_K e^b W_1W_2\}.                     \tag{1}
$$
The probability lies strictly between zero and one for every finite $b$. This result concerns an independently wired cone network. It requires opportunities to transmit between all strictly comparable pairs. It does not identify physical spacetime with a random graph.

## 2. The mean and the window of path lengths

Use the convolution densities $f_k=f^{*k}$. With $J_k$ as in bondedge.md,
$$
 J_k(y)=e^{\kappa l(y)}f_{k+1}(y).
$$
Indeed the last increment accounts for the positive deficit at the endpoint. Thus the expected number of paths with $k$ internal vertices is $p e^z f_{k+1}(tx)$. The mean is $\mu=d x/\kappa$, and differentiating the identity for the exponentially tilted mean at rate $s\kappa$ gives $\kappa\Sigma l=\mu$. Consequently $\mu^\mathsf{T}\Sigma^{-1}\mu=d$.

Put $k_*=z/d$ and for fixed $A>0$ use the band $|k-k_*|\le A\sqrt{k_*}$. The uniform local central limit estimate of bondedge.md gives, uniformly in this band and for bounded $h$ and fixed integer $j$,
$$
 f_{k+j}(tx-h)=
 \frac{\exp\{-d(k-k_*)^2/(2k_*)\}+o(1)}
      {(2\pi k_*)^{d/2}\sqrt{\det\Sigma}}.
$$
Summing by Riemann sums gives limiting band mean $c_K e^b G_A$, with
$$
                 G_A=\int_{-A}^{A}\sqrt{d/(2\pi)}\,e^{-d s^2/2}\,ds.
$$
The saddle bound in bondedge.md makes the expected count outside the band vanish as first $t\to\infty$ and then $A\to\infty$. The same bound yields $\sup_y f_k(y)\le C k^{-d/2}$. In particular $\mathbb EZ\to c_K e^b$.

## 3. What each endpoint contributes

At the lower endpoint expose only the reachable sites in the cap $\kappa l(y)\le R$ for fixed $R>0$, including the initial endpoint. At the upper endpoint work backwards with the displacement $tx-y$. Use only edges internal to each cap. For large $t$ these two caps are disjoint and each is a full truncated cone up to null sets. The remaining open slab will be called the middle. Its sites and all edges involving it are fresh.

For fixed $R$, the two finite lists of reached positions converge in a coupling to independent branching trees truncated at level $R$. Every tree particle at $y$ produces offspring at $y+w$ with intensity $dw$ for $w\in K$, retaining only those in the cap. A root is included. This is the finite exploration proof of Section 5 of bonds.md on a bounded cap. More explicitly, before $m$ discoveries the unseen intensity is $p^{-1}(1-p)^{j(y)}$ with $j(y)\le m$. The density of new children thus differs from one by at most $mp$ on the eligible set. Extra edges between discovered particles have probability at most $m^2p$ up to truncation. The expected number of discovered particles is bounded uniformly in $p$ by the expected number of rooted paths inside the cap, at most $\sum_{k\ge0}R^{dk}/(dk)!$. The latter bound follows by integrating increments over the simplex in their levels, since the pushforward of $dw$ by $u=\kappa l(w)$ is $u^{d-1}du/(d-1)!$ by scaling and normalization of $f$. First fix $m$ and couple, then send $m$ to infinity. In particular with probability tending to one every reached cap vertex has a unique connecting path inside its cap.

In the untruncated tree, use weight $e^{-r}$ for a particle at level $r=\kappa l(y)$. The total child weight relative to its parent has mean one and variance $2^{-d}$ by Poisson integration. The expected sum of squares of generation-$j$ weights is $2^{-dj}$. Thus the generation sums are a mean-one martingale whose increment variances sum to $\sum_{j\ge1}2^{-dj}$. This proves mean-square convergence and $\mathbb E W^2=(1-2^{-d})^{-1}$. Countable child lists cause no divergence since their total weight is integrable. The decomposition $W=\sum_i e^{-u_i} W_i$ into independent descendant limits holds in mean square by conditioning on the first generation. Its weights are positive and it has infinitely many terms. Since $\Pr(W>0)>0$ it follows that $\Pr(W>0)=1$.

For a lower cap list $\mathcal T_R$, define
$$
 h_R(y)=e^{-r}\int_{\kappa l(w)>R-r} f(w)\,dw,\qquad
 W_R=\sum_{y\in\mathcal T_R}h_R(y),\qquad r=\kappa l(y).
$$
Use the same notation for upper cap displacements. On the limiting tree $W_R$ is the conditional expectation of $W$ given the tree inside the cap. Indeed it is the expected total weight first crossing the cut. Iterate the descendant decomposition through the finite tree below the cut and use independence of the unobserved child processes beyond it. One may first stop at a deterministic generation and send it to infinity, since the expected number of cap vertices at that generation tends to zero. The increasing cap histories recover the entire tree. Therefore $W_R\to W$ in mean square as $R\to\infty$.

## 4. Conditional mean in the middle

Consider all paths with one initial cap vertex from the reached list, one terminal cap vertex from the reverse list, and all $k$ other vertices strictly in the middle, with $k$ in the band from Section 2. Call the count $N$ and its mean conditional on the two histories $\lambda$. For fixed caps the conditional expectation of paths making a direct jump between the two lists with no middle vertex is bounded by $p$ times the product of their sizes. This vanishes in probability. The number of cap vertices in any path is tight for fixed $R$. On the event of unique routes in the caps, each middle path extends uniquely to a full path. Hence the probability of $Z\ne N$ has upper limit at most the limiting expected number outside the band with $A$ replaced by $A/2$, for each fixed $R$.

Fix reached cap vertices $y,y'$ in their respective displacement coordinates, at levels $r,r'$. For a central path with $k$ internal vertices the first and last increments must have levels above $R-r$ and $R-r'$, respectively. All other restrictions on levels then hold by monotonicity. Its conditional expected count is
$$
 p e^{z-r-r'}
 \int_{\substack{\kappa l(u)>R-r\\\kappa l(v)>R-r'}}
 f(u) f(v) f_{k-1}(tx-y-y'-u-v)\,du\,dv .
$$
The density bound and the uniform local limit of Section 2 allow truncation of $u,v$ and then removal of the truncation by integrability. Summing gives, for the coupling of Section 3,
$$
                 \lambda\ \longrightarrow\
        c_K e^b G_A W_R^+ W_R^-                              \tag{2}
$$
in probability for each fixed $R,A$, where the superscripts designate the independent endpoint trees.

## 5. Why the remaining count is conditionally Poisson

Given both cap histories, write $g(s)=\mathbb E[s^N\mid\text{caps}]$, $0\le s\le1$, and
$$
        D=\mathbb E[N(N-1)\mid\text{caps}]-\lambda^2 .
$$
We claim
$$
             |g(s)-e^{\lambda(s-1)}|\le\min(1,D).             \tag{3}
$$
For $\lambda>0$ sample one prospective band path with probability proportional to its conditional intensity. Add its internal vertices to the independent original middle configuration, force its required edges, and sample all new remaining bonds independently. The resulting count $N^*$ has the conditional size-biased law of $N$. Indeed summing a test function times $N$ over distinguished paths, the Poisson factorial moment identity leaves the original process at the unused vertices, with the designated edges conditioned to exist. This is also obtained by conditioning on the Poisson count and extracting the ordered choices of path vertices. All the original paths survive and one new path exists, so $N^*=1+N+J$ with $J\ge0$. Then $g'(s)=\lambda\mathbb E[s^{N+J}\mid\text{caps}]$ and $\lambda\mathbb E[J\mid\text{caps}]=D$. Hence $|g'-\lambda g|\le D$, proving (3) by integration from $1$ backwards. The case $\lambda=0$ is immediate.

We next bound $D$. Let $F_R^\pm$ denote $\sum_y e^{-r(y)}$ in each cap including the root. For any fixed $A$,
$$
 \lim_{R\to\infty}\limsup_{t\to\infty}\mathbb E\min(1,D)=0.      \tag{4}
$$
We detail the extra endpoint control needed beyond the second moment argument in bondedge.md. Distinct paths without common middle vertices contribute exactly $\lambda^2$, even when their cap vertices coincide. For the other patterns let $m$ be the number of shared middle vertices, $r_0$ the number of common runs, and $j$ the number of shared cap links. The point and link factor equals $p^2 p^{r_0-j}$. The case $r_0<j$ would imply identical paths, already excluded. For $r_0>j$ the same tilt at $\kappa$ as in bondedge.md bounds each double volume by $e^{2z}$, even on dropping all cap restrictions. At fixed $R$ the cap sizes are tight. For bounded sizes, summing these terms over $O(t)$ length pairs and at most $4(C t)^{3r_0}$ specifications per pair gives $o(1)$, since $p^2 e^{2z}$ grows polynomially, $j\le2$ and $p$ decays exponentially in $t$.

When $r_0=j\ge1$ only a common prefix or suffix or both are shared. These runs are fixed by their lengths. For definiteness suppose only the prefix is shared. It starts at a common lower vertex of level $r$ and ends in the middle. The two terminal vertices have levels $r',r''$ in the upper cap, and may coincide. Integrate the shared $m$ increments forward from the common vertex. If their sum has level $S$, the two remaining middle volumes are bounded in product by
$$
 C e^{2z-2r-r'-r''-2S}
       (1+k_1-m)^{-d/2}(1+k_2-m)^{-d/2}
$$
by the convolution estimate, including empty remaining lists. The first shared increment has level greater than $R-r$. Integrating $e^{-2S}$ over the $m$ increments therefore costs at most $e^{-(R-r)}2^{-d(m-1)}$, by using the single tilt on that first increment and the double tilt on each remaining one. After summation over the three cap choices the exponential factors are bounded by
$$
              e^{2z} e^{-R} F_R^+(F_R^-)^2\,2^{-d(m-1)} .
$$
A suffix alone gives the reflected bound. For both prefix and suffix use the same estimate independently at both ends, giving $e^{2z} e^{-2R} F_R^+F_R^-\,2^{-d(m-2)}$. The two shared run lengths have at most $m+1$ choices. For $m\le\min(k_1,k_2)/2$ the polynomial factors in the volume bound are $O(t^{-d})$. For larger $m$ the geometric factor dominates any polynomial. Summing and using $O(t)$ length pairs and $p^2 e^{2z}t^{1-d}=O(1)$ bounds this part of $D$ by
$$
       C_A e^{-R} F_R^+ F_R^-(1+F_R^++F_R^-).
$$
The constant is independent of the fixed choice of $R$. Finally $\mathbb E F_R^\pm\le 1+R$. Indeed upper bound reached vertices by rooted paths counted with weight $e^{-r}$, giving $\sum_{j\ge0}\Pr(\operatorname{Gamma}(dj,1)\le R)$ with the zeroth term one. This is bounded by the expected count of arrivals of a rate-one Poisson process through time $R$, plus one, by keeping only every $d$th arrival. Markov's inequality shows both cap weights are at most $e^{R/4}$ except with probability tending to zero. This proves (4).

Apply (3), (4) and (2), first at fixed $A,R$, then letting $R$ grow and finally $A$ grow. The discarded paths have vanishing probability by Section 4. For each $s\in[0,1]$ the probability generating function converges to $\mathbb E\exp((s-1)c_K e^b W_1 W_2)$. The counts are tight by the first moment and a probability generating function determines its law. This proves the theorem.

## 6. The normalized four-dimensional prediction

For the axial Lorentz endpoint $x=(1,0)$, the Laplace integral is $C(l)=C(l_0)(l_t^2-\|l_{\rm spatial}\|^2)^{-d/2}$ by boosts and scaling, with $l_0$ the time covector. Hence $\Sigma=dI/\kappa^2$ by differentiating $\log C$ at $\kappa l_0$. Thus $c_K=\kappa^d/[d(2\pi)^a]$. In dimension four, $\kappa^4=8\pi$ and $c_K=1/\sqrt{2\pi}$.

For a full Lorentz interval with exactly $n$ independent uniform internal sites and $z=(192np)^{1/4}$, suppose
$$
          z=\log n-\tfrac52\log\log n+b_0+o(1).
$$
Then $\beta\to b_0-\log192$. The limiting probability of at least one message path is
$$
          1-\mathbb E\exp\left\{
               -\frac{e^{b_0}}{192\sqrt{2\pi}}W_1W_2\right\}.
$$
To transfer the limit to a fixed number of sites, sandwich by the Poisson experiments with intensities multiplied by $1\pm n^{-1/4}$. Their $z$ values differ by $o(1)$, and bracketing fails with probability tending to zero. Path counts between the fixed endpoints increase on adding sites, so the same argument works for each tail probability.

The auxiliary branching process and size-biased Poisson comparison are classical methods. The proposed conclusion is their application to the cone network with this critical normalization. The argument depends on the independent-pair construction and the local Fourier estimates in bondedge.md. It does not prove a universal dynamical law of nature.
