# Overlapping steps with arbitrary split-prime supports

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Leading digits](unit-sieve.md) · [Step intervals](step-intervals.md) · [Checks](check_modal_orders.py) · [Output](modal-orders-results.txt)

## 1. Proposed theorem

Let $[M]^2=\{r+is:0\le r,s<M,\ r,s\in\mathbb Z\}$ and $K=\mathbb Q(i)$. Use Gaussian rational height $h((b+ic)/l)=\max(|b|,|c|,l)$ with relatively prime integers and $l>0$. Take $0<\epsilon,\delta<1$ and $A\ge1$ fixed. Suppose after a common similarity that
$$
 P\subseteq\bigcup_{j=1}^m(a_j+g_j[M]^2),\qquad
 n=|P|\ge\max(2,\delta mM^2),\qquad
 a_j,g_j\in K,\qquad g_j\ne0,\qquad h(g_j)\le M^A .
$$
At every split rational prime $p\equiv1\bmod4$, write $v_1,v_2$ for the two Gaussian orders normalized by $v_h(p)=1$, using order $+\infty$ at zero. Assume that on each piece
$$
                 v_h(a_j)\ge v_h(g_j)\quad(h=1,2) .                        \tag{1}
$$
Equivalently each $a_j/g_j$ is integral at the split primes. The common translation may be chosen before the test. We allow arbitrary signs, powers and overlap for the orders of the steps. For $D_x(P)$ the positive distance count at $x$, our claim is
$$
                  \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,A}
                                  n^2/\sqrt{\log(2n)}                      \tag{2}
$$
in either of the following ranges.

* $m\le M^{2-\epsilon}$, with no height bound on the shifts.
* $m$ arbitrary, if $h(a_j)\le M^A$ for every $j$.

For example, one can use any polynomial-height Gaussian rational steps on squares translated by Gaussian integers in their own index coordinates. This removes both the reciprocal tail and nonnegative step-order assumptions in [Step intervals](step-intervals.md) (SI). The proof uses [Leading digits](unit-sieve.md) (LD), SI, and their dependencies including the two-block sieve of [Step heights §5](step-heights.md) and the high-displacement reduction of [Gaussian steps §2](gaussian-steps.md) as internal proof candidates.

Two difficulties arise for steps with many small prime factors. Removing all excess orders on both sides can lose too many arms. Also the Euler product in SI (15) can diverge when the locations of extra congruences are unknown. LD tests only one leading digit of the actual sites. For the Euler product we keep track of where a site's orders differ from a common value. Where there are too many different orders to do this cheaply, the large differences themselves yield a saving. There we can afford to leave many small primes untested, increasing the starting weight enough to work with a smaller fraction of the arms.

## 2. Classes and a selection by orders

Work at sufficiently large $M$; bounded $M$ bounds the total number of possible sites in either regime. Assign every site to one piece. Take the parameters of LD §1 with $24\kappa<\epsilon/4$ and $\theta$ sufficiently small also for that box exponent. In particular $B=c\log M$, $X=M^\theta$. We suppress the prime in all local orders. A class specifies a piece and both **actual** orders $e_{sh}=v_h(s)$ at $p\le B$ for its sites $s$. For $p>B$ use the two step orders $e_{sh}$ as in LD. Take only the classes satisfying LD (1) and remove the zero site. In every class
$$
                \sum_{p,h}|e_{sh}|\log p=O_A(\log M)                      \tag{3}
$$
by LD (1) and the height of the step, using numerator and denominator separately. All prime sums in this note use split primes. Discard classes with fewer than $\rho\pi M^2$ assigned sites, where $\pi$ is their full residue volume as in LD and $\rho=\delta/4$. At least half the sites remain since the discarded classes cost at most $\rho mM^2$ in addition to the $o(mM^2)$ loss in LD. Use the probability law on the remaining classes proportional to $\pi$. The total unnormalized volume is $\asymp_\delta m$ by the full class bound in LD. Every pair of these classes has the two-sided estimate LD (2) for any test threshold $H\le Y\le B$, with the separate subtraction of coincident arms. Choose the fixed $H$ sufficiently large in terms of $\delta$ and the later absolute constants.

### Selecting the threshold

