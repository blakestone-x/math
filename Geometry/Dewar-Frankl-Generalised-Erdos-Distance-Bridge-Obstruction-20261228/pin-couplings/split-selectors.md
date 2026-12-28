# When earlier split residues choose the widths

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Widths](widths.md) · [Higher powers](deep-widths.md) · [Exact checks](check_split_selectors.py) · [Output](split-selectors-results.txt)

## 1. A condition on pairs of initial residues

Fix $0<\epsilon,\delta<1$. In the Gaussian integer square of side $m$ use any nonempty mask $S$ of residue classes modulo $Q\le m^{1-\epsilon}$. Take any subset $P$ of at least a $\delta$ fraction of the allowed sites, with $n=|P|\ge2$. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$.

Designate **any set $A$ of split prime divisors of $Q$**. Reveal the residue $i$ jointly at their full powers and on the nonsplit part, including 2. We call this initial residue the selector. Its law can be arbitrary. Reveal the remaining split prime powers, called the tail, in decreasing order of the prime.

* At each tail prime $p^k\Vert Q$ the number $m_p(i)$ of possible symbols depends only on $i$. Their identities may depend on the full preceding history. Allow all widths at $k=1$.
* For $k>1$ use either condition of [Higher powers §1](deep-widths.md). Allow ratios up to $p^{7/4}$ across selectors, or allow arbitrary ratios if both projections are uniform on supports whose sizes are specified by $i$.

Write
$$
 T_i=\prod_{p\ {\rm in\ tail}}m_p(i),\qquad
 N_{ij}=\prod_{p\ {\rm in\ tail}}\max\{m_p(i)/m_p(j),m_p(j)/m_p(i)\}.
$$
The selector of a uniform label has probability $\pi_i=T_i/|S|$ and all tail transitions are uniform on their supports, by counting continuations.

For $p\in A$ write $b_p(i,j)$ for the pair of orders of $j-i$ on the two split sides, **clipped at $k$**. They are read directly from the selectors. At this prime a possible total order belongs to
$$
 I_p(i,j)=
 \begin{cases}
 \{b_1+b_2\}&\text{if both entries are below } k,\\
 [b_1+b_2,\infty)&\text{otherwise},
 \end{cases}
$$
where $(b_1,b_2)=b_p(i,j)$. For two arms with initial pin $i$ and endpoints $j,l$ define
$$
      a(i;j,l)=\prod_{p\in A} p^{\|b_p(i,j)-b_p(i,l)\|_\infty}.
$$

Here is the extra hypothesis. Use a symmetric relation $E$ on selectors, allowing loops. Give **ordered** pairs in $E$ at most $B$ colors in total. The choices may be adapted to $P$. Require fixed $B,C\ge1$, $\rho>0$ with the following properties.

1. Among all ordered pairs of points of $P$ at least a fraction $\rho$ have their selector pair in $E$.
2. Whenever $(i,j),(i,l)\in E$ have the same color and $I_p(i,j)\cap I_p(i,l)\ne\varnothing$ for every $p\in A$, require
$$
                 a(i;j,l)\le C\max(N_{ij},N_{il})^{1/4096}.                \tag{1}
$$

**Claim.** Under these assumptions
$$
                    \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,B,C,\rho}
                                      n^2/\sqrt{\log(2n)}.                 \tag{2}
$$

This includes an arbitrary joint choice of a bounded number of split symbols of bounded exponent, with no bound on the primes or on how strongly they affect all later widths. Just color by the vector of clipped orders, using at most $\prod_{p\in A}(k_p+1)^2$ colors. With $A$ empty this recovers the previous width argument. Section 7 gives an example with an unbounded number of split selectors. No ordering of the primes in $A$ relative to those in the tail is needed.

For a sufficient test independent of $P$, require (1) on a relation missing at most $\delta^2/8$ of all ordered pairs of labels in $S$. At large $m$, each label has at most $\lceil m/Q\rceil^2$ sites and the mean available count is asymptotic to that number. Thus one may take $\rho=1/2$. One can instead check the condition separately at each positive density to get the usual hereditary consequences.

