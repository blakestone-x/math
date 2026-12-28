# Simultaneous rotations and the one-quarter threshold

**Direct proof candidate for independent review · 27 December 2026**

## 1. The proposed result

Fix $0<\epsilon,\delta<1$, $C\ge1$ and $0<\gamma<1/4$. Let $Q\le m^{1-\epsilon}$ be a positive integer. Suppose
$$
       \#\{p\le R:p\mid Q,\ p\equiv1\bmod4\}\le C R^\gamma
                             \qquad(R\ge2).                                \tag{1}
$$
Allow **one arbitrary set** $S$ of Gaussian residue classes modulo $Q$. In the Gaussian square $[0,m)^2$ let $P$ be any subset of relative size at least $\delta$ among the sites reducing into $S$, with $n=|P|\ge2$. Write $D_x(P)$ for the number of positive distances from $x$ into $P$. Then we propose
$$
                   \sum_{x\in P}D_x(P)\gg_{C,\gamma,\epsilon,\delta}
                                     \frac{n^2}{\sqrt{\log(2n)}} .          \tag{2}
$$
There are no conditions on the exponents, the nonsplit primes, or the dependence among the residues. The result persists in every fixed positive fraction. Consequently all but an arbitrarily small fixed fraction of the pins satisfy the corresponding bound $\gg n/\sqrt{\log(2n)}$ with an adjusted constant, by applying (2) to a set of bad pins.

The earlier [section argument](growing-blocks.md) gives all exponents below $1/6$ separately in each independent block. Here (1) is **global** on the primes of the arbitrary mask. In §6 we allow the arbitrary mask to coexist with a product of further regular blocks containing additional split primes, even a full range of those primes. The argument for (2) alone ends at §5.

A single rotation can coincide with the identity modulo a large part of the mask. We use intersections of **two** successes on the same segment. Their common congruence gives a bound for the count of rotations on the unit circle. The key is to leave the *smallest* of three denominator factors free. We use [CP](pin-scales/crt-pins.md), [RB](pin-scales/regular-crt.md) and the elementary four-form calculation in [TP §5](two-powers.md). This argument is independent of the proposed general ordinary-distance and polylogarithmic pinned theorems.

## 2. Local probabilities

In the product of the local fields at the prime ideals over $Q$, let $x,y$ be independent uniform integral lifts of $S$. Integral rings have Haar measure one. For a Gaussian rational rotation $u\ne1$ let $E_u$ be the event that $x+u(y-x)$ lies in the lift, including integrality. We allow exterior factors of $u$ supported at primes not dividing $Q$.

Choose once and for all a Gaussian prime $\pi_p$ above each split prime, and use $w_p=\pi_p/\bar\pi_p$. Unique factorization and $u\bar u=1$ give
$$
                       u=h\prod_{p\mid Q,\ p\ {\rm split}} w_p^{j_p}
$$
where $h$ consists of the exterior factors and the unit. For any rotation write $q(u)$ for the norm of its denominator in lowest Gaussian terms, so $q(u)=q(h)\prod p^{|j_p|}$. We have $q(u/v)\le q(u)q(v)$ and
$$
       0<N(\operatorname{num}(1-u))=q(u)|1-u|^2\le4q(u).                   \tag{3}
$$
Here and below the numerator is reduced, unique up to a unit.

For distinct $u,v$, both different from 1, peel off the common signed powers supported on $Q$. At each prime where the signs agree use the smaller absolute power with that sign, and otherwise use zero. Thus
$$
                     u=h\,d a,\qquad v=h'\,d b,                            \tag{4}
$$
where $d,a,b$ are rotations formed from the $w_p$ on $Q$ with no extra unit, and $h,h'$ are exterior. Put $d_0=q(d),a_0=q(a),b_0=q(b)$. The three full denominator norms are exactly
$$
             q(h)d_0a_0,\qquad q(h')d_0b_0,\qquad q(h/h')a_0b_0
$$
for $u,v,u/v$. This allows overlap of rational prime support between the three factors.

Let $J$ be the common ideal divisor of the two numerators of $1-u,1-v$ on ideals over $Q$, taking the minimum of the two valuations there. Write $M_J=\sqrt{N J}$. The ideal divides the numerator of $1-u/v$ as well, since at its primes both multipliers are units congruent to one to the indicated precision. We claim
$$
               \Pr(E_u\cap E_v)\le \frac{M_J}{\sqrt{d_0a_0b_0}} .            \tag{5}
$$

