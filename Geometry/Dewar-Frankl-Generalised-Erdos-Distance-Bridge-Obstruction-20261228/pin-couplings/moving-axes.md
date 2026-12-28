# Adaptive translated split lines and separated point symbols

**28 December 2026 · Proposed proof for independent review**

[Earlier result](adaptive-axes.md) · [Grid guide](README.md) · [Exact checks](check_moving_axes.py) · [Output](moving-axes-results.txt)

## 1. Statement

Keep the setup of [Adaptive axes](adaptive-axes.md) (AA). Take $0<\epsilon<1$, $0<\delta\le1$, $C\ge1$, $1\le Q\le m^{1-\epsilon}$ and a nonempty set $S\subseteq\mathbb Z[i]/Q$ of allowed labels. Choose $P$ of size $n\ge2$ containing at least a $\delta$ fraction of the permitted sites in the Gaussian square $[0,m)^2$ and consisting only of such sites. Write $D_x(P)$ for the number of positive distances from $x$ to $P$.

Choose a uniform label of $S$, reveal the joint residue on the nonsplit part including 2, then the split powers in any fixed order. Use the following hypotheses at each $p^k\Vert Q$, $p\equiv1\bmod4$.

* At each feasible history choose $J\subseteq\{1,2\}$. Each split coordinate outside $J$ is fixed by the history, to **any value modulo** $p^k$. Each coordinate in $J$ has conditional maximum atom at most $C p^{1/100-k}$.
* For two histories with $J=\varnothing$, their point symbols must either coincide or differ modulo $p$ on **both** sides.
* At every nonempty designation choose the first active side, using a common order of the coordinates at this prime. Write $f$ for its conditional law modulo $p$, and $U_p$ for uniform probability on $\mathbb F_p$. Put
$$
                b_p(x)=p^{-1}\|f-U_p\|_1+\|f-U_p\|_2^2
$$
with counting norms, on the history of the label $x$. Use this quantity only for the two-active designation and for those line directions occurring with at least two different fixed coordinates across histories. Set it to zero at all other histories, including point steps. Require
$$
             \sum_{p\mid Q,\ p\ {\rm split}} \mathbb E_{x\in S} b_p(x)\le C.
$$

We propose
$$
                   \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C}
                                   \frac{n^2}{\sqrt{\log(2n)}}.           \tag{1}
$$

This includes AA. For instance, uniform first digits give zero cost even if the two line directions move independently and the points are unrelated to the lines. The remaining digits of every active coordinate need only the stated atom bound, and the two coordinates can be arbitrarily coupled when both are active. Section 6 separates this result from a bounded covering by comparable masks under AA.

The common origin in AA played a role when holding the pin fixed. If both endpoints now have an inactive coordinate, their two prescribed values may differ and a congruence need no longer force a high order on the first arm. Instead we hold **each endpoint** fixed in turn. At substantial changes of order, the endpoints must lie on lines of different directions. This reveals a list of primes at one endpoint or the other. The critical case is when both lists pay for only half of the denominator, and a rotation close to one can also use half its denominator weight to escape congruence conditions. We change the score used to orient the arms according to the point steps of the reference label. This gives a strict saving even in that case.

We use the [one-band sieve](../pinned-604-additive-sets/sieve.md), the two-rotation deletion of [Congruence restrictions §6](../pin-scales/crt-pins.md) and AA §§2–5. All proofs here are subject to those earlier inputs.

## 2. Arms and tests

Use $M=\lceil m/Q\rceil$, $X=M^\theta$ for sufficiently small fixed $\theta$, and a sufficiently large fixed $H$. Write $\mathcal P$ for the split divisors of $Q$ in $(H,X]$. Use the same names for sites and labels, and write $J_x$ for the designation at the history of $x$ at a given level. For every split $H<p\le X$ use $k=v_p(Q)$, possibly zero. Number the two coordinates in the common order chosen at this prime, so that side one is the first tested in a two-active designation. Test the orders of the two split coordinates of $y-x$ as follows.

1. At a prime of $\mathcal P$, if $J_x=J_y=\{1,2\}$, or if $J_x=J_y$ is a line direction with **different** fixed coordinates on the two histories, require order zero on the first active side. Use the two clipping factors of AA §2 with the conditional first-digit laws on that side.
2. Otherwise, if either order is at least $k$, require exactly $k$ on that side, choosing side one when both qualify. When neither qualifies give constant weight $1-1/p$.