Start with $H<p\le B$. At a prime still under consideration, take a most frequent order pair $(e_{s1},e_{s2})$ under the current class law. If the probability of differing from this pair is below $p^{-3/5}$, designate the prime rare, fix that modal pair permanently and remove the prime from consideration. Write $\mathcal C$ for the set still under consideration after this operation and put
$$
                         V=\sum_{p\in\mathcal C}1/p.
$$
Use a large fixed $V_0$ chosen after $H$. If $V\le V_0$, stop in the bounded case with $Y=H$ and $\alpha=1$. Otherwise compare two independent classes by the number of primes in $\mathcal C$ where their order pairs differ. If this number is at least $V^{10}$ with probability at least
$$
                        \alpha=(\log V)^{-1/8},
$$
stop in the large case with $Y=V^2$. Here $V_0$ ensures $Y>H$ and $Y<B$ for large $M$ by the elementary reciprocal prime bound. Select only these differing pairs in the large case. In the bounded case select all pairs.

If neither stopping rule applies, some class has a ball of radius $V^{10}$ for this count containing at least $1-\alpha$ of the probability. Restrict the law to that ball, renormalize and repeat on $\mathcal C$ only. For the next set $\mathcal C'$ still under consideration,
$$
                         \sum_{p\in\mathcal C'}p^{-3/5}\le V^{10}.
$$
Indeed the probability of missing the central class's pair at each such prime is at least the probability of missing a mode. Splitting at $V^{30}$ gives
$$
             V'=\sum_{p\in\mathcal C'}1/p\ll 1+\log\log V
$$
by the reciprocal prime bound below this cutoff and $V^{-12}V^{10}$ above it. Thus the process terminates and retains at least half the starting mass for large enough $V_0$. Explicitly one may use $\log V'\le(\log V)/2$ whenever the process continues. Reading the losses backwards, their sum is at most $(\log V_0)^{-1/8}\sum_{k\ge0}2^{-k/8}$. In particular every previously designated rare prime has final probability at most $2p^{-3/5}$ of missing its fixed mode. Previously removed primes are never reclassified in this iteration.

### Lists of primes after stopping

Use the final law. Treat every prime through $Y$ as common regardless of the selection. In $(Y,B]$ keep the rare designations and treat the others as common. In $(B,B^8]$ use all primes as common. Above $B^8$, take $(0,0)$ as reference and designate the prime rare if the probability of a nonzero order pair is below $B^{-3}$. Otherwise it is common. There are at most $O_A(B^4)$ common primes above $B^8$ by (3). Write $\mathcal P_0$ for all common primes. Then
$$
       \sum_{p\in\mathcal P_0}1/p\ll_A 1+V+\log\log(3Y),                    \tag{4}
$$
using $\sum_{B<p\le B^8}1/p=O(1)$. For a class $s$ write $L_s$ for the rare primes where it differs from the designated reference. Above $B^8$ this list has $O_A(B)$ members, by (3).

Restrict selected pairs $x,y$ by
$$
    L_x\cap L_y=\varnothing,\qquad
    \sum_{p\in L_s}1/p\le 1\quad (s=x,y).                                  \tag{5}
$$
The loss in the product law on $(Y,B]$ is $O(Y^{-1/5})$ by summing $4p^{-6/5}$ for the intersection and using Markov with $\sum_{p>Y}2p^{-8/5}$ for the two harmonic sums. Above $B^8$ the intersection costs $O_A(B^{-2})$ by the maximum frequency times the expected list size. The harmonic sums above $B^8$ are $o(1)$ deterministically, so one can use threshold $1/2$ on the smaller primes. Thus at least $\alpha/2$ mass remains, taking $H,V_0$ large enough. This uses the full product law to bound a loss even when the previously selected event is very sparse.

In the large case orient these pairs so that
$$
          \sum_{p\in\mathcal C,\ p>Y}\sum_{h=1,2}
                     (e_{xh}-e_{yh})_+ \ \ge\ (V^{10}-Y)/2.              \tag{6}
$$
At least one direction works because there are at most $Y$ primes through $Y$. Keep all directions satisfying this, retaining at least half by symmetry. The bounded case requires no orientation.

