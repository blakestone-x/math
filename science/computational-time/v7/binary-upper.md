# A third-order speed upper bound for branching walks with bounded steps

## 1. Model and statement

At every integer generation each particle independently produces a copy of a fixed random list of displacements $(X_1,\ldots,X_J)$, with $1\le J\le B$, $\Pr(J\ge2)>0$ and $|X_i|\le B$ almost surely for some finite $B$. Children replace their parent. Retain the $N$ rightmost children of the whole population, starting from $N$ particles at zero. Sibling displacements may be dependent. Break ties deterministically using only information revealed through the current generation. Let $M_n$ denote the rightmost position at generation $n$. Put
$$
 \Lambda(dx)=\mathbb E\sum_{i=1}^J\delta_{X_i}(dx),\qquad
 \psi(t)=\log\int e^{tx}\Lambda(dx).
$$
Suppose there is a finite $\theta>0$ with $\theta\psi'(\theta)=\psi(\theta)$ and set
$$
 v=\psi'(\theta),\quad \sigma^2=\theta^2\psi''(\theta)>0,\quad
 K=\pi^2\sigma^2/2,\quad L=\log N,\quad W=L+3\log L .
$$

**Candidate upper bound.** The population has a common deterministic speed $v_N$. There is a constant $C$ depending only on the reproduction law such that for all sufficiently large $N$ and $z\ge0$,
$$
 \Pr\!\left(\exists n\ge1:\ M_n>
      \left(v-\frac{K}{\theta W^2}+\frac{C}{L^3}\right)n+z\right)
                   \le C N e^{-\theta z/2}.                         \tag{1}
$$
In particular,
$$
 v_N\le v-\frac{\pi^2\theta\psi''(\theta)}{2L^2}
            +\frac{3\pi^2\theta\psi''(\theta)\log L}{L^3}
            +O(L^{-3}).
$$
The argument below is one-sided and independent of the companion lower bound.

**Existence of speed.** Use independent offspring lists indexed by generation and decreasing parent rank. The evolution of sorted positions is monotone under coordinatewise order and commutes with translations. Thus the maximum resulting from an all-zero start over an interval of generations is subadditive under concatenation of intervals in the same array of lists. Its absolute value is bounded by $B$ times the interval length. Kingman's subadditive ergodic theorem gives a deterministic limit for $M_n/n$ almost surely and in mean.

For fixed $N\ge2$ divide time into groups of $r=\lceil\log_2 N\rceil$ steps. There is a fixed positive probability that every parent produces at least two children throughout one group, independently across groups. If the leader starts such a group at position $x$, after $i$ steps at least $\min(2^i,N)$ retained particles are at or above $x-Bi$. Thus the spread at the end is at most $2Br$. The spread increases by at most $2B$ per step. The waiting time since the most recent successful group is $o(n)$ at generation $n$ almost surely, by geometric tails and Borel–Cantelli. This proves the common speed. The case $N=1$ is immediate.

## 2. The centered walk

For a displacement $X$ sampled with probability measure $e^{\theta X-\psi(\theta)}\Lambda(dX)$, define $Y=\theta(v-X)$ and denote its law by $Q$. Then $Y$ is centered with variance $\sigma^2$. Write $\chi(s)=\log\mathbb E_Q e^{sY}$. For small $a>0$ let $s$ satisfy $\chi'(s)=a$ and let $Q_a$ be the law of $Z=Y-a$ under the probability tilt $e^{sY-\chi(s)}dQ$. Thus $Z$ is centered with variance $\sigma_a^2=\sigma^2+O(a)$ and $s=O(a)$. Put
$$
               \gamma(a)=a+\chi(s)-sa
                       =a-a^2/(2\sigma^2)+O(a^3).
$$
Indeed $\gamma'(a)=1-s$, so this function is locally invertible. In coordinates $Z$ the mean offspring measure is
$$
                      e^{(1-s)Z+\gamma(a)}\,dQ_a(Z).              \tag{2}
$$
This uses $e^{\theta X-\psi(\theta)}=e^{-Y}$. Let $S_h$ be the centered walk with step law $Q_a$ started at zero. By iterating (2), the expected count of unselected genealogies of length $h$ meeting a path test is the expectation for that walk weighted by $e^{(1-s)S_h+\gamma(a)h}$. This first moment needs no independence between siblings.

We use a width $w=W+C_0$, with $C_0$ fixed later, and a slope chosen by
$$
               \gamma(a)=K/w^2-A/w^3,\qquad q=w^{-3},\quad \beta=1/2.