Failed requirements have weight zero and passed requirements weight one before clipping. Write $W(x,y)$ for the product, $\Omega=\prod_{H<p\le X,\ p\ {\rm split}}(1-1/p)$ and $\mu$ for uniform probability on $S$. Use the symmetric label kernel $K=\prod_{p\in\mathcal P} K_p$, taking $K_p$ to be the weight of test 1 divided by $1-1/p$ when used, and one otherwise. In particular $K_p=1$ at all designation mismatches.

The class-pair sieve estimates of AA §2 give upper bound $O(\Omega M^4 K(x,y))$ on the arm weight in the two full boxes and lower bound $\gg_\delta\Omega M^4 K(x,y)$ on pairs of dense classes. Here $T$ consists of labels with at least $\delta M^2/4$ retained points, $\mu(T)\ge\delta/2$ at large $m$, $n\asymp_\delta |S|M^2$ and $\Omega\asymp_{\epsilon,\theta,H}(\log(2n))^{-1/2}$.

AA (2) also holds. Indeed test 1 is known to apply or not on the two pasts. Whenever applied, both histories have the indicated $b_p$ bound available. The local row and column estimates, normalization by the conditional mean and operator norm argument in AA §2 apply verbatim. For $K^2(x,w)$ the two tests with the intermediate label use the same coordinate if they both apply, since $J_x=J_w$ is then the same nonempty designation as at the intermediate label. Thus the row fourth-moment proof there works with a coincidence defined by equal nonempty designations at $x,w$ and the same first digit on their first active side. Its conditional probability at fixed $x$ is $O_C(p^{-1+1/100})$. In particular
$$
                \int_{T\times T}K\,d\mu^2\gg_{\delta,C}1,\qquad
                \sup_x\|K^j(x,\cdot)\|_4\ll_C 1\quad (j=2,3),
$$
using kernel powers relative to $\mu$. Each local conditional row or column mean is at most one.

For $d_p=k\log p$ put $R(x,y)=\sum_{p\in\mathcal P:J_x\ne J_y}d_p$. The six-cycle proof in AA §2, omitting the score restriction for now, gives a fixed label $w$ with dense pairs of total $K\,d\mu^2$ mass $\gg_{\delta,C}1$ satisfying
$$
                          R(x,w),R(y,w)\le3R(x,y).                         \tag{2}
$$
Use this $w$ in the new score
$$
       L_w(x)=\sum_{p\in\mathcal P}d_p
        \left(1_{J_x\ne\varnothing}+\tfrac1{100}1_{J_x=\{1,2\}}
                      -\tfrac12 1_{J_x=\varnothing,\ J_w\ne\varnothing}\right).
$$
Require $L_w(x)\ge L_w(y)$. By symmetry of (2) and the measure, this retains at least half the mass.

Define
$$
 D_y=\sum_{p\in\mathcal D_y}d_p,\qquad
 \mathcal D_y=\{p\in\mathcal P:J_x\setminus J_y\ne\varnothing\},\qquad
 H_y=\sum_{p\in\mathcal D_y:J_y=\varnothing,\ J_w\ne\varnothing}d_p .
$$
The total decreases of score from $x$ to $y$ are at most $1.01 D_y+H_y/2\le1.51 D_y$. This bounds the total increases. Since a strict increase of the active set costs at least $0.01d_p$ and all other mismatches are in $\mathcal D_y$,
$$
                             R(x,y)\le152 D_y.                             \tag{3}
$$

At mismatches in $\mathcal P$ put $e_p(x,y)=\max_{i\in J_x\cup J_y}\min(k,v_p(y_i-x_i))$ and use zero elsewhere. Keep only arms with
$$
              E_y=\sum_{p\in\mathcal P} e_p(x,y)\log p
                      \le 10^{-5}R(x,y)+B\le D_y/500+B                    \tag{4}
$$
for large fixed $B$. The conditional probability of $e_p\ge j$ at a mismatch is at most $2C p^{1/100-j}$ for $1\le j\le k$, since each coordinate considered is active in at least one independent input. The exponential moment proof of AA (5) gives loss $O(e^{-B/2})$ in $K\,d\mu^2$.

