# Scores uniform in the number of digits

**28 December 2026 · Proposed lemmas for independent review**

[Grid guide](README.md) · [Application](all-powers.md) · [Moving cosets](prime-square.md) · [Checks](check_cell_scores.py) · [Output](cell-scores-results.txt)

## 1. The local problem

At a split prime $p$ consider the alphabet $\mathbb Z/p^k\mathbb Z$ on one side, for an arbitrary $k\ge1$. A cell at depth $j$ fixes a residue modulo $p^j$, $0\le j\le k$. The tests of [Moving cosets](prime-square.md) (MC) need to exclude a digit on one side of a pair of symbols, while comparing scores on **either** side. We give estimates independent of $k$.

For example, consider the use of $z_i=f_i^\rho$ for a law $f$ and $0<\rho<1$. Without exclusions, the expected ratio of competing weights to these weights is at most one by Hölder. But if $k=1$, $f$ is uniform and one digit is excluded, let the competitor be uniform on the remaining $p-1$ digits. The expected ratio after normalizing the exclusion is $(1-1/p)^{-\rho}$. Its excess is too large to sum over the primes.

We will require the weights on a cell to have a high **minimum** whenever their average is close to its maximum. To retain every uniform cell law as a competitor we use a power slightly below one. At a change of order in the rotation integral we can undo the power, paying an error proportional to differences of scores.

## 2. The feasible weights

Fix $1/2\le\rho<1$, $b=1/\rho$. Take $p$ large enough that $b p^{\rho-1}\le9/10$. Put
$$
    \phi(s)=
       \begin{cases}s^b &0\le s\le1,\\ 1+b(s-1)&s\ge1.\end{cases}
$$
For $z_i\ge0$ impose $\sum_i z_i^b\le1$ and on **every** cell $C$, writing $N=|C|$,
$$
    F_C(z)=\frac1N\sum_{i\in C}\phi(N^\rho z_i)
                      -\frac1{10}\min_{i\in C}N^\rho z_i
                   \le\frac9{10}.                                         \tag{1}
$$
These are convex constraints invariant under tree-preserving permutations. The vector $N^{-\rho}1_C$ is feasible for each cell $C$. On subcells this follows from $\phi(s)\le s$ on $[0,1]$. On a strict ancestor with size $aN$ use $\phi(a^\rho)/a\le b a^{\rho-1}$ and $a\ge p$. Other cells are disjoint.

Choose a maximizer $z=z(f)$ of $\sum_{i:f_i>0} f_i\log z_i$ over the compact feasible region. The full-cell competitor shows the objective is finite at a maximizer and $z_i>0$ on the support. On observed symbols use the score $t_f(i)=-\log z_i$. For every feasible $z'$,
$$
           \mathbb E_f \frac{z'_i}{z_i}\le1,\qquad
           f_i\le\frac{10b}9 z_i^b .                                       \tag{2}
$$
The first bound follows by differentiation along the segment towards $z'$. For the second, increase just $z_i$ by $h>0$ and write $\Delta=(z_i+h)^b-z_i^b$. The increase of any $F_C$ is at most $\Delta$, since $\phi'(s)\le b s^{b-1}$ and $\rho b=1$. Scale the resulting vector by $(1+10\Delta/9)^{-1}$. By convexity and $F_C(0)=0$ this is feasible, including the norm constraint. Hence
$$
         f_i\log(1+h/z_i)\le\log(1+10\Delta/9)
$$
on the support, giving (2) on taking $h\downarrow0$.

## 3. Near cells and transfer

For any feasible $z'$ write $m_C(z')$ for the average of $N^\rho z'_i$ on $C$. By Hölder, Jensen and (1),
$$
  m_C(z')\le1,\qquad
  \min_{i\in C} N^\rho z'_i\ge 1-10b(1-m_C(z')).                            \tag{3}
$$
Suppose $\|f-U_C\|_1\le\varepsilon=p^{-1/10}$, where $U_C$ is uniform on $C$. Use the cell competitor in (2). Cauchy–Schwarz gives
$$
             m_C(z)\ge\left(\sum_{i\in C}\sqrt{f_i/N}\right)^2
                            \ge1-O(\varepsilon).
$$
In particular (3) gives the same lower bound for every normalized entry on $C$. Under $U_C$ and hence under $f$, the loss on requiring membership in $C$ and $N^\rho z_i\le1+p^{-1/100}$ is $O(p^{-9/100})$. This follows by bounding the mean positive excess over one by the mean deficit.

