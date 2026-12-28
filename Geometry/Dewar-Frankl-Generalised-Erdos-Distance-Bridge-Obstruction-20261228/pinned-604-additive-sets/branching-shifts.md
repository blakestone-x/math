# Different shifts on overlapping Gaussian steps

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Modal orders](modal-orders.md) · [Leading digits](unit-sieve.md) · [Checks](check_branching_shifts.py) · [Output](branching-shifts-results.txt)

## 1. Statement

Use [Modal orders](modal-orders.md) (MO) and [Leading digits](unit-sieve.md) (LD), with their dependencies, as internal proof candidates. Here the shifts need not be aligned. The hypotheses allow **every pair from different parts of a growing partition** to violate alignment, with no part carrying a positive fraction of the sites. They also allow arbitrarily many common step factors. The cost of a bad digit will be governed by the **smaller** step order, even at a singular rotation. Section 7 gives an example and a criterion stated entirely in terms of pairwise differences.

As in MO take
$$
 P\subseteq\bigcup_{i=1}^m(a_i+g_i[M]^2),\qquad
 n=|P|\ge\max(2,\delta m M^2),\qquad
 a_i,g_i\in\mathbb Q(i),\quad g_i\ne0,\qquad h(g_i)\le M^A .
$$
Here $[M]^2=\{s+it:0\le s,t<M,\ s,t\in\mathbb Z\}$ and the height of $(a+bi)/c$ in relatively prime integers with $c>0$ is $\max(|a|,|b|,c)$. Fix $0<\delta,\epsilon<1$, $A\ge1$. A common similarity is allowed.

Use only split rational primes $p\equiv1\bmod4$. Work separately on either side $h=1,2$ with its projection to $\mathbb Q_p$ and order $v=v_h$, $v(p)=1$, $v(0)=+\infty$. Choose local centers $c=c_{ph}\in\mathbb Q_p$, zero except at finitely many primes. Write
$$
       r_i=v(g_i),\qquad d_i=\min(r_i,v(a_i-c)),\qquad
       J_{ij,ph}=\min(r_i,r_j)-\min(d_i,d_j)\ge0 .                          \tag{1}
$$
An entry is called defective when $d_i<r_i$. At a defective entry **all** sites of the piece have order $d_i$ relative to the center and the same nonzero leading digit. Let $\mathcal D_i$ be the primes defective on at least one side. Use the following event for two pieces on a given side,
$$
      d_i=d_j<\min(r_i,r_j),\qquad v(a_i-a_j)>d_i .                         \tag{2}
$$
It means that two defective entries have equal orders and equal leading digits. Distinct digits at the same order are allowed even if both steps are divisible by large powers of $p$.

Take $\eta>0$ sufficiently small in terms of $\delta$, $H$ sufficiently large in terms of $\delta$ and fixed, and $K\ge1$ fixed. Assume
$$
                    \frac1m\sum_i\sum_{p>H,\ p\in\mathcal D_i}1/p
                                       \le\eta .                           \tag{3}
$$
For at least $1-\eta$ of the ordered pairs $i,j$ under independent uniform sampling require
$$
              \sum_{p,h}J_{ij,ph}\le K,\qquad
              \text{no occurrence of (2) at any }p>H .                     \tag{4}
$$
Use either range below.

* Allow any $m$ if $h(a_i-a_j)\le M^A$ for all pairs.
* Allow $m\le M^{2-\epsilon}$ without a height bound on the shifts, requiring on the same $1-\eta$ fraction in (4) that
$$
         \sum_{p>H,h}(-v_h(a_i-a_j))_+\log p\le A\log(2M).                 \tag{5}
$$
Here $(s)_+=\max(s,0)$, with zero contribution at a zero difference. In particular (5) is automatic for Gaussian integer shifts.

**Claim.** For the number $D_x(P)$ of distinct positive distances at $x$,
$$
                   \sum_{x\in P}D_x(P)\gg_{\delta,\epsilon,A,H,K}
                                  n^2/\sqrt{\log(2n)} .                    \tag{6}
