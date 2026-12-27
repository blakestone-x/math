# Sparse rectangles with only occasional successful predictions

27 December 2026 · Proposed strengthening and inverse consequence for review

We use [leading digits](leading-digits.md) (LD), [the norm digit extension](norm-digit.md) and their inputs [SP](../pin-fibers/sparse-pins.md), [SA](../pin-fibers/sparse-structure.md), [SI](../pin-fibers/sparse-iteration.md) and [SM](../pin-scales/sparse-middle.md). The argument needs their local arithmetic, sieve and rotation estimates. It does not use the one-step box alternative or the Price and Zou global claims.

The inverse conclusion in §5 has **no prediction hypothesis**. In a sparse rectangle with too few pinned distances, almost every split prime in the stated range has only one possible chain of large residue classes, on **each** side. This also controls the probability of exceptional arms over the entire depth of an individual tree.

## 1. Prediction at a vanishing rate

Use the planar rectangle, normalization and notation of LD §1, with $n$ points $P$, $N$ sites, $L=\log(2n)$, $T=\log(N/n)$ and $\mathcal D=\sum_x D_x(P)$. Assume $n,T$ sufficiently large, $T\le c\sqrt{\log N}$. As there, the nontrivial case has imaginary quadratic generator ratio. At a split rational prime $p$, take one side and write $b_p(d)$ for its leading digit, $t_p(d)$ for the sum of both orders and $\omega_p(d)$ for the normalized unit of the squared length in [norm digits §1](norm-digit.md).

Fix $A\ge1$, $0<\epsilon<1/4$. For sufficiently small $\beta>0$ and then $\kappa>0$ and $c>0$, take
$$
            T^{1-\kappa}\le Z\le T,\qquad T^{-\kappa}\le\eta\le1,
         \qquad \mathcal P\subseteq [\sqrt T,T^A],\qquad
              M=\sum_{p\in\mathcal P}\log p\ge Z,
$$
where $\mathcal P$ consists of split primes. For each $p\in\mathcal P$ fix $R_p\subset\mathbb F_p^*$ of cardinality $\le T^\beta$ and arbitrary nonzero multipliers $\lambda_{p,x,t,\omega}$. With $d=y-x$ write
$$
 G_p(x,y)=1_{\{b_p(d)\in\lambda_{p,x,t_p(d),\omega_p(d)}R_p\}},
 \qquad w(x,y)=\frac1M\sum_{p\in\mathcal P}(\log p)G_p(x,y)
$$
and put both quantities zero on the diagonal. Suppose
$$
                  \frac1{n^2}\sum_{x,y\in P}w(x,y)\ge\eta.            \tag{1}
$$
Then the proposed bound is
$$
                 \boxed{\displaystyle
             \mathcal D\gg_{A,\epsilon} n^2\,\eta^{9/2}T^{-\epsilon}
                                           \sqrt{Z/L}.}             \tag{2}
$$
In the common rational list case of LD (3), with numerator and denominator sizes at most $\exp(T^\beta)$, the $T^{-\epsilon}$ can be omitted, fixing $\epsilon=1/8$ in the parameters.

In particular the required success probability can go to zero as a small power of $T$. The proof uses a graph of comparisons whose success sets intersect. Two arbitrarily chosen arms of the same length can have disjoint success sets.

## 2. Retaining the successful arms

Apply the linear cases of SP §1 first. Put
$$
                          B=b\,\eta^3 Z
$$
with a sufficiently small fixed constant $b>0$. We specify the choices in §§3–4. Take $4\kappa<\min(c_1,\alpha/16)$ where $c_1$ is from SM (1) and $\alpha$ is the small sieve exponent below. Thus $B\ge T^{1-\alpha/16}$ eventually. If $\log\Delta\ge B$, SM (1) gives $\mathcal D\gg n^2\sqrt{B/L}$, sufficient. Otherwise use the sieve of SM §§2–5 as in LD. With its products $\Omega,\Omega_h$ and passing indicator $W$ we have
$$
                  \Omega\gg\sqrt{B/L},\qquad
               \Omega_h/\Omega\ll T,\qquad \mathbb E W\le2\Omega.    \tag{3}
