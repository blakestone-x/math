# A fourth leaf in the box argument

**Conditional extension.** Use the prerequisites of [the parallel subdivision argument](../../branching-and-pins/spider.md), [the initial box argument](entry.md) and [the residue class reduction](box-local.md). In particular we assume the stated intermediate proofs of [Price v1](https://hexagonmath.org/pdf/2612.03581v1), the geometric drawing estimates and the proposed polylogarithmic pin bound of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). These are research dependencies, not independently certified here.

Let $G$ be a fixed connected simple graph on $v$ vertices with $k$ bridges, and suppose its contracted tree of bridges has **four leaves**. Thus there is either one component of degree four or there are two of degree three. All attachment patterns within components are allowed. We propose
$$
                       |\mathcal D_G(P)|\gg_G n^{v-1}/L^{k/2},
                       \qquad L=\log(2n)                       \tag{1}
$$
for labeled injective records when a fixed positive fraction of $P$ is in a Price box of parameter $T\le L^{\delta/2}$ and degree at most $(\log T)^3$, where $\delta$ is the fixed constant in [box localization §4](box-local.md). The constant may also depend on that fraction. Under the asserted hypotheses, an upper bound by a fixed multiple of this order forces a positive fraction in a bounded-parameter box. We further propose (1) and the same inverse conclusion under each of the three sufficient entry tests of [the initial box argument](entry.md) without a prior box.

The extra leaf takes us exactly to exponent four in a comparison estimate. Two changes are needed. The polynomial pin estimate in the previous note handles the stages requiring small length classes. In the final box construction we explicitly remove bad **displacements**, preserving the endpoint estimate even when the passing density is very small.

## 1. Comparison operators at exponent four

Use normalization by $n\omega$ and uniform measure on paired centers as in [the parallel argument §1](../../branching-and-pins/spider.md). Its hypotheses are a list of $\exp(o(V))$ rotations, $V=o(\log n)$, an upper bound $M\omega bc$ on source arms between sets of sizes $b,c\ge ne^{-V}$, and the all-sizes bound $e^{o(V)}\omega n^{1/10}(bc)^{19/20}$. Here $M\ge1$. For either orientation of the paired operator $A$, meaning the matrix or its transpose, we claim
$$
                    \|A\|_{4\to4}\ll M(1+V)^{5/4}.             \tag{2}
$$
At exponent two we keep $O(M(1+V))$.

In the proof of (3) there keep the stronger exponents before the last relaxation. For paired sets of densities $\alpha\le\beta$ in either order, the normalized integral over their product is at most a constant times
$$
 \alpha^{4/5}\beta^{1/5}
 +M(1+V)\big(\alpha^{3/4}\beta^{1/2}+\alpha\big).               \tag{3}
$$
Indeed if $\alpha/\beta\le e^{-V}$, the bound $e^{o(V)}\alpha^{19/20}\beta^{1/20}$ suffices. In the other case the tiny motion-products use $e^{o(V)-3V/20}\alpha^{4/5}\beta^{1/5}$. The four incidence terms at height $h\ge ne^{-V}/2$ have respective bounds $O(\alpha^{3/4}\beta^{1/2})$ and $O(\alpha)$ for each of the other three by the cited argument. Sum over $O(1+V)$ ranges. In the first case use **only** the first term of (3).

In the rank summation pair a test vector in $L^{4/3}$ on the rows with one in $L^4$ on the columns. The block maxima times the corresponding powers of their densities have sequence norms bounded by constant multiples of the vector norms. When the column is the smaller block, division by $\alpha^{1/4}\beta^{3/4}$ leaves geometric decay in the block separation. When the row is smaller, divide by $\alpha^{3/4}\beta^{1/4}$. The first and last terms still have geometric decay. The remaining term has factor $\beta^{1/4}$ and only $O(1+V)$ row blocks per column. For each column sum the row coefficients in this band by Hölder, paying $O((1+V)^{1/4})$ times their $4/3$-norm. Sum the column coefficients against the summable powers $\beta^{1/4}$ by Hölder. This proves (2), including arbitrary submatrices by positivity.

## 2. Removing displacements in the second construction

Work with the relabeled $T$ and $R=T^{1/10000}$ of §§31–32. Denote the high passing product by $\omega_{\rm h}$ and the final one by $\omega$, so $\omega_{\rm h}/\omega\ll T^{50}$. Write $U=P-P$, $\kappa=\max(1,\log(|U|/n))$. Use the progression, offsets and representations of §§22.1 and 31.1. In particular $\kappa,r,\log(2|A|)\ll R^{0.01}$, where $r$ is the rank and $A$ the offset set. The colors, exclusions and extra test of §§31–32 will be in force. We describe an additional deletion of $O_B(\omega n^2 R^{-B})$ segments for every fixed $B$.

### The counting device

Suppose a set of candidate source displacements $V_0$ is contained in $v_0+W$, where $W$ is nonempty and $|W+W|\le\exp(O(R^{0.01}))|W|$. Suppose $v_0$ and every element of $W$ can be expressed as sums and differences of a uniformly bounded number of points of $P$. Then the number in $V_0$ passing the high test is
$$
 \ll T^6\omega_{\rm h}
 \left(\exp(O(R^{0.01}))|W|+n\exp(-T^{112}/3)\right).          \tag{4}
$$
Indeed represent each such displacement as $(v+w)-w$ in $|W|$ ways, with $w\in W$, and count passing pairs between the sets $v_0+W+W$ and $W$. The high test depends only on the difference. Drop tests through log prime $T^{112}$, paying $O(T^6)$ by (23.1). Apply (26.5) and divide by $|W|$. The product-scale error after division is $O(n e^{-T^{112}/2}\sqrt{|W+W|/|W|})$. Here the pair estimate holds on the auxiliary sets as well. Each element is a sum of a fixed number of signed original coordinates, so its clearing denominator is at most $e^{O(T)}$, a unit at the tested primes, and its radii are bounded by constant multiples of the original radii. In (26.1)–(26.3) enlarge the box parameter to $C_0 T$ for a sufficiently large fixed $C_0$ while keeping the original $n$ as normalizer and the original upper prime cutoff. The packing, convolution and Fourier estimates have the same proof, with losses $e^{O(T^2)}$ in (26.3) absorbed in (26.5). In particular the proof of (26.3) bounds a sum over **any** subset of the enlarged body by first using the whole body. No change in the upper log prime cutoff or $\theta$ is necessary.

We will have at most $\exp(O(T^{108}+R^{11}))$ applications and a sum of $|W|$ at most $n e^{-R^{0.14}}$. By (4), multiplying by at most $n$ source segments per displacement costs $O_B(\omega n^2 R^{-B})$ as claimed.

### Ratios excluded in §32.1

Apply (4) for each excluded $u$ in the lists satisfying (32.1), with $W=U\cap u^{-1}U$, $v_0=0$. The sum of their sizes is $\le n e^{-R^{0.15}}$ per list. For the doubling check take $D=P\times P$ and the additive subgroup $H=\{(z,uz)\}$. Then $(D-D)\cap H$ identifies with $W$. Choose a representative from each coset of $H$ meeting $D$. There are at least $|D|/|W|$ of them, since differences in a coset lie in $W$. The corresponding translates of the copy of $W+W$ are disjoint in $D+2(D-D)$, which has size $e^{O(\kappa)}|D|$ by Plünnecke–Ruzsa. This proves the required doubling. We can therefore discard every high passing segment whose displacement admits such an excluded ratio to another displacement in $U$.

After this deletion, all comparisons within the same color satisfy (22.3), by the specific criteria of §§32.1–32.3. For large discriminant the first excluded list uses the bound on $\sum 1/Q(u)$ in §32.2. For both cases the height exclusion uses the truncated list and (22.4). The joint small-prime list is already supplied by (31.6). The principle above uses the actual bounds in (32.1), not a bound on the total number of failing pairs.

### Middle rotations in §22.5

Use the significant field, the lifted space and the projection $\psi$ of §§22.2–22.4, with $F_0=R^{0.2}$. We need to remove the source displacements in (22.6) when only one rotation occurs for the offset pair, or when (22.8) holds. We give the checks for replacing each group of such displacements by a controlled translate, since an arbitrary small union need not meet the high test at the expected rate.

For a one-rotation offset pair take $W=U\cap u^{-1}U$ again. Its size is at most $n\exp(O(R^{0.01})-c F_0/d)$ by (22.4) on $U$. There are at most $|A|^4$ choices of offset pair.

For each fixed two-witness offset pair $s,t$, group the exceptional solutions by $u$ and $z=\psi([c+x])$, retaining only nonempty groups. Their number is bounded by $\exp(O(R^{11}))$ by the height count and the short widths. For each group take a witness $v_0$. Let $W$ be the image under $(h,l)\mapsto \alpha h$ of integral tuples satisfying
$$
 |h_i|,|l_i|\le 8 M_i,\qquad
 \alpha l=u\alpha h,\qquad [l]=u[h],\qquad
 \psi([h])=\psi([l])=0.
$$
Differences with the witness satisfy these homogeneous restrictions by (22.7). The set $W$ lies in $8B\subseteq16U$ using additive sumset notation for the progression. Its doubling is at most $O(1)^{2r}$, by partitioning the doubled parameter box into that many small boxes and subtracting a representative solution in each. All restrictions are additive in the two parameter vectors.

For completeness the sum of these $|W|$ has the saving of §22.5, up to harmless changes of constants in the exponents.

* If $z\ne0$, then $W\subseteq Z\cap u^{-1} Z$ with $Z$ as there. Thus (22.9) holds for $|W|$ by (22.4) on $Z$. The prescribed denominator-prime set in (22.10) follows from the existence of the witness for $z$ and $u$, not from a claim about the homogeneous equations. The sum over $u$ retains the factor $e^{-c F_0/(2d)}$ after paying the small-prime list and the unit count as there. The number of $z$ times the fiber bound is at most $|B|\exp(O(r))$ before that saving.
* For $z=0$ and $\dim_E W_0\ge2$, the congruence proof of (22.11) bounds $|W|$ with the same powers of the primes. Indeed $[h],[l]\in W_0$, $D_0[h],D_0[l]\in\Lambda_0$ and $[l]=u[h]$, so at every prime in $\operatorname{den}_E u$ the same two independent long coordinates are available. The constant shift is zero and the width $8M_i$ instead of $4M_i$ costs at most $O(1)^r$. We retain the exclusions of primes dividing $m_0D_0$ of that section. For the other bound in its interpolation apply (22.4) on $16U$, whose size is $n\exp(O(\kappa))$ and log doubling is $O(\kappa)$ by Plünnecke–Ruzsa. It contains the needed progression. Hence taking powers $3/4,1/4$ as in §22.5 gives the same summable product and factor $e^{-c F_0/(8d)}$.

These estimates, including the cost of offsets and the extra factors $\exp(O(r+\kappa))$, yield a sum $\le n e^{-R^{0.17}}$ for large $R$ by $d=R^{o(1)}$. Thus (4) applies to every group with the asserted total deletion cost. Discard the source segments from those groups. Any remaining comparison within a color and outside $\mathcal E$ from (22.12) cannot involve a significant rotation of height greater than $F_0$, by the same classification as §22.6.

### The resulting norm

Take the surviving family outside $\mathcal E$ and normalize its same-color matrix by $n\omega$. Rotations of height $\le F_0$ have count $\exp(o(R^{0.21}))$ by §22.2. Use (2) with $V=R^{0.21}$ and $M=O(1)$ by (22.2). The remaining rotations have height at most $R^2$ and only motions of size $<n\exp(-R^4)$ by nonsignificance. For any one such rotation, let $b_g,c_g$ be the restricted match counts of the two paired sets in (3). Both are at most $n e^{-R^4}$, and their sums over translations are $n^2\alpha,n^2\beta$. Extract $b_g^{3/20}c_g^{15/20}$ from $b_g^{19/20}c_g^{19/20}$ using this cap, then sum the remaining powers $4/5,1/5$ by Hölder. The all-sizes bound of (22.2) gives normalized cost $O(R^{C_0}e^{-0.9R^4}\alpha^{4/5}\beta^{1/5})$ per rotation. This absorbs the full height count $\exp(O(d^2(R^2+1)))$ and sums geometrically in the ranks. Interchanging the two roles is harmless. Thus for the whole matrix and its transpose we have
$$
                  \|A\|_{4\to4}+\|A\|_{2\to2}\ll R^{0.2625}.    \tag{5}
$$
The estimate holds for any further restrictions. In particular the error terms with only small **total** mass in the earlier proof have not been interpolated at exponent four.

## 3. Applying the estimate to the graph

We detail the geometry and losses to separate this step from the pin input. Remove all parts of components outside the minimal block routes joining the actual attachment vertices, leaving a singleton for just one attachment. These are rooted bridgeless branches. On a positive fraction of an initial box all their roots are good by the [root extension argument](../next/README.md), even with previously used positions excluded. On this fraction the reduced graph $J$ of order $j$ has at most $O(n^{j-1}/L^{k/2})$ records under a matching upper bound on the original graph. The same statement holds throughout positive-density restrictions, with constants measured against the initial fraction.

Apply §§3–4 of [the localization note](box-local.md) to $J$, using the dense drawing theorem once at the outset to choose $P_0$. At each step remove the $O_k(n/T)$ exceptions of that argument, relabel, then use §§27–31 there. The parameter doublings for volume are bounded in number per step. Now use §2 above in §32.4. It remains to verify the stronger retention conclusion of (22.12).

For a component with $w$ vertices and $t\le4$ distinct terminals all in a prescribed side of size $s\ge n/L^D$ for fixed $D$, we use the first drawing property of [the branching argument §3](branching.md). Its proof works unchanged at $t=4$. In particular each cycle cost is $O(n/p)$ for root domain size $p$, independently of the number of restricted free positions. The block-root count is at most $t-1$ by minimality, giving multiplicity $O((n/s)^{t-1})$ at any fixed terminal and record. At that terminal the first drawing has at most $s^{t-1}n^{w-t}$ choices. Thus the paired measure divided by $n^{w+1}$ has each marginal bounded by a constant times uniform paired probability. For a singleton use the uniform paired measure.

Write $m=\lambda\omega n^2$ for the mass outside $\mathcal E$ after the new exclusions. If $\lambda\ge R^{-0.045}$ use the rectangle and forest selection of [the parallel argument §5](../../branching-and-pins/spider.md). The choice $\theta=1/101$ there yields $\gg n^j(\omega\lambda^{1.01})^k$ injective drawings. The same proof works since every component needs only the specified domain property with arbitrarily small fixed error. Distinct terminals of one component belong to different trees of the forest of actual bridges. They are independent before imposing the component conditions. The side sizes still meet the inverse logarithmic requirement.

The paired bound is
$$
                    O_G\left(n^{j+1-k}(n\omega)^k
                                R^{0.2625 k}\right).            \tag{6}
$$
With a single degree-four component, propagate from the leaves along their paths in $L^4$ using (5), then apply Hölder on the four incoming functions at that component. Each two-ended component acts boundedly on every $L^p$ by its marginal estimates. With two degree-three components, each receives two outer branches in $L^4$. At the outgoing terminal toward the other branch point the product defines a density in $L^2$ with norm bounded by a constant times the product of those two $L^4$ norms. Indeed pair against any $L^2$ function and use Hölder with exponents $4,4,2$ and the marginal bounds. Propagate in $L^2$ along the central path and use $4,4,2$ again. These arguments allow coincident terminals. The normalization is that of the parallel §2. Dropping global injectivity only increases this upper bound.

The label cost is at most $R^{0.04k}$. Since $\omega\sqrt L\ge R^{0.4}$, Cauchy–Schwarz gives
$$
 |\mathcal D_J|\gg n^{j-1}L^{-k/2}
                 \left(\lambda^{2.02}R^{0.0975}\right)^k.
$$
This contradicts the upper bound at large $R$ since $0.0975-2.02\cdot0.045=0.0066>0$. The additional displacement deletions were negligible. Hence the outside mass before those deletions is $O(\omega n^2 R^{-0.045})$, sufficient for the stronger conclusion in §32.4 requiring $O(R^{-0.04})$ in relative units.

The reduction to a box of parameter $R^{20}$ thus proceeds as in [the iteration §§5–6](../iteration.md). Even with the extra fixed volume factors, $(C T_{\rm old})^{20/10000}+1\le\sqrt{T_{\rm old}}$ for large $T_{\rm old}$. The additional losses $O_k(n/T_{\rm old})$ are summable within the existing $O(n/(\log T_{\rm old})^4)$ budget. Stop at a sufficiently large fixed threshold, maintaining at least half the starting size by the same geometric series. The bounded box gives bounded additive doubling by packing. Equation (7) of the localization note on the final set also follows from the pin estimate with a fixed terminal parameter. To see the lower bound for the graph directly, take the nested pools of that note at this fixed parameter, begin with any one component on the innermost pool with $\gg n^{w-1}$ records, and extend one bridge at a time with $\gg n/\sqrt L$ choices, drawing each further component at its prescribed root. There are $k$ available pool transitions. Restore the omitted branches. Taking the assumed upper multiple to be one rules out any sequence below the claimed order.

## 4. Without a prior box under the three entry tests

Use [the entry proof](entry.md) under its tests A, B or C, reducing to minimal block routes and choosing the initial $a\le\delta/1000$ with the present $\delta$. Its §§1–2 only use an auxiliary test for compression and first-sieve retention. For the first application of §22 take the actual $\omega\sqrt L\ge R^{0.4}$ with $R=L^a$. Here $1/\omega$ is bounded by a fixed power of $R$. In place of the high-test estimate (4) of this note, discard **all** exceptional source displacements directly. The §22.5 count is at most $n e^{-R^{0.18}}$, and ratios failing (22.3) by height have total overlap $\ll n e^{-R^{1.5}}$ by [the first sieve §5](../direct-sieve.md). Multiplying by $n$ per displacement is negligible in units of $\omega n^2$. The remaining norm argument (5) works by (22.2) in this first application too. Apply §3 above at this first construction, which needs only the weaker positive-density conclusion. The resulting box fits the starting threshold after relabeling. This proves the claimed extension under those entry tests.

The preceding proof uses the polynomial-loss pin estimate only for the box iteration, not to enter the initial box under the three tests. It does not treat a general four-leaf tree on an arbitrary planar set without an entry condition. No fifth-moment estimate follows from the endpoint argument.

[Small exact checks](check_box_four.py) cover the exponent margins, Gaussian residue classes, translates of an intersection with a rational rotation, and three paired tree counts. [Output](box-four-results.txt) is included. These finite examples do not validate the asymptotic inputs.
