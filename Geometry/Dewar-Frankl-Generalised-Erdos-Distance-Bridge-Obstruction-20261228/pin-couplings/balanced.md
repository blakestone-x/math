# A change of weights for unequal conditional fibers

**Proof candidate · 27 December 2026.** This extends [equal branching](global-mask.md), abbreviated EB. We use the same classical inputs and no Price or Zou results. We allow nonuniform conditional probabilities that would cost an unbounded product if we replaced each one by a uniform law separately.

## 1. A one-chain condition

Keep $m,Q,S,P,n,\epsilon,\delta$ as in EB §1. Draw a uniform label from $S$. Reveal first the nonsplit prime-power coordinates jointly, then the split prime powers $p^k\Vert Q$ in decreasing order of $p$. Each reveal is a level. A feasible history determines a probability law on the next coordinate, with weights proportional to the number of completions. Assume the following two conditions.

1. At each level the ratio between **any two positive conditional probabilities**, even at different histories of that level, is at most a fixed $D\ge1$. The actual support sizes and probabilities can vary from level to level and history to history.
2. At every sufficiently large split prime use one of the following alternatives, with $\beta=1/12$.
   * For exponent one, if some conditional support is a singleton, the unconditional two-dimensional marginal has support size $\le p^\beta$ or largest mass $\le p^{-\beta}$. With no singleton there is no marginal requirement.
   * For any exponent $k$, fix a first split side. There is a cutoff $0\le l\le k$ such that the unconditional projected support modulo $p^l$ has size $\le p^\beta$. If $l<k$, every projected atom modulo $p^{l+1}$ has mass $\le p^{-\beta}$.

The second alternative follows in particular from uniform projected prefixes at all levels by taking the deepest small support. A fixed threshold for the marginal conditions is allowed.

Then we propose
$$
                 \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)}                    \tag{1}
$$
with constants depending only on the fixed parameters and threshold. The same conclusion holds on every fixed positive fraction. No condition on the additive energy or the number of levels is imposed. For the roles of the grid and density hypotheses see EB §§1–3.

## 2. Ordinary weights

Fix $a=1/8$, $\tau=a/2$. Use the tests of EB §2 with these changes. A law $f$ is near if within $\ell^1$ distance $p^{-a}$ of the uniform law on an additive coset $H_f$. Make deterministic choices. In place of membership in the coset require membership in the core
$$
                  C_f=\{x\in H_f: \big| |H_f| f(x)-1\big|\le p^{-\tau}\}.
$$
The missing uniform fraction and the actual mass outside this core are $O(p^{-\tau})$. The number of positive atoms outside the core is $O_D(p^{-\tau}|H_f|)$ by condition 1. Any two near laws at the same prime have cosets of equal size, since their sizes are comparable up to a factor depending on $D$ and are powers of $p$. Take the minimum test prime large enough. In exponent one with the first alternative choose the active side for a near nonsingleton pin exactly as in EB. A near law with singleton coset has singleton support by condition 1. All other definitions of compatible depth, mismatch, test weight and free digit are unchanged.

For the nonconstant tests the forbidden row and column masses are at most $(1+p^{-\tau})/p$ by the core definition. The forbidden probability is $1/p+O(p^{-1-\tau})$, by uniform counting on full cosets then removing missing core points at uniform row and column cost $1/p$ and adjusting densities. Thus EB (2) holds with $\tau$ in place of its exponent, using conditional norms in the actual laws. The martingale argument uses independence of the two paths and orthogonality of successive conditional differences. Neither requires conditional uniformity. Free digits are still uniform on the lifts. The passing mass and large denominator argument of EB §§3–4 therefore apply.

