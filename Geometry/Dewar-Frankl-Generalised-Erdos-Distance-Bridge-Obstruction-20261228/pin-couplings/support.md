# A single condition on transition laws for strong Erdős 604

**28 December 2026 · AI-assisted proof candidate for independent review**

[Project index](../README.md) · [Simpler proof for comparable probabilities](marginals.md) · [Example](selector.md) · [Checks](check_marginals.py) · [Results](marginals-results.txt)

## 1. Result

Fix $0<\epsilon,\delta<1$ and $C\ge1$. Let $Q\le m^{1-\epsilon}$ and take any nonempty set $S$ of allowed Gaussian integer residues modulo $Q$. Choose a uniform element of $S$. Reveal all nonsplit prime powers, including 2, together. Then reveal the split prime powers in **decreasing order of the rational prime**. At $p^k\Vert Q$ with $p\equiv1\bmod4$, consider the laws $f$ of the next symbol given each feasible history. Write
$$
             V_p=\max_{f,x} f(x),\qquad W_p=\max_f|\operatorname{supp} f|.
$$
The maxima may come from different histories. Our only assumption on the laws is
$$
                  V_p W_p\le C p^e,\qquad e=10^{-5}                         \tag{1}
$$
at every split level. The joint nonsplit law is arbitrary.

Let $P$ be any set of $n\ge2$ sites in the Gaussian square $[0,m)^2$ reducing into $S$, containing at least a $\delta$ fraction of all such sites. Write $D_x(P)$ for the number of positive distances into $P$ from $x$. We propose
$$
           \boxed{\displaystyle\sum_{x\in P}D_x(P)
                   \gg_{\epsilon,\delta,C} n^2/\sqrt{\log(2n)} .}             \tag{2}
$$

In particular, any chain with uniform transitions of history-independent width qualifies. Arbitrarily small positive probabilities, arbitrary exponents and dependence involving all primes are permitted within (1). A bounded number of choices per history at every split level suffices even for very unequal probabilities. The exponent is chosen for slack.

We combine two arguments in the repository. From [One-sided chains](../pin-depth/one-sided-chain.md) (OS) we use single-point witnesses and the stability and determinant estimates of §4. From [Marginals](marginals.md) (M) we use the selection of the initial untested interval, dense classes, the exterior cutoff, and intersecting predictions. We remove **both** the marginal conditions and the additional alternatives A and B in OS. A new step is to mark departures from a typical **projection depth**, as well as departures from a coset. A prime with no typical depth gives a different way of suppressing comparisons. The proof also uses the sieve, comparison and height inputs of M §§1–3, without the general distance claims of Price or Zou.

## 2. Two kinds of exceptional primes

Use $M=\lceil m/Q\rceil$, $X=M^\theta$, the uniform law $\mu$ on $S$, the set $T_0$ of dense classes and the uniform law $\nu$ on $T_0$ from M §2. Here $M$ in formulas denotes the scale. In prose M followed by a section number denotes the earlier note. In particular $\mu(T_0)\gg_\delta1$. Compute all conditional transition laws on $S$ itself. At each split prime fix a first side. Use the near laws, cores, and depths of M §2 with $a=1/8,\ \tau=1/16$. All near cosets at a large prime have the same size $d_p$ since it is a power of $p$ between $(1-p^{-a})/V_p$ and $W_p/(1-p^{-a})$. For the upper end, at most $W_p$ supported points must carry at least $1-p^{-a}$ of the uniform coset mass.

Write $b=1/40$. Call a split prime of $Q$ exceptional if either of the following holds.

1. A first-side residue through some depth $1,\ldots,k$ has $\nu$-mass in $[p^{-b},1-p^{-b}]$.
2. No single depth accounts for $\nu$-mass at least $1-p^{-b}$ of paths with a near transition law of that depth.

The second case gives a mismatch on a $\nu\times\nu$-proportion at least $p^{-b}$ of pairs. Indeed with $r_i$ the masses of the near depths, the matching probability is $\sum_i r_i^2\le\max r_i$. Here a mismatch means that one law is far or the two depths differ.

