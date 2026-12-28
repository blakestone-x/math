# Arbitrarily high powers on a sparse set of split primes

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Three labels](three-labels.md) · [Moving cosets](prime-square.md) · [Checks](check_sparse_powers.py) · [Output](sparse-powers-results.txt)

## 1. Statement and examples

Put $\tau=1/40$. Fix $K\ge1$, $0<\epsilon,\delta<1$ and $C\ge1$. Let $1\le Q\le m^{1-\epsilon}$ and impose just
$$
           \sum_{\substack{p\equiv1\bmod4\\ v_p(Q)>K}}p^{-\tau}\le C .    \tag{1}
$$
For any nonempty set $S$ of Gaussian residues modulo $Q$, let $P$ consist of $n\ge2$ Gaussian integers of fixed relative density at least $\delta$ among the sites of $[0,m)^2$ reducing into $S$. We propose
$$
                    \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,K,C}
                                  n^2/\sqrt{\log(2n)},                     \tag{2}
$$
where $D_x(P)$ counts distinct positive distances from $x$ to $P$.

This includes unrestricted growth of the powers of any bounded number of split primes, even when those primes vary with $m$. Another example allows exceptional primes $p_1<p_2<\cdots$ with $p_{j+1}\ge2p_j$ and arbitrary exponents. The nonsplit part is still unrestricted. There are no transition hypotheses. No optimization of the exponent in (1) is intended.

Use [Three labels](three-labels.md) (TL), [Moving cosets](prime-square.md) (MC) and their dependencies as internal proof candidates. We can afford to specify every changed power supported on the primes of (1), whichever single label is held fixed. This lets us use ordinary information on those primes, even when it is arbitrarily large compared with the log of the changed power. We must still check the two equality arguments of TL, where ignoring that lack of a bound could give an incorrect compactness argument.

## 2. Omitting some tests

Call primes in (1) special and keep $\tau=1/40$. Use all split divisors of $Q$ through $X$ for the profiles, keeping **all** split powers in decreasing order after the joint nonsplit reveal. At ordinary levels use MC. At a special level use
$$
                           t_f(i)=-\log f_i
$$
for the conditional marginal $f$ of each full coordinate on the observed value. Only positive atoms occur. Skip the tests altogether at special primes. Their local kernel is one. The product $\Omega$ over the remaining test primes still has the asserted order, uniformly at fixed $C$, by (1). The dense-class and upper sieves and the prefix estimates of MC (6) apply. Form cuts and count far histories only for ordinary primes as in TL §2. Keep the ball and orientation rules on the full profiles.

Here are the local integral estimates on special primes.

* When one input is fixed, for a tree-preserving permutation $\pi$ on a coordinate and any competing law $h$, the expected ratio $h(\pi(i))/f_i$ is at most one. A map with at most $p^s$ preimages per output gives at most $p^s$ instead. Thus MC (11) holds, and at a singular prime use $\min(s_p,k)$ in the exponential insertion, with its conditional integral at most two. A zero output weight contributes zero to the corresponding ratio.
* At a change $p^r\Vert q$ the three signed costs of MC §6 work for every $r\ge1$. On the expanding side a fixed output coordinate modulo $p^k$ prescribes the variable input through $k+r$ digits, with conditional probability its atom times $p^{-r}$. Multiplication by the ratio of output and input probabilities and summation costs at most $p^{-r}$. On the other side the map in the variable input has at most one preimage per output for fixed endpoint and at most $p^r$ for fixed pin. This proves the signed costs, including $r>k$, by the maximum bound in MC. In particular the one-label estimate MC (7) still holds. At unchanged special primes with fixed pin use the same permutation estimate for the additional bound TL (14).

Grouping above $X$, the exterior cutoff outside $Q$ and two-rotation deletion of MC §4 apply unchanged. Indeed special changes above $Y$ are still supported on divisors of $Q$. Allowing arbitrary powers there costs $m^{o(1)}$ candidates even on all prime divisors of $Q$. For example for any fixed $a>0$ the number of positive integers through $2m^2$ supported there is at most
$$
              (2m^2)^a\prod_{p\mid Q}(1-p^{-a})^{-1}=m^{2a+o(1)}