$$

The parameter $\eta$ does not need to decrease when $K$ or $H$ increases. For example, if the average of $\sum J_{ij,ph}$ is bounded, the first condition of (4) follows up to an arbitrarily small loss by choosing $K$ large. Also (3) holds for large $H$. Indeed two defective entries on one side imply $J_{ij,ph}>0$, so the sum of squares of the individual defect frequencies is bounded. Use Cauchy–Schwarz against $1/p$. The additional condition in (2), which matters even for a bounded average of the sum in (4), is discussed in §7.

## 2. Classes and the budget for a pair

It suffices to consider large $M$, since bounded $M$ bounds $n$ in both ranges. Use MO §2 with $B=c_0\log M$, $X=M^\theta$, $H\le Y\le B$, $\kappa<1/200$, $24\kappa<\epsilon/4$, and with $c_0,\theta$ sufficiently small as there. In formulas involving a site $x$ we use its assigned piece for all piece data, e.g. $r_x=r_i$. Subtract the local center on both inputs and the output on that side. This leaves displacement orders and all affine comparison equations unchanged. No simultaneous global translation has to have small height.

At $p\le B$ on a nondefective entry record the actual order $e_x=v(x-c)$ and put $b_x=e_x-r_x$. At a defective entry record $e_x=d_x$ and put $b_x=0$. We may discard exact zeros of $x-c$ here since each such condition removes at most one site per piece. At $p>B$ put $e_x=d_x$. On each side put
$$
 C_x=\max(e_x,r_x).
$$
This is the order of the coefficient of the free variable when expressing the site relative to the center. Indeed at a nondefective small entry we use the normalized unit $p^{-e_x}(x-c)$ as variable, and everywhere else the projected Gaussian index. At defective entries the unit's leading digit would be fixed, which is why we keep the index instead.

Form classes as in LD §1, with
$$
 D=\prod_{p\le B}p^{1+\max_h b_x}\le M^\kappa,\qquad
 \pi=\prod_{\substack{p\le B,h\\\text{nondefective}}}(1-1/p)p^{-b_x}.
$$
The volume and truncation proof applies word for word on the nondefective entries. Before truncation they have independent geometric excesses $b_x$ in the full residue law, with $\Pr(b_x\ge j)=p^{-j}$ for $j\ge0$. The discarded proportion per piece is $o(1)$. Conditional on a class, all the normalized units have independent uniform leading digits and the index variables on the defective sides have unrestricted Haar law. These statements are on residues, using the two independent projections at a split prime. Box estimates follow below. Keep classes carrying at least $\delta\pi M^2/4$ assigned sites. As in MO their total volume is $\asymp_\delta m$ and we use the law proportional to $\pi$.

For two classes define
$$
 l_{xy}=\min(e_x,e_y),\quad
 J^*_{xy,ph}=\min(C_x,C_y)-l_{xy},\quad
 f_{xy}=v(y-x)-l_{xy}\ge0 .                                                 \tag{7}
$$
The first two quantities are fixed by the classes. If at least one entry is defective we have
$$
          J^*_{xy,ph}\le J_{xy,ph}
            +b_x\mathbf1_{\{y\text{ defective}\}}
            +b_y\mathbf1_{\{x\text{ defective}\}},
$$
using $b=0$ above $B$. At two nondefective entries $J^*=0$. The expectation of the sum of the two added terms under the class product law is $O_\delta(1+\log(2H)+\eta)$. Indeed the density of this law is bounded in terms of $\delta$ relative to the uniform pieces with full residue laws. Use the expectations $1/(p-1)$ of the geometric excesses and (3).

Call a class pair allowed if it satisfies (4), also (5) in the second range, and
$$
                          \sum_{p,h}J^*_{xy,ph}\le K' .                     \tag{8}