For a comparison with rotation $u$ and denominator norm $q$ write $f,g,h$ for the three next laws given the histories of $x,y,z$ respectively, with $z=(1-u)x+uy$. Use ordinary local weights $f(x)g(y)$ restricted to allowed outputs and multiply by the tests as in EB §4. An unchanged tested prime has conditional upper bound
$(1-1/p)(1+O(p^{-1-\tau}))$
using only the first arm. At a changed prime $p^r\Vert q$ in $Q$, the substitution of EB §4 gives an upper bound $D p^{-r}$, since $f(x)/h(z)\le D$ on successful inputs. Outside $Q$ integrality costs $p^{-r}$. Thus in units of $\Omega n^2$ the analogue of EB (3) is
$$
                   b_D(q)=\frac{D^{\omega(q)}}q
                             \prod_{p\mid q}(1-1/p)^{-1}.                     \tag{2}
$$
Here $\omega(q)$ counts distinct prime factors. All bounds allow constants depending on $D$.

At the largest changed prime, the classification of EB §5 applies. To verify the exceptional mass bound there, the transformed inputs $y,z$ have product law $g h$ with density cost at most $D$ before the Jacobian. Outside either core the loss factor is $O_D(p^{-\tau})$. Inside, use uniform cosets up to bounded factors. The recovered $x$ is uniform on a coset of size at least $|H_f|$ by the projection and kernel argument of EB §5 when the three depths match. The positive atoms of $f$ outside its core therefore incur the same loss factor. At all other successful core events the orders are as in EB. For exponent one with singleton pin coset, label functions on the near singleton histories can be left undefined elsewhere. Their atom masses are bounded by the unconditional marginal masses. Likewise in the second alternative the projected labels on compatible histories have actual probability at least $1-O(p^{-\tau})$ of the prescribed prefix. This gives exactly the label event bounds in EB §5. Its initial interval estimate applies with (2) because before the largest changed prime we still use ordinary weights.

We get either a factor $O_D(p^{-c})$ for fixed $c>0$, a type II mark with the same lists and loss on a missed list, or a type I mark (mismatch). For a missed list the ordinary bound uses only the probability of a core exception on the input pair. The remaining difficulty is that a large output support can absorb sums at a mismatched prime. The next argument is needed only for the case of many earlier type I marks in the same dyadic interval.

## 3. Symmetric weights and stability

On a successful triple of labels replace the ordinary local weights at **all levels**, including the first joint level, by
$$
                          (f(x)g(y)h(z))^{2/3}.                               \tag{3}
$$
Keep output feasibility through this entire replacement. The product is exactly unchanged. Each of the three path probabilities is $1/|S|$. Leave all extra uniform lift digits and test factors as before. Locally the price of the change is at most $D^{2/3}$ since the ratio is $(h(z)^2/(f(x)g(y)))^{1/3}$. We will pay it only at changed primes, at singular primes and at the single joint level.

At an unchanged split level with $u,1-u$ both units, set $A=1-u$, $B=u$ in the local ring. The sum of (3) over $x,y$ is $\le1$ by the arithmetic-geometric mean inequality on
$$
                       f(x)g(y),\quad f(x)h(z),\quad g(y)h(z).
$$
Sum over the full local ring with each law zero off its support. Each pair law sums to one since any pair determines the third. If the sum is $1-\eta$, these three probability laws on pairs have pairwise $\ell^1$ distances $O(\sqrt\eta)$. Indeed the geometric mean is at most the square of the arithmetic mean of their square roots, so the deficit controls the squared differences of the roots. Apply Cauchy–Schwarz.

**Stability.** The three laws $f,g,h$ are within $O_D(\sqrt\eta)$ in $\ell^1$ of uniform cosets. For sufficiently small $\eta$ the three cosets can be taken to match under $Ax+By=z$.

Here are details. Push $f,g$ forward by $A,B$ to make the formula addition, and use the same letters for the resulting laws. The pairwise bounds give
$$
 \mathbb E_{x\sim f}\|g(\cdot-x)-h\|_1+
 \mathbb E_{y\sim g}\|f(\cdot-y)-h\|_1\ll\sqrt\eta .