We use [Widths](widths.md) (W), [Higher powers](deep-widths.md) (D), [Marginals](marginals.md) (M), [Equal branching](global-mask.md) (EB), and [One-sided chains](../pin-depth/one-sided-chain.md) (OS) with their sieve, height and stability inputs. No general plane distance preprint is needed. Two difficulties are that the other endpoint selector is no longer determined by the first two selectors and a rotation, and that $E$ need not contain any large rectangle.

## 2. Keeping edges across every cut

Put $M_0=\lceil m/Q\rceil$, $X=M_0^\theta$ as in M §2 and let $\mu$ be uniform on $S$. Keep labels carrying at least $\rho\delta M_0^2/16$ points of $P$. At large $m$ the discarded points account for at most $\rho n/8$, so a positive fraction of all label pairs in $S^2$ are kept and lie in $E$, with constants depending on $\rho,\delta$. Pull $E$ back to labels, and denote the ordered edge count inside $J$ by $e(J)$.

There is a subset $T_0$ of kept labels of $\mu$-mass bounded below such that, for a fixed $\gamma>0$, every partition $T_0=J\sqcup K$ has at least $\gamma |J|\,|K|$ edges from $J$ to $K$. Indeed maximize
$$
                             e(T)/|T|-\gamma |T|
$$
on nonempty subsets of kept labels. For small enough fixed $\gamma$ its value at the full kept set is $\gg |S|$, proving the size bound at the maximizer. Multiply the inequalities for $J,K$ by their respective sizes and add. The difference gives $e(T_0)-e(J)-e(K)\ge 2\gamma |J|\,|K|$, as required.

Use $\nu$ uniform on $T_0$. Apply the two tests for exceptional primes of W §4 **only to tail primes**. The near type there consists of the depth on a fixed first side and the full size of the approximating additive coset. A near law is within $p^{-1/8}$ in $\ell^1$ of such a law. A prime is exceptional if some projected residue at some depth has mass in $[p^{-1/40},1-p^{-1/40}]$, or no near type has mass at least $1-p^{-1/40}$, under $\nu$.

Use the largest dyadic $R\ge H$ with at least $R^{4/5}$ exceptions in $[R,2R)$ for sufficiently large fixed dyadic $H$. If it exists use
$$
 Y=\exp(R^{9/50}),\quad \eta=(2R)^{-1/40},\quad
 F=R^{9/20},\quad L_*=\exp(R^{1/10}).
$$
Otherwise set $Y=H,\eta=1,L_*=1$. Delete deficient prefixes before tail levels above $Y$ at threshold $p^{-1/400}$ as in W §4. This loses at most $Y^{-1/400}$ in $\mu$ by disjoint maximal prefixes. Use the original $T_0$ to assess all deficiencies and exceptions.

## 3. Arm selection

Test split primes $Y<p\le X$, writing $\Omega$ for the product of $1-1/p$ there. Use W §4 on the tail and outside $Q$. At $p\in A$ use the following symmetric test on an arm.

* If its first order is at least $k$, require it to equal $k$.
* Otherwise give constant weight $1-1/p$.

The first case is one free congruence on the difference, so the averaged factor on **every** pair of selectors is $1-1/p$. The first order on an actual passing arm at a tested selector prime equals its clipped value. All weights are at most one.

The mixing estimate W (8) for the normalized tail tests holds even conditional on any pair of initial selectors, with the conditional norms on the right. The martingale argument of EB §3 uses just the bounds on each subsequent pair of histories. Consequently if $K$ is the normalized product over an initial interval of the tail tests ending at primes above $U\ge Y$, with free digits averaged, then
$$
 |\mathbb E_{\mu^2} 1_E(K-1)g(x)h(y)|
             \ll U^{-1/16}\|g\|_2\|h\|_2.                                  \tag{3}