To verify this, use four forms $A=x,B=y,C=x+u(y-x),D=x+v(y-x)$ and the same lift indicator on each. Freeze the other coordinates and apply Cauchy–Schwarz on one prime ideal coordinate. Pairing $A,C$ with $B,D$ gives the product of four section $L^2$ norms times
$$
                 (N\mathfrak p)^{(\operatorname{ord}u+
                                            \operatorname{ord}(1-v))/2}.
$$
Pairing $A,D$ with $B,C$ interchanges $u,v$. We may take the smaller exponent independently on each coordinate, since successive section norms become the global norms. They cancel the input normalization. The integrations can be over the entire local fields because $A,B$ impose integrality. Only nonzero determinants are used.

At a split prime with signed powers $i,j$, the sum over its two sides of the smaller exponents **before** the division by two is $-\max(|i|,|j|)$ for nonzero powers of the same sign, $-|i|-|j|$ for opposite signs, and minus the nonzero magnitude for just one change. In the last case the other action is a unit, and its possible singularity costs nothing. At an unchanged ideal for both actions the contribution before division is exactly the common valuation in $J$. This proves (5) with the true valuations, without any truncation at the modulus.

## 3. Fixing the two larger factors

Take fixed $h,h'$ and put
$$
                           H=\max(q(h),q(h'),q(h/h')).
$$
Sort the three internal norms in decreasing order, breaking ties by a fixed rule, and put them into dyadic intervals $[D,2D),[A,2A),[B,2B)$, where $D\ge A\ge B\ge1$. The letters $A,B,D$ now denote scales. Work separately on each of the six orders. The three estimates in (3) give
$$
                              M_J\le4\sqrt{H A B}.                          \tag{6}
$$
Indeed the product of the two smaller norms occurs in one of the three formulas after (4).

Fix the actual rotations for the two larger factors. One of $u,v,u/v$ is now fixed and different from 1, namely $u/v$ if $d$ is free, $v$ if $a$ is free, and $u$ if $b$ is free. Thus $J$ divides a fixed nonzero Gaussian integer of norm $\le16H D A$. For every $\eta>0$ there are $O_\eta((HDA)^\eta)$ choices. For completeness, the count is bounded by the product of $1+e$ over the ideal exponents of this integer. For large ideal norms $P$ use $1+e\le P^{\eta e}$, and on the finitely many smaller ideals use the bounded supremum of $(1+e)P^{-\eta e}$.

