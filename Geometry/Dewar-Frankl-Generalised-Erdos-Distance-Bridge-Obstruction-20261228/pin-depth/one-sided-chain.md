# Conditional laws with no lower atom bound

**27 December 2026 · Direct proof candidate for independent review**

We adapt [equal branching](../pin-couplings/global-mask.md) (EB) and [symmetric weights](../pin-couplings/balanced.md) (SW). The argument uses the earlier sieve and height estimates referenced there. It requires neither of the Price or Zou distance preprints.

The main changes are an upper bound on the number of available outputs, a comparison conditioned on a **single point** and a sum over costly changes charged to that point. Tiny positive transition probabilities are allowed, even when the density inside an independent product is vanishing. The number of branches can also vary by a small power of the prime.

## 1. Two sufficient conditions

As in EB, let $Q\le m^{1-\epsilon}$ with $0<\epsilon<1$. Take a nonempty set $S$ of Gaussian integer classes modulo $Q$ and any $P$ of size $n\ge2$ containing at least a fixed fraction $\delta>0$ of the allowed sites of $[0,m)^2$. All its points must be allowed. Draw a uniform label in $S$. Expose its nonsplit prime powers jointly (including 2), then its split prime powers $p^k\Vert Q$ in decreasing order of $p$. The first joint law is unrestricted.

At each split prime the law on $\mathbb Z[i]/p^k$ of the next entry, conditional on any feasible history, is called a transition law. Put
$$
  V_p=\max_{f,x}f(x),\qquad W_p=\max_f |\operatorname{supp}f|,
  \qquad a=1/8,\quad \tau=1/16,\quad \eta=10^{-5},\quad \beta=1/12 .
$$
The two maxima may come from different histories. Assume
$$
                          V_p W_p\le C p^\eta .                                \tag{1}
$$
A law is near if within $\ell^1$ distance $p^{-a}$ of uniform on an additive coset. Otherwise it is far. At large $p$ the approximating coset is unique and, if any near law exists, all such cosets at that prime have a common size $d_p$. Indeed their sizes lie between $(1-p^{-a})/V_p$ and $W_p/(1-p^{-a})$, and are powers of $p$.

Require either of the following sets of assumptions, for all sufficiently large split primes. A fixed threshold is allowed.

* **A.** At every level with a near law,
$$
                         V_p d_p\le C(1+\log p)^\nu                           \tag{2}
$$
for a fixed $0\le\nu<1$. No condition (2) is imposed when every law there is far.
* **B.** At every level with near laws, the approximating cosets all have first split projections of the same cardinality on one fixed side for that prime. No bound (2) is required.

In either version apply the following marginal condition at each sufficiently large split prime with a near law, using either applicable alternative.

* For $k=1$, if $d_p=1$, the unconditional two-dimensional marginal has support size at most $p^\beta$ or maximum mass at most $p^{-\beta}$. If $d_p>1$, there is no further condition.
* For any $k$, on the first side specified in B (or a chosen fixed side in A), the unconditional projected support modulo $p^l$ has size $\le p^\beta$ for some $0\le l\le k$. If $l<k$, every unconditional projected atom modulo $p^{l+1}$ has mass $\le p^{-\beta}$.

Then the proposed bound is
$$
                      \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)},                \tag{3}
$$
where $D_x(P)$ counts distinct positive distances. Constants may depend on the fixed parameters and threshold. Every fixed positive fraction of the points satisfies the conclusion as well. The tree implication and the extra rooted hypothesis for graphs with cycles are as in [graph assembly](../pin-scales/graphs.md).

The condition at singleton cosets in exponent one includes approximate singletons with many tiny additional atoms. This is needed because (1) alone gives no lower atom bound. In B the common projection condition may use either side when $k=1$ and the first marginal alternative is used. It is used separately from the choice of first side in the sieve.

## 2. Sieve and normalized comparison count

Use the tests of SW §2 with the same constants $a,\tau$, where in a near law $f$ on a coset $H$ the core is
$$
                     \{x\in H: |d_p f(x)-1|\le p^{-\tau}\}.
$$
The missing uniform proportion and the mass outside the core are both $O(p^{-\tau})$. Use the rules of EB §2, taking the exponent-one active side through the pin when the first marginal alternative holds and $d_p>1$. Use the singleton rule when $d_p=1$ even for nonsingleton supports. For the second marginal alternative use its fixed side. The choice is common to all arms at a pin, determined before revealing the current coordinate.