$$
Expectations are uniform on $P^2$. The primes in $\mathcal P$ are untested. Write $Y_0=e^{100T}$, $H_p=\lceil100T/\log p\rceil$. Hitting either cap at any split $p\le Y_0$ costs $O(e^{-49T})$ on ordinary pairs by summing the uniform congruence densities with the rectangle cost $e^T$. It costs $O(\Omega_h e^{-49T})$ among passing pairs by SM §5. Discard also the diagonal.

We need the lower transfer
$$
                         \mathbb E Ww\ge0.8\eta\Omega.             \tag{4}
$$
Use the capped partition of LD §2 and norm digits §1, now for **success**. At fixed $p,j,j',\omega,\lambda$ with $j,j'<H_p$ the event has the form $1_X(x)G(y-x)$ with $0\le G\le1$ on the single untested modulus $p^{H_p}$. The lower polynomial in SM §4 is $U_mU_h-E_mU_h-U_mE_h$. For each of its three products, the middle moment and high Gram calculation of LD (5) apply to the nonnegative factors with this marker. The same comparison applies to the error polynomials, which have the same support bounds as their upper counterparts. With small fixed polynomial tolerance this gives
$$
         \mathbb E W1_XG\ge0.9\Omega\,\mathbb E 1_XG
                                         -O_D(\Omega_h T^{-D}).
$$
Here any fixed $D$ is permitted since $B/\log T\to\infty$, and the high Gram error is exponentially small. There are $O(T^{3A+2})$ terms before weighting. Take $D>3A+10$ and sum, using (1) and the cap costs. This proves (4), including after the cap deletions, for large $T$.

Keep passing arms with $w\ge\eta/10$. By (3)–(4) these have mass at least $0.6\eta\Omega$ before further deletions. Crucially a fixed positive loss in units of $\Omega$ could exhaust this reserve.

## 3. Height reduction at this density

Use the first version of SM §5 with $P_0=\sqrt T$ and light primes defined there. On untested light primes $P_0<p\le e^B$, SM (13) and the transferred score bound SM (5) let us impose
$$
               \sum (\log p)\, j_p(d) \le C B/\eta
$$
at cost at most $0.05\eta\Omega$ by Markov with a sufficiently large absolute $C$. Here we need the order on only one fixed side per prime, since the sum is determined by length. The mean bound is $O(\Omega B)$ with absolute constant for the allowed $B$. The remaining contributions require a stronger tail bound.

Impose on each of the following two lists a bound $10T$ on the sum of those one-sided orders times $\log p$.

* All split $p\le P_0$.
* Heavy split $P_0<p\le Y_0$.

A violation yields a subvector of nonnegative orders with weight in $(10T,110T]$ by adding one unit at a time. On the first list there are $\exp(O(\sqrt T\log T))$ candidates. On the second the number is at most
$$
           \exp(220\alpha T+o(T))
$$
by the Euler count of SM (14) and $\sum_{\rm heavy}p^{-2\alpha}\ll TP_0^{-\alpha}$. For each candidate the required lower bounds on orders give a periodic condition of density $\le e^{-10T}$ and modulus at most $e^{110T}$, by the one-side surjections at distinct primes. Its ordinary probability is $O(e^T e^{-10T})$ by fixing one endpoint. The high Gram estimate in SM §4 gives the corresponding upper bound times $2\Omega_h$ plus $O(\Omega_h e^{-10T} e^T/Y_0)$. Thus the total loss is $o(\eta\Omega)$ if $220\alpha<1$.

Group the retained arms by pin, radius and orders above $N^\theta$ as in SM. The number of groups per pin and radius is absolutely bounded. If groups of size below five cost at least $0.1\eta\Omega n^2$ arms, we already have $\mathcal D\gg\eta\Omega n^2$, stronger than required. Otherwise discard them and freeze the others as comparison partners.

