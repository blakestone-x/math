# Conditional projections and exceptional branches in Erdős 604

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Previous bound](support.md) · [Separating family](rare.md) · [Diagnostics](check_paths.py) · [Results](paths-results.txt)

## 1. Two ways to relax the transition bound

Take a nonempty set $S$ of Gaussian residue classes modulo $Q\le m^{1-\epsilon}$, with fixed $0<\epsilon<1$. Among the points of the integer square $[0,m)^2$ reducing into $S$, take a subset $P$ of fixed relative density at least $\delta>0$, of size $n\ge2$. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. The proposed conclusion is
$$
                  \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)}.               \tag{1}
$$

Draw a uniform label from $S$, revealing the nonsplit part (including 2) jointly and then the split rational prime powers in decreasing prime order. At $p^k\Vert Q$ split, let $f_h$ be the next law given a feasible history $h$. Identify the alphabet with $(\mathbb Z/p^k)^2$ in split coordinates. For the identity map $I$ or either coordinate projection $+$ or $-$, let $V_\pi$ be the maximum atom of the projected law and $W_\pi$ its maximum support size, taking maxima separately over all histories at this level.

**First criterion.** With fixed $C\ge1$ and $e=10^{-5}$, it suffices at every split level to have
$$
         \min\left\{V_I W_I,\ \max(V_+ W_+, V_- W_-)\right\}\le C p^e.        \tag{2}
$$
The option used may vary with the prime. Thus both one-dimensional conditional projections can be uniform on the full rings with arbitrary dependence between them. For example, the conditional law may switch between a uniform permutation graph and the full plane. Their joint sizes have ratio $p^k$. There is no restriction on the nonsplit law.

**Path criterion.** Assign to each feasible history and next symbol a weight $w_p(h,s)\in[0,1]$. In (2) replace the two quantities by
$$
 \begin{aligned}
 V_\pi(w)&=\max_{h,t}\sum_{\pi s=t}f_h(s)w_p(h,s),\\
 W_\pi(w)&=\max_h\sum_t\max_{\substack{\pi s=t\\ f_h(s)>0}}w_p(h,s),
 \end{aligned}                                                              \tag{3}
$$
with an empty maximum equal to zero. Fix $0\le\kappa<9/1600$ and $C_1\ge1$. Call a label admissible if, along its own history,
$$
              \prod_{\substack{p\mid Q,\ p\le U\\ p\ {\rm split}}} w_p(h,s)
                          \ge C_1^{-1}U^{-\kappa}\qquad(U\ge2).              \tag{4}
$$
It suffices that **a fixed fraction $\rho>0$ of the points of $P$** have admissible labels. All laws are still computed on the original $S$. Constants in (1) can depend on $\delta,\epsilon,\rho,C,C_1,\kappa$. Condition (2) is the case $w=1$. Zero weights on unused branches are allowed.

An easy version uses positive numbers $b_p$. On a feasible symbol take
$$
     -\log w_p(h,s)=\left(\left|\log(f_h(s)/b_p)\right|
                                  -\tfrac e2\log p\right)_+.                 \tag{5}
$$
Then $V_I(w)\le b_p p^{e/2}$ and $W_I(w)\le p^{e/2}/b_p$, since $w_p(h,s)\le p^{e/2} f_h(s)/b_p$. It remains to check that the sum of the left sides in (5) through $U$ is at most $\log C_1+\kappa\log U$ on the required fraction. The [example](rare.md) separates this test from the earlier joint bound, including partial covers. The allowance grows with the prime scale even though the symbols are revealed in the opposite order.

## 2. The change of variables

We give the proof as a modification of [Single condition](support.md) (S1), using the sieve and comparison inputs of [Marginals](marginals.md) (M), [Equal branching](global-mask.md) (EB), [One-sided chains](../pin-depth/one-sided-chain.md) (OS) and their indicated dependencies. We use no general plane distance preprint. We detail the changes of measure since the original distribution is essential to both the lower estimate and the upper one.

In a comparison of two distinct arms from $x$, write $z=x+u(y-x)$, with $u$ a Gaussian rational rotation. Let $q$ be the norm of its reduced Gaussian denominator. At a changed prime $p^r\Vert q$ one component of $u$ has absolute value $p^r$, the other $p^{-r}$. The same expanding component of $1-u$ has absolute value $p^r$, the other has absolute value one.

Fix the three earlier histories and a lift of $y$. Sample $x$ by its next law with uniform higher digits. Require $z$ integral and in its allowed support. Multiply the integrand by
$$
                            w_p(h_x,s_x)w_p(h_z,s_z).