Fix one such ideal. All possible free factors $f$ are congruent to one another modulo $J$ in the local unit groups. Indeed at each prime ideal dividing $J$ the associated rational prime changes in neither rotation, so all internal factors are units there. Divide the congruences of two candidates for the varying rotation, using $u$ when $d$ or $a$ is free and $v$ when $b$ is free. For two different possibilities $f,f'$ we get
$$
                 M_J^2\le q(f/f')|1-f/f'|^2\le4 B^2|f-f'|^2 .
$$
Consequently there are $O(1+B/M_J)$ candidates, by spacing on the unit circle. Combining (5) and (6) bounds the sum of intersection probabilities at fixed larger factors and fixed $J$ by
$$
              O\left(\frac{M_J+B}{\sqrt{D A B}}\right)
                              =O\left(\frac{\sqrt H}{\sqrt D}\right).       \tag{7}
$$
This explains the order of enumeration.

For $\gamma<\sigma<1/4$, the number of internal factors with norm in $[Y,2Y)$ is $O_{C,\gamma,\sigma}(Y^\sigma)$ by
$$
     \sum_f q(f)^{-\sigma}
       =\prod_{p\mid Q,\ p\ {\rm split}}\left(1+\frac2{p^\sigma-1}\right)
       \ll_{C,\gamma,\sigma}1 .
$$
The last inequality follows by dyadic summation in (1). We have proved for the specified scales and exterior rotations that
$$
      \sum_{u,v}\Pr(E_u\cap E_v)
       \ll_{\eta,C,\gamma,\sigma} H^{1/2+\eta} D^{-1/2}(DA)^{\sigma+\eta}.   \tag{8}
$$
The pairs here are distinct nonidentity rotations. The estimate includes cases of unit factors and coinciding scales.

## 4. Two summation consequences

Choose $0<\eta<1/200$ with $\kappa=1/2-2(\sigma+\eta)>0$. The dyadic scales $A,B$ contribute at most $O((1+\log D)^2)$ choices at fixed $D$. The following consequences hold for any finite list without repeated rotations.

**Fixed exterior.** When $h$ is the same throughout, the sum of intersection probabilities for distinct pairs is $O(q(h)^{1/2+\eta})$. If $Z$ counts successes on the same random inputs, $(\mathbb E Z)^2\le\mathbb E Z^2$ now gives
$$
                  \sum_{u:\,h\ {\rm fixed}}\Pr(E_u)
                                \ll q(h)^{1/4+\eta/2}.                     \tag{9}
$$

**Small exterior relative to the internal norm.** Write $q_s(u)=q(u)/q(h)$. There is a fixed $\nu>0$ so small that on the whole list satisfying $q(h)\le q_s(u)^\nu$ one has
$$
                             \sum_u\Pr(E_u)\ll1.                            \tag{10}
$$
Here the exterior can use arbitrary primes outside $Q$. Indeed for any pair in (8) we have $q_s(u),q_s(v)\le4D^2$. There are $O(Y)$ Gaussian rotations of denominator norm at most $Y\ge1$. Their reduced denominator is a Gaussian integer of norm at most $Y$, and the numerator is a unit times its conjugate. Thus at these scales the exterior pair has $O(D^{4\nu})$ possibilities, and $H\le(4D^2)^{2\nu}$. Taking $(6+4\eta)\nu<\kappa$ makes (8) summable even with these factors. The same second moment inequality proves (10).

## 5. From the local estimate to pins

Use $M=\lceil m/Q\rceil$, $X=M^\theta$ for small fixed $\theta>0$, and a sufficiently large fixed $H_0$. Use the sieve of CP §3 only on split primes outside $Q$ in $(H_0,X]$. For each ordered pair of dense residue classes these are affine exclusions on the difference of the two free grid variables. Thus $\gg\Omega n^2$ ordered arms pass, where
$$
               \Omega=\prod_{\substack{H_0<p\le X,\ p\ {\rm split}\\p\nmid Q}}
                          (1-1/p)\gg1/\sqrt{\log(2n)}.
$$
Group arms by pin, positive radius and split orders above $X$ as in CP. The multiplicity of groups per pin and radius is bounded. Rotations between arms in one group can have exterior denominator factors only at bounded split primes $p\le H_0$.

At $q(u)\le M^{1/2}$, CP §4 with the whole joint mask gives an upper bound for the number of comparisons at rotation $u$ of
$$
                      O(\Omega n^2)\Pr(E_u)/q(h).
$$
Indeed take residue pairs modulo $Q q(u)$. The extra digits on primes of $Q$ decide exactly the lifted success event on enlarging to all allowed sites and ignoring the output box. Integrality outside $Q$ costs $1/q(h)$. On the remaining free variables the upper sieve still applies since the side is at least of order $M^{1/2}$ and the tested primes do not divide $Q q(u)$. This uses just one sieve constant. Sum by (9), since $\sum_h q(h)^{-3/4+\eta/2}$ converges by the finite Euler product at the bounded primes, including the four unit choices. This proves the $O(\Omega n^2)$ moderate comparison bound. For $Q=1$ the same proof uses the trivial local probability and no internal factors.

The large-denominator deletion in CP §6 needs only the support of possible denominators and the size bound $n\gg_\delta m^{2\epsilon}$. It removes $o(\Omega n^2)$ arms in groups of size at least four. If $A_*$ arms remain, smaller groups and diagonal pairs contribute $O(A_*)$. Since $A_*\gg\Omega n^2$, the sum of squared group sizes is $O(A_*)$. Cauchy–Schwarz and bounded group multiplicity give (2).

## 6. Including a regular product on further primes

Here is a mixed version. Denote the arbitrary mask modulus by $Q_s$ and assume (1) on $Q_s$ alone. Allow a coprime modulus $Q_r$ with $Q_s Q_r\le m^{1-\epsilon}$. On $Q_r$ use the independent regular blocks of RB §1 with $a_*=1/48$. Thus, with a fixed constant $C_r$, each block $B$ has at most $C_r R^{a_*}$ primes up to $R$ and, on projecting its allowed set to any subcollection of rational-prime coordinates, each nonempty fiber has size at most $C_r l_B^{a_*}$ times the average nonempty size, where $l_B=\min B$. This includes arbitrary independent singleton prime powers. Use the product of this system and $S$, then any fixed positive fraction of its sites. The proposed conclusion is still (2), allowing dependence on $C_r$.

Write $Q=Q_s Q_r$ for the sieve. Use RB §2 on $Q_r$ and the usual tests outside $Q$, leaving $Q_s$ untested. The independent $S$ is just an additional untested factor for the passing-arm argument. Use §§2–4 on $Q_s$ with exterior $h$ carrying all other changes and the unit. For clarity write $H=q(h)$ in the remainder of this section. The cost per moderate rotation in units of $O(\Omega n^2)$ is at most $\Pr(E_u)$ times the exterior cost. Here $\Pr(E_u)$ uses the lift on $Q_s$ alone.

The exterior cost is bounded by a constant depending on the fixed data. Indeed in changed blocks of $Q_r$ one can always bound raw probability by one, but one must pay test normalization in changed near blocks. RB §3 instead bounds their normalized costs by $O_{C_r}(l_B^{a_*-1/3}/q_B)$, with $q_B$ the denominator part on $B$. These are at most one at large minima. Use the test-only bound in unchanged near blocks, whose excesses sum. Far blocks have no normalization. Blocks of bounded minimum are bounded in number and the other primes cost at most one. Thus (10) treats **all** rotations with $H\le q_s(u)^\nu$ together.

For the rest $\log q(u)\le (1+1/\nu)\log H$. RB §§3–4 give an exterior bound
$$
  \frac{1}{H}\prod_{B\ {\rm meeting}\ H} b(B)
    \exp\left(-c\sum_{B\in\mathcal A(u)}l_B^{-1/3}\right),
$$
up to a fixed factor, where $b(B)=C' l_B^{a_*}$ for exceptional or far blocks and $b(B)=C'l_B^{a_*-1/3}$ for near blocks. Here $\mathcal A(u)$ consists of far blocks where $u,1-u$ are both invertible. The sum over the internal rotations at fixed $h$ costs at most $O(H^{1/4+\eta/2})$ by (9). We may take the maximum of the exponential on that list, with the bound on $\log q(u)$ imposed. Counting the signed choices for $h$ now leaves the majorant
$$
           W(H)H^{0.255},\qquad
           W(H)=\frac{2^{\omega(H)}}{H}\prod_{B\ {\rm meeting}\ H} b(B),
$$
times that maximum exponential, apart from four units and fixed factors.

Here are the numerical margins for summability, as the exponent needed exceeds the one in RB. Call $[R,2R)$ dense if it contains at least $R^{0.68}$ eligible split primes of far blocks. Without primes from dense intervals the sum of $W(H)H^{0.26}$ converges. The near-block Euler factors have excess
$$
                    O_{C_r}(l_B^{-1+0.26+2a_*-1/3})
$$
by summing $p^{-1+0.26}$ on the block dyadically. This exponent is less than $-1$. Bounded-minimum blocks give bounded factors. Sparse far primes cost at most $O(R^{0.68-1+0.26+a_*})$ per dyadic interval in the log product since $l_B\le p$. Bounded exterior primes outside $Q$ cost a fixed factor.

Otherwise fix the highest dense interval $[R,2R)$ contributing a far prime divisor of $H$. Including all far primes up to $2R$ gives the enlarged moment bound $\exp(O(R^{0.26+a_*}))$ by the same Euler product. Thus $\log H>R^{0.31}$ contributes a summable tail by saving $H^{-0.005}$. For smaller $\log H$, at least $\gg R^{0.68-a_*}$ distinct far blocks are represented by the eligible primes in the interval. All but $O_\nu(1+R^{0.31})$ belong to $\mathcal A(u)$, since every excluded block contains a prime dividing $q(u) N(\operatorname{num}(1-u))\le4q(u)^2$. This gives exponential saving
$$
                   \exp(-c'R^{0.68-a_*-1/3}),
$$
which absorbs the enlarged moment since $0.68-a_*-1/3>0.26+a_*$. The summation is uniform. The rest of §5 proves the mixed version.

## 7. Scope and checks

The hereditary estimate gives the sharp hinge and tree lower bounds on these sets by [graph assembly](pin-scales/graphs.md). The corresponding result with cycles also uses the proposed rooted bridgeless theorem. The proof does not apply to an arbitrary joint condition on all split primes up to a growing cutoff, or to unrestricted planar point sets.

The numerical obstruction in (8) is $2\sigma-1/2$. At $\gamma=1/4$ this argument has no power margin. The loss comes from counting both larger factors separately.

[Exact checks](check_angular.py) · [Recorded results](angular-results.txt). Finite calculations test the local and arithmetic steps on examples. The asymptotic arguments require separate review.