$$
Indeed sum the conditional bounds with weights $\pi_i\pi_j1_E(i,j)$ and use Cauchy–Schwarz. This estimate also holds on deleting $1_E$.

When $R$ exists take a kind of exception occurring at least $R^{4/5}/2$ times. On $T_0^2$ require an edge and use the successes of W §4. For the first kind the pin misses a witnessing residue and the endpoint hits it. By §2 this has mass $\gg\eta$. For the second kind use a far law on either arm vertex or different near types. Partition $T_0$ by near types and make each far label a singleton. With part fractions $t_i$, the cross-part successes have relative mass at least $\gamma\sum_i t_i(1-t_i)$. If every part has size fraction $\le1-\eta$ this suffices. The only other possibility is a single far label of mass $>1-\eta$. In that case use all edges incident to it, including its loop if present. Indeed the maximization in §2 gives $e(T_0)\gg |T_0|^2$, and edges avoiding that label have mass at most $\eta^2$.

After prefix deletion the lower bounds persist. Estimate (3) transfers them to the normalized tests, using a rectangle for the first kind and subtracting the disjoint matching near-type rectangles for the second. Cauchy–Schwarz sums the errors over these rectangles. By the [one-band sieve](../pinned-604-additive-sets/sieve.md) on each dense class pair as in M §3, averaging the successful fractions now leaves weight $\gg\eta\Omega n^2$ on edges with at least $c_0\eta$ successful fraction, for a small fixed $c_0>0$. With no $R$ just take the surviving edges, using (3) and $e(T_0)\gg |T_0|^2$.

Use the W §4 choice between close arms $N_{ij}\le L_*$ and separated arms $N_{ij}>L_*$ according to which carries at least half the reserve. Keep the original successes and orientation in the close case. In the separated case forget the successes and orient by the direction lemma below. With no $R$ orient all arms by that lemma. The weights and eligibility are symmetric so at least half this weight survives reorientation. **Only now** color arms with their ordered colors.

Apply M (4) and its grouping by pin, squared length and orders above $X$, further grouping by color. The exterior cutoff only concerns primes outside $Q$ and was bounded on the whole arm set. All free tests have the required one-congruence form. The extra bounded factor in the group count is harmless. In groups originally of size at least four use the large-denominator deletion of M §3. Thus we retain the stated order of weight, and in these groups distinct comparisons have denominator norm $q\le M_0^{1/2}$, with primes through $Y$ or dividing $Q$ and at most $X$.

## 4. Which part of a selector change costs a full inverse power?

Write $y=x+u(z-x)$ with a rational Gaussian rotation $u\ne1$. Let $i,j,l$ be the selectors of $x,y,z$. In a comparison as above the total orders at $p\in A$ agree by equality of lengths. With $r=v_p(q)$ put
$$
 s_p=\|b_p(i,j)-b_p(i,l)\|_\infty,\qquad
 a=\prod_{p\in A}p^{s_p},\qquad q'=q/a.
$$
The two actual first orders differ by $r$ and the two second orders differ by $r$ in the other direction. Thus $s_p\le r$, with **equality at tested selector primes** by §3. Above $X$ we have $r=0$. In particular all primes of $q'$ in $A$ are at most $Y$. We have (1) for $a$ by the coloring.

Fix one sign of the change at $p$. The side on which $y-x$ has larger order is then known. If $s_p<r$, that order is at least $k+r-s_p$. In fact for integers $v\ge w$ with $v-w=r$, the inequality $\min(v,k)-\min(w,k)\le s_p<r$ forces $v\ge k+r-s_p$. Given the selector classes $i,j$, this extra agreement costs at most $p^{-(r-s_p)}$ on independent uniform lifts of $x,y$. The same bound holds on lifts of $x,z$ using the opposite side. It is essential here to take the maximum of the two clipped differences, since the side giving the extra agreement depends on the choice of input.