$$
The conditional integral is bounded by
$$
                   p^{-r} V_\pi(w) W_\pi(w)                                 \tag{6}
$$
for **either** $\pi=I$ or the projection onto the expanding component. For $I$, substitute $z$ for $x$ on the local fields with inverse Jacobian $p^{-r}$. The weighted input density is bounded by $p^{2k}V_I(w)$ for Haar volume one on the integral square. The output weight integrates to at most $p^{-2k}W_I(w)$. For a projection, first replace the output weight by its maximum on the indicated fiber, dropping the other output constraint. The projected weighted input has density at most $p^k V_\pi(w)$ by uniform lifts. The one-dimensional substitution has the same inverse Jacobian and the projected output integral is at most $p^{-k}W_\pi(w)$. No independence between the two components is needed. This works for every $r$, including $r>k$. Reversing the arms exchanges the expanding side, which accounts for both projections in (2).

In each upper estimate choose its orientation first. Insert the displayed two weights at **changed levels of $Q$ only**. On comparisons of admissible labels with all primes of $q$ at most $2U$, the original cost is at most
$$
                        C_1^2 (2U)^{2\kappa}                                \tag{7}
$$
times the new cost, by (4) and $w\le1$. The second input $y$ needs no weight. We may now discard the admissibility restriction when taking an upper bound. Keep any other events required by that estimate. In particular, ordinary and witness estimates may insert weights on different arms, both bounding the same original comparison class after (7). This step uses EB §4 on actual comparisons before the unused sieve tests are dropped. Every inserted weight is determined by labels modulo $Q$, with the output determined on the lifts modulo $Qq$.

## 3. Dense classes and the choice of scales

Put $M_0=\lceil m/Q\rceil$, $X=M_0^\theta$ with $\theta$ as in M §2. Write $\mu$ for uniform measure on $S$, and take $T_0$ to be the admissible classes carrying at least $\rho\delta M_0^2/4$ points of $P$. Each class has between $(M_0-1)^2$ and $M_0^2$ available sites, so $\mu(T_0)\gg_{\rho,\delta}1$ for large $m$. Write $\nu$ for the uniform law on $T_0$. Bounded $m$ can be absorbed into the constant in (1).

Use the near laws and cores of M §2 with $a=1/8$ and $\tau=1/16$. A near law is within $p^{-a}$ in $\ell^1$ of uniform measure on an additive coset. Its core consists of the coset elements whose probabilities have relative error at most $p^{-\tau}$. Both the omitted uniform fraction and omitted probability are $O(p^{-\tau})$. At large primes the approximating coset is unique. Fix a first side for the sieve at each prime, independently of (6). The **type** of a near law is the pair consisting of its first projection depth and its full coset size. Its first projection is a single residue modulo $p^t$ at depth $t$. We make no assumption that all near laws have the same size.

Set $b=1/40$. Use two exceptional events for split divisors of $Q$.

1. Some first-side residue at a depth in $[1,k]$ has $\nu$-mass in $[p^{-b},1-p^{-b}]$.
2. No near type has $\nu$-mass at least $1-p^{-b}$.

In case 2, two independent labels from $\nu$ mismatch with probability at least $p^{-b}$, by summing the squares of type masses. A far law on either label always counts as a mismatch. Size is included here so that a pair of unmarked paths will have equal coset sizes even without a joint width hypothesis. At unchanged nonsingular primes the OS §4 stability estimate applies to this larger mismatch event. The automorphisms there preserve cardinality and projected depths, so a deficit smaller than $c p^{-2a}$ would give matched near cosets of equal type.

Take a sufficiently large fixed dyadic $H$. Let $R\ge H$ be the largest dyadic scale with at least $R^{4/5}$ exceptional primes in $[R,2R)$, if any. In that case set
$$
      Y=\exp(R^{9/50}),\quad Z=R^6,\quad \eta=(2R)^{-b},
                \quad F=R^{9/20}.                                          \tag{8}
$$
Here $\log m\ge R^{4/5}\log R$ and $2R<Z<Y<X$ for sufficiently large $H$. In the absence of such a scale use $Y=Z=H,\ \eta=1$. The higher counting threshold in (8) will let us absorb (7) even when the largest change is below the sieve cutoff.