Keep $\gg\Omega n^2$ arm weight by the dense class lower bound, removing the diagonal. At each split $p\le H$ with at least one active side on one input, record just the first such side and its order, requiring order below a large constant $J_0$. If $J_0\le k$ the loss is $O_C(p^{1/100-J_0})$ in label-kernel mass by the active atom bound and the conditional row estimates before and after that prime. If $J_0>k$, agreement to $k$ digits costs $O_C(p^{1/100-k})$ and the auxiliary free sieve costs $O(p^{k-J_0})$ relative to the class upper bound, as in AA §3. For two point steps both orders are zero or both at least $k$ by separation. In the latter case require the first order below $k+J_0$ by the auxiliary free sieve. Record the first order in these cases, also using the free rule for $k=0$. The total losses can be made arbitrarily small relative to the reserve. Group by pin, length, these records and both orders above $X$. The length fixes the sum of the orders, so each group fixes both orders at every exterior split prime, with boundedly many groups per pin and length as in AA.

## 3. The large part of a denominator

For a comparison in a group write $z=x+u(y-x)$, where $u=\alpha/\beta$ is a reduced Gaussian rotation, $u\ne1$, $q=N\beta$. Use the definitions $D_z,\mathcal D_z,H_z,E_z$ for the second arm and put $D=\max(D_y,D_z)$. Every $p^r\Vert q$ corresponds to a change by $r$ in opposite directions of the two orders. Only $\mathcal P$ can contribute by the grouping and test 2 at $k=0$. At these tested primes the first order on every passed arm is at most $k$. For test 1 on a line the inactive order is strictly below $k$ by the different fixed coordinates. Hence $r\le k$.

Let $q_0$ consist of those powers $p^r\Vert q$ with $J_x=\varnothing$ and $J_y,J_z$ the two different line directions. Write $q_1=q/q_0$. At every prime of $q_1$,
$$
                         r\le e_p(x,y)+e_p(x,z).                          \tag{5}
$$

* If $x$ has two active coordinates, at least one arm has mismatched designations since two test 1 requirements on side one preclude change. The mismatched arm has an order at least $r$ on some side.
* If $x$ is on a line, consider the arm with the higher order on its active side. Its designation must differ from $J_x$. Indeed, equality with a different fixed coordinate would force active order zero. Equality with the same fixed coordinate would put its inactive order at least $k$, with the other arm having still higher inactive order. That other arm must use test 2, since a line test 1 has inactive order below $k$. But two test 2 arms cannot change with one order above $k$. Their common sum would be at least $2k$ and both first orders would be $k$.
* If $x$ is a point and an endpoint is a point, the corresponding orders are both zero or both at least $k$. Neither allows change, since both arms use test 2. Otherwise the two endpoint designations at a prime of $q_1$ share an active side. Its higher order is at least $r$.

Put $h=\log q_0$, and $v=\sum_{p^r\Vert q_0:J_w=\varnothing}r\log p$. From (4)–(5) and the score inequalities on the two arms,
$$
 \begin{aligned}
        \log q_1 &\le D/250+2B,\\
        1.01D_j+H_j/2 &\ge 1.5h-v/2\quad (j=y,z),\\
         h &\le1.51\min(D_y,D_z),\qquad \log q\le1.52D+2B .              \tag{6}
 \end{aligned}
$$
Indeed at every prime of $q_0$ both arms gain at least $d_p$, with a further $d_p/2$ when the reference designation is nonempty.

As in AA §4, there are $m^{o(1)}$ candidate rotations by the support of $q$ and $q\le2m^2$. Use the two-rotation deletion there on groups of size at least four, losing $o(\Omega n^2)$ weight, to restrict their comparisons to $q\le M^{1/2}$. Leave smaller groups alone.

## 4. Counting from one endpoint

For $p\in\mathcal P$, $p\nmid q$, let
$$
                 t_p=\min(k,v_p(1-u))\log p
$$
using either split side, and put $t_p=0$ at changes. Reciprocal unit multipliers give equal orders. Since $N(\beta-\alpha)\le4q$,
$$
             \sum t_p \le h/2+D/500+B+\log 2=:T.                          \tag{7}
$$
Use the following quantities for the count from $y$ and their interchanges for the count from $z$.
$$
 \begin{aligned}
  T_z&=\sum_{p\in\mathcal D_z} t_p, &
  I&=\sum_{p\in\mathcal D_y\cap\mathcal D_z} t_p,\\
  B_y&=\sum_{p^r\Vert q_0:J_y\ne J_w} r\log p, &
  F_y&=\sum_{p\in\mathcal D_z:J_y\ne J_w} t_p .
 \end{aligned}