$$
Choose one good translate in each. Each support then matches the support of $h$ up to relative symmetric difference $O_D(\sqrt\eta)$ by condition 1. A pair of independent uniform points on the first two supports sums into the third with probability $1-O_D(\sqrt\eta)$, by the same comparison of masses and the bound on the pairs outside the third support. Denote the third support by $H$. Replacing the first two supports by the corresponding translates of $H$ costs the same error. Thus two independent uniform elements of $H$ sum into a translate of $H$ with probability $1-O_D(\sqrt\eta)$. Cauchy–Schwarz gives energy at least $(1-O_D(\sqrt\eta))|H|^3$. The near-equality proof of [CP §2](../pin-scales/crt-pins.md) puts $H$ within relative symmetric difference $O_D(\sqrt\eta)$ of a coset.

Replace the averaging law for $x$ in the first expectation by uniform measure on its approximating coset. On the original support the density ratio is bounded by condition 1, and the missing part costs $O_D(\sqrt\eta)$. The average of the translated $g$ is now within $O_D(\sqrt\eta)$ of $h$ and is a mixture of uniform cosets of that subgroup. The mass on the coset approximating the third support is $1-O_D(\sqrt\eta)$. Hence $h$ is close to uniform on that coset and the good translates give the same conclusion for $f,g$. The two input cosets sum to the output coset since the success probability tends to one. Undo the two unit maps. This proves stability, with a larger constant for $\eta$ bounded away from zero.

In particular at a type I mark one has $\eta\gg_D p^{-2a}$. Otherwise the stability cosets witness nearness for both inputs, and their first projection sizes agree because both multipliers are units on each side. Cosets witnessing nearness are unique for large $p$, since distinct uniform cosets have $\ell^1$ distance at least one. This contradicts mismatch. The test weight on a mismatch is $1-1/p$ for the first arm, so there is a further factor $\exp(-c_D p^{-2a})$ on top of this weight.

## 4. Keeping the sieve factor with symmetric weights

At a nonsingular unchanged tested prime where the test on the first arm averages to a constant $1-1/p$ on free digits, use that constant and the untested bound above. Only the nonconstant internal test needs attention. We claim its total (3) after testing is at most
$$
                          1-1/p+O_D(p^{-1-\tau}).                             \tag{4}
$$
If $\eta\ge1/p$ this follows without testing. Otherwise stability gives matched cosets with $\ell^1$ errors $O_D(p^{-1/2})$. They are the chosen cosets. Write them as $x_0+H_x,y_0+H_y,z_0+H_z$, with $A H_x=B H_y=H_z$ and common size $d$.

On independent uniform coset inputs the two first projections agree to the common depth $t<k$. Agreement through $t+1$ has probability $1/p$ even after fixing **any one** of $x,y,z$. For fixed $x$ or $y$ this is immediate. At fixed $z$ one may vary $x$ uniformly in its coset, since $B H_y=A H_x$. Then $y-x=B^{-1}(z-x)$, so the order test is a single next digit condition on $x$. Equivalently its conditional probability is independent of $z$ and its average is $1/p$.

Thus among the $d^2/p$ pairs with that agreement, a fraction $1-O_D(p^{-\tau})$ have all three points in their cores. Each such pair has weight at least $(1-p^{-\tau})^2/d^2$ in (3) and is forbidden. Subtraction proves (4). It is important here that the weights in (3) are on individual labels. The uniform coset calculation is used only to lower bound how much of that weight is removed.

## 5. Summing the costs