Choose $H$ sufficiently large and dyadic. Let $R\ge H$ be the largest dyadic number with at least $\sqrt R$ exceptional primes in $[R,2R)$, if any. In this case put
$$
            Y=\exp(R^{9/50}),\quad Z=R^6,\quad \eta=(2R)^{-b}.
$$
We have $\log m\ge\sqrt R\log R$, so $2R<Z<Y<X$ at large $H$. In the absence of such an interval put $Y=Z=H,\ \eta=1$. Test only split primes $Y<p\le X$ using M §2. Write $W$ for the product of arm weights, $\Omega\asymp\sqrt{\log Y/\log X}$ for the sieve product.

Call a level **regular** if $p\mid Q$ is split, $p>Z$ and $p$ is not exceptional. At each regular level select the prevalent near depth in condition 2. Mark a path at that level if its transition law is far, has another depth or its actual symbol is outside the near core. The $\nu$-mass of marks is $O_\delta(p^{-b})$. The depth failures cost at most $p^{-b}$ by construction. For core omissions use the $\mu$-bound $O(p^{-\tau})$ and $\mu(T_0)\gg_\delta1$.

Restrict to paths in $T_0$ with
$$
             \sum_{p\ {\rm regular}} p^{-1+9/500}J_p\le1,                    \tag{3}
$$
where $J_p$ indicates their own mark. This deletes $\nu$-mass $O_\delta(Z^{-7/1000})$ by expectation and summation over the integers. When $R$ exists this is $O(R^{-42/1000})=o(\eta)$. Also remove the deficient prefixes before levels $p>Y$ as in M §2 at threshold $p^{-1/400}$, still using $T_0$ before either deletion. Call the resulting set $T$. Without $R$ the total loss can be made arbitrarily small by increasing $H$.

## 3. Choosing the arms

The mixing and free-box estimates M (3) and M §3 apply unchanged. They use only the core error and row bounds. If $R$ exists, one kind of exception occurs at least $\sqrt R/2$ times in its interval. Fix such a kind and take all its primes there with equal weight. For kind 1 a success means the pin misses the selected class and the endpoint hits it. For kind 2 a success means a mismatch. For either kind, the success probability for each chosen prime on $T\times T$ in the unnormalized measure $\mu\times\mu$ is $\gg_\delta\eta$.

For kind 1 use (3) of M on a rectangle. For kind 2 subtract the disjoint matching rectangles from $T\times T$. The operator errors on their indicators sum to $O(Y^{-1/16})$, since the sum of their squared $L^2$ norms is at most one. The free-box lower bound is then applied on the successful class pairs themselves. It follows as in M §3 that arms with success fraction at least $c_0\eta$ have total weight $\gg\eta\Omega n^2$. When there is no $R$ take all passing arms.

Apply the exterior order cutoff M (4), group by pin, length and orders above $X$, then delete large-denominator arms from groups of size at least four as in M §3. The estimates hold since $\eta^{-1}\log Y=O(R^{41/200})=o(\log m)$ when $R$ grows, with fixed cutoffs otherwise. There remain arms of total weight $\gg\eta\Omega n^2$, with boundedly many groups per pin and length. In groups originally of size at least four all remaining comparisons have denominator norm $q\le M^{1/2}$. We call these moderate. Only comparisons of distinct arms are counted below.

## 4. The comparison bound and the three possible witnesses

Use the moderate comparison integral of OS §2 in units of $\Omega n^2$, with the tests just specified. For a split $p^r\Vert q$ call $p$ changed. At all other primes call it unchanged. Use $q$ for the norm of the reduced Gaussian denominator of $u=(z-x)/(y-x)$, and give a comparison weight $W(x,y)W(x,z)$. All exterior changed primes cost $p^{-r}$ at $p^r\Vert q$. For $p\mid Q$ split and $p\le Z$, integrate these final levels first in the upper bound, using the ordinary two-input bound $V_p W_p p^{-r}$ at a change. This is done **before** fixing a witness on the preceding levels.

Above $Z$ extend the marks by setting $J_p=1$ identically at exceptional split levels of $Q$. The budget in (3) then holds with right side 2 on $T$. Indeed the additional sum is $O(Z^{-1/2+9/500})$ by dyadic summation, since every interval meeting $(Z,\infty)$ has fewer than the square-root number of exceptional primes. This convention ensures both unmarked endpoints always have the same projection depth. No mark is needed outside $Q$.