$$
Inverting the rotation preserves $q,q_0$ and all $t_p$. The following inequalities will be used together.
$$
 \begin{aligned}
            B_y+B_z&\ge h+v, & T_y+T_z&\le T+I, & I&\le T,\\
            H_y&\le D_y-I+F_y, & H_z&\le D_z-I+F_z .                    \tag{8}
 \end{aligned}
$$
The first holds because the two different line directions cannot both agree with the reference and neither agrees at a reference point. For the last line each contribution to $I$ at a prime of $H_y$ is counted in $F_y$, since $J_y=\varnothing$ and $J_w\ne\varnothing$. Elsewhere in $\mathcal D_y$ it costs at most $d_p$. This gives both inequalities by symmetry.

Partition all the quantities $D,D_y,D_z,h,v,H_y,H_z,T_y,T_z,I,B_y,B_z,F_y,F_z$ into unit intervals. For $N=\lfloor D\rfloor$ there are $O_B((1+N)^{13})$ choices of the remaining intervals by (6)–(8) and the definitions. Using interval representatives in exponent estimates costs $O(1)$ in their logarithms.

Fix $y$ and a rotation. For weights $W(x,y)W(x,z)$ use the moderate comparison integral of AA §4, in units of $\Omega n^2$. It averages independent labels $x,y$ with their lifts modulo $Qq$, requiring the output $z$ integral and in the mask. At unchanged levels keep just the first arm test, giving the normalized factors $K_p$. At changes drop tests, paying $(1-1/p)^{-1}$ each. Indeed the remaining free boxes have sides comparable to $m/(Qq)\gg M^{1/2}$, allowing the same one-band upper sieve with $\theta$ small.

At each prime of $\mathcal D_z$ take $i\in J_x\setminus J_z$ by a fixed rule. The necessary condition
$$
                      (1-u_i)x_i+u_i y_i\equiv c_i\pmod{p^k}
$$
has prescribed $c_i$ from the past of $z$. This condition is in the local field, with the difference required to lie in $p^k\mathbb Z_p$. At changes $1-u_i$ is a unit or expanding, prescribing all $k$ digits of $x_i$ if feasible. At unchanged levels the loss in the number of prescribed digits is $t_p/\log p$. Thus integrating $x$ costs at most
$$
                         O_{B,C}(1)\exp(-D_z+T_z+0.02D).                 \tag{9}
$$
Here choose $H$ large enough that $Cp^{1/100}/(1-1/p)\le p^{0.015}$ on constrained levels and $(1-1/p)^{-1}\le p^{0.001}$ for dropping changed tests. Use (6) and the conditional row bounds at other levels. The past of $z$ at the current level is determined by the two earlier lifted histories and $u$. Consequently (9) is valid on restricted paths by the conditional probability kernel argument in AA §4. It is uniform in the fixed lift of $y$, which can be averaged separately for each rotation.

Given $y$, the prime list where $J_y\ne J_w$ is known. It has total weight at most $456D$ by (2)–(3). Specify the signed denominator powers in $B_y$ and the positive congruence powers in $F_y$ on this list, at cost at most
$$
             \prod_{\rm list}(1+3k)
                \le \exp\left(\frac{456\log4}{\log H}(N+1)\right)
                \le \exp(0.005(N+1)).
$$
For a single specification, peel off the indicated signed denominator factors as in AA §5. Remaining denominator norms are at most $\exp(h-B_y+D/250+O_B(1))$. The original rotations are one through the prescribed digits on both sides of a modulus of size $\exp(F_y)$. In the quotient of two distinct candidates the peeled factors cancel and those congruences persist. Thus their separation on the unit circle is at least $\exp(F_y-h+B_y-D/250-O_B(1))$ by the norm of the difference numerator. The number of possible rotations for this endpoint is therefore
$$
                    \ll_B\exp\left(0.01D+(h-B_y-F_y)_+\right).           \tag{10}
$$

Sum first with $y$ fixed using (9)–(10), then integrate $y$. Interchange $y,z$ and repeat. This is allowed since the original comparisons are symmetric before choosing which test to keep in each upper bound. The resulting bounds on the same weight are constant multiples of the exponentials of
$$
 \begin{aligned}
       A_y&=-D_z+T_z+(h-B_y-F_y)_++0.03D,\\
       A_z&=-D_y+T_y+(h-B_z-F_z)_++0.03D .                               \tag{11}
 \end{aligned}