For clarity, if either law is far or their first projection depths differ, the two histories are mismatched. The depth $t$ means that the projected coset is given by a residue modulo $p^t$. On a mismatch, or if the two cosets have different projected residues at their common depth, use weight $1-1/p$. If the projections coincide, forbid next-digit agreement when both points are in their cores. At full depth $k$, use a free-digit test on such pairs, and give weight $1-1/p$ otherwise. At depth $t<k$ give every nonforbidden pair weight one. Bound all individual weights by one.

Take $M=\lceil m/Q\rceil$, $X=M^\theta$ for small fixed $\theta>0$, and test all split primes between a large fixed $H_0$ and $X$ as in EB. Outside $Q$ the test is ordinary first-side avoidance. With free tests averaged at $1-1/p$, write $K_p$ for each resulting residue weight divided by $1-1/p$. Its conditional mean on independent inputs is $1+O(p^{-1-\tau})$, and $K_p-1$ has conditional operator norm $O(1/p)$ by the uniform core row and column bounds of SW §2. Those arguments use only $\ell^1$ nearness. Hence EB (2) applies with exponent $\tau$. In particular any product on an initial interval of tests, including any untested initial joint coordinate with weight one, has mass at most two. For two arbitrary functions of the initial histories, the correlation error for this product through primes at least $R$ is $O(R^{-\tau})$ times the product of the two $L^2$ norms.

By EB §§3–4 the passing arm weight is comparable to $\Omega n^2$, where
$$
              \Omega=\prod_{\substack{H_0<p\le X\\p\ {\rm split}}}
                                (1-1/p)\gg_\epsilon 1/\sqrt{\log(2n)} .
$$
Use the same bounded number of groups at each pin and radius, defined by orders above $X$. For a comparison $z=x+u(y-x)$ of two distinct arms in one group write $q$ for the norm of the reduced denominator of $u$. All primes dividing $q$ are split and either divide $Q$ or are bounded by $H_0$, and none exceeds $X$. The removal of arms in groups of size at least four admitting $q>M^{1/2}$ works verbatim by [CP §6](../pin-scales/crt-pins.md).

For each remaining rotation use EB §4. In units of $\Omega n^2$ there is one constant from the upper free sieve. The remaining cost is an integral over independent uniform label paths of $x,y$ with extra uniform lift digits, imposing integrality and allowed output for $z$. At unchanged tested coordinates use just the first arm's normalized weight $K_p$. At changed primes $p^r\Vert q$ pay at most $(1-1/p)^{-1}$ to drop both tests, retaining any necessary passing conditions on the current labels. Outside $Q$ integrality costs $p^{-r}$. Either arm can be taken first by replacing $u$ with $u^{-1}$. When the orientation matters it is chosen on the original comparisons before dropping tests. All bounds are used on fixed rotations, with the three histories known before the current input digits. In particular any restriction on initial histories can still be imposed.

## 3. Costly changes and single-point witnesses

At a changed prime $p^r\Vert q$ above $H_0$ let $f,g,h$ be the current laws for $x,y,z$. A label at a level is marked on its own path if the law is far or the digit is outside the near core. Define a set $D$ of changed primes as follows.

* In A include $p$ if either $y$ or $z$ is marked.
* In B include $p$ if any of $x,y,z$ is marked.

Only changed primes above $H_0$ belong to $D$. Put $q_D=\prod_{p\in D}p^r$. For both variants use the majorant
$$
        b(q)=\frac1q\prod_{p\mid q} C_0(1+\log p)^\nu                           \tag{4}
$$
for sufficiently large fixed $C_0$ and $0\le\nu<1$ as in A, taking $\nu=0$ in B. Bounded primes are absorbed using (1).

**Fixed second endpoint.** At fixed $y$, integrating in $x$, the cost of a changed prime is at most $p^{-r}V_p W_p$. Indeed change variables $x\mapsto z$ at that digit, with free lifts. The absolute determinant of $1-u$ is $p^r$, and $x=(-uy+z)/(1-u)$ has integral coefficients on $y,z$. This gives the bound by summing the input density at $x$ on at most $W_p$ possible output labels. No lower bound on $h$ is required. At a changed prime above $H_0$ outside $D$, the output is in a core of size at most $d_p$. In A use (2) in place of (1). In B the input $x$ is also in its core, so the bound becomes $(1+p^{-\tau})p^{-r}$. The same estimates apply to $z$ as second endpoint after reversal. Without fixing any point the usual normalized cost on a specified $D$ is therefore
$$
                              O(b(q)q_D^\eta).                                \tag{5}