For clarity consider the EB §4 comparison integral on the original inputs $x,z$ with independent laws. Units of cost are $\Omega n^2$. At tested selector primes with no change the input arm alone supplies the free or constant weight, and at changes pay at most $(1-1/p)^{-1}$ to drop the test. These bounds come from the full-box upper sieve after fixing residues modulo $Qq$ as in W §5. All restrictions on clipped orders concern labels, so can be retained. At untested selectors no normalization is needed.

The initial integral uses the product of the selector densities of $x,z$ on integral lifts, extended by zero. At fixed $x$ the map $z\mapsto y$ preserves Haar measure on the product of these local fields. Indeed its determinant has absolute value one at **every rational prime**, including a changed split prime. The ratio of the two selector densities at feasible $z,y$ is $\pi_l/\pi_j=T_l/T_j$. There can be many possible $l$ at fixed $i,j,u$. After this substitution the full lift determines $z$, so there is **no multiplicity factor**. Equivalently integrate over all lifts of $x,y$ with their genuine selector law, restrict to feasible inverse images, and multiply by $T_l/T_j$. One may do this on full local fields because the original integrand on integral inputs depends only on the residues modulo $Qq$.

First bound the tail integral by W §5 and D §1, uniformly in all preceding symbols with these selectors. Use its kernel with denominator part $q'$ and singularities read from the **full** $u$. Here the factor $1/\prod_{p\in A}p^{r-s_p}$ in $1/q'$ comes from the preceding lift calculation. The remaining factors are precisely those for the tail and the exterior. In detail, write this kernel as
$$
 \mathcal K_{ij}(u,a)=
 \frac1{q'}\prod_{\text{tail increases }p} A_{v_p(q)}(p)
       \prod_{\text{tail decreases }p} B_{v_p(D_u)/2}(p),\qquad
                  D_u=q|1-u|^2,                                          \tag{4}
$$
where increases mean $m_p(j)>m_p(i)$, and $A_r,B_j$ are [D (1)](deep-widths.md). The factor $C_0^{\omega(q)}$ for changes and $\prod_{p\mid D_u}(1-1/p)^{-1}$ for any lost singular tests may be taken in addition. The latter product is over ordinary rational primes. Unchanged nonsingular test errors are summable by W §5. For example, on the squarefree tail (4) is exactly W (3) using $q'$ in the denominator, with the width ratios taken on the tail alone.

To use these bounds, fix $u,a$ before dropping any restrictions on the other endpoint. Each $s_p$ is now given. Bound $T_l/T_j$ on the required comparison class, keep only the necessary extra agreements for the lift estimate and then drop the remaining selector constraints on $z$. The selector weight left outside (4) is $\pi_i\pi_j$ times that ratio bound. Alternatively use the original inputs and keep an event on their histories, paying the extra agreements on $x,z$ without any ratio. We use both estimates below.

## 5. Rotation sums after fixing the visible changes

For $U\ge H$ write $\lambda=1/\log(2U)$. For fixed $a$ and fixed signs for its prime powers, peel the corresponding rotation $h$ of denominator norm $a$ from $u$, taking its unit to be one. Thus $u=hv$ with $q(v)=q'$. Where the prime lists overlap, the exponents have the same sign. We sum over the cases with all primes of $q'$ at most $2U$. Denote by $\mathcal K^*$ the expression (4) multiplied by both normalization bounds stated after it.

**Shifted direction estimate.** There is a choice of direction $i,j$ for each unordered selector pair, independent of $a,h,U$, such that
$$
 \sum_v q^\lambda\mathcal K^*_{ij}(hv,a)
       \ll (\log(2U))^{O(1)}\, C_1^{\omega(a)}a^{1/2+2\lambda}
                                                 N_{ij}^{-1/512}.          \tag{5}
$$
Sum only over admissible factorizations with $hv\ne1$. In either direction one also has the bound with $N_{ij}$ in place of $N_{ij}^{-1/512}$, from $\mathcal K_{ij}\le N_{ij}/q'$ and the Euler product.

Here are details of the modification to W §§2–3 and D §§2–4. By $D_u\le4q$ the singular normalization is at most $(\log(2U))^{O(1)}q^\lambda$ as in D §4. Use the expansion of D §2, with $d\mid q'$ required on tail increases and $f^2\mid D_u$ on tail decreases. Both are coprime to $a$. For fixed signs of the peeled $d$ and $L\le q'<2L$, the remaining rotations are spaced by at least $df/(2L)$ on the circle. Indeed the ratio of two candidates cancels **both** peeled parts and is congruent to one through $f$ on both sides. Its denominator norm is at most $(2L/d)^2$. Also $L\ge f^2/(8a)$ since the full rotation is nonidentity. Thus the sum with exponent $-1-\lambda$ on $q'$ costs
$$
                     O\left(2^{\omega(d)}
                           (a/f^2+\lambda^{-1}/(df))\right).
$$
For the isolated-point term use the bound $O(1)$ when $a/f^2>1$. The complementary Euler sum on $v$ with exponent $-1+5\lambda$ is unchanged and costs $(\log(2U))^{O(1)}C_2^{\omega(d)}d^{-1+5\lambda}$. Cauchy–Schwarz therefore introduces at most the extra factor $\sqrt a$ in D §2. Taking this outside the full positive expansion allows the **same direction** as in D §4, proving (5). In particular an arbitrarily large prime dividing $a$ does not enter the Euler product on $v$.

Group the comparisons by dyadic $V\le\max(N_{ij},N_{il})<2V$. In the oriented case declare $y$ the output so that
$$
                 T_j N_{ij}^{1/1024}\ge T_l N_{il}^{1/1024}.
$$
Allow a factor two to reverse comparisons. Then
$$
 \frac{T_l}{T_j}\le (N_{ij}/N_{il})^{1/1024}
                           \le N_{ij}^{1/512}V^{-1/1024}.
$$
Use §4 with this ratio bound. For fixed $i,j$ the direction used to select arms gives (5). By (1) we sum over $a\le C(2V)^{1/4096}$ and at most $2^{\omega(a)}$ choices of signs. For any fixed $C_1$, large $H$ and $Z\ge1$,
$$
           \sum_{a\le Z}(2C_1)^{\omega(a)}a^{1/2+2\lambda}\ll Z^2,
$$
by bounding the factor per distinct prime by a small power at all sufficiently large primes. This costs $O(V^{1/2048})$. Summing $\pi_i\pi_j$, then the geometric series in $V$, bounds the cost for maximum ratio at least $V_0\ge1$, including the weight $q^\lambda$, by
$$
                 O\left((\log(2U))^{O(1)} V_0^{-1/2048}\right).             \tag{6}
$$
All comparisons here have $q'$ supported through $2U$. In the close case with $R$ present the orientation was unrestricted. Choose the output of larger $T$ and use the crude version of (5) with $a\le C L_*^{1/4096}$. The analogous bound is
$$
                    O\left((\log(2U))^{O(1)} L_*^2\right).                 \tag{7}
$$

## 6. Summing the remaining comparisons

Consider the largest changed **tail** prime $p>Y$, in $[U,2U)$. Every prime of $q'$ is at most $2U$, including the selector primes by §4. For maximum profile ratio $\max(N_{ij},N_{il})\ge U^{1/100}$ use (6), giving $O(U^{-1/204800+o(1)})$. This range is absent for close arms with $R$ present. For smaller ratios fix $a$ and its signs as above. In either orientation the ordinary cost before summing $a$ is bounded by
$$
                    O\left(U^{1/100} C_0^{\omega(q)}/q'\right).             \tag{8}
$$
Use just the input test at unchanged levels and the product of increasing ratios at changes. There is no singular normalization here. Use the original input selector law with the necessary extra agreements of §4. These conditions on lifts cost their inverse powers **uniformly in the input labels**. Hence one can take any event on the input pair of histories strictly before $p$ at the additional cost of its normalized test mass. Indeed after bounding the levels at and below $p$, drop all other output restrictions, including the profile comparison. Integrate the unchanged earlier tail levels with the input test only. The selector restrictions remaining on the extra digits of the inputs are independent of those tail symbols given the input selectors. The use of (8) does not require the selectors themselves to be unchanged.

For fixed $a,h$ the Euler product in $q'$ costs $(\log(2U))^{O(1)}$, gaining $O(1/U)$ when requiring $p$. Summing the $a,h$ factor here costs at most $O(U^{2/409600})$. There are fewer than $U^{4/5}$ exceptional $p$ in this interval. For regular $p$ use the $O(U^{-9/400})$ gain in [W §6](widths.md#large-changes). Its hypotheses hold on the tail. More explicitly, a nonprevalent history costs $O(p^{1/400-1/40})$ after prefix deletion, with (3) without $1_E$. A core omission at a prevalent history costs $O(p^{-1/16})$ by the fixed endpoint or fixed pin estimate there. On three cores the two first orders differ and are at most the prevalent projected depth. Thus one input orientation witnesses disagreement with a heavy residue, or agreement at its next depth of small individual masses. The cost is again $O(p^{1/400-1/40})$ by the same prefix bound and mixing. Each required choice of input is available in (8). Since $1/100+2/409600<9/400$, the dyadic estimates sum, with total $o(\eta)$ if $R$ grows.

When no change in the tail exceeds $Y$, all primes of $q'$ are at most $Y$. If there is no $R$, (6) at $U=H,V_0=1$ gives bounded cost and W §7 proves (2) by Cauchy–Schwarz. With $R$ present, separated arms cost $o(\eta)$ by (6) at $U=Y,V_0=L_*$. For close arms, (7) at $U=Y$ on $\log q\ge F$ gives
$$
          O\left((\log(2Y))^{O(1)} L_*^2 \exp(-F/\log(2Y))\right)=o(\eta)
$$
since $9/20-9/50>1/10$.

For close arms with $\log q<F$ use the successes retained in §3, exactly as in W §7. For the first kind join arms with successful overlap at least $(c_0\eta)^2/2$. This gives independence number $O(\eta^{-2})$ by M §6. Each common hit forces a distinct prime of $D_u$, contradicting $\log(4q)\ll F$ for large $R$. For the second kind join every pair. The OS §4 tilted comparison on the whole label applies also to the joint selector. To check this, use densities of the three selector laws on the lifted space with exponents $2/3$ each. Together with the tilted tail transitions this gives exactly the original integrand by uniformity on $S$. Hölder on the selector integral bounds it by the geometric mean of $1,1,|\det(1-u)|^{-1}$ on that product of local fields. Here the second bound is one since $|\det u|=1$, and the last is at most $4q$ from the unchanged numerator factors, with changes only reducing it. At unchanged tested selectors the averaged input weight has normalized value one. Thus the total determinant and test loss over the selector and exceptional tail primes is still $O(q^4)$ by OS §4. Off the $O(1+\log q)$ singularities and changes, the $\gg\eta R^{4/5}$ mismatches give the same product saving $\exp(-c\eta R^{4/5-1/4})$. This sums to $o(\eta)$ over the $\exp(O(F))$ rotations.

Join every pair in the larger original groups in the separated case and for the estimates where all pairs were counted. The W §7 random selection and deletion now leave $\gg\eta\Omega n^2$ arms with $O(\eta^{-2})$ per group. The bounded color factor is absorbed into the constant. Thus $\sum_x D_x(P)\gg\eta^3\Omega n^2$, sufficient since $9/100-3/40=3/200>0$. This proves (2).

## 7. A family where many orders can change

Use only squarefree split primes. Put $J=8192$. For large $R$ take $4Jd$ consecutive split primes $p_1<\cdots<p_{4Jd}$ in $[R,2R)$ with $d\asymp R/\log R$, and $d$ split selector primes in $[3R,6R)$. This is possible for small enough implied constant by the prime number theorem in the progression. Let $Q$ be their product and $m=Q^2$.

Use all four pairs in $\{0,1\}^2$ at each selector prime, giving a bit string of length $2d$. Pair the tail primes consecutively and assign $J$ pairs to each bit. In each assigned pair use a full coordinate line at the first prime for bit zero, at the second prime for bit one, and the origin alone at the other prime. The next bit cyclically chooses which coordinate is fixed on the line, and the following bit chooses its value in $\{0,1\}$. Thus some lines miss the point at the same level in other histories. Each tail choice is independent conditional on the selector.

Each bit difference between $i,j$ gives $N_{ij}$ a factor at least $R^{2J}$. A selector prime can contribute to $a(i;j,l)$ only when $j,l$ differ there. With $d_H$ Hamming distance,
$$
 a(i;j,l)\le (6R)^{d_H(i,j)+d_H(i,l)}
            \le\max(N_{ij},N_{il})^{1/4096}
$$
for $R\ge6$. All pairs qualify with one color. On the other hand, at the all-zero pin, choosing one of $(1,0),(0,1)$ at each selector gives $2^d$ different clipped order vectors all compatible with total order one at every selector prime. Grouping by all those vectors has no bounded cost. This is a statement about selector data only. We do not claim equal lengths in the actual square for all these choices.

**Cost of a cover by the initial-width criterion.** At this same modulus the minimum number of masks from W, each of size $O(|S|)$, needed to cover any fixed positive fraction of $S$ is
$$
                                  2^{2d+o(d)} .
$$
The upper bound uses one mask per bit string. For the lower bound note that the ratio of any two completion counts is at most $\prod_i p_{2i}/p_{2i-1}\le 2$ by disjointness of the prime intervals in the product. Thus the true selector probabilities are within a factor two of uniform.

Fix a covering mask and any order it uses. Since the modulus has no nonsplit part, it has constant width at each step. As in [Axis switches §6](axis-switches.md), predict point or line using just the first prime $p$ of one representative pair for each bit. Predict point for width below $\sqrt p$, line otherwise. For a true line predicted as a point, conditional on the string, even after revealing the past in the covering order the fraction of the true symbols allowed by the covering prefix is at most $p^{-1/2}$. For a true point predicted as a line the probability of outputting the origin under the covering law is at most $p^{-1/2}$, independently of any knowledge of the string. In the latter estimate just require zeros at specified positions.

For $t=\lceil d/\sqrt{\log R}\rceil$, summing over sets of positions bounds the fraction of labels in the intersection with at least $t$ errors of either given kind by $O(2^{2d}R^{-t/2})$, relative to $S$. This is $\exp(-\omega(d))$. The remaining strings lie in a Hamming ball of radius $2t=o(d)$, so this mask covers at most $2^{-2d+o(d)}$ of $S$. This proves the assertion even if every covering mask may choose a new order. The separation concerns this particular earlier criterion.

## 8. Limits and reproduction

The restriction (1) compares changes in orders to changes in the numbers of later choices. It has no force against an arbitrary selector with many independent order changes and identical tail widths. In particular taking all split primes as selectors need not work. A next question is whether the sum over $a$ in §5 can use the actual distribution of feasible third selectors to pay for such changes even when $N_{ij}$ stays close to one. In (6) we discarded their feasibility after the measure substitution. The unrestricted [Erdős problem 604](https://www.erdosproblems.com/604) remains open here.

Run the [standard-library checks](check_split_selectors.py) and compare with the [output](split-selectors-results.txt). They check the order argument, lifted change of variables with unequal probabilities, cut extraction, shifted rotation spacing, and exponent and example calculations. The finite checks do not verify the asymptotic arguments.