Use the weights $W(x,y)$ and the additional excess cutoffs LD (4), putting weight zero on rejected arms. By LD (2)–(4) we have total weight at least
$$
                         \gg_\delta\alpha\Omega n^2 .                    \tag{7}
$$
The cost of coincidences is at most $n$. There is also the upper bound $O_\delta(\Omega n^2)$ by summing over every pair of classes. Both estimates use $n\asymp_\delta m M^2$.

## 3. Bounded grouping at a pin and length

We need a bounded number of groups per pin and positive length with the following property. Write $d_{yh}=v_h(y-x)=l_{yh}+f_{yh}$ as in LD. For two arms in a group require
$$
                     f_{yh}=f_{zh}\quad\text{for all }p>Y,\ h=1,2.         \tag{8}
$$
For $Y<p\le B$ this is automatic by LD §1. For $p>B$ meeting a step support of at least one piece, (8) holds by LD (4) if both arms meet a support there. If just one does, the pin step has orders zero on both sides. The arm meeting the support has both displacement orders nonpositive, the other has both nonnegative. Equality of their sums forces all four orders zero. When no support occurs and $B<p\le X$, the ordinary test gives first order zero on both arms and their common length fixes the second order.

Call a displacement low up to height $M^C$ with a sufficiently large fixed $C=C(A)$, and high otherwise. Group these separately. For low arms the order sums over $p>X$ come from a squared length of polynomial height. Thus there are boundedly many primes $p>X$ with positive sum, and the sum of these positive integers is bounded. At those primes record the two excesses, both zero on arms meeting a step support and nonnegative with the known sum on the other arms. This is a bounded number of records. An arm off the supports at a prime of nonpositive sum can only have zero excesses. This proves (8) in the low case. All displacements are low in the polynomial-shift case.

### High arms

Here $m\le M^{2-\epsilon}$. Apply the rational deletion of SI §3 at each pin with **original** target pieces, using the height reduction of Gaussian steps (3). It uses just polynomially bounded step heights, even for nonintegral steps, and costs $O_{\epsilon,\delta,A}(n M^{-\epsilon/2})$ deletions per pin. In the two determinant parts of a length group all rotations have polynomial height with exponent independent of $C$. As in SI §3 each ordered triple of original pieces permits at most one such rotation across all pins and groups on high arms. Two would bound the shift difference and then the displacement by subtracting the two equations
$$
      a_z-a_x-u(a_y-a_x)=(1-u)g_x s+u g_y t-g_z w
$$
where subscripts on piece data denote the assigned pieces, and $s,t,w$ are indices. Take $C$ above the resulting exponent.

Set $Z=M^{2-\epsilon/2}$. Delete first arms of high comparisons with an order change at any $p>Z$ off the three supports. Fix one such prime from the unique rotation per piece triple if such a change is present. The expanding side requires positive order on the first input displacement as the output displacement is integral there. Fixing the pin, the target index is in one coset of a Gaussian prime of norm $p$. The cost by spacing and output uniqueness is $O(m^3(M^2+M^4/Z))=O_\delta(n^2 M^{-\epsilon/2})$ as in SI. Both global costs are negligible for (7).

For $X<p\le Z$ at primes off both arm supports, bound the number of positive orders on each remaining high arm by a fixed constant. Here are the details to allow even the sparse selection in (6). In a given selected pair of classes the weighted cost of a positive order on a specified side is
$$
                        O(\Omega\pi_x\pi_y M^4/p).
$$
Split each original box into residues modulo the relevant Gaussian prime of norm $p$. There are $p$ matching pairs of residues by the unit steps. Apply LD §2 for the two small-prime classes on enclosing translated boxes in the new coordinates, of side comparable to $M/\sqrt p\ge M^{\epsilon/4}$. The multiplier is a unit at every test and class prime. This proves the estimate. Sum over $p$ using $\sum_{X<p\le Z}1/p=O_\theta(1)$. By Markov and LD (2)–(4) this costs an arbitrarily small fixed fraction of the lower estimate **on each selected pair**, allowing again for diagonal subtraction. Orders at least two here can be discarded even without the weights or classes. On a pair of original pieces their cost is $O(M^4(1/X+Z/M^2))$ by spacing $p$ on fixing one input and summing over $p$, negligible globally.