$$
For a sufficiently large fixed $K'=K'(\delta,H,K)$ the excluded mass is at most $10^{-4}$, taking $\eta$ small by the volume comparison and using Markov for the added terms. Delete also classes of forbidden degree greater than $1/100$ under the initial law, and those with $\sum_{p>H,\ p\in\mathcal D_x}1/p>\nu$, where $\nu>0$ is small in terms of $\delta$ as specified in §3. By (3) and the degree estimate this loses at most $1/10$ of the mass for sufficiently small $\eta$. Every retained class has an allowed neighbor.

We have the uniform bound
$$
             \sum_{p,h} (|r_x|+|e_x|)\log p\ll_{A,H,K}\log(2M).             \tag{9}
$$
Indeed use any allowed neighbor $y$. The raw step terms are bounded by the polynomial heights. At $p\le H$ the two raw minima can drop by at most $K$ in (1). At $p>H$, when $J_{xy,ph}>0$, the minimum of $d_x,d_y$ is precisely $v(a_x-a_y)$ by exclusion of (2). Thus the sum of the negative parts of these minima is controlled by (5), or by the height of the difference in the first range. Positive $d_x$ cannot exceed a positive $r_x$. Finally the added nondefective $b_x$ have total log cost at most $2\log D$. This proves (9). Write $E_x$ for the primes above $B$ where some $r_x$ or $e_x$ is nonzero. In particular $\sum_{p\in E_x}1/p=o(1)$ uniformly by (9), since $B=c_0\log M$.

## 3. Two sieve estimates and the excesses

Use the weights $W(x,y)$ of LD §1 with the following changes. At $Y<p\le B$ in $\mathcal D_x\cup\mathcal D_y$ use the constant $1-1/(p-1)$, regardless of ties. Elsewhere in this range keep the first tied side test, or the same constant if no sides tie. Above $B$ use the just-defined support lists $E_x,E_y$. Thus through $X$ off these lists we require $v_1(y-x)=0$. Put $\Omega=\prod_{Y<p\le X}(1-1/p)$.

The dense lower and full upper estimates LD (2) continue to hold with constants independent of $K'$. For the lower estimate the small tests in use act on independent uniform nonzero digits exactly as in LD. The large tests on the residue boxes have unit coefficients on both blocks. For the full upper estimate with prescriptions use LD (3) on the variables of §2, normalized units or free indices as appropriate. The local density of a primitive condition of depth $j$ is at most $p^{-j}(1-1/p)^{-1}$ on each side. The periodic factor for the two classes and all prescriptions still has modulus dividing $D_x D_y N$ for $N=\prod_{p,h}p^{j_{ph}}$. Indeed a normalized unit to depth $j$ needs only $b_x+j$ digits of its index. Thus the proof with the upper polynomial for the remaining large tests, including the version in boxes of side comparable to $M^\beta$ for $\beta>24\kappa$, is unchanged. In particular there is no cost depending on the local centers.

On allowed arms require the cutoffs
$$
 \begin{array}{lll}
        f_{xy}\le F &(p\le H),&
        f_{xy}\le1 \quad(H<p\le Y),\\
        f_{xy}=0 &(p>H,\ p\in\mathcal D_x\cup\mathcal D_y),&
        f_{xy}=0 \quad(p\in E_x\cup E_y)
 \end{array}                                                               \tag{10}
$$
on both sides, with $F$ a sufficiently large fixed integer. The lower estimate survives **for each allowed dense class pair**, with separate subtraction of coincidences. Here are the details.

* At $p>H$, if $J^*_{xy,ph}>0$ then $f_{xy}=0$ already. Indeed any entry attaining the smaller order must be defective, and a tie between such entries with matching digits is excluded by (2). When $J^*=0$ an excess through $j$ digits costs $O(p^{-j})$ relative to the sieve main term at these untested primes for $p^j\le M^\kappa$. Divide by $p^{l_{xy}}$ to obtain the primitive condition. Thus the losses from the defects are $O(\nu)$, those from the remaining $H<p\le Y$ are $O(\sum_{p>H}p^{-2})$, and those on $E_x\cup E_y$ are $o(1)$. For the last statement at $p>M^\kappa$ use the one-digit spacing estimate of LD §2 on the free index with a unit coefficient, costing $O(M^{2\kappa-2}+1/p)$ of the two full classes even after dropping the weights. There are $O(\log M)$ such primes.
* At $p\le H$, excess at least $F+1$ gives a primitive condition to depth at least $F+1-K'$ by (7)–(8), or is impossible. Divide by the smaller coefficient power. Failure of integrality of the resulting constant makes the comparison impossible. Take $F>K'$ large enough for the finite sum.