For a comparison $z=x+u(y-x)$ let $D$ be the set of changed levels above $Z$ in $Q$ with at least one of $x,y,z$ marked. Put $q_D=\prod_{p\in D}p^r$ and
$$
       B(q)=q^{-1} A^{\omega(q)}
                   \prod_{\substack{p\mid q,\ p\mid Q\\p\le Z}}p^e,         \tag{4}
$$
where $A$ is a sufficiently large fixed constant. The ordinary bound on each specified $D$ is $O(B(q)q_D^e)$. Normalization for dropped tests at changed primes and bounded choices per prime are included in $A$.

Here are the two conditional estimates from OS §3 giving this bound and its refinement. They apply whether or not the changed prime is tested.

* With $y$ fixed, changing from $x$ to $z$ has inverse absolute determinant $p^{-r}$. Summing the input probabilities for $x$ over at most $W_p$ possible outputs bounds the cost by $V_p W_p p^{-r}$. Where all three paths are unmarked the bound improves to $(1+p^{-\tau})p^{-r}$, using the input core bound and output coset size. The same holds with $z$ fixed by reversal.
* With the pin $x$ fixed, if $y,z$ are unmarked, the cost is at most $(1+p^{-\tau})p^{-r}$ even if $x$ is marked. With $y,z$ uniform in their full cosets of size $d_p$, the recovered pin $(-uy+z)/(1-u)$ is uniform on a coset of size at least $d_p$ by the projection and kernel argument of M §4. This is exactly where the common depth of **unmarked** paths suffices. Substitution gives at most $p^{-r}d_p$ admissible second inputs in counting measure with extra lift digits averaged. Translating $x,y,z$ together by a multiple of $p^k$ shows the bound is uniform in the lift of $x$. The second input core bound finishes the estimate. Otherwise use one.

Write $D'$ for the subset of $D$ where either endpoint $y,z$ is marked. If $\log q_{D'}\ge0.008\log q_D$, one endpoint accounts for at least $0.004\log q_D$ of marks, counting each by $r\log p$. Use that endpoint as witness. Otherwise the pin accounts for at least $0.992\log q_D$ and use it as witness. In that case the trivial conditional bound on $D'$ costs at most $q_D^{0.008}$ extra. The empty $D$ belongs to the first case. The constants for these choices are
$$
 (c,\lambda,t)=
 \begin{cases}
 (0.004,e,0.012)&\text{endpoint},\\
 (0.992,0.008,0.020)&\text{pin}.
 \end{cases}
$$
For a single $\mu$-path let $E(D,c)$ mean that its enlarged budget is at most 2 and $\sum_{p\in D}rJ_p\log p\ge c\log q_D$. The cost with the specified witness case is
$$
       O(B(q) M_D),\qquad M_D=q_D^\lambda\Pr_\mu(E(D,c))^{1/2}.             \tag{5}
$$

To see the probability factor, use the kernel construction of OS (7) only through levels $>Z$, starting with the joint level. The chosen path is drawn with its true transition probabilities. At each step divide the other input kernel by its mass, retaining that mass as a factor and following an arbitrary probability kernel on a zero contribution. Thus the witness still has its original law. At unchanged tested levels bound the mass factor by the average of the normalized first-arm test over the other input, ignoring output restrictions. Conditionally on the past this average as a function of the witness has mean $1+O(p^{-1-\tau})$ and squared deviation from one of mean $O(p^{-2})$ by the row and column bounds. The product of these factors has bounded second moment by successive conditioning. All changed levels use the stated uniform bounds, and unchanged untested levels cost at most one. Cauchy–Schwarz with the event of the witness proves (5). When using an endpoint witness, choose its orientation before estimating the integral. The ordinary estimate and (5) may use different orientations on the same set of comparisons, since inversion preserves $q,D,D'$ and the original weight.

## 5. Summing the costs

For $U$ large, sum over all split-supported $q$ with primes at most $2U$, the rotations, the possible $D,D'$ and witness choices, using $v=1/\log(2U)$. We claim
$$
    \sum B(q)q^v(1+q_D^{2e}M_D^2)
          \le \exp\big(O_C(1+Z^e+\log\log(3U))\big).                        \tag{6}