Now record the excesses in $(X,Z]$ as for low arms. For fixed squared length the primes of positive order sum in this interval are bounded in number, by using any remaining arm and (3) for its support primes, and the preceding cutoff elsewhere. The excesses are thus specified with boundedly many possibilities. Above $Z$ off the supports the high comparison deletion suffices. This proves (8), still retaining the lower bound in (7).

## 4. Widths for two orders of input

We extend the interval widths in SI §4 as follows.

Fix a group at $x$ and suppress the prime. Write $c_p=d_{y1}+d_{y2}$ for the order of the squared length, independent of $y$. Set
$$
       a'_p=\sum_h(e_{xh}-e_{yh})_+,\qquad
       a_p=
       \begin{cases}
       e_{x1}+e_{x2}+2F-c_p & p\le Y,\\
       0 & p\in L_x,\\
       a'_p & \text{otherwise}.
       \end{cases}                                                       \tag{9}
$$
Here $F\ge1$ is from LD (4). The first displacement orders $d_{y1}$ in the group lie in an interval of width $a_p$ independent of $y$.

* For $p\le Y$, use $d_{yh}\le e_{xh}+F$ on both sides. We have $0\le a_p-a'_p\le 2F$.
* For $p>Y$, (8) fixes both excesses and hence $l_{y1}+l_{y2}$. The first minimum lies between $l_{y1}+l_{y2}-e_{x2}$ and $e_{x1}$, an interval of width $a'_p$. When $p\in L_x$, every target has the reference pair by (5), so a singleton suffices.

For distinct targets $y,z$ in the group take $u=(z-x)/(y-x)$ and put
$$
 r_p=|v_1(u)|=|v_2(u)|=|d_{z1}-d_{y1}|,\qquad
 b_p=\begin{cases}
       \min_h|e_{yh}-e_{zh}| & (e_{y1}-e_{z1})(e_{y2}-e_{z2})<0,\\
       0 & \text{otherwise}.
      \end{cases}
$$
Then $r_p\le a_p$. Also $r_p\le b_p$ for $p>Y$, since taking minima with $e_{xh}$ preserves weak order and contracts gaps, and the two changes of displacement orders are opposite. This proves the hypothesis LD (5). For $p\le Y$ the same reasoning gives $r_p\le b_p+F$, since when $r_p>F$ both minima change in the same directions as the displacement orders by at least $r_p-F$.

At rare primes there are important restrictions on these widths.

* If $a_p>0$, then $x$ has the reference pair and $y,z$ must both differ from it, since both sums of minima are strictly below $e_{x1}+e_{x2}$. Thus $p\in L_y\cap L_z$.
* If $b_p>0$, then $p\in L_y\cup L_z$ and also $p\in L_x\cup L_y$. Indeed if $x,y$ both have the reference pair, the sum of minima equals $e_{x1}+e_{x2}$, so $e_{zh}\ge e_{xh}=e_{yh}$ on both sides.

Use weights $\gamma_p=1/2$ for $p\le H$ and $\gamma_p=100$ above $H$, taking $H>32e^{100}$. Write
$$
         T=\sum_p\gamma_p a_p,\qquad D_*=\sum_p\gamma_p b_p,\qquad
         R=\sum_p\gamma_p r_p .
$$
Let $T'$ be $T$ with $a_p$ replaced by $a'_p$ only at $p\le Y$. Thus $T$ is constant on the group, $T'$ is known from the classes of $x,y$, and $D_*$ from those of $y,z$. We have
$$
       T'\le T\le T'+O_F(Y),\qquad T'\ge50(V^{10}-Y)
                           \quad\text{in the large case for the last bound}. \tag{10}
$$
Indeed (6) uses only common primes.

In the count we need only comparisons satisfying
$$
                                R\le 2T/3 .                               \tag{11}
$$
Every three distinct targets give at least one such pair since the sum of the three pairwise gaps of first orders is twice their range at each prime.