$$
since $\omega(Q)=o(\log m)$, and the number of sign choices is $m^{o(1)}$. Then let $a$ decrease to zero. The free-digit sieve uses only the ordinary test primes.

In MC §5 if the largest changed prime above $Y$ is ordinary, the prefix estimate works as written, since even earlier special levels are unchanged. If the largest is special and in $[U,2U)$, sum MC (7) with the prime specified as in MC §5. The bound is
$$
              \ll U^{0.001}(\log(2U))^{O_K(1)}
                       \sum_{\substack{p\ \mathrm{special}\\U\le p<2U}}1/p
              \ll_C U^{0.001+\tau-1}(\log(2U))^{O_K(1)}.
$$
This suffices for the same summation. The rest of the interval argument involves only changes through $Y$. At special levels use the symmetric integral as in MC §5, based on the original symbol probabilities. These levels need only Hölder and the determinant bound, since there is no test or selected exception there. Thus we still have the interval case and can restrict to the remaining fixed case in TL §3.

## 3. Counting powers in the fixed case

Apply TL §§2–4, including its reference selection and pruning. The two sparse-list constructions concerning rare agreements and missed common residues in TL §2 apply only to ordinary primes. The first list given by $j_s(p)\ge\lambda^{-2}$, on the other hand, includes **all** special primes meeting that test, also through $H$. For ordinary primes we continue to use only $p>H$ in the following sums.

Call every special change active, adding its weight $R_p=r\log p$ to $M_0$ and to **all three** $B_s$, whether on a first list or not. Denote their total by $M_b$. On special changes use the exact signed formulas TL (4). Include special primes even through $H$ in TL (2), the singular estimates and the unchanged estimate TL (14). In the singular contributions to $T_y,T_z$, taking $\min(s_p,k)\log p$ as cap is valid by §2. In particular this does not require any upper bound on the raw scores.

A few uniform bounds will be useful. The signed exponents in TL (4) satisfy, at every change counted there,
$$
      Y_p+e_y\le R_p,\quad Y_p\le v_y,\qquad
      Z_p+e_z\le R_p,\quad Z_p\le v_z,                                     \tag{3}
$$
using full values without threshold. For example $R_p-Y_p=\max(0,R_p-b,-a)$. Absolute values of the local exponents are bounded by twice the largest local variation. At ordinary active changes the largest variation is at least $A_0$. On special changes below this threshold pay $O(A_0)$ per prime, within the divisor weight in TL §3. In bins with $M_0\le100D$ this contributes $o(D)$ even to absolute sums. Indeed for fixed parameters the number of distinct primes in a product of log size at most $100D$ is $O(D/\log(2D))$ by comparison with a factorial. We always take $D$ sufficiently large after the parameters are fixed. Thus thresholding in sums at special changes gives only this error.

### Specifications and large totals

Use the first list for singular powers as in TL, **including at special primes**. The number of entries is $O(\lambda D)$ as there. For the selected singular powers, the sum of the rounded integer exponents is $O(D)$ because it is at most the list size plus $(T_y+T_z)/\log 2$. Specifying this vector on $O(\lambda D)$ entries costs $\exp(O(\lambda\log(2/\lambda)D))$ by the count of weak compositions. This avoids paying a price proportional to the log of a prime when rounding a small singular contribution up to one digit.

For the special changes themselves use
$$
            \prod_{p\ {\rm special}}\left(1+2\sum_{r\ge1}p^{-r\tau}\right)
                              \ll_C 1                                      \tag{4}
$$
by (1). Hence in a unit bin of $M_b$ we can specify all their signed powers for $\exp(\tau M_b+O_C(1))$ choices. The ordinary part of the list costs and TL (8) on ordinary primes stay as before.