The costs at individual untested primes here have absolute factors as in LD (4). Hence we can take $\nu$ sufficiently small and $H$ sufficiently large in terms of $\delta$, before choosing $K'$ and $F$.

At a pin and length, all surviving arms at a prime $Y<p\le B$ have the same two excesses. By LD §1 an arm using a digit test can have a nonzero excess only when both orders tie, only on side two, and the order sum then exceeds $e_{x1}+e_{x2}$. Arms with the constant test at such a prime have both excesses zero by lack of ties or (10). They cannot share a length with an arm of nonzero excess. The argument for $p>B$ meeting a support in MO §3 applies with the new $E$ by (10).

### Two targets as inputs

For a comparison write $z=x+u(y-x)$ with $u\ne1$ a polynomial-height norm-one rotation. In LD (6) use the present variables and the same hypothesis LD (5). We explain why its upper bound holds even though the pin piece is unknown.

At $Y<p\le B$ where $y$ or $z$ is defective, drop the tests, at bounded total cost by the individual harmonic cutoffs. At the other primes in this interval still discard tests where $b_p>0$ in the notation of LD (5), retaining the extra product of LD (6). For $b_p=0$ the components of $u$ are units. If $1-u$ is a unit and there is a first tied side for $y,z$, equal leading digits there force that same order and digit for $x$. For a defective prime of $x$ this violates (10). Otherwise the LD §3 test fails on at least one arm as there. If no sides tie, at least one arm has the constant weight or both do. When $1-u$ has positive order, outside the exceptional residues in LD §3 the two ordinary weights are constant, and at a defective prime of $x$ they are constant anyway. Thus the local majorants in LD work. For $B<p\le X$ off the two input supports and the primes of $u,1-u$, the exclusion $v_1(z-y)=0$ still follows as in LD §3. In fact $y,z$ are integral relative to the center and if $x$ has support there then $v_1(y-x)=\min(e_{x1},0)\le0$ by (10), while $(u-1)(y-x)=z-y$ forces the opposite inequality. This proves the required two-target estimate.

## 4. Selecting many pairs and grouping

Only the selection in MO §2 needs a modification to account for the fixed graph of allowed pairs. We cannot just subtract its excluded mass at the end, as the selected mass could tend to zero.

Run the modal iteration of MO on the two $e$ orders per prime in $H<p\le B$. Freeze a mode at primes with probability below $p^{-3/5}$ of disagreement, and write $\mathcal C$ for the remaining primes and $V=\sum_{\mathcal C}1/p$. Stop when $V\le V_0$ with $Y=H$, $\alpha=1$, selecting **allowed** pairs. Otherwise put $\alpha=(\log V)^{-1/8}$. If the probability of an allowed pair differing on at least $V^{10}$ primes of $\mathcal C$ is at least $\alpha$, stop with $Y=V^2$ and select these pairs.

If neither stop occurs, remove classes with probability greater than $1/8$ of such a far allowed neighbor. This costs at most $8\alpha$. As long as the retained mass is at least half the original, each class still under consideration has forbidden degree at most $1/50$ by §2. Any two remaining classes have a common allowed neighbor in the law just before this last removal, at distance less than $V^{10}$ from each. Indeed the two excluded fractions sum to at most $2(1/8+1/50)<1$. Thus the remaining set lies in a ball of radius $2V^{10}$ for the number of differing pairs of orders on $\mathcal C$.