$$
The constant $A$ will be large and fixed. For sufficiently large $w$, $a$ lies in $[0,2K/w^2]$. All walk constants below are uniform in this range, independently of $A,C_0$. Let $B_1\ge1$ bound $|Z|$.

## 3. Crossing a strip

For $x=0$ or $w<x\le w+B_1$ define
$$
 E_d(x)=\{0\le x+S_i\le w\ (1\le i<d),\quad x+S_d<0\}.
$$
For $d>w^2$ we claim
$$
           \Pr(E_d(x))\le C w^{-3}
                    \exp[-(K/w^2-D_0/w^3)d]                      \tag{3}
$$
for some fixed $D_0$. All bounds include walks on a lattice.

For either sign $U$ of the walk,
$$
 \Pr\{\max_{1\le i\le m} U_i\le t\}\le C(1+t)/\sqrt m,\qquad t\ge0 .
$$
Indeed stop on exiting $[-\sqrt m,t]$ or at $m$. By zero mean, the probability of a lower exit is at most $(t+B_1)/(\sqrt m+t+B_1)$. The martingale $(\sqrt m+U_i)(t-U_i)+i\sigma_a^2$ gives an expected stopped time at most
$(\sqrt m\,t+B_1(\sqrt m+t+B_1))/\sigma_a^2$. Divide this by $m$ to bound the probability of no exit. We will also use that the probability of landing in any interval of length $B_1$ at step $m$ is $O(m^{-1/2})$, by the Berry–Esseen theorem with a uniformly bounded third absolute moment and variance bounded away from zero.

Let $P$ be the centered kernel killed on leaving $[0,w]$. Write $r=\pi/(w+2B_1)$. Choose $t=O(r^2)$ such that $\mathbb E[e^{tZ}\sin(rZ)/r]=0$. At $t=0$ this expression is $O(r^2)$ by centering, and the derivative in $t$ is $\sigma_a^2+O(|t|+r^2)$, which ensures such a root. Then
$$
 g(y)=e^{ty}\sin(r(y+B_1)),\quad
 \lambda=\mathbb E[e^{tZ}\cos(rZ)]
           =1-\sigma_a^2 r^2/2+O(r^4)
$$
satisfy $Pg\le\lambda g$. The full convolution gives equality. Every possible excluded landing lies in $[-B_1,w+B_1]$, where $g$ is nonnegative. Since $g(y)$ is comparable to $(1+\min(y,w-y))/w$ on the strip, the nearer-boundary probability estimate at $m=\lceil w^2\rceil$ gives $P^m1\le Cg$. Iterating and using $\lambda^{-m}=O(1)$ proves $P^h1\le C\lambda^h$ for every $h\ge0$. Finally $-\log\lambda\ge K/w^2-D_0/w^3$.

To prove (3), reserve $l=\lfloor w^2/4\rfloor$ steps at each end and $l$ free steps just before the last reserve. The first reserve costs $C/w$ by the lower boundary for $x=0$ or upper boundary for $x>w$. The reversed sums $S_d-S_{d-i}$ for $1\le i\le l$ must be strictly negative, costing $C/w$ on the final reserve. The free reserve costs $C/w$ conditional on all other increments because $x+S_d\in[-B_1,0)$. The $d-3l$ steps between the first and free reserves must stay in the interval, costing at most $C\lambda^{d-3l}$. All prefactors are uniform since $l=O(w^2)$. This proves (3).

## 4. Decomposition at strict descending records

For a retained path with positions $X^{\rm path}_i$, set $x_i=(\theta v-a)i-\theta X^{\rm path}_i$. Consider a segment from a new minimum of $x_i$ to its next strict minimum. Relative to the initial record its coordinates are $y_0=0,y_1,\ldots,y_h$, with all intermediate values nonnegative and $y_h<0$. Give the segment weight $\exp(-\beta y_h-qh)$. We count a collection of partial paths that retain enough information to compute this weight. The following bounds apply conditional on any retained configuration and past through the starting generation and for each specified starting particle.

**No high point.** If every intermediate value is at most $w$, keep the whole segment. Dropping the selection constraint only increases its expected weight. By (2) the expected summed weight for this case is at most
$$
         \sum_{h\ge1}e^{(\gamma(a)-q)h}
         \mathbb E[e^{(1-s-\beta)S_h}\mathbf1_{E_h(0)}].            \tag{4}