For $M_0>100D$, if $M_b>50D$, use TL (4) at changes with fixed endpoint and use only row bounds everywhere else. The change contributions are at most $4(1+O(\lambda))D$ in the exponent by TL (2), apart from costs of $O_\lambda(1)$ per distinct prime. In the Euler sum of [Intermediate widths (8)](intermediate.md) insert the square root of the special part of $q$, whose increase of the product is bounded at fixed parameters by (1). This gains $\exp(-25D)$. Otherwise at least $50D$ of weight is at ordinary active changes and one first list sees more than $15D$ there. Use just this lower bound in the spacing estimate of TL §3, specifying only those ordinary powers. These estimates give decay without needing bins for unbounded $M_0$.

When $M_0\le100D$, add a unit bin for $M_b$. In TL (7), (8), (14) we obtain the same bounds with
$$
                               A=\tau M_b                                  \tag{5}
$$
added to each exponent, from (4). This counts special changes in $B_s$ exactly once, even if a first list also sees the prime. Singular powers are counted only on first lists. All integrals are uniform in the fixed label. All sums binned in TL §4 are still $O_K(D+1)$ up to constants depending on $\lambda$ by (3), the absolute bounds above and MC (10), which applies to arbitrary finite real scores. For special changes add bins also for their parts of the signed sums, increases and decreases.

## 4. The case of untruncated estimates

Use the slow comparisons and limiting convention of TL §4, with the additional cost (5). Retain bounded local profiles only at **ordinary** primes in the limiting measures. For special changes use just their scalar totals. In particular (3) gives
$$
                    G_s+E_{c,s}\le M_0,\qquad G_s\le V_s
                        \quad (s=y,z)                                     \tag{6}
$$
in the limits. Thus $M_0\gg D$ by the argument of TL §4. If $M_0=o(D)$ then $A=o(D)$ and the first inequality of (6) suffices in place of the earlier bound for changed decreases. The endpoints again cannot be truncated. For instance truncation at $y$ forces
$$
             V_z\ge G_z\ge P_0-A,\qquad
             D_z\le M_0+T_z-P_0+A\le P_0/2+A,
$$
impossible since $V_z\le D_z$ and $A\le\tau P_0$.

Suppose now the pin is also untruncated. Use the local inequality TL (9) in the units of the actual scores, writing $L_p$ for its left side with $R_p$ in place of one. At a special prime all three choices pay $R_p$. Therefore
$$
     3R_p-L_p\ge R_p,\qquad
     3R_p-L_p\ge(v_y+v_z+e_y+e_z)/2 .                                      \tag{7}
$$
The first follows from TL (9) for arbitrary real profiles. The second uses (3) and $X_p\le R_p$. In TL (10) we therefore lose at least $M_b$ against an extra $3A$. As $3\tau<1$, this forces $M_b=0$ and equality throughout TL (10) in the limit. By the second bound in (7), the total of the four variations on special changes vanishes as well.

All increases are consequently accounted for on ordinary active changes. In a family of such comparisons the overlap argument in TL §5 concerns at most $K+1$ first-side orders just at these ordinary levels. The same equality cases, including the final saving by rare agreements or sparse prescriptions, apply there with $A=0$. This excludes arbitrarily large families of this kind. Special singular powers need no local compactness here, since only TL (5)–(6) and the scalar endpoint bounds are used for them.

## 5. A stable inequality for the orders

It remains to handle the case with truncated pin bound. The cost $A$ may now prevent the exact relation TL (12) on the ordinary changes. We first give an inequality allowing errors at these primes.

At one ordinary prime in the limiting union of active sets of a fixed family, draw two arms independently in the empirical distribution as in TL §6. Use units of $\ell_p$. Each state $i$ is an arm with relative profile
$$
                    (u_i-\xi_i,u_i+\xi_i)
$$
in the original first and second coordinate order. Use $v_i=(u_i+|\xi_i|)_+$. Call it listed if on the endpoint's first list. Every unlisted arm has the same relative profile, denoted by index zero. The orders need not be the same even for arms of identical profile.

For an active comparison use $r$ for the gap of the first-side orders and TL (4) in the order expanding, contracting. Put
$$
       d_* = r-X_p,\qquad g=\min(r,b,c),\qquad
       j=r\,1_{\text{both listed}}.