Repeat with this restriction, considering just $\mathcal C$ for new modes. At the next stage $\sum_{\mathcal C'}p^{-3/5}\le 2V^{10}$ by comparison with the center. Thus $V'\ll1+\log\log V$ by splitting at $V^{30}$. As in MO, choose $V_0$ so large that $\log V'\le(\log V)/2$ when continuing and
$$
      8(\log V_0)^{-1/8}\sum_{j\ge0}2^{-j/8}<1/4.
$$
Reading backwards from any removal gives this bound for the cumulative loss so far. This justifies the half-mass condition throughout, including the initial losses in §2. Every previously frozen mode still has failure probability at most $2p^{-3/5}$ under the final law.

Now take the common primes, exceptional lists $L_s$, restrictions MO (5) and orientation MO (6) exactly as in MO §2. Use (9) in place of MO (3). The loss $O(Y^{-1/5})+O(B^{-2})$ from MO (5) is still negligible relative to $\alpha$, and the selection before orientation is symmetric. The dense estimates of §3 give total arm weight $\gg\alpha\Omega n^2$ after subtracting coincidences, and the upper bound is $O(\Omega n^2)$.

Apply the bounded grouping of MO §3. For clarity, in the polynomial-height case all arms have polynomial height by the bound on shift **differences**. At $p>X$ only positive order sums can require a record of the excesses, by (10) on supports and nonnegative orders elsewhere. A fixed length allows only boundedly many possibilities. In the second range perform the high-displacement deletions of MO §3 on the original sites and pieces. The plane argument and uniqueness of the rotation per piece triple there use only the step heights and high displacement threshold. Above $Z=M^{2-\epsilon/2}$ off all supports the expanding side still requires a positive order by local integrality relative to the center. Hence both global costs are $O(n^2 M^{-\epsilon/2})$ as there. On $X<p\le Z$ off the arm supports, a positive order costs $O(\Omega\pi_x\pi_y M^4/p)$ per side on a selected class pair. Indeed both steps are units and the translated subboxes in the Gaussian residue count of MO have side comparable to $M/\sqrt p\ge M^{\epsilon/4}$, so §3 applies. The order-two spacing bound there is unchanged. Thus one may again count only boundedly many positive orders in this range by Markov and (9), then record excesses at positive order sums. Above $Z$ off the supports there was no change. This gives boundedly many groups per pin and length, preserving the lower bound and giving
$$
                         f_{xy}=f_{xz}\quad (p>Y)                          \tag{11}
$$
on both sides in any group.

## 5. What a defective entry costs

Use the widths $a_p,a'_p,b_p$, absolute order changes $r_p=|v_1(u)|$ and totals $T,T',D_*,R$ of MO §4. Here $r_p$ is a rotation order, distinct from the step orders $r_i$ of (1). In particular
$$
  a'_p=\sum_h(e_{xh}-e_{yh})_+,\qquad
  b_p=
   \begin{cases}
     \min_h|e_{yh}-e_{zh}| & \text{if the two differences are strictly opposite},\\
     0 & \text{otherwise}.
   \end{cases}
$$
All the interval and support arguments of MO §4 use only the minimum formula (7), the cutoffs (10), (11) and the modal lists. Thus the same rotation lists MO (12) are valid and independent of the unknown output. In particular their entries have polynomial height by (9) and we may restrict attention to $R\le2T/3$ as there. The estimates (13)–(14) of MO for the required digits need the following corrections.

### Inputs $x,y$ when $D_*\ge2T$

Where $b_p>r_p$ take the side with $e_z>e_y$. The output $z-c=(1-u)(x-c)+u(y-c)$ has order at least $e_y+b_p$. Write $s=v(u)$ and $w=v(1-u)$. The smaller variable coefficient order is
$$
                            \min(C_x+w,C_y+s).
$$
It is at most $e_y+r_p$ if $y$ is nondefective. Suppose $y$ is defective. Since $z$ has strictly larger order, we have the **exact** identity
$$
           v(z-y)=e_y,\qquad w=e_y-v(y-x).
$$
It follows that
$$
 \begin{aligned}
    \min(C_x+w,C_y+s)
          &\le e_y+r_p+\min(C_x-l_{xy},\,C_y-e_y)\\
          &\le e_y+r_p+J^*_{xy,ph}.
 \end{aligned}
$$
This includes $w>0$ with $s=0$. Merely ignoring a singular $1-u$ would lose the bound when the target step is very deep.

Divide by the power for the smaller coefficient. We get a primitive condition to depth at least
$$
                         (b_p-r_p-J^*_{xy,ph})_+ .
$$
The side and depth suffice to specify the congruence from $x,y$ classes and $u$, since the expression for $z-c$ uses the known local center. A nonintegral constant after division rules out any positive depth. With weights $\gamma_p\le100$ of MO, the sum of weighted depths in MO (13) therefore remains at least $T'-100K'$ by (8).

### Inputs $y,z$ when $D_*<2T$

At $a_p>r_p$ let $j=(e_x-\max(e_y,e_z))_+$ on each side, otherwise take zero. For a positive $j$, divide
$$
                       (1-u)(x-c)=(z-c)-u(y-c)
$$
by the power for the smaller right coefficient order $\min(C_z,C_y+s)$. The left side has order before division at least $e_x+\min(0,s)$. When $s\ge0$ use $C_z$ to bound the smaller coefficient order from above. The loss in depth from $j$ is at most
$$
        \min(j,C_z-e_z)\le \min(C_x,C_z)-e_z=J^*_{xz,ph}
$$
because $C_x\ge e_x$ and $j\le e_x-e_z$. When $s<0$ use $C_y+s$ instead, giving loss at most $J^*_{xy,ph}$. These are again primitive conditions, determined by the two input classes and $u$ once the resulting nonnegative depths are given. The pin class used in the lower bound need never be enumerated. By (8) the final lower bound on weighted depths in MO (14) loses at most $200K'$.

## 6. Summation

The allowed prime lists for positive depths have only shrunk relative to MO §5, and the lower bounds have lost at most a fixed constant. For $N\le M^\kappa$ apply MO §6, using the two upper estimates of §3. In MO (16) the change of threshold costs at most $\exp(200K')$. The product over opposite target profiles in LD (6) is still covered by MO (15). The additional product at defective primes of the two targets is bounded independently by (3) after the individual cutoff. The large-case saving of order $V^{10}$ in the exponent continues to absorb the list and Euler costs. In the bounded case $H,V_0,K',F$ are fixed.

For $N>M^\kappa$ the early truncations in MO §6 do not use the lower bound on weighted depths. They use (9), the individual lists and unique specification given the shortened depths, which still hold here. The spacing estimate when keeping just one digit at $p\ge M^{\kappa/2}$ applies because the primitive condition uses a projected free index on at least one side of the input pair. Thus the comparison count with $R\le2T/3$ is $O(\Omega n^2)$. Applying the weighted triple argument and Cauchy as in MO gives
$$
                           \sum_x D_x(P)\gg\alpha^2\Omega n^2 .
$$
Since $\alpha^2\sqrt{\log Y}\gg1$ in both cases and $n\ge\delta M^2$, this proves (6).

## 7. Scope and examples

### A criterion without chosen centers

Here is one sufficient condition for a family with $m\le M^{2-\epsilon}$ and shifts of **unrestricted height**, retaining the step height bound. Write
$$
       W_{ij,ph}=(\min(r_i,r_j)-v(a_i-a_j))_+ .
$$
Assume that at each fixed prime $W_{ij,ph}$ is uniformly bounded over the family and all pairs, and
$$
            \lim_{T\to\infty}\ \sup_{\rm family}
                 \sum_{p>T,h}\Pr_{i,j}(W_{ij,ph}>0)=0 .                   \tag{12}
$$
This suffices also for arbitrary $m$ in the polynomial difference-height regime. No bound on the number of common step factors is needed.

At $p\le H$ use a shift of maximal step order as local center. This bounds $r_i-d_i$ by the fixed-prime bound on $W$, so the total in (4) through $H$ is bounded. At $p>H$ choose a center digit by digit. Start at a depth no larger than any shift or step order. At depth $j$ among the pieces of step order at least $j$ still matching the chosen prefix through $j-1$, choose a most frequent digit. Stop at the largest step order or when no choices remain. Use zero center at primes with all shifts integral and all step orders zero.

If $i$ first diverges at depth $j\le r_i$, at most half the pieces of step order at least $j$ can share its prefix through $j$. Indeed even among those matching the previous prefix its digit loses to or ties a different digit. Thus conditional on $i$, at least half the partners with step order at least $j$ have positive $W$ with $i$. These partners of order at least $j$ account for the event $d_i<\min(r_i,r_{\rm partner})$. By symmetry and a union bound,
$$
                         \Pr(J_{ij,ph}>0)\le4\Pr(W_{ij,ph}>0).
$$
Take $H$ sufficiently large. Above $H$ we can discard all pairs with any $J>0$, at total cost at most $\eta$ by (12). The retained pairs have neither (2) nor any drop below the raw minimum by the shift difference. This proves (4) and (5), increasing $A$ by a fixed factor for the latter using the step heights. The square of the defect frequency is at most $\Pr(J>0)$, so (3) follows by Cauchy–Schwarz.

### Every two different colors are incompatible

The more general criterion (3)–(4) can work even when (12) fails. For growing $k$ take $k$ colors, and one distinct split prime $p_{ab}\in[k^6,2k^6]$ for each unordered pair of colors $a,b$. There are enough by the prime number theorem in the fixed progression. Let $q_1,\ldots,q_k$ be the first $k$ split primes, disjoint from these for large $k$. Write
$$
       G=\prod_{j=1}^k q_j,\qquad P_a=\prod_{b\ne a}p_{ab}.
$$
Use equally many pieces of each type $(a,S)$ for $S\subseteq\{1,\ldots,k\}$. Give the piece integer step $g_{a,S}=P_a\prod_{j\in S}q_j$. Choose integer shifts divisible by $G$, congruent to $1$ on all $p_{ab}$ with $a<b$ and $2$ on all $p_{ab}$ with $b<a$. Take all centers zero.

Each piece is defective at its $k-1$ color primes with total reciprocal weight $O(k^{-5})$. At every pair of different colors the only positive $J$ occurs at $p_{ab}$ and equals one on both sides. The two leading digits are different there. Same-color pairs cost only $1/k$ in measure and may be excluded. Thus $K=2$ suffices for large $k$. Yet no two pieces of different colors can be aligned by translation, since their shift difference is a unit at a prime dividing both steps. In fact even after a common Gaussian rational rescaling the pairwise violation persists. Any aligned subfamily of this presentation contains at most a $1/k$ fraction of the pieces. Also the reciprocal sum of common step factors need not stay bounded. On two independent types the contribution of the shared $q_j$ has mean $\frac14\sum_{j\le k}1/q_j\to\infty$ and bounded variance, so tends to infinity in probability.

For instance take $M=k^{10k}$ and $M^3$ copies of each type. For large $k$, $G P_a\le M$ by the prime number theorem. Enumerate pieces by $t=1,\ldots,m$ and choose their shifts by Chinese remaindering in $[3t M^2,(3t+1)M^2]$. The full pieces are disjoint, with $m=k2^k M^3$ and polynomial heights. This illustrates the arbitrary-$m$ range. The separation here concerns the displayed pieces, without excluding other possible coverings of their union.

### Checks and limitation

Run [the exact diagnostic](check_branching_shifts.py) against [the saved output](branching-shifts-results.txt). It checks the local centers, the effect of recording actual orders, singular rotations, both choices of inputs and a finite family of incompatible colors. These checks do not establish the asymptotic bound.

The obstruction still left by this argument is a large total loss of digits, or repeated leading digits off the chosen centers on too many pairs. At two defective entries with matching leading digits, the excess in (7) may be positive throughout the pair of pieces. One cannot charge this by a single free digit as in §3. Handling arbitrary translated pieces and proving the unrestricted pinned-distance bound remain open.