$$

**Fixed pin in B.** At a changed prime where both $y,z$ are unmarked the conditional cost given $x$ is at most $(1+p^{-\tau})p^{-r}$. To prove this first give $y,z$ independent uniform measures on their two lifted cosets. Their combination $(-uy+z)/(1-u)$ is uniform on a coset of a subgroup of size at least $d_p$ modulo $p^k$. Indeed the two coefficients are units on opposite sides. On the common projection side from B the first of these unit coefficients supplies the common projection size $j$ in the sum subgroup. The other coefficient maps the kernel of that projection in its input subgroup injectively on the opposite side, contributing at least $d_p/j$ elements of the kernel. This proves the size bound. In counting measure with $x$ fixed modulo $p^k$, the substitution from $(x,y)$ to $(y,z)$ consequently gives at most $p^{-r}d_p^2/d_p=p^{-r}d_p$ for the count of $y$ in its coset with allowed coset output, averaging extra digits. This is valid for each lift of $x$ since the fraction is invariant under translating both input points by a multiple of $p^k$. Multiply by the bound $(1+p^{-\tau})/d_p$ on the input core. When either endpoint $y,z$ is marked simply use one. The split primes at most $H_0$ come last and are always integrated out on both inputs first by (5). A fixed point in the following argument is fixed only on the preceding levels.

For a chosen point let $J_p$ indicate a mark on that single path at $p$ and let $F_p$ indicate a far law, determined before the digit. For every $H>0$ define the event below. Only the cost of violating its second inequality in §4 requires $H\ge 1+\log q$.
$$
 {\cal E}(D,H,c)=
 \left\{\sum_{p\in D}r(\log p)J_p\ge c\log q_D,\qquad
              \sum_{\substack{p\mid Q,\ p>H_0\\p\ {\rm split}}}p^{-2a}F_p
                        \le K H\right\}.                                      \tag{6}
$$
Here $K$ is a large absolute constant. Temporarily restrict the three points to satisfy the second inequality, which we justify in §4. Use one of the following witnesses.

* In A one of $y,z$ accounts for at least half of $\log q_D$ in marks. In B if primes with $y$ or $z$ marked account for at least $0.01\log q_D$, one of them accounts for at least $0.005\log q_D$. In both cases take that point as second endpoint. Use $c=0.005$ and $\lambda=\eta$.
* In the remaining case B, use $x$ with $c=0.99$, $\lambda=0.01$. Specify also the subset of $D$ with $y$ or $z$ marked. The use of one instead of $p^{-r}$ on that subset costs at most $q_D^\lambda$, and summing the subset choices costs at most $2^{|D|}$, included in $C_0$.

The empty $D$ needs no witness and can be treated by the first case with a vacuous first inequality. For each of these cases the cost is bounded by
$$
                      O\big(b(q) q_D^\lambda
                                 \Pr({\cal E}(D,H,c))^{1/2}\big),             \tag{7}
$$
where the probability uses a single uniform path in $S$.

Here is a detail needed in (7). A fixed point can make some of the normalized sieve weights on unchanged primes exceed their desired average. At each level use the genuine transition law of the witness first, then integrate the other input, including extra digits. Allow the necessary restrictions corresponding to $D$ and the specified subset. Normalize each conditional integral in the other input to a probability kernel, using an arbitrary kernel when the integral is zero. This is a sequential change of measure, so the masses removed from each kernel remain as a product in the expectation. Output histories that become infeasible are assigned zero mass and the process may then follow any kernels for the other input. At changed levels the removed masses have the uniform bounds just proved, and at untested unchanged levels they are at most one. The same holds at the first joint coordinate. At an unchanged tested level bound the removed mass by $B_p$, the conditional average of $K_p$ over the other input with no output condition. We have $0\le B_p\le (1-1/p)^{-1}$ and the conditional mean over the witness digit is $1+O(p^{-1-\tau})$. For a second-moment estimate use instead $B_p^2\le 1+2(B_p-1)+(B_p-1)^2$. The conditional mean of $(B_p-1)^2$ is $O(p^{-2})$ by the operator norm bound of §2 applied to the constant function in either orientation. Thus $\mathbb E\prod B_p^2\ll 1$ by successive conditioning. Keep the witness event outside the normalized kernels and evaluate its probability with the original witness law. The witness retains its original marginal because its next law is never modified. Cauchy–Schwarz against its event now proves (7).