$$
Constants may also depend on the fixed sieve parameters. All multiplicities are at most a constant to power $1+\omega(q)$ by the signed orders description of rotations. For the term 1 use the Euler product. Primes through $Z$ contribute $O_C(1+Z^e)$ to its logarithm by summing $p^{-1+e}$ even over integers. Above $Z$ use the reciprocal prime sum, since $p^v\le\exp(1)$.

For the other term take the expectation over one path outside the sum. Retain its budget indicator. Majorize the mark condition by $\prod_{p\in D}p^{rt(J_p-c)}$. The extra exponent at a prime in $D$ is
$$
                 2e+2\lambda+t(J_p-c).
$$
For either row of the parameter table this is negative at $J_p=0$ and less than $9/500$ at $J_p=1$. Thus the marked primes add only $O_C(\sum_{J_p=1}p^{-1+9/500})=O_C(1)$ in the logarithm, proving (6). In particular (6) applies without the moment factors to the ordinary base weights alone. If one specified prime $p\in[U,2U)$ above $Z$ is required in that latter sum, the bound gains $O_C(1/U)$ by extracting its Euler excess.

For $U\ge Y/2$ the bound in (6) is $U^{o(1)}$ uniformly as $U\to\infty$, since $Z^e=R^{6e}=o(\log Y)$ when $R$ grows and otherwise $Z$ is bounded. Here $H$ is fixed. With $R$ present the constants of (6) are independent of $H$, so all large-$R$ errors below are uniform. Using $M_D\le1+M_D^2$, (5) and (6) show that for primes through $2U$ the part with $\log q\ge F$ costs at most
$$
                          U^{o(1)}\exp(-F/\log(2U)).                         \tag{7}
$$

## 6. Largest changed prime above $Y$

Fix its dyadic interval $[U,2U)$. We prove a total bound $O(U^{-1/125})$ in the same units. For a comparison class with ordinary bound $O(B(q)q_D^e g)$ for $g\ge0$, interpolate with (5) by a geometric mean. Hölder gives total cost at most a constant times
$$
  \left(\sum B g\right)^{1/2}
  \left(\sum B\right)^{1/4}
  \left(\sum B q_D^{2e}M_D^2\right)^{1/4}.                                \tag{8}
$$
For an exceptional largest prime take $g=1$ and sum only over the indicated primes. There are fewer than $\sqrt U$, so extracting each prime as in §5 gives first sum $O(U^{-1/2+o(1)})$.

For a regular largest prime $p$ the following covers all possibilities. The other levels below $p$ always admit the ordinary bound with the indicated set of marks. At the earlier levels all primes are unchanged, so a restriction on either arm's two histories strictly above $p$ costs only its $K_{>p}$-mass in the ordinary bound, as in M §4. An orientation may be chosen separately for each of the following events.

* Some history does not give a near law of the prevalent depth. Among surviving histories its $\mu$-mass is $O(p^{1/400-b})$ by the prefix deletion and definition of regularity. Pair with an arbitrary history using M (3).
* All three histories give the prevalent depth but some symbol is outside its core. For an endpoint use it as the fixed second input and integrate over its omitted mass $O(p^{-\tau})$ in the first bound of §4. In this case $p\in D$. For a pin omission with both endpoints in their cores, use the second bound of §4 and integrate over the pin's omitted mass.
* All three are in the specified cores. A change forces different first orders, both at most the common depth $t_0$. The smaller, $j$, is strictly below $t_0$. Let $l$ be the last depth with some residue of $\nu$-mass $>1-p^{-b}$, including depth zero. If $j<l$, some history disagrees with this heavy residue through $\min(l,t_0)$. All its core continuations are outside that residue. If $j\ge l$, the larger-order arm has equal labels at depth $l+1\le t_0$, each label having $\nu$-mass below $p^{-b}$ as $p$ is not exceptional. In both cases use M (7) and the disjoint-label mixing argument there, now with $b=1/40$. For clarity, each surviving prefix has conditional $\mu$-mass in $T_0$ at least $p^{-1/400}$, losing only $O(p^{-\tau})$ to core omissions. Hence histories forcing an exceptional residue set of mass at most $p^{-b}$ on the core have $\mu$-mass $O(p^{1/400-b})$. For equal labels the sum of squared masses is at most the maximum, and the errors of M (3) sum to $O(p^{-\tau})$.