Given either pair of input classes, list the rotations by taking on side one all signed integers of absolute value through the corresponding upper bound for $r_p$, using $a'_p+2F$ in place of $a_p$ at $p\le Y$ for inputs $x,y$. These lists require no knowledge of the output piece, length or group. By unique factorization a norm-one Gaussian rational is specified up to four units by these orders. The two list sizes are bounded respectively by
$$
                  \exp(T'/50+O_{H,F}(Y)),\qquad
                  \exp(D_*/50+O_{H,F}(Y)).                               \tag{12}
$$
Use $1+2j\le e^{2j}$ above $H$ and $(1+2j)e^{-j/100}\ll1$ below. Both lists are also $M^{o(1)}$ uniformly. Indeed the absolute order bounds multiplied by $\log p$ sum to $O_{A,F}(\log M)$ by (3) and $\sum_{p\le Y}\log p=O(Y)$. Apply the divisor bound to the integer using twice those exponents. Likewise every rotation on the lists has polynomial height, by forming the products of Gaussian prime powers divided by their conjugates.

## 5. Digit prescriptions

We now use (11). For a given ordered pair of input classes and candidate $u\ne1$, each comparison requires a prescription in the sense of LD §2. **Only the depths on each side will need to be enumerated**, since the congruence at any depth used below is determined by the inputs' classes and $u$.

### When $D_*\ge2T$, use $x,y$

Here $z=(1-u)x+uy$. At each $b_p>r_p$ take the side on which $e_{zh}>e_{yh}$. The order of the output is at least $e_{yh}+b_p$. In the given linear expression the order of the coefficient of the free $y$ variable is $e_{yh}+v_h(u)\le e_{yh}+r_p$. At $p\le B$ this variable is the normalized unit, and above $B$ it is the projected index.

Divide by the power of $p$ given by the smaller of the two coefficient orders. The constant term must then be integral for a possible comparison. Reduction to depth $b_p-r_p$ gives a primitive condition. Writing $j_{ph}$ for these depths with zeros elsewhere, we have
$$
                \sum_{p,h}\gamma_p j_{ph}\ge D_*-R\ge T'.                 \tag{13}
$$
All positive depths are at primes in $\mathcal P_0\cup L_x\cup L_y$ by §4.

### When $D_*<2T$, use $y,z$

Here $(1-u)x=z-uy$. At $a_p>r_p$ take depths
$$
      j_{ph}=(e_{xh}-\max(e_{yh},e_{zh}))_+
             =e_{xh}-\max(l_{yh},l_{zh})
$$
and elsewhere take zero. At $p>Y$ with $a_p>r_p$ the sum of the two depths equals $a_p-r_p$, by (8) and the opposite changes of the two minima. At $p\le Y$ the sum is at least $a_p-2F-r_p$ since $\sum_h\max(d_{yh},d_{zh})=c_p+r_p$. These bounds hold as lower bounds also where the depths were set to zero.

Put $s=v_h(u)$. The order of $z-uy$ is at least $e_{xh}+\min(0,s)$, while the smaller of its two coefficient orders is $\min(e_{zh},e_{yh}+s)$. The difference is at least $j_{ph}$ whenever this is positive. Dividing by the corresponding power for the smaller coefficient as before gives the desired primitive condition, with no need to know $e_{xh}$ once the depth is given.

All positive depths are now at primes in $\mathcal P_0\cup L_y\cup L_z$. We have
$$
 \sum_{p,h}\gamma_p j_{ph}
    \ \ge\ T-R-O_F(Y)\ \ge\ T/3-O_F(Y)
    \ \ge\ D_*/12+5\mathbf1_{\rm large} V^{10}-C_F Y                      \tag{14}
$$
for suitable $C_F$, splitting $T/3$ in half and using (10).

## 6. Summing all depths

In each order of input call the two classes $i,j$, the permitted set of primes $\mathcal P=\mathcal P_0\cup L_i\cup L_j$, and the last bound in (13) or (14) respectively $L_*$. We can restrict to input classes satisfying the individual harmonic bound in (5). In either case
$$
             \sum_{p\in\mathcal P}1/p\ll_A 1+V+\log\log(3Y).                \tag{15}
$$
This controls also the extra product in LD (6) by §4 for the inputs $y,z$.

For $N=\prod_{p,h}p^{j_{ph}}\le M^\kappa$ apply LD (3) or (6), using $W(x,y)W(x,z)\le W(x,y)$ in the former case. At fixed rotation each input pair has at most one output. After factoring out
$$
         \Omega\pi_i\pi_j M^4
                  \exp(O_{A,H}(1+V+\log\log(3Y)))
$$
the sum over all possible depths is at most
$$
           e^{-L_*}\prod_{p\in\mathcal P}
              (1-8^{\mathbf1_{p>H}}e^{\gamma_p}/p)^{-2}
           \le \exp(-L_*+O_{A,H}(1+V+\log\log(3Y))).                       \tag{16}
$$
Indeed insert the upper factor $\exp(\sum\gamma_p j_{ph}-L_*)$ before summing unrestricted geometric series. Every ratio is bounded away from one by the choice of $H$ and the smallest split prime being five.

Sum over the corresponding list (12). In the bounded case $Y=H$, $V\le V_0$, so in both orders the resulting bound is $O(\Omega\pi_i\pi_j M^4)$. In the large case the negative contribution remaining in the exponent from (10), (13) or (14) is at least a fixed multiple of $V^{10}$ in magnitude, sufficient for all losses of size $O_{A,H,F}(1+V+V^2)$. Here and below the final constants may depend on the fixed choices made in terms of $\epsilon,\delta,A$.

### Deeper prescriptions

For $N>M^\kappa$ it is essential to truncate **before** counting possibilities. If a positive depth occurs at a prime $p\ge M^{\kappa/2}$, keep just its first digit. There are $O_A(B^8)$ primes to try, by (3) and §2. Each side costs a fraction $O(M^{2\kappa-2}+M^{-\kappa/2})$ in the two classes by the large prime spacing estimate in LD §2, even without the weights.

Otherwise add one digit at a time up to the first product $N'$ at least $M^{\kappa/2}$. It is at most $M^\kappa$. The truncated prescriptions still have uniquely determined congruences for each input class pair, rotation and depth pattern. Apply LD again and now insert $(N')^{1/16}M^{-\kappa/32}$ in place of the exponential factor. Ignoring the original lower bound on weighted depths, the resulting product apart from $M^{-\kappa/32}$ is
$$
             \prod_{p\in\mathcal P}
                  (1-8^{\mathbf1_{p>H}}p^{-15/16})^{-2}=M^{o(1)} .