$$

## 5. Strict saving

We claim $\min(A_y,A_z)\le-0.04D+O_B(1)$. If $h\le D/2$ use the estimate with the larger deficit, bounded by $-D+1.5h+0.032D+O_B(1)$ by (7). If $h>D/2$ and either positive part vanishes, that estimate is bounded by
$$
                   -h/1.51+h/2+0.032D+O_B(1)
                         \le -0.04D+O_B(1)
$$
by (6)–(7).

Otherwise put $F=F_y+F_z$. The score estimates (6) and the last line of (8) give
$$
                1.51(D_y+D_z)\ge 3h-v+I-F/2.
$$
Thus
$$
 \begin{aligned}
    A_y+A_z
       &\le -(D_y+D_z)+T+I+h-v-F+0.06D\\
       &\le (1.5-3/1.51)h+(1-1/1.51)I+0.062D+O_B(1)\\
       &\le -0.31h+0.063D+O_B(1).
 \end{aligned}
$$
The coefficients of $v,F$ were nonpositive and we used $I\le T$. Since $h>D/2$ this proves the claim. The penalty for point steps in the orientation is responsible for the $I$ term in the score estimate.

The smaller exponential in (11) is summable even with the polynomial number of intervals. Hence the remaining off-diagonal weight in originally large groups is $O(\Omega n^2)$. As in AA §6 the diagonal and the originally small groups together cost at most three times the total arm weight, which is $O(\Omega n^2)$ by the class estimates and row bounds. Cauchy–Schwarz with the reserve gives $\gg\Omega n^2$ occupied groups, proving (1). The result persists in positive fractions, with the usual almost-all-pins and tree consequences of [Graph assembly](../pin-scales/graphs.md).

## 6. Moving lines outside common-origin coverings

Use $d(d+2)$ split primes in $[R,2R)$ for $d$ maximal, all squared in $Q$, and $m=Q^2$. Thus $d\asymp\sqrt{R/\log R}$. Use $d$ groups of $d+2$ primes, with no nonsplit part. The first prime $p$ in a group uses the horizontal line through the origin. Write its active symbol as $a+pb$ with $0\le a<p$ and $0\le b<2d\lfloor p/(2d)\rfloor$. Use $b\bmod 2d$ to choose one of the final $d$ primes of the group and one of two line directions.

At the second prime $l$ use the full horizontal line with second coordinate fixed to $a$, regarded as an integer modulo $l^2$. At the selected prime use the full line in the selected direction with inactive coordinate $a$. At all unselected primes take the origin. The assignment of the $2d$ options can be permuted as a function of preceding groups. All combinations following these rules are included.

The number of completions of a group is independent of earlier groups. Each first symbol has weight proportional to the square of the selected prime, with ratios at most four. Its maximum probability is at most $8/p^2$ for large $R$, and $a$ is uniform since the weights are independent of it. Every full line has uniform first digit. Thus (1) applies with all $b_p=0$. The locations of the point steps can depend on earlier split symbols.

Already at the second prime of the first group, the inactive coordinate of this mask is uniform on a set of $p$ elements. In any AA mask $S'$ at the same modulus, in any order, a label with this coordinate inactive has one prescribed value for it. Such common labels have mass at most $1/p$ under our mask. For an active coordinate, the probability under $S'$ of falling in those $p$ values is at most $C' p l^{1/100-2}$ by conditioning on its own history. Consequently
$$
              |S\cap S'|\le |S|/p+C'p l^{1/100-2}|S'|.
$$
With fixed parameters even boundedly many AA masks of size $O(|S|)$ cover a vanishing proportion.

## 7. Remaining issues

The first-digit condition at translated lines lets us afford a test excluding a high active order when matched directions have different translations. It also uses separation of point symbols. For example, two point symbols differing on just one side may allow one endpoint to be a point and the other a line at a change of full size, without a large order on an active coordinate. Then (5) and the two different directions used in (8) are no longer available. Removing this separation or the first-digit cost remains open here, as do unrestricted masks and general [Erdős 604](https://www.erdosproblems.com/604).

Run [the diagnostic](check_moving_axes.py) with Python 3.10 or later and compare with the [saved output](moving-axes-results.txt). It checks finite order cases, the point obstruction, reference inequalities, exponent arithmetic and a translated example. The asymptotic argument has not been formally verified.