At a nonexceptional split level $p>Z$ in $Q$, mark a label if it lacks the prevalent near type or its symbol misses its core. Its $\nu$-probability is $O_{\rho,\delta}(p^{-b})$ by the original $\mu$ core estimate. Remove from $T_0$ paths on which the sum of $p^{-1+9/500}$ over these marks exceeds one. The loss in $\nu$ is $O(Z^{-7/1000})$ by expectation, hence $o(\eta)$ when $R$ grows. Also mark every path at exceptional levels above $Z$. This adds
$$
                    O(Z^{4/5-1+9/500})=o(1)
$$
to every surviving path by dyadic summation. Remove deficient prefixes above $Y$ as in M §2, using the original $T_0$ and the threshold $p^{-1/400}$. The additional $\mu$-loss is at most $Y^{-1/400}$. Call the retained set $T$. In particular the enlarged sum of marks on each retained path is at most two. All these deletions cost arbitrarily little for sufficiently large fixed $H$ in the case without $R$.

## 4. Arms and comparisons

Use the arm tests of M §2 at split primes $Y<p\le X$. Write $W(x,y)$ for their product and $\Omega\asymp\sqrt{\log Y/\log X}$ for the sieve product. No weights from (3) are inserted in the arms. The normalized correlation bound M (3) uses only near-core row and column bounds and continues to hold when sizes vary. In the active nonconstant test the two uniform projections agree, so the forbidden digit has probability $1/p$ from either input. The core errors remain $O(p^{-1-\tau})$ in the mean.

With $R$ present take a kind of exception occurring at least $R^{4/5}/2$ times in its interval. Choose one witnessing residue per prime for kind 1. A success means the endpoint hits the residue and the pin misses it, or, for kind 2, the two histories mismatch. For either kind the success mass on $T\times T$ is $\gg\eta$ under $\mu\times\mu$ since the deletions cost $o(\eta)$. As in S1 §3 apply M (3) on a rectangle for kind 1 and subtract disjoint matching type rectangles for kind 2. The sum of the latter errors is $O(Y^{-\tau})$ by disjointness. The lower free sieve on successful class pairs and averaging over the primes give a reserve of weight $\gg\eta\Omega n^2$ on arms succeeding at a fraction at least $c_0\eta$ of them. Without $R$ use all passing arms in $T\times T$.

Apply M §3 including the exterior order cutoff $C_0\eta^{-1}\log Y$. Its size is $O(R^{41/200})=o(\log m)$ for growing $R$ and bounded otherwise. Group by pin, length and orders above $X$ and perform the large-denominator deletion there. The list of possible ratios still has size $m^{o(1)}$ and the reserve persists. There are boundedly many groups at a pin and length. In groups originally of size at least four the remaining comparisons have $q\le M_0^{1/2}$. In smaller groups we need no estimates.

Work in units of $\Omega n^2$ with comparison weight $W(x,y)W(x,z)$ as in EB §4. At an unchanged tested prime keep the normalized first arm factor, and at a change drop the tests after imposing any needed passing conditions. The normalization at a change costs at most $(1-1/p)^{-1}$. At a changed prime outside $Q$ integrality costs $p^{-r}$. All prime factors of $q$ are split and those above $Y$ divide $Q$. The remaining upper estimates concern originally large groups.

## 5. The witness sum with the new weights

We detail the transfer of S1 §§4–6. First estimate costs **after insertion** as in §2. At $p\le Z$ integrate the last split levels on both inputs before using a witness, paying at most $Cp^{-r+e}$ at a change in $Q$ by (6). Above $Z$ let $D$ be the changed primes in $Q$ with at least one mark among $x,y,z$. Let $D'$ consist of those with an endpoint mark, and $q_D=\prod_{p\in D}p^r$. Put
$$
 B(q)=q^{-1} A^{\omega(q)}
            \prod_{\substack{p\mid q,\ p\mid Q\\p\le Z}}p^e
$$
for sufficiently large fixed $A$. At a change above $Z$ in $Q$ there are three local estimates.

* Given $y$, estimate (6) always costs at most $Cp^{-r+e}$. If all three are unmarked we may drop the inserted weights and use $(1+p^{-\tau})p^{-r}$ by the common full size and the input core bound.
* Given $x$, if $y,z$ are unmarked, drop the inserted weights and use $(1+p^{-\tau})p^{-r}$ by S1 §4. Indeed the coefficients of $y,z$ in the recovered pin are units on opposite sides. With common first projection size $j$ and coset size $d$, one supplies $j$ projected values and the other at least $d/j$ elements in the kernel. Thus the recovered pin under uniform coset inputs is uniform on at least $d$ elements, giving the bound even for an arbitrary pin lift.
* Otherwise at fixed $x$ use one.