As an exact example, suppose $f$ is uniform on a subset omitting fraction $q\le1/(10b)$ of $C$. For any feasible $z'$ the mean of $N^\rho z'_i$ over this subset is at most
$$
   \frac{m_C(z')-q\min_{i\in C}N^\rho z'_i}{1-q}\le1
$$
by (3). Hence $N^{-\rho}1_C$ is optimal by log concavity. This explains why the example of §1 with one digit omitted now gives normalized mean one at large $p$.

For a joint symbol use the near criterion of MC §3 and take these requirements on **both** coordinates as the core. On the core the score for a cell of depth $j$ is
$$
                  \rho(k-j)\log p+O(p^{-1/100}).                           \tag{4}
$$
When $j<k$, the next digit conditional on the core differs from uniform by $O(p^{-9/100})$ in counting $\ell^1$. Its maximum atom is $O(1/p)$ since on this core (2) gives $f_i\ll1/N$.

Let $K_p$ be the normalized kernel of MC §3, with these cores. For an input symbol $X$, the other input symbol $Y$ fixed, and $i$ the value of either coordinate of $X$, we claim that for any feasible competitor on that coordinate,
$$
 \mathbb E_X K_p(X,Y)\frac{z'_i}{z_i}
              \le1+O(p^{-1-\nu}),\qquad
      \nu=\min(1/100,(1-\rho)/10)>0 .                                      \tag{5}
$$
Only test 1 needs checking by (2). Suppose it is possible and $Y$ in its core, so $X$ has near law. Write $Z=z'_i/z_i$ and $f$ for the chosen marginal. If $\mathbb E Z\le1-1/p$ this suffices by the maximum kernel value. Otherwise split $f$ into $\min(f,U_C)$ and $a=(f-U_C)_+$. By the lower bound on $z_i$ on $C$ and (2),
$$
    1-1/p<\mathbb E Z
       \le (1+O(\varepsilon))m_C(z')+O\left(\sum_i a_i^{1-\rho}z'_i\right)
       \le m_C(z')+O(\varepsilon^{1-\rho}).
$$
Indeed $a_i/z_i\ll a_i^{1-\rho}$ and the last step is Hölder. Hence $Z\ge1-O(p^{-\nu})$ throughout the core by (3). Its conditional expectation on that core is at most $1+O(p^{-9/100})$ by (2) and the core mass.

Given the core of $X$, the excluded digit has probability $A=O(1/p)$ and the remaining kernel is at most $(1-\min(A,1/p))^{-1}$ by clipping. Off the core it is one. Thus the increase in expectation from $K_p$ is at most
$$
  \frac{\Pr(X\text{ in core})}{1-\min(A,1/p)}
  \left(\min(A,1/p)(1+O(p^{-9/100}))-A(1-O(p^{-\nu}))\right).
$$
This proves (5) even when the exclusion is on the other coordinate. Tree-preserving permutations of competitors are allowed by (1).

## 4. Changes and singular levels

On unchanged levels where the output map in the variable input is a tree-preserving permutation, (5) gives MC (11) by averaging the two ratios with the constant one. For a map $\pi$ with at most $p^s$ preimages per value, (2) and Hölder give
$$
   \mathbb E_f \frac{z'_{\pi(i)}}{z_i}
                \ll \sum_i f_i^{1-\rho} z'_{\pi(i)}
                \le p^{\rho\min(s,k)} .
$$
This suffices for the positive-part singular insertion in MC §6, even with the bounded kernel factor and with the loss capped at $\min(s,k)\log p$.

At a change $p^r\Vert q$ use $z_i^b$ as weights. They sum to at most one and dominate the marginal law up to a constant by (2). Consequently the signed estimates of MC §6 hold with scores **multiplied by $b$ in those estimates only**. Indeed the expanding output coordinate prescribes the varying input through $k+r$ digits, contributing $p^{-r}$ times the atom. Inserting the corresponding ratio and summing over output values costs $O(p^{-r})$. On the contracting side count preimages as in MC, at most one with fixed endpoint and at most $p^r$ with fixed pin. These arguments include $r>k$. Zero competing entries are allowed with zero ratio, and actual output symbols of valid paths have positive weights.

More explicitly in [Three labels (4)](three-labels.md) all four profile components are multiplied by $b$ while $R_p=r\log p$ stays fixed. Each resulting exponent differs from the stated one by at most $2(b-1)$ times the largest absolute component, because each term in a minimum changes by at most that amount. There is no factor growing with $r$ alone.

For small primes with no tests we may simply take $z_i=f_i$, $b=1$ without the convex constraints. The ratio, singular and change estimates above then hold directly by summing probabilities.

## 5. Scope

The constants in the kernel bounds for the distribution of the core digit are absolute for sufficiently large $p$. The exponent $\nu$ in (5) may be very small. In the [application](all-powers.md) we fix $\rho$ before choosing the lower threshold on test primes. We need no estimate on the absolute size of an observed score and no agreement bound for an individual high score as in MC (4).

Run [the finite diagnostic](check_cell_scores.py) and compare to [the saved output](cell-scores-results.txt). The finite examples test the construction and its estimates. They do not prove optimality for general input laws or the asymptotic assertions.