$$
For any other comparison set $r,d_*,g,j,X_p,Y_p,Z_p$ to zero, including on the diagonal. We claim
$$
 \begin{aligned}
     \mathbb E(Y_p+Z_p-3j/2)&\le \mathbb E v_i+13\mathbb E d_*,\\
     r(1_{\text{first listed}}+1_{\text{second listed}})
                         &\ge r+j-d_* .
 \end{aligned}                                                             \tag{8}
$$
The last inequality just uses that two unlisted arms have identical profiles and hence $X_p=0$.

For an active pair $i,i'$,
$$
  |c-a-r|,\ |b-d-r|\le2d_*,\qquad
  |u_i-u_{i'}|\le2d_*,\qquad r\le|\xi_i-\xi_{i'}|+2d_* .
$$
Indeed both minima giving $X_p$ are at most $r$, with individual deficits bounded by $2d_*$. It follows that $Y_p+Z_p\le2g+4d_*$ and $g\le\min(v_i,v_{i'})$. It suffices to bound $\mathbb E(2g-3j/2)$.

For two listed arms the expression $2g-3j/2$ is at most $\min(v_i,v_{i'})/2$ and also at most $|\xi_i-\xi_{i'}|/2+d_*$. For a mixed active pair $i,0$,
$$
              v_i+v_0-2g_{i0}\ge|\xi_i+\xi_0|-2d_{*,i0}.
$$
Indeed twice the smaller of $b,c$ is at most
$u_i+u_0+|\xi_i-\xi_0|-|\xi_i+\xi_0|+|u_i-u_0|$.
Thus for any two listed arms and any one unlisted arm,
$$
 2g_{ii'}-3j_{ii'}/2
   \le\frac{v_i+v_0-2g_{i0}+v_{i'}+v_0-2g_{i'0}}{2}
                        +d_{*,ii'}+d_{*,i0}+d_{*,i'0}.
$$
This uses the triangle inequality when both mixed comparisons are active. If one is inactive, say $i,0$, then $g_{i0}=0$ and the bound $v_i/2$ suffices. The subscript zero in this display refers to a particular unlisted arm, not just its profile.

Use the notation of TL (15) with $q_0$ the unlisted probability and $h=1-q_0$. For $0<q_0<1$ let $H_1$ be the conditional listed mean of $v$, $U_1$ the mean of $g$ on a mixed draw, and $J_1$ the conditional listed-pair mean of $2g-3j/2$. Then $U_1\le\min(H_1,v_0)$ and
$$
  J_1\le\min(H_1/2,H_1+v_0-2U_1)
                      +\mathbb E_{LL}d_*+2\mathbb E_{LU}d_* ,
$$
where $LL,LU$ mean two listed or a mixed pair, respectively. Two unlisted arms give $2g\le2d_*$. If $q_0\ge1/10$, the calculation in TL (15) bounding $4q_0 h U_1+h^2J_1$ now gives
$$
    \mathbb E(2g-3j/2)\le\mathbb E v_i+9\mathbb E d_*,
$$
since $h^2/(q_0h)\le9$. If $q_0<1/10$ use directly $h^2/2+4q_0h\le h$ on the terms involving $H_1$, retaining the unlisted-pair error. The cases of an empty class follow directly. This proves (8).

## 6. Removing the extra cost in the truncated case

Write $2G=G_y+G_z$. The truncated pin estimate gives
$$
                     P_0\le M_0+A,\qquad M_0-G_x\le A.
$$
Take $J$ to be the weight of active changes with both endpoints listed, counting **every** special change. By (8) and the nonnegativity of the pin deficit,
$$
                        B_y+B_z\ge M_0+J-A .
$$

The two untruncated endpoint bounds, using (6) and $E_{c,s}+T_s\le D_s$, now give
$$
 \begin{aligned}
 M_0+J-3A &\le 2G,\\
 D_y+D_z &\le 2G-M_0-J+3A+E_{c,y}+E_{c,z}+T_y+T_z\\
          &\le 2M_0-J+4A ,
 \end{aligned}                                                             \tag{9}
$$
where $T_y+T_z\le P_0\le M_0+A$.

For a special change use directly
$$
  Y_p+Z_p-\tfrac32 R_p
       \le\frac{v_y+v_z}2-\frac{R_p}2
$$
by $Y_p+Z_p\le\min(2R_p,v_y+v_z)$. Thus with full increases on those changes put
$$
     S_b=\sum_{\text{special changes}}\left(
                \frac{v_y+v_z}2-Y_p-Z_p+\tfrac32 R_p\right)
                     \ge M_b/2 .
$$

Take a family of $N$ arms with every distinct pair slow and in this case, with the limits of TL §4. Normalize to mean $D_y+D_z$ equal to one for two arms drawn uniformly and independently. Write $M,J,G,B,S,\bar A$ for means of $M_0,J,G,M_b,S_b,A$ respectively, zero on the diagonal. Thus $\bar A=\tau B$. Let $V$ be the mean of $V_y+V_z$ including the diagonal. Then
$$
 \begin{aligned}
  (1-1/N)/2
    &\le M-J/2+2\bar A\\
    &\le 2G-3J/2+5\bar A\\
    &\le V/2+18\bar A-S\\
    &\le 1/2-(1-36\tau)S .
 \end{aligned}                                                             \tag{10}
$$
Indeed the first two steps use (9). In the third, on ordinary primes integrate (8), restoring the factor $\ell_p$ in the prime measure. The integral of $\mathbb E d_*$ is at most $\bar A$ by the pin bound, since even the special changes have nonnegative pin deficits. The cost in increases on the ordinary union plus that on special changes is covered by $V/2$, by the threshold estimates of TL §4 and §3 above. The last step uses $S\ge B/2$.

In particular $S=O(1/N)$ for our choice of $\tau$. Here is how to remove special changes without a compactness assumption on their profiles. For any fixed $L\ge2$ and $N\ge L$ choose an $L$-subset on which
$$
      \frac{\sum_{\{y,z\}} S_b}{\sum_{\{y,z\}}(D_y+D_z)}
                           \le \frac S{1-1/N}
$$
with positive denominator. This follows by summing over all such subsets. For fixed $L$, rescale by the largest pair total in this subset and let $N$ grow. Equivalently, approximate these selections by the original families before each limit, to within an error tending to zero in the rescaled totals, and take fresh limits as in TL §4. For every pair we have $S_b=M_b=A=0$ in these limits. Pairs of negligible total also satisfy this conclusion.

The total of the special increases on changes vanishes since it is at most $2S_b+M_b$. The special parts of $G_y,G_z$ vanish individually, since their sum vanishes and each is at most $M_b$. Then (3) gives vanishing special decreases on changes as well. The pin contributions vanish by $M_0-G_x\le A$ and $X_p\le R_p$, also for each of the two sums composing $G_x$. In particular TL (14) now gives the required identical profiles on unchanged ordinary levels in the union of ordinary active sets. No conclusion of smallness is needed for special singular powers.

We have recovered precisely the hypotheses used in TL §6 for a family of $L$ arms. All change terms are on ordinary levels, where (12) of TL holds and the number of orders is bounded. The unchanged decreases on repeated listed states there are still charged as in TL (16), using the full scalar bounds including singular powers. We may therefore apply TL (15)–(18) and its contradiction as $L$ grows. This rules out arbitrarily large families of the truncated kind.

## 7. Conclusion and checks

Apply finite Ramsey, the weighted clique bound and the summation in TL §7, with the same order of parameter choices. The additional bins are polynomial in $1+D$ at fixed parameters. The estimate for the largest special prime in §2 is summable, and (4) gave only fixed constants apart from (5), already included before testing for slow comparisons. This gives (2).

The restriction (1) pays for specifying every special change in each of the three estimates. This proof does not cover all moduli with unbounded split exponents or arbitrary planar sets.

Run [the finite diagnostics](check_sparse_powers.py) and compare with [the saved output](sparse-powers-results.txt). They check local marginal and lift counts, the slack at special changes, the cost of specifying powers and the stability inequality, including an example requiring an error term. These are checks on parts of the argument. They do not certify passage to limiting families, uniformity of the sieves or the earlier proof candidates.