Thus for regular $p$ take $g=O(U^{-9/400})$ in (8). By (6) the resulting cost is $O(U^{-9/800+o(1)})$, sufficient. Dyadic summation gives $O(Y^{-1/125})$ at large $Y$. In the fixed-cutoff case it suffices to have a finite bound, as follows by (6) for bounded intervals.

## 7. Small changes and the two reasons for omitting tests

If no $R$ was found, use (5)–(6) for all remaining moderate comparisons with primes through the fixed $H$. Now M §6 gives (2) by Cauchy–Schwarz. Suppose $R$ exists. Comparisons with largest prime above $Y$ cost $o(\eta)$ by §6. Among the others, those with $\log q\ge R^{1/5}$ also cost $o(\eta)$ by (7) at $U=Y$. Indeed $1/5-9/50=1/50$ exceeds $6e$, so the negative exponent dominates the **explicit** positive error in (6).

* **Kind 1.** Join arms in a group on overlap of a fraction at least $(c_0\eta)^2/2$ of the specified successes. By M §6 the independence number is $O(\eta^{-2})$, and a joined pair forces $\log(4q)\gg\eta^2\sqrt R\log R>2R^{1/5}$ for large $R$. Thus no joined pairs remain to estimate at these small denominators.
* **Kind 2.** Join every pair in the group. Each first arm has at least $c_0\eta\sqrt R/2$ mismatches in the interval. The symmetric weight estimate of OS §4 gives cost for a fixed rotation at most
  $$
              O(q^4)\exp\big(-c_1\eta R^{1/2-2a}\big).
  $$
  Indeed the joint level has no atom restriction, but the determinant argument in OS bounds the combined cost of singularities and changes by $O(q^4)$ since $N(\beta-\alpha)\le4q$ for reduced $u=\alpha/\beta$. At unchanged nonsingular levels the three-law stability estimate in OS has absolute constants, and mismatches give a factor $\exp(-c_2 p^{-2a})$ even with no test. At other such levels the normalized tested sums cost $1+O(p^{-1-\tau})$, and untested sums cost at most one. The mismatch is known before the current digit, so the conditional multipliers of OS §4 apply. Only $O(1+\log q)=O(R^{1/5})$ mismatches can be singular or changed. This is negligible in the indicated count. Summing even over all rotations of $q\le\exp(R^{1/5})$ costs $o(\eta)$, as $1/2-2a-b=9/40>1/5$.

For sufficiently large $H$ the joined weight in originally large groups is therefore smaller than half the reserve. Restore the factor $\Omega n^2$. Select each arm independently with its weight as probability and delete one arm per surviving edge as needed. Keep originally small groups without deletions. The expected retained count is $\gg\eta\Omega n^2$ and each group contributes $O(\eta^{-2})$ arms, just as in M §6. It follows that
$$
            \sum_x D_x(P)\gg\eta^3\Omega n^2
                 \gg R^{3/200} n^2/\sqrt{\log(2n)} .
$$
This proves (2). Kind 2 alone would give a larger gain since independent sets in the joined groups have size one.

## 8. Where the remaining condition enters

In (6) the two copies of the small exponent $e$ must be paid for by the power savings from witness marks. At levels $\le Z$ we paid for them unconditionally. The proof does not handle masks with arbitrary $V_pW_p$. For example if a history with a single possible next symbol coexists with one allowing the full alphabet, the product is $p^{2k}$. A next question is whether one can charge the high cost only to the particular histories on which it occurs.

The pin, tree and conditional graph consequences of M §7 carry over verbatim. The [selector example](selector.md) addresses the scope of the improvement. Run [the arithmetic checks](check_marginals.py) as described in M. They check finite instances and parameter choices. The proof is not formally verified, and unrestricted [Erdős 604](https://www.erdosproblems.com/604) and the full graph conjecture remain open here.