## 4. Many far laws and many mismatches

We prove a stability estimate with no lower atom bound. On a finite abelian group suppose $f,g,h$ are probability laws, $z=Ax+By$ with $A,B$ automorphisms, and
$$
             \sum_{x,y}(f(x)g(y)h(z))^{2/3}=1-\zeta .
$$
Then $\zeta\ge0$, and for small $\zeta$ each law is within $O(\sqrt\zeta)$ in $\ell^1$ of a uniform coset, with the three cosets matched under the sum. All constants are absolute.

Push the input laws forward by $A,B$. The three pair laws $fg,fh,gh$ on the addition graph have mass one each. Their pairwise $\ell^1$ distances are $O(\sqrt\zeta)$ by the arithmetic-geometric mean argument of SW §3. Thus
$$
 \mathbb E_{x\sim f}\|\tau_x g-h\|_1+
 \mathbb E_{y\sim g}\|\tau_y f-h\|_1\ll \sqrt\zeta
$$
with $\tau$ denoting translation. In particular $f,g,h$ are within $O(\sqrt\zeta)$ of translates of one another. Put $d(t)=\|\tau_t f-f\|_1$. The first expectation, with independent $x,x'$ and replacing $g$ by an approximating translate of $f$, gives $\mathbb E_{x,x'\sim f}d(x-x')\ll\sqrt\zeta$. Fix $x'$ realizing this bound in the $x$ average. If $d(t)<1$, the overlap of $f(x)$ and $f(x+t)$ has mass $>1/2$. Some $x$ in the overlap satisfies $d(x-x')+d(x+t-x')\ll\sqrt\zeta$, by integrating against the minimum of the two masses. Therefore $d(t)\ll\sqrt\zeta$. For small $\zeta$ the set $d<1$ is a subgroup by the triangle inequality. A coset contains $1-O(\sqrt\zeta)$ of $f$ by the $x'$ estimate. Averaging $f$ over the subgroup proves the uniform approximation claim. The cosets match by the preceding translation bounds and disjointness of different cosets of one subgroup. This proves stability.

On successful triples reweight every level by $(f g h)^{2/3}$ instead of $f g$, with the joint level included and the uniform extra digits unchanged. The entire weight agrees by telescoping as in SW §3, since all three complete allowed paths have probability $1/|S|$. Keep output feasibility throughout. At a nonsingular unchanged level the preceding stability argument and SW §4 show that the sum of this tilted law times the normalized test is at most $1+O(p^{-1-\tau})$ at tested primes, one at untested primes. To recall the nonconstant test argument, a deficit at least $1/p$ suffices without testing. Otherwise the matched approximating cosets are within $O(p^{-1/2})$ and coincide with the chosen ones on the two inputs. The forbidden untrimmed equality has probability $1/p$ under uniform input cosets even after fixing any single point of the triple. For fixed output vary the first input in its coset, using $y-x=u^{-1}(z-x)$. Thus trimming all three cores costs only an $O(p^{-\tau})$ fraction of the forbidden pairs, whose individual tilted weights on the cores are at least $(1-p^{-\tau})^2/d_p^2$. This gives the required upper bound.

Moreover a far law at **any** one of the three points or a mismatch on either arm gives a further factor $\exp(-c_1p^{-2a})$, for an absolute $c_1>0$. Indeed the stability bound forbids smaller deficits, since matched cosets have equal projection sizes on either side. Even the crude normalization $(1-1/p)^{-1}$ is then absorbed for large $p$.

At all other levels use the following determinant bound, also covering a joint nonsplit level of arbitrary law. View the conditional probabilities as densities on full integral lifts of Haar volume one, extended by zero to the local fields. This does not alter the reweighting, since the powers in the product of densities sum to two. The integral of $(f g h)^{2/3}$ on the graph with variables $x,y$ is at most the geometric mean of the three integrals for $fg,fh,gh$. These are bounded by $1,|\det u|^{-1},|\det(1-u)|^{-1}$ respectively, with local absolute values. The middle one equals one as an upper bound on every rational prime, and a changed $p^r$ gives $p^{-r}$ for the last. Over unchanged singular primes the product of the last upper bounds is at most $4q$, since in reduced Gaussian terms $u=s/t$ they divide the positive norm of $t-s$, at most $4q$. Thus singularities and changes, including any test normalization there, cost at most $O(q^4)$ together. The number of exceptional split primes where this bound is used is $O(1+\log q)$.

If the second inequality of (6) fails for any one path, the sum of $p^{-2a}$ on its far levels away from these exceptions is at least $K H-O(1+\log q)$. Multiply the tilted kernels at the far levels away from exceptions by $\exp(c_1p^{-2a})$ before integrating successively. This is legitimate because a far law is determined by the preceding histories. Undoing the multipliers on the required event bounds the cost by $O(q^{-5})$ for $K$ sufficiently large and $H\ge1+\log q$. Sum over at most $4\cdot2^{\omega(q)}$ rotations per $q$, where $\omega$ counts distinct prime factors. The identical argument controls a large number of predictable mismatches on any specified interval, as used below.

## 5. The sum over the witnessed changes

Let the largest prime of $q$ be in $[R,2R)$, $R$ dyadic and large. Bounded largest primes are harmless by (5) and the geometric series for each fixed prime in (1). In what follows sums include individual rotations, each allowed $D$, and any bounded number of choices of witness cases. Extra factors $C_2^{\omega(q)}$ for any fixed $C_2$ are harmless in this section. For $H\ge 1+\log(2R)$, put
$$
          M(q,D)=q_D^\lambda\Pr({\cal E}(D,H,c))^{1/2},\qquad
          v=1/\log(2R).
$$
With either choice of $(\lambda,c)$ in §3, we have
$$
 \sum b(q)q^v\big(1+M(q,D)^2 q_D^{2\eta}\big)
              \le \exp\{o(\log R)+O(H^{1/10})\}.                              \tag{8}
$$
The sums may extend over all numbers supported through $2R$ and all subsets of their prime factors above $H_0$ in $Q$. The $o(\log R)$ is independent of $H$. For the part without $M$, use the Euler product, $p^v\le e$, and
$$
               \sum_{p\le 2R}\frac{(1+\log p)^\nu}{p}=o(\log R)
$$
by the reciprocal prime bound.

For the second part take the expectation over the witness path outside the sum. On its event insert the majorant
$$
              1\le \prod_{p\in D}p^{r(J_p-c)/32}.
$$
Use the same majorant for the indicator when the event fails, retaining the far-law budget indicator. For $J_p=0$, at a prime in $D$, the extra exponent $2\lambda+2\eta-c/32$ is strictly negative for both cases. When $J_p=1$, the exponent $2\lambda+2\eta+(1-c)/32$ is less than $0.04$ for both. Summing the local geometric series, including the choices of membership in $D$, gives a further factor bounded by
$$
                           \exp\Big(C_3\sum_{p:J_p=1}p^{-1+0.05}\Big)
$$
for fixed $C_3$, absorbing the log factor.

For marks from far laws, primes through $H^2$ cost $O(H^{1/10})$ in the sum in the exponent even by summing over integers. Larger primes cost $O(H^{-1.4}KH)$ by the second inequality of (6), since $2a=1/4$. For marks outside a near core the conditional probability before revealing the digit is $O(p^{-\tau})$. The exponential moment of this part is bounded by
$$
                   \prod_p\big(1+O_{C_3}(p^{-1+0.05-\tau})\big)\ll 1
$$
by iterated expectation on the one genuine path. This proves (8).

First sum the tail $\log q>\log^2(2R)$ in dyadic ranges $U<\log q\le2U$, starting at $U=\log^2(2R)$. Put $H=1+2U$. Apart from the summable exceptions of §4, the bound (7), $M\le1+M^2$ and (8) give a cost at most
$$
             O\big(\exp(-U/\log(2R)+o(\log R)+O(U^{1/10}))\big).
$$
This sums over $U,R$ with a power saving in $R$. Below this tail use $H=1+\log^2(2R)$. The right side of (8) is then $R^{o(1)}$.

The remaining task is a power saving from the largest prime on the shorter range. Specifically suppose a portion of the cost on each $(u,D)$ admits the upper bound $O(b(q)q_D^\eta g(u))$ in addition to (7), with $g(u)\ge0$ and
$$
                             \sum_{u,D}b(q)g(u)\ll R^{-c_2}                  \tag{9}
$$
for some $c_2>0$. Taking the geometric mean of the two bounds, followed by Hölder with exponents $2,4,4$, bounds the total by a constant times
$$
 \Big(\sum b g\Big)^{1/2}
 \Big(\sum b\Big)^{1/4}
 \Big(\sum b q_D^{2\eta} M^2\Big)^{1/4}\ll R^{-c_2/2+o(1)} .
$$
This allows the witness orientation and the largest-prime orientation to differ.

## 6. Saving at the largest change

Write $p\in[R,2R)$ for the largest changed prime. We check (9) by the argument of EB §§5–6, giving details where the hypotheses differ. Above $p$ all changes vanish. Thus the conditional upper bound (5) can be multiplied by the mass of any restriction on the first two histories strictly before $p$, under the original two independent paths with the normalized product $K_{>p}$. Keep the product by dropping output restrictions on that initial interval after bounding all subsequent conditional integrals. If needed reverse the two arms first.

A type I mark on a pair is a mismatch of its two laws. Suppose first neither arm has such a mark at $p$. Thus all three are near with equal projected depths on the chosen side. If either target is outside its core at this prime, take it as the second endpoint. The conditional cost at $p$ gains $O(p^{-\tau})$ over $O(p^{\eta-r})$ by the fixed-second-endpoint estimate and the outlier mass. In A, if such an outlier occurs then $p\in D$ by definition, as also in B. For $x$ outside its core with both targets in their cores, the coset calculation of §3 applies on the common projection side, even under A. At each fixed $x$ it gives $O(p^{-r})$ conditional cost. Integrating against $f$ on its outliers gains $O(p^{-\tau})$ over this. All these cases give (9) by (8).

If the three points are in the cores, let $t$ be the common first depth. The smaller first order of the two arms is some $j<t$, since on agreement of the projected cosets the test forces exact order $t$ and the orders must differ. Under the projected marginal alternative, mark a compatible history pair as type II if the projected cosets disagree through level $\min(l,t)$. For a changed prime with $j<l$ there is such a mark on the arm of smaller order. If $j\ge l$, the larger order requires agreement of two defined labels through $l+1\le t$. Each history with near law and depth at least $l+1$ determines this partial label with conditional probability $\ge1-O(p^{-a})$, so each label event has probability at most $2p^{-\beta}$. By the initial interval mixing of §2, the weighted mass of agreement is $O(p^{-\beta}+p^{-\tau})$, summing the squared label probabilities and the correlation errors separately. This gives (9).

In exponent one with the first marginal condition, a nonsingleton near coset has an active pin projection of depth zero, so only singleton cosets require consideration. If the support is small, use type II on compatible pairs differing on the first side as in EB. Otherwise every unconditional two-dimensional atom has mass $\le p^{-\beta}$. At a change the pin agrees on one side with one target and on the other side with the other target. If agreement occurs at an atom of one-side marginal mass $\le p^{-\beta/3}$, use the label argument of the preceding paragraph for these atoms. Otherwise the pin lies in a product of two sets of at most $p^{\beta/3}$ labels each. Its singleton history has mass in this product at most $2p^{-\beta/3}$ in total. This again gives a power gain after mixing. The use of singleton **cosets** in place of singleton supports is valid throughout because the law charges its coset with probability at least $1-p^{-a}$.

For each type II prime the first multiplier of a successful unchanged rotation must belong to a fixed list of size at most $p^{3\beta}$, unless one of the two inputs is outside its core. Indeed use triples of projected labels in the small support through $l$ (level one in the singleton case). Divide both differences by the same power of $p$ at the first disagreement, then take their ratio modulo $p$. The output actual label lies in this support whether or not its history is near. The side used for these lists is fixed. A missed list at an unchanged type II mark therefore costs $O(p^{-\tau})$ conditionally even with just the first-arm test.

It remains to handle a type I or II mark at $p$. Orient it on the first arm. Put $J=\lceil R^{1/2}\rceil$ and consider earlier marks in $[R,2R)$ on that same arm.

1. With fewer than $J$ earlier marks, take $g$ to be the initial interval mass of having this mark with fewer than $J$ predecessors. Its sum over $p$ in the interval is $O(J)$ as in EB §6. The normalized weights within the interval are bounded pointwise in product by a constant, and the common product at primes $\ge 2R$ has mass at most two. At most $J$ positions on each path qualify. For a fixed $p$, extracting its positive Euler factor in $\sum b$ gives $R^{-1+o(1)}$ even with all choices of $D$. Thus (9) holds.
2. With at least $J/2$ earlier type I marks, use the tilted estimate of §4. At most $O(\log^2 R)$ exceptions occur, so it supplies $\exp(-c_3 R^{1/2-2a})$ up to $O(q^4)$. Even summing over all rotations in this range is harmless. No interpolation is needed here.
3. With at least $J/2$ earlier type II marks, suppose the rotation meets fewer than $J/4$ lists on the interval at primes where it is a unit. At least $J/4$ of the earlier marks miss. At these predictable positions multiply the ordinary conditional weights by two, which preserves the conditional upper bounds for large $R$ by the missed-list estimate. Undoing the multipliers gives (9).

For rotations meeting at least $J/4$ lists use their indicator as $g$. EB §6 gives
$$
                \sum_{\text{hits}}\frac1q\ll
                      (\log(2R))^3 R^{3\beta-1/2}
$$
over individual rotations. This uses the count $O(1+U/p')$ for primitive directions of denominator norm in $[U,2U)$ with one specified residue at $p'\in[R,2R)$, then sums over primes and divides by $J/4$. For the extra weights and $D$ choices apply Hölder with a fixed $s>1$ satisfying $s\nu<1$:
$$
   \sum_{\text{hits},D}b(q)
   \le \left(\sum_{\text{hits}}\frac1q\right)^{1-1/s}
        \left(\sum_u\frac1q
              \prod_{p'\mid q}(2C_0(1+\log p')^\nu)^s\right)^{1/s}.
$$
The last factor is $R^{o(1)}$ by the Euler estimate of §5. Since $3\beta=1/4$, this gives (9).

All dyadic intervals now sum. The total moderate comparison weight is $O(\Omega n^2)$. Small groups and diagonal comparisons cost at most a constant times the passing weight as in EB §7. Cauchy–Schwarz gives $\gg\Omega n^2$ occupied groups, proving (3).

## 7. Example with full projections and a power variation of support sizes

Let $Y\to\infty$ and take $2s+1$ descending split primes in $[Y,2Y]$, labeled
$$
                          b_0,a_1,b_1,\ldots,a_s,b_s .
$$
One may use all but at most one prime of this progression in the interval, so $s\asymp Y/\log Y$ by the prime number theorem in the fixed progression. Use exponent one and put $k=\lfloor Y^{\eta/2}\rfloor$. At $b_0$ use the full alphabet with two colors as evenly as possible. At every other prime $p$ set $h_p=2\lfloor p^2/(2k)\rfloor$. Use a wide set of $k h_p$ labels and a narrow set of $h_p$ labels, with union the whole alphabet. Where colors are needed take half of each set in each color. This is possible since fewer than $2k$ labels are missing from the wide set. Assign colors equally in the wide set, color the remaining symbols arbitrarily, then include all remaining symbols in the narrow set and complete it from the wide set in the required counts of the two colors.

At the pair $a_i,b_i$, if the color at $b_{i-1}$ is zero require the wide set at $a_i$ and narrow at $b_i$. If it is one reverse the requirements. No other conditions are imposed. The number of choices $k h_{a_i} h_{b_i}$ does not depend on the incoming color. Thus the conditional laws are uniform on the currently required subset. The outgoing color is fair given the preceding path, except for the initial color at $b_0$, where each probability exceeds $0.49$ for large $Y$.

Here $V_p W_p=k$ off the initial coordinate. The wide laws are near uniform on the whole plane with error $O(k/p^2)$. The narrow sets are far, since their sizes lie between $p$ and $p^2$ by factors tending to infinity, and an additive coset has size $1,p$ or $p^2$. Thus B holds with full cosets, and (2) fails as $k$ dominates every fixed power of $\log Y$. There is no singleton issue. Each one-coordinate marginal has full support, so the small row and column product criterion of [ordered summation](../log-patterns.md) is unavailable.

Take $Q$ the product of the primes and $m=Q^2$, for example. Then (3) holds on every fixed positive fraction of these sites. The next arguments separate this example from two possible ways of applying earlier results at the same modulus.

### 7.1. Even a partial cover by a chain with smaller distortion

Let $S'$ be a mask in the same order whose positive transition probabilities at each level have ratio $\le L$ across all histories, with $L=(\log Y)^{O(1)}$. Let $w_p$ be the maximum available width in $S'$ there. If $|S\cap S'|\ge c|S|$ for fixed $c>0$, then $w_p\ge c h_p$ at every noninitial level by conditioning on a true prefix, and the initial width is $\ge c b_0^2$.

Call a level deficient if $w_p<0.9 k h_p$. At such a level the true path fails the covering constraint with probability at least $0.049$ given any history before the preceding color coordinate. Indeed the color activates the wide set with probability at least $0.49$, then at most nine tenths of this set can still be covered given the intermediate history. Paths that already left $S'$ only increase failure. Each such test uses the consecutive interval from the preceding color through the deficient level. From $h$ deficient levels choose at least $h/4$ disjoint intervals, by choosing in one parity of the pair indices and one of the two within-pair positions. Thus $h=O_c(1)$. Every feasible transition in $S'$ has at least $w_p/L$ branches by the probability ratio. Consequently
$$
                 \frac{|S'|}{|S|}
              \ge c\,L^{-(2s+1)}(0.9)^{2s}c^{O_c(1)} k^{s-O_c(1)}
                  \longrightarrow\infty .
$$
In particular a positive fraction cannot be kept at positive relative density inside such a mask.

### 7.2. Arbitrary products on a partition

Let $A\subseteq S$ with $|A|\ge c|S|$. For any partition $\mathcal B$ of the prime coordinates put $J$ equal to the number of indices $i$ for which $b_{i-1},a_i,b_i$ do not all belong to one block. We have
$$
            \log\frac{\prod_{B\in\mathcal B}|\pi_B A|}{|A|}
                                     \ge c_0 J - O_c(1)                        \tag{10}
$$
for large $Y$ and an absolute $c_0>0$. Here $\pi_B$ is projection to the coordinates of $B$.

Use Shannon entropy with natural logarithms for the uniform law on $A$. Expanding the block entropies in the same order as the full entropy, the left side of (10) is at least the sum over levels of the conditional entropy gain from revealing just the preceding coordinates of the same block instead of the full prefix. All gains are nonnegative. At each counted index take $a_i$ if separated from $b_{i-1}$, otherwise $b_i$. At that chosen level the same-block prefix $F$ lies entirely before $b_{i-1}$. Let $Z$ be the color at $b_{i-1}$ and $X$ the chosen symbol. The gain is at least
$$
                I(X;Z\mid F)\ge H(Z\mid\text{prefix before }b_{i-1})-H(Z\mid X).
$$
Each of the first entropies, except possibly the initial color, would be $\log 2$ under the uniform law on $S$. Under the law on $A$ the **sum** of the deficits is at most $\log(1/c)$ by the chain rule for relative entropy. In detail the divergence between the two path laws is $\log(|S|/|A|)$, the sum of nonnegative conditional divergences at the levels. At each noninitial $b_{i-1}$ grouping symbols by color can only decrease divergence by the log-sum inequality, giving exactly the indicated deficit.

The symbol predicts its incoming color by assuming the narrow state when the symbol belongs to the narrow set, wide otherwise. Under the law on $S$ its error probability is at most $1/k$, hence under $A$ at most $1/(ck)$. As the color is binary, $H(Z\mid X)$ is at most the entropy of this error indicator, tending to zero uniformly. Summing proves (10).

The triples overlap in a chain, so a product on $r$ nonempty blocks must have $r\le1+2J$. A product of size comparable to $|S|$ capturing a positive fraction therefore needs only boundedly many blocks, in the sense that every such covering product has a bounded number of nonempty blocks. With $s\asymp Y/\log Y$ this is incompatible with the sparse split-prime tail in [growing blocks](../growing-blocks.md), which permits $O(Y^{1/6})$ primes per block in this interval. The separation here concerns the same modulus and same grid, without a claim about changes of representation.

[Finite diagnostics](check_one_sided_chain.py) · [Recorded output](one-sided-chain-results.txt)
