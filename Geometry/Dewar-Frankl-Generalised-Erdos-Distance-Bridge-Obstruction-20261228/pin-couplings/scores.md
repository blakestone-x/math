# Regularizing the information in a finite law

**28 December 2026 · Proposed lemmas for independent review**

[Grid guide](README.md) · [Application to arbitrary squarefree masks](drift.md) · [Checks](check_scores.py) · [Output](scores-results.txt)

## 1. A logarithmic score

Let $f$ be any probability law on $p\ge2$ symbols. We need an analogue of $-\log f$ with two properties. An observed value of high score should be accompanied by many other possibilities of substantial score, even if its probability is tiny. At the same time, the expected exponential of the score difference against any other law should be at most one. The first property fails for ordinary information, as in [the rare branch example](intermediate.md#scope-and-checks).

Use the uniform law $u$ and the convex hull $\mathcal H$ of all permutations of
$$
            b_j=\frac{c_p}{\lceil j^{3/2}\rceil},\qquad 1\le j\le p,
            \qquad \sum b_j=1 .
$$
Here $c_p\ge 1/3$ by integral comparison. Among vectors
$$
              w=(1-d-d^2/4)u+d h,\qquad
              0\le d\le1/2,\quad h\in\mathcal H,
$$
choose a maximizer of $\sum_i f_i\log w_i$. Existence follows by compactness and strict positivity. Fix any maximizing choice for each law, writing it as $w(f)$ and $d(f)$, and put $t_f(i)=-\log w_i(f)$. The vector $w$ need not have mass one.

For every feasible $w'$ with parameter $d'$ we have
$$
 \begin{aligned}
  &w_i\ge 7/(16p),\quad f_i\le 6w_i,\quad \sum_i w_i\le1,\\
  &\sum_i f_i\frac{w'_i}{w_i}
         \le1-\frac{(d'-d)^2}{4}\sum_i f_i\frac{u_i}{w_i}.                 \tag{1}
 \end{aligned}
$$
To prove the second line, interpolate $d,d'$ affinely with weights $1-\theta,\theta$ while interpolating $d h,d'h'$ with those same weights. The mixed vector is feasible because the new $h$ is a convex combination when the mixed $d$ is positive. The resulting vector equals
$$
                 (1-\theta)w+\theta w'
                        +\theta(1-\theta)(d-d')^2u/4 .
$$
The right derivative of the objective at zero is nonpositive, proving (1). To obtain the bound on $f_i$ take $d'=1/2$ with the largest $b_j$ placed at $i$. The other statements on the first line are immediate. Any permutation of a feasible competitor is also allowed.

### Upper tail at a specified symbol

For $X$ of law $f$ and any $i$ with $s=t_f(i)$ sufficiently large,
$$
                     f_i\ll e^{-s/4}\Pr(t_f(X)\ge s/2).                    \tag{2}
$$
Indeed let $E=\{j:t_f(j)<s/2\}$, $a=|E|\le e^{s/2}$. For $d\le1/24$ we have $f(E)\le6(a/p+d)\le1/2$ for large $s$ by (1), using $p\ge(7/16)e^s$. Then (1) suffices.

For $d>1/24$ put $v_j=f_j/w_j$. Variation in $h$ alone shows that $h$ maximizes $v\cdot h$ on $\mathcal H$. Each permutation in a convex representation of $h$ with positive coefficient must itself maximize the linear objective. Thus its weights can be assigned in order of decreasing $v$, with freedom at ties. In the first $a+1$ positions of such an order some index outside $E$ occurs, and the earliest such index has $v$ at least $v_i$. Hence
$$
        \sum_{j\notin E} f_j\ge d\sum_{j\notin E} h_j v_j
                           \ge d b_{a+1}v_i\gg e^{-3s/4}v_i .
$$
As $f_i=e^{-s}v_i$, this proves (2).

## 2. Near uniformity and clipping

Use counting $\ell^1$ distance. If $\|f-u\|_1\le p^{-1/10}$ then
$$
  d(f)\ll p^{-1/20},\qquad
  \Pr_f(w_X>(1+p^{-1/100})/p)\ll p^{-1/25}.                               \tag{3}
$$
In fact $\sum_i f_i u_i/w_i\ge1-O(p^{-1/10})$ by replacing $f$ by $u$ using (1), then applying Cauchy–Schwarz. Use (1) with $w'=u$. For the probability use $\sum_i |w_i-u_i|\ll d$ to bound the uniform mass of the exceptional indices, then return to $f$.

Consider a joint law on $\mathbb F_p^2$ with $p$ a sufficiently large prime. Each marginal gets its own vector and score. Call a marginal flat if within $p^{-1/10}$ of uniform and concentrated if within $p^{-1/10}$ of a point mass. A joint law is eligible for the following test if its first marginal is flat and the second either flat or concentrated. Its core consists of the symbols satisfying the upper bound on $w_i$ from (3) on every flat coordinate, and taking the dominant value on any concentrated one. The core has probability $1-O(p^{-1/25})$. Conditional on it, the first marginal has maximum atom $O(1/p)$ by (1) and distance $O(p^{-1/25})$ from uniform.

Take independent symbols $X,Y$ with possibly different laws $F,G$. Define $K_p(X,Y)=1$ except when both laws are eligible and both symbols in their respective cores. In this case let $a,b$ be the first marginal laws conditional on the respective cores, and use
$$
   K_p(X,Y)=
      \frac{1_{X_1\ne Y_1}\, c_b(X_1)c_a(Y_1)}{1-1/p},
   \qquad c_b(s)=\min(1,(1-1/p)/(1-b(s)))
$$
and likewise for $c_a$. For either fixed input the mass in the other is at most one and at least $1-O(1/p)$, by clipping. The unconditional mean is $1-O(p^{-1-1/25})$ by the mean estimate of [Adaptive axes §2](adaptive-axes.md) applied after revealing core membership. Indeed the probability of equality in the test differs from $1/p$ by at most $\|a-u\|_1\|b\|_\infty$, and each expected clipping loss is $O(p^{-1-1/25})$ by summing the corresponding deficits below $1/p$.


### Change of measure with one endpoint fixed

Fix $Y$. For a coordinate $j=1,2$ take any permutation $\pi$ on that coordinate and any feasible competitor $w'$ of parameter $d'$. Write $w=w(F_j)$ for the vector of the $j$th marginal and $Z=w'_{\pi(X_j)}/w_{X_j}$. Then
$$
                          \mathbb E_F K_p(X,Y) Z
                                      \le1+O(p^{-1-1/100}).                \tag{4}
$$
We can suppose both laws are eligible and $Y$ in its core, by (1). If $F_j$ is concentrated, $Z$ is constant on the core of $F$ and the conditional row bound suffices. Otherwise $F_j$ is flat. Write $d=d(F_j)$, $m$ for the core mass of $F$, $A=a(Y_1)$ and $b_0=\min(A,1/p)$. Within the core $K_p$ vanishes on agreement and is at most $1/(1-b_0)$ elsewhere. Also on that core $Z\ge1-O(p^{-1/100}+d')$, since $w'\ge(1-d'-(d')^2/4)u$. Hence
$$
 \begin{aligned}
    \mathbb E_F (K_p-1) Z
       &\le\frac{b_0\mathbb E_F Z-m A(1-O(p^{-1/100}+d'))}{1-b_0}\\
       &\ll p^{-1}(p^{-1/100}+d').
 \end{aligned}
$$
On the other hand (1) gives $\mathbb E_F Z\le1-(d'-d)^2/8$ since $F_j$ is flat. Use $d\ll p^{-1/20}$ to absorb the term involving $d'$ and obtain (4).


## 3. Agreements and differences of scores

Put $\psi(v)=\min(v^2,v)$ for $v\ge0$. Let $t_X$ denote the two marginal scores of the realized symbol, and similarly for $Y$. With an arbitrary fixed reference vector $w_*$ put
$$
      j_X=\psi(\|t_X-w_*\|_\infty),\qquad
      j_Y=\psi(\|t_Y-w_*\|_\infty),\qquad J=j_X+j_Y.
$$
For coordinate $i$ write $b_i=\max(t_{Xi},t_{Yi})$ and
$$
                   R_i=1_{X_i=Y_i}\min(b_i,J).
$$
Under the joint law with density $K_p/\mathbb E K_p$ against the independent draws, or under the independent law itself, the following holds. There is an absolute $\theta>0$ such that for any $\tau>0$, taking $A$ sufficiently large in terms of $\tau$,
$$
            \mathbb E\exp\left(\theta\left(
                   \sum_{i=1,2}R_i1_{R_i\ge A}-\tau J\right)\right)\le1 .   \tag{5}
$$
This assertion does not assume the scores or $J$ known before drawing the symbols.

To see this, we prove for sufficiently large $s$ the tail bound
$$
               \Pr(R_i\ge s)\ll e^{-s/8}
                       \big(\Pr(j_X\ge s/8)+\Pr(j_Y\ge s/8)\big).           \tag{6}
$$
It suffices to prove this under independence. Indeed the normalized density is bounded by four, and both of its marginals dominate half of the original marginals by the conditional row and column estimates.

By symmetry take $t_{Xi}\ge s$. If $j_Y\ge s/8$, fix $Y$ and apply (1) to the one prescribed value of $X_i$, at cost at most $6e^{-s}$. Otherwise $j_X\ge7s/8$. If $t_{Yi}\ge s/8$ we can fix $X$ instead, paying at most $6e^{-s/8}$.

In the remaining case $t_{Yi}<s/8$ and $j_Y<s/8$, so the reference in this coordinate is below $s/4$. Every alternative value with $t_{Xi}\ge s/2$ therefore has $j_X\ge s/4$. Fixing $Y$ specifies one value of $X_i$. By (2), if that value has score at least $s$ its mass is at most $O(e^{-s/4})\Pr(j_X\ge s/4)$. Integrate over $Y$ to finish (6).

Now choose $\theta=1/64$. Integration of (6) on $[A,\infty)$, including the boundary term at $A$, gives
$$
     \mathbb E\left(e^{2\theta R_i1_{R_i\ge A}}-1\right)
                  \ll e^{-A/16}\Pr(J\ge A/8).
$$
Cauchy–Schwarz gives the same bound for the two terms together at $\theta$. Since $\mathbb E(1-e^{-\theta\tau J})\ge(1-e^{-\theta\tau A/8})\Pr(J\ge A/8)$, this absorbs the increment for large $A$, proving (5).

## Scope

These are one-step statements with any fixed past. In a sequence of conditional draws, multiply the normalized kernels successively. The exponential in (5) for cumulative sums has mean at most one by iterated expectation. This is the application in [the grid proof](drift.md). It uses a reference fixed before drawing the pair. It does not permit a reference chosen separately after seeing each pair.

The [finite checks](check_scores.py) with [recorded output](scores-results.txt) illustrate the construction and estimates. They cannot certify the uniform bounds or the grid argument.