The ordinary cost on a specified class is therefore $O(B(q)q_D^e)$. If $\log q_{D'}\ge0.008\log q_D$, take an endpoint with marks contributing at least $0.004\log q_D$ and use it as $y$. Otherwise the pin contributes at least $0.992\log q_D$. This specifies a witness with parameters
$$
 (c,\lambda,t)=(0.004,e,0.012)\quad\text{or}\quad
                  (0.992,0.008,0.020)
$$
respectively. The first case includes empty $D$. Let $J_p$ denote the mark of one path and $E(D,c)$ the event that its enlarged sum of marks from §3 is at most two and $\sum_{p\in D}rJ_p\log p\ge c\log q_D$. Another bound on the same class, with insertion in the chosen orientation, is
$$
                 O(B(q)M_D),\qquad M_D=q_D^\lambda
                                     \Pr_\mu(E(D,c))^{1/2}.                 \tag{9}
$$
Indeed sample the witness with its true transition laws down through primes above $Z$, and normalize the remaining input kernel at each step, retaining its mass as a factor as in OS §3. The inserted weights stay inside those mass estimates. This does not change the witness law, even for a pin witness. Use the preceding bounds at changes, paying $q_{D'}\le q_D^{0.008}$ in the pin case. At unchanged tested primes the conditional averages of the normalized first arm test have mean $1+O(p^{-1-\tau})$ and mean squared deviation $O(p^{-2})$ by the operator estimate of M §3. Their product has bounded second moment by conditioning, so Cauchy–Schwarz gives (9).

For $v=1/\log(2U)$ and large $U$, sum over integers supported on split primes through $2U$, including rotations, subsets $D,D'$ and witness choices. As in S1 §5,
$$
 \sum B(q)q^v(1+q_D^{2e}M_D^2)
          \le \exp\big(O(1+Z^e+\log\log(3U))\big)=:\mathcal B(U,Z).           \tag{10}
$$
Multiplicity is at most a constant to power $1+\omega(q)$. In the second term take the expectation over a path outside the sum, retain the budget indicator and bound the other indicator by $\prod_{p\in D}p^{rt(J_p-c)}$. At each prime in $D$ the additional exponent $2e+2\lambda+t(J_p-c)$ is negative for $J_p=0$ and below $9/500$ otherwise. Thus the marked primes contribute a bounded factor by the budget. The logarithm of the remaining Euler product is bounded by the sum of $O(p^{-1+e})$ through $Z$ and $O(1/p)$ above it, since $p^v\le\exp(1)$. This gives (10). For the base sum with a specified prime $p\in[U,2U)$ above $Z$ required, extracting its Euler excess gains $O(1/U)$. For $2U\ge Y$ (with $H$ fixed in the case without $R$) the bound in (10) is $U^{o(1)}$ as $U$ grows, since $6e<9/50$.

## 6. Paying the full path cost

Consider a largest change $p>Y$ in a dyadic interval $[U,2U)$. On each of the following cases the ordinary estimate improves to $O(B(q)q_D^e g)$.

* For exceptional $p$ use $g=1$. Summing $B(q)$ on this case gives $O(U^{-1/5+o(1)})$ by the threshold $U^{4/5}$ and the extracted Euler excess.
* For nonexceptional $p$ use $g=O(U^{-9/400})$. If some preceding history lacks the prevalent type, its surviving prefix event has $\mu$-mass $O(p^{1/400-b})$ by the deficient-prefix removal. Orient an arm containing that history first. All earlier levels are unchanged, so M (3) controls the event paired with an arbitrary history. If all types agree and an endpoint misses its core, choose it as $y$, integrate (6) against its omitted mass $O(p^{-\tau})$ and use $p\in D$. If only the pin misses its core use the fixed-pin estimate and its omitted mass.
* On the remaining nonexceptional case all three are in their cores of common type. The first orders of the two passing arms differ and both are at most the common depth $t_0$. Let $l$ be the last depth with a $\nu$-atom of mass $>1-p^{-b}$, including depth zero. If the smaller order is below $l$, some history forces disagreement with that atom throughout its core. Otherwise the larger order arm has equal projected labels at depth $l+1\le t_0$, where every label has $\nu$-mass below $p^{-b}$. A surviving prefix places at least $p^{-1/400}/2$ conditional mass in $T_0$ on the core. Consequently the first history event, or each individual label event in the second case, has $\mu$-mass $O(p^{1/400-b})$. Apply M (3) to the indicated first arm, summing over disjoint labels for equality as in M (7). This gives the same $g$.

All estimates on levels below the largest change are uniform in its realized histories. For each ordinary or witness estimate restore (7) once, using the corresponding orientation. Taking the geometric mean and applying Hölder as in S1 (8) bounds the original sum by a constant times
$$
      (2U)^{2\kappa}
      \left(\sum B g\right)^{1/2}
      \left(\sum B\right)^{1/4}
      \left(\sum B q_D^{2e}M_D^2\right)^{1/4}
               \ll U^{2\kappa-9/800+o(1)}.                                 \tag{11}
$$
The strict upper bound on $\kappa$ gives a dyadically summable saving. With $R$ present this part is $o(\eta)$.

Without $R$, all remaining primes are through fixed $H$, so (7), (9) and (10) give bounded cost, including nonidentity units. The grouping and Cauchy–Schwarz argument of M §6 proves (1) in that case. With $R$ present and all changes through $Y$, the part with $\log q\ge F$ costs by (7), (9), (10) and $M_D\le 1+M_D^2$ at most
$$
   O\left((2Y)^{2\kappa}\mathcal B(Y,Z)\exp(-F/\log(2Y))\right)=o(\eta).       \tag{12}
$$
Here $9/20-9/50=27/100$ exceeds both $9/50$ and $6e$. The old cutoff $\log q\ge R^{1/5}$ in S1 would give only $R^{1/50}$ in the negative exponent. That would not pay for (7).

## 7. Smaller denominators and conclusion

For kind 1 join two arms in a group when their successes overlap on a fraction at least $(c_0\eta)^2/2$. The independence number is $O(\eta^{-2})$ by the second moment argument of M §6. A shared success forces a prime divisor of the norm of the numerator of $1-u$ by that same argument. Thus
$$
             \log(4q)\gg\eta^2 R^{4/5}\log R\gg R^{3/4}\log R.
$$
No joined comparisons remain below $F$ in logarithmic size.

For kind 2 join every pair. Below $F$ go back to the **original** comparison integral. Use the symmetric reweighting of OS §4 on all levels including the nonsplit joint law. The three complete labels still have probability $1/|S|$ each. Hence replacing $fg$ by $(fgh)^{2/3}$ for their successive probabilities preserves the product. At unchanged nonsingular levels the OS bound applies, with the enlarged mismatch from §3 giving an extra factor $\exp(-c p^{-2a})$. The $O(1+\log q)$ singular or changed primes together cost at most $O(q^4)$ by the determinant bound there. At least a constant times $\eta R^{4/5}$ mismatches remain away from these primes. Their indicators are known before the corresponding digits. Inserting the compensating multipliers before successive integration as in OS §4 gives cost at most
$$
                    O(q^4)\exp(-c'\eta R^{4/5-2a})
$$
per rotation. The sum is $o(\eta)$ since $4/5-2a-b=21/40>9/20$ and the number of rotations through $\exp(F)$ is $\exp(O(F))$.

Thus for sufficiently large $H$ the joined weight in originally large groups costs less than half the reserve. Select arms independently with their original arm weights as probabilities and delete at most one per surviving edge. Keep selected arms of originally small groups. The expected remaining count is $\gg\eta\Omega n^2$ with $O(\eta^{-2})$ per group. Consequently
$$
        \sum_x D_x(P)\gg\eta^3\Omega n^2
                   \gg R^{3/200}n^2/\sqrt{\log(2n)}
$$
in this case. This completes the proposed proof.

## 8. Scope and verification

Every positive fraction of the admissible points retains the density hypothesis with adjusted constants. Thus the tree conclusion in [graph assembly](../pin-scales/graphs.md) applies on those points and hence on $P$. For a conclusion at almost all pins of $P$ by this argument one needs admissibility on all but an arbitrarily small fraction, with adjusted constants. Cyclic graph applications retain the extra hypotheses in the linked argument.

The [finite checks](check_paths.py) test the substitutions on integral lifts, including the asymmetric roles of the two projections, the algebra of (3)–(5), and all changed exponents. These are diagnostics. The argument relies on the linked sieve, height, stability and comparison estimates and awaits independent review.

The path test still needs compatible weights across many primes. A joint selector can force numerous switches between a point mass and a uniform plane. Both projected widths then vary, and even the logarithmic deviations in (5) can accumulate faster than $\log U$. The [endpoint argument](endpoint-weights.md) handles this particular obstruction. Can one also allow simultaneous changes of width and relative projection sizes? General allowed sets and unrestricted strong [Erdős 604](https://www.erdosproblems.com/604) remain open here.