For comparisons with many earlier mismatches, apply (3) across the whole path. In lowest Gaussian terms $u=c/d$, any unchanged singular prime divides the positive integer $|d-c|^2\le4q$ for $u\ne1$. Thus the exceptional local costs beyond (2) are at most $\exp(O_D(1+\log q))$ including all changed primes and the joint level. At all other primes (4) has summable relative errors or we use the untested bound. If there are $J/2$ earlier type I marks in $[R,2R)$, $J=\lceil R^{1/2}\rceil$, and $\log q\le(\log(2R))^2$, all but $O(\log q+1)$ are nonsingular unchanged primes. As in EB §6 multiply local weights by $\exp(c_D(2R)^{-2a})$ at these marks before successive summation, then undo it on the required event. The resulting factor beyond (2) is at most
$$
         \exp\big(O_D((\log(2R))^2)-c'_D R^{1/2-2a}\big).
$$

For clarity, the other sums use **ordinary weights** throughout. The Euler products of EB (4), also with $D^2$ in place of $D$ in (2), remain bounded by $(\log(2R))^{O_D(1)}$. Thus the large-$q$ tail, the power gain at the largest change, the first $J$ marks per path and the many missed type II lists give summable bounds as in EB §6. For the rotations hitting at least $J/4$ lists it would be incorrect to treat $D^{\omega(q)}$ as a fixed power of $\log R$ pointwise. Instead apply Cauchy–Schwarz over the individual rotations in this event:
$$
 \sum_{\rm hits} b_D(q)
 \le \Big(\sum_{\rm hits} b_1(q)\Big)^{1/2}
      \Big(\sum_{\rm hits} b_{D^2}(q)\Big)^{1/2}
 \ll_D (\log(2R))^{O_D(1)} R^{(3\beta-1/2)/2}.
$$
The first factor uses the primitive-vector count of EB §6, and the second the full Euler product including the multiplicity bound $4\cdot2^{\omega(q)}$. This too sums over dyadic $R$. Bounded prime factors alone cost a constant. The group Cauchy–Schwarz argument of EB §7 proves (1).

## 6. Scope

For example pair consecutive split prime levels in the descending order. On each pair use distinct residue labels for the two symbols 0 and 1 on both levels, and allow pairs $00,01,10$. Take independent copies across pairs. The first probabilities are $2/3,1/3$ and the next conditional probabilities are either $1/2,1/2$ or one. Thus $D=2$ works for arbitrarily many pairs. The equal-branching assumption fails at every pair and the density in the product of the single-level projections is $(3/4)^{\#\text{pairs}}$. This example also falls under earlier bounded-block results. The argument above does not require a block decomposition.

For an example involving the whole chain, instead take all binary strings with no consecutive ones. The two labels can be chosen arbitrarily and distinctly at each split prime of a squarefree $Q$. Conditional on an admissible prefix, if the last bit is one the next bit is forced to zero. Otherwise the numbers of completions of the two options are consecutive Fibonacci numbers, with ratio at most two, including the empty suffix. All positive transition probabilities are in $[1/3,1]$. Each marginal support has size at most two. Hence $D=3$ works at any length. No nontrivial Cartesian product over a partition of the prime coordinates equals this mask. Any such partition cuts an adjacent pair, whose projection has three elements despite both single-coordinate projections being full.

[Finite checks](check_balanced.py) · [Results](balanced-results.txt)

## 7. Full single-prime projections and genuine loss under equal branching

The following chain shows why even dense single-prime projections can require nonuniform weights. Take $d$ distinct split primes and $Q$ their product. At each prime color $\lceil p^2/2\rceil$ labels zero and all others one. Use **all** strings whose colors have no adjacent ones. There is no restriction on lifts beyond $Q$.

Every projected alphabet is the full plane over $\mathbb F_p$, including at the internal levels. The two row and column sizes are both $p$, so the local product condition of [ordered summation](../log-patterns.md) is unavailable. There is no singleton transition. At a free step the numbers of suffixes after a one and after a zero have ratio between $1/2$ and one. Indeed among unrestricted feasible suffixes at least half begin with zero, since replacing a one by a zero never decreases the number of completions per symbol. At a forced step all zero labels are equiprobable. Thus every positive probability at a level lies in $[1/(2p^2),2/p^2]$ and condition 1 holds with $D=4$. The sharp bound (1) follows.

For comparison, the relative size of $S$ in the full product is $\le(1-0.48^2)^{\lfloor d/2\rfloor}$ by testing disjoint pairs. Let $S'$ be any set with equal branching in this same order at this modulus. Fix a small constant $\gamma>0$ and suppose $h$ levels have width below $(1-\gamma)p^2$. At each such step where the previous color is zero (also at the first step), conditional on a path still in $S'$, at least $\gamma/2$ of the true next probability is missed. Given any earlier history, the preceding color is zero with probability at least $1/2$. More precisely, consider the block consisting of the deficient step and its predecessor. If a zero predecessor has already left $S'$, it already contributes to failure. Otherwise the conditional lower bound applies. Thus each block costs a factor at most $1-\gamma/4$ in survival given its incoming history.

Choose at least $h/2$ disjoint blocks greedily in order. Hence if $|S\cap S'|\ge c|S|$ for fixed $c>0$ we have $h=O_{c,\gamma}(1)$. Even at those $h$ levels the width is at least $cp^2/2$ by the upper bound on individual probabilities. Consequently
$$
            |S'|/Q^2\gg_{c,\gamma}(1-\gamma)^d .
$$
Taking $\gamma=0.02$ proves $|S\cap S'|/|S'|\to0$ uniformly in such $S'$. Thus one cannot obtain this family just by retaining a positive fraction dense in a same-order equal-branching set at the same modulus. With $m$ a multiple of $Q$ and with all allowed sites taken, the same calculation applies to point counts. This separation concerns the stated method of passage to an equal-branching set.

## 8. Slowly growing distortion

The same proof permits a fixed constant for the joint nonsplit level and, at the split levels, ratios bounded by
$$
              D_p=D(1+\log p)^\nu,\qquad 0\le\nu<1/2
$$
for fixed $D,\nu$. Here are the uniformity details.

* The core row estimates use no ratio cost. The number of positive atoms omitted is $O(D_p p^{-\tau}|H_f|)$ by comparing their masses with a core atom. The coset sizes are still equal at large primes because their ratio is $O(D_p)=o(p)$. A near singleton still forces singleton support. At changed primes with ordinary weights use $D_p$ as the Jacobian comparison factor. In the largest-change argument the further core exception losses are $p^{-\tau+o(1)}$ or better. The history estimates in EB have the same power savings.
* In stability, for arbitrary $D_p$, the support discrepancy relative to the third support is $O(D_p\sqrt\eta)$ since every positive atom has mass at least $1/(D_p|\operatorname{supp} h|)$. Passing to uniform pairs costs at most $D_p^2$, and replacing the supports by translates costs $O(D_p\sqrt\eta)$ when this is small. CP's energy argument is linear in the deficit. Replacing the averaging law by uniform on the approximating coset costs a factor $O(D_p)$ on the support plus the missing fraction $O(D_p^2\sqrt\eta)$. Thus $O(D_p^2\sqrt\eta)$ suffices for the final stability bound, using the trivial bound when this error is not small. At $\eta<1/p$ this is $o(p^{-a})$, enough for (4). A mismatch gives loss $\gg p^{-2a}/D_p^4$.
* For $q$ with largest prime in $[R,2R)$ and $\log q\le\log^2(2R)$, singular primes are $\le4q$, so exceptional tilting factors cost at most $\exp(O_D((1+\log q)\log(2+\log q)))$. This is absorbed by $\exp(-R^{1/2-2a-o(1)})$.
* Use $\prod_{p\mid q}D_p$ in (2). The Euler products on primes through $2R$, including the moment with squared distortion and the factor $q^{1/\log(2R)}$, have logarithm
$$
          \ll_D (1+\log(2R))^{2\nu}\log\log(10R)=o(\log R).
$$
This follows by summing $O(D_p^2/p)$ at each prime. Extracting a specified largest prime $p$ still gives $p^{-1+o(1)}$. Hence all the sums of §5 retain a fixed power saving in $R$ by the same Cauchy–Schwarz step. This proves (1) in the stated range.