$$
Indeed the sum of $p^{-15/16}$ through $B^8$ is $O(\sqrt B)$ even over integers, and there are $O_A(B^4)$ larger primes to consider. The losses from (15) and the rotation lists are $M^{o(1)}$. Both truncations thus give $o(\Omega\pi_i\pi_j M^4)$.

### Finishing the count

Sum over the input classes using $\sum_i\pi_i\le m$. Thus the total product weight of comparisons in the groups satisfying (11) is $O(\Omega n^2)$. Within each group retain the targets independently with their arm weights as probabilities. Among any $k\ge3$ retained targets the number of unordered pairs satisfying (11) is at least $\binom k3/(k-2)$, by counting triples. Hence $k^2$ is bounded by six times the pair count plus $2k$, also for $k<3$. Taking expectations and using §2 for the first moment proves that the sum of squares of group masses is $O(\Omega n^2)$. By Cauchy, (7) after deletions and the bounded number of groups at a pin and length,
$$
         \sum_x D_x(P)\gg \alpha^2\Omega n^2
                      \gg n^2/\sqrt{\log(2n)} .
$$
Indeed $\alpha^2\sqrt{\log Y}\gg1$ in either case, and $n\ge\delta M^2$.

## 7. Scope and checks

The alignment condition (1) after translation is equivalent to requiring
$$
                v_h(a_i-a_j)\ge\min(v_h(g_i),v_h(g_j))
$$
for every pair and both sides at every split prime. Necessity follows by subtraction. For sufficiency, at each side use the shift with highest step order as local center. The conditions agree to all required depths by the displayed inequalities. Clear a common integer denominator of the data and choose an integral center for the scaled conditions by Chinese remaindering, imposing only positive depths, then scale back. In the arbitrary-$m$ version of §1 the shift height bound must still hold in the chosen coordinates. The Chinese remainder construction alone gives no such uniform bound.

Run the [finite checks](check_modal_orders.py) against [the saved output](modal-orders-results.txt). The proof still requires alignment. For general translates, a target site can have order below its step and the primitive conditions in §5 can lose digits. Neither arbitrary similar squares nor the unrestricted pinned-distance problem is resolved here.