For each group ratio $u$ write $H(u)$ for the log norm of its denominator ideal. This is the sum of absolute changes in the fixed one-sided orders times $\log p$. The initial bound is $H(u)\le 50T$, using $CB/\eta\le T$ by taking $b$ small. The list through height $h$ across all groups has size
$$
                           \le \exp(C'B/\eta+2\alpha h).             \tag{5}
$$
Indeed the small-prime list costs $O(\sqrt T\log T)$ in log size by the caps, the light orders can be recorded by an integer of size at most $e^{CB/\eta}$ per arm, and heavy changes cost $2\alpha h+o(B)$ by SM (14).

Apply the height reduction of LD §3 using (5). In detail, start at $h_0=50T$, set $s_i=C' B/\eta+2\alpha h_i$, $h_{i+1}=C_1s_i$ with the absolute height constant $C_1$ in LD, and take $\alpha$ small enough that $100\alpha\le1/8$ and $2\alpha C_1\le1/2$. For small $b$, $s_i\le T/2$. At step $i$ discard base arms admitting two distinct nonreal comparisons of heights at most $h_i$ with fewer than $n^2e^{-4s_i}$ simultaneous occurrences. The loss per step is
$$
             O\big(\Omega_h n^2 e^{2s_i}
                             (e^{-4s_i}+e^{-17T/4})\big)
$$
by SA (7). Since $s_i\gg B/\eta$, the sum over $O(\log T)$ steps is $o(\eta\Omega n^2)$. As each comparison can be paired with a second nonreal one in the frozen group, SI (4) gives the bound $h_{i+1}$ for every nonreal comparison of a surviving arm. After these steps the heights are at most $3C_1 C' B/\eta$. Choose $b$ sufficiently small in advance that this is at most
$$
                  H_*=\frac{\eta^2 Z}{100000(A+1)} .
$$
All the upper list and score constants used to choose $b$ are independent of it.

## 4. Overlap of the success sets

Two retained arms of a group are adjacent if their ratio is nonreal and the log weight of primes of joint success is at least $\eta^2 M/200$. We can use this relation throughout each frozen group. For any such ratio of height $\le h\le H_*$, omitting primes where it is a nonunit costs at most $h$ in log weight. On the remaining joint successes its chosen residue lies in $R_p/R_p$, since pin, $t_p$ and $\omega_p$ are common.

For $\log T\le h\le H_*$ sample $k=\lceil 6h/\log T\rceil$ primes without replacement as in LD §4, with probabilities proportional to $\log p$ among those remaining. Earlier samples cost at most $7Ah<\eta^2 M/10000$. At every draw the probability of an allowed residue for a fixed such ratio is at least $\eta^2/300$. For a fixed sample the residue strings identify the ratios, by the norm comparison $4e^{2h}<\prod p$ of LD §4. Thus the common list of these ratios through height $h$ has size at most
$$
                  (300\eta^{-2}T^{2\beta})^k
                                   \le \exp(35\beta h)              \tag{6}
$$
for large $T$ and $\kappa\le\beta/10$.

Choose $D_0>10C_1$ and $\beta$ so small that $140\beta<1/C_1$, $35D_0\beta<\epsilon$ and $\beta<1/20$. Starting at $h=D_0\log T$ and doubling until $H_*$, discard base arms having two distinct adjacent comparisons in the frozen group with maximum height in $(h,\min(2h,H_*)]$. By (6), SI (4) and SA (7) exactly as in LD §5, the loss in a range is at most
$$
              O\big(\Omega_h n^2 e^{140\beta h}
                       (e^{-2h/C_1}+e^{-17T/4})\big).
$$
The sum is $o(\eta\Omega n^2)$ by (3). Whenever a surviving arm has at least two adjacent comparisons, every such comparison has height at most $D_0\log T$ by pairing with another. Hence the graph induced on the surviving arms of each group has maximum degree at most $T^\epsilon$ by (6). In the common rational list case, the argument of LD §5 excludes even one adjacent nonreal comparison of this small height, since $O(T^{3\beta})=o(\eta^2Z)$. The maximum degree on the surviving arms is then at most one.

For completeness, in each group the independence number is $O(\eta^{-2})$. From any independent set of $r$ arms take one of each pair of opposite displacements, leaving $s\ge r/2$. No two have a real ratio. In the probability measure assigning weight $(\log p)/M$ to $p$, each success event has mass $\ge\eta/10$ and every intersection of two distinct events has mass below $\eta^2/200$. Let $F$ count successes among the $s$ arms on a random prime. Then
$$
       s^2\eta^2/100 \le (\mathbb E F)^2\le\mathbb E F^2
                                 \le s+s(s-1)\eta^2/200 .
$$
Thus $r\le400/\eta^2$. Greedy coloring with one more than the maximum degree now bounds the surviving group size by $O(\eta^{-2}T^\epsilon)$, or $O(\eta^{-2})$ in the rational case. The number of surviving arms is $\gg\eta\Omega n^2$, yielding
$$
       \mathcal D\gg n^2 \eta^3 T^{-\epsilon}\Omega
                  \gg n^2 \eta^{9/2} T^{-\epsilon}\sqrt{Z/L}
$$
and the stated rational variant.

## 5. A necessary condition on the residue trees

Fix $A\ge1$ and $\epsilon=1/8$ in the theorem and, if necessary, decrease $\kappa$ so $6\kappa<1/8$. In the same sparse range suppose
$$
                        \mathcal D\le n^2 T^{1/2-6\kappa}/\sqrt L .        \tag{7}
$$
Use the normalization of SP §1, after the elementary linear cases. At a split prime a side determines a rooted tree. A node at level $j$ is a residue modulo the $j$th power on this side, with children at level $j+1$. Its mass is the fraction of $P$ there. The root has mass one. Put $\tau=T^{-\kappa/2}$.

**Conclusion.** Outside a set of split primes in $[\sqrt T,T^A]$ of total log weight less than $T^{1-\kappa}$, on **both** sides every node has at most one child of mass at least $\tau$. In particular the total number of exceptional primes is $O(T^{1-\kappa}/\log T)$.

Indeed, at every exceptional prime choose a side and two distinct children of a common node, each of mass $\ge\tau$. For arms from the first child to the second the leading digit is fixed and nonzero, since subtraction cancels their common prefix. Use the common rational list $\{1\}$ and take the fixed digit as multiplier at this prime. Such arms have probability at least $\tau^2=T^{-\kappa}$ at each prime. If the exceptional weight reached $Z=T^{1-\kappa}$, the rational version of (2) with $\eta=T^{-\kappa}$ would give $\mathcal D\gg n^2 T^{1/2-5\kappa}/\sqrt L$, contradicting (7) for large $T$.

On a nonexceptional side the nodes of mass at least $\tau$ form a single path from the root. It is finite because distinct field points have distinct images in the local field, and $1/n<\tau$. Let $a_p(x)$ be the deepest level where $x$ is on this path. Then, except on a set of ordered pairs of probability at most $\tau$, the chosen order satisfies
$$
                       j_p(y-x)=\min(a_p(x),a_p(y)).                 \tag{8}
$$
In fact the children off the path at all its levels partition $P$ into pieces of individual mass below $\tau$. The probability of two points in a common piece is at most $\tau$ by summing squared masses. On distinct pieces their first differing digit gives (8). The same holds on the other side, so both formulas hold together with error at most $2\tau$ at this prime. This is a per-prime statement. The errors need not be simultaneously small across all primes. Large first-order collision probabilities are still possible when one child holds a large fraction of the points. This leaves an obstruction to removing the local conditions entirely.

[Finite checks](check_overlap.py) · [Output](overlap-results.txt)