$$
For $h\le w^2$ the sum is at most $1-c$ for some $c>0$ and all large $w$. To see this write $\tau$ for the first strictly negative time of the walk. On the crossing, the exponential in the expectation is at most one. There is uniformly positive probability of $Z\le-c_1$ for a fixed $c_1>0$ by nondegeneracy and convergence to the centered law at $a=0$. Here the exponential at $h=1$ is at most $e^{-c_1/4}$ for large $w$. The events $E_h(0)$ are disjoint and imply $\tau=h$. The total increase from the outside exponential factors is at most
$$
  Cw^{-2}\mathbb E[\tau\wedge\lfloor w^2\rfloor]=O(w^{-1})
$$
by the flat boundary estimate. This strict contraction avoids any continuity assumption at an atom of the walk. For $h>w^2$ use (3), giving an upper bound
$$
            C w^{-3}\sum_{h\ge1}e^{-(A+1-D_0)h/w^3}
                           \le C/(A+1-D_0).
$$
Choose $A$ so large that this last sum is below $c/4$.

**Some high point.** Let $i$ be the last intermediate index above $w$ and retain the actual particle there and the subsequent $d=h-i$ steps. Forget how the high particle was reached, while keeping its generation and position. Given the configuration through generation $i$ relative to the start, there are at most $N$ candidate particles. Each has relative coordinate $x\in(w,w+B_1]$ if it is eligible, since its next step must return to or below $w$. For each candidate the conditional expected summed weight is bounded using its unselected descendant tree, yielding in total
$$
  N\sum_{i\ge1}e^{-qi}
     \sup_{w<x\le w+B_1}\left[
        e^{-(1-s)x}\sum_{d\ge1} e^{(\gamma(a)-q)d}
        \mathbb E[e^{(1-s-\beta)(x+S_d)}\mathbf1_{E_d(x)}]\right].
$$
Here the coordinate of each candidate is measured from the original starting particle, even if no descent relation is imposed. The inner sum is bounded uniformly. Up to $w^2$ use disjointness of the first crossings at a fixed $x$, and beyond that use (3). Thus the total is at most
$$
                 C N w^3 e^{-(1-s)w}\le C' e^{-C_0},
$$
since $s w=O(1/w)$ and $w/L\to1$. Choose $C_0$ large enough that both cases together have expected weight at most $\rho<1$.

## 5. From records to the speed

Keep only actual retained segments or suffixes in the counted lists. The unselected trees were used to bound their expected weights. Each list element ending at a particular generation is measurable by that generation. Conditional on the configuration there, the same upper bound applies to the next element. Summing over endpoint generations by nonnegativity and iterating bounds the expected total product weight for lists of $k$ elements by $N\rho^k$, including the $N$ initial particles.

If a path at generation $n$ has position larger than $(v-a/\theta+q/(\beta\theta))n+z$, then $-\beta x_n-qn>\beta\theta z$. The first time attaining the minimum coordinate through generation $n$ is a strict descending record and has at least this much log weight. Each such path supplies a list of the successive record witnesses through this minimum. The log weights telescope regardless of any missing portions, since the positions at both endpoints and the length of each segment are known. The probability of any such path at any generation is at most $N\rho e^{-\beta\theta z}/(1-\rho)$. This proves (1) since $a=K/W^2+O(L^{-3})$. For fixed $N$, letting $z$ grow gives the asserted almost sure bound on speed.

## 6. Relation to the speed prediction

For exactly two children with independent displacements of law $p$, our $\psi$ is $\log2$ plus the log moment generating function of $p$. [Bérard and Gouéré, Theorem 1](https://arxiv.org/pdf/0811.2782#page=3) give the leading speed deficit $K/(\theta L^2)$ up to relative $o(1)$ under their hypotheses. Their examples include Bernoulli displacements with success probability strictly between zero and one half, uniform displacements and Gaussian displacements. The first two fit the bounded-step setting here, while Gaussian displacements require separate control.

The effective width with the additional logarithm is predicted by [Brunet, Derrida, Mueller and Munier, equations (6a) and (9)](https://arxiv.org/pdf/cond-mat/0512021#page=3) in a phenomenological theory of fluctuating fronts. [Mallein's habilitation, equation (5.2) and Theorem 5.3](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) states the prediction for the $N$-branching random walk with denominator $(\log N+3\log\log N+O(1))^2$ and separately records the proved leading equivalence for general nonlattice laws under its assumptions. See also [Mallein and Ramassamy, equation (7.11)](https://arxiv.org/pdf/1610.04043#page=27). Our proposed step is a bound on the velocity term under the declared offspring hypotheses. No claim concerning front fluctuations, genealogies or generic reaction-diffusion equations is made.
